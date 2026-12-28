"""At-least-once transactional-outbox dispatcher for KNW-01.

The publisher adapter must return True only after broker acknowledgement. Delivery
may be duplicated after a process crash between broker acknowledgement and the
database acknowledgement; consumers must deduplicate on eventId.
"""
from __future__ import annotations

import json
from dataclasses import dataclass
from datetime import datetime, timedelta, timezone
from typing import Any, Protocol
from uuid import uuid4

from sqlalchemy import and_, or_, select
from sqlalchemy.orm import Session, sessionmaker

from .main import OutboxEventRow


class EventPublisher(Protocol):
    def publish(self, event: dict[str, Any]) -> bool:
        """Return True only after the broker confirms durable acceptance."""
        ...


@dataclass(frozen=True)
class OutboxDispatchReport:
    claimed: int
    published: int
    retryable: int
    dead_letter: int
    lease_lost: int


class PermanentOutboxPayloadError(ValueError):
    """The persisted event envelope is corrupt or violates the handoff contract."""


ANALYSIS_PACKAGE_EVENT_REQUIRED_FIELDS = frozenset({
    "eventId", "eventType", "eventVersion", "producerServiceId", "aggregateId",
    "aggregateVersion", "schemaRef", "authorizationReceiptReference", "purposeId",
    "classification", "retentionPolicyReference", "occurredAt", "correlationId",
    "idempotencyKey", "partitionKey", "lineageReference", "payloadReference",
    "reviewDecisionReference",
})
ANALYSIS_PACKAGE_EVENT_OPTIONAL_FIELDS = frozenset({"causationId"})


def validate_analysis_package_published_envelope(event_id: str, envelope: Any) -> None:
    """Validate the KNW-01 outbound contract before a broker can see the event."""
    if not isinstance(envelope, dict):
        raise PermanentOutboxPayloadError("outbox payload must be a JSON object")
    keys = set(envelope)
    expected_keys = ANALYSIS_PACKAGE_EVENT_REQUIRED_FIELDS | ANALYSIS_PACKAGE_EVENT_OPTIONAL_FIELDS
    if keys != expected_keys:
        missing = sorted(expected_keys - keys)
        extra = sorted(keys - expected_keys)
        raise PermanentOutboxPayloadError(
            f"event envelope fields mismatch (missing={missing}, extra={extra})"
        )
    if envelope.get("eventId") != event_id:
        raise PermanentOutboxPayloadError("eventId does not match the durable outbox key")
    if envelope.get("eventType") != "AnalysisPackagePublished":
        raise PermanentOutboxPayloadError("KNW-01 outbox may publish AnalysisPackagePublished only")
    if envelope.get("eventVersion") != "1.0":
        raise PermanentOutboxPayloadError("unsupported AnalysisPackagePublished event version")
    if envelope.get("producerServiceId") != "KAFIL-SVC-KNW-01":
        raise PermanentOutboxPayloadError("unexpected KNW-01 event producer")
    if envelope.get("schemaRef") != "urn:kafil:schema:knw-analysis-event:1.0.0":
        raise PermanentOutboxPayloadError("unexpected KNW-01 event schema reference")
    aggregate_version = envelope.get("aggregateVersion")
    if type(aggregate_version) is not int or aggregate_version < 1:
        raise PermanentOutboxPayloadError("aggregateVersion must be a positive integer")
    for field in (
        "eventId", "aggregateId", "authorizationReceiptReference", "purposeId",
        "classification", "retentionPolicyReference", "correlationId", "idempotencyKey",
        "partitionKey", "lineageReference", "payloadReference", "reviewDecisionReference",
    ):
        value = envelope.get(field)
        if not isinstance(value, str) or not value.strip():
            raise PermanentOutboxPayloadError(f"{field} must be a non-empty string")
    causation_id = envelope.get("causationId")
    if causation_id is not None and (not isinstance(causation_id, str) or not causation_id.strip()):
        raise PermanentOutboxPayloadError("causationId must be null or a non-empty string")
    occurred_at = envelope.get("occurredAt")
    if not isinstance(occurred_at, str):
        raise PermanentOutboxPayloadError("occurredAt must be an ISO-8601 timestamp")
    try:
        parsed_time = datetime.fromisoformat(occurred_at.replace("Z", "+00:00"))
    except ValueError as exc:
        raise PermanentOutboxPayloadError("occurredAt is not a valid ISO-8601 timestamp") from exc
    if parsed_time.tzinfo is None:
        raise PermanentOutboxPayloadError("occurredAt must include a timezone offset")
    if "publishedAt" in envelope:
        raise PermanentOutboxPayloadError(
            "publishedAt cannot be set in a pending event; broker publication is recorded separately"
        )


class OutboxDispatcher:
    """Small independently runnable relay; no broker implementation is bundled."""

    def __init__(
        self,
        session_factory: sessionmaker[Session],
        publisher: EventPublisher,
        *,
        worker_id: str | None = None,
        batch_size: int = 25,
        lease_seconds: int = 60,
        max_attempts: int = 8,
        base_backoff_seconds: int = 2,
        max_backoff_seconds: int = 300,
    ) -> None:
        if batch_size < 1 or lease_seconds < 1 or max_attempts < 1:
            raise ValueError("batch_size, lease_seconds and max_attempts must be positive")
        if base_backoff_seconds < 1 or max_backoff_seconds < base_backoff_seconds:
            raise ValueError("backoff bounds are invalid")
        self.session_factory = session_factory
        self.publisher = publisher
        self.worker_id = worker_id or f"knw-outbox-{uuid4()}"
        self.batch_size = batch_size
        self.lease_seconds = lease_seconds
        self.max_attempts = max_attempts
        self.base_backoff_seconds = base_backoff_seconds
        self.max_backoff_seconds = max_backoff_seconds

    def dispatch_once(self, *, now: datetime | None = None) -> OutboxDispatchReport:
        claim_time = now or datetime.now(timezone.utc)
        claimed: list[tuple[str, str, int]] = []
        session = self.session_factory()
        try:
            due_retry = and_(
                OutboxEventRow.dispatch_status.in_({"PENDING", "RETRYABLE"}),
                or_(
                    OutboxEventRow.next_attempt_at.is_(None),
                    OutboxEventRow.next_attempt_at <= claim_time,
                ),
            )
            expired_lease = and_(
                OutboxEventRow.dispatch_status == "IN_FLIGHT",
                OutboxEventRow.lease_expires_at.is_not(None),
                OutboxEventRow.lease_expires_at <= claim_time,
            )
            rows = session.execute(
                select(OutboxEventRow)
                .where(or_(due_retry, expired_lease))
                .order_by(OutboxEventRow.occurred_at, OutboxEventRow.event_id)
                .limit(self.batch_size)
                .with_for_update(skip_locked=True)
            ).scalars().all()

            for row in rows:
                row.dispatch_status = "IN_FLIGHT"
                row.dispatch_attempts += 1
                row.lease_owner = self.worker_id
                row.lease_expires_at = claim_time + timedelta(seconds=self.lease_seconds)
                row.next_attempt_at = None
                claimed.append((row.event_id, row.payload_json, row.dispatch_attempts))
            session.commit()
        except Exception:
            session.rollback()
            raise
        finally:
            session.close()

        published = retryable = dead_letter = lease_lost = 0
        for event_id, payload_json, _attempt_number in claimed:
            try:
                envelope = json.loads(payload_json)
                validate_analysis_package_published_envelope(event_id, envelope)
                acknowledged = self.publisher.publish(envelope)
                if acknowledged is not True:
                    raise RuntimeError("publisher did not confirm broker acknowledgement")
                outcome = self._finish(event_id, success=True, error=None, permanent=False)
            except PermanentOutboxPayloadError as exc:
                outcome = self._finish(event_id, success=False, error=exc, permanent=True)
            except Exception as exc:
                outcome = self._finish(event_id, success=False, error=exc, permanent=False)

            if outcome == "PUBLISHED":
                published += 1
            elif outcome == "RETRYABLE":
                retryable += 1
            elif outcome == "DEAD_LETTER":
                dead_letter += 1
            else:
                lease_lost += 1

        return OutboxDispatchReport(
            claimed=len(claimed),
            published=published,
            retryable=retryable,
            dead_letter=dead_letter,
            lease_lost=lease_lost,
        )

    def _finish(
        self,
        event_id: str,
        *,
        success: bool,
        error: Exception | None,
        permanent: bool,
    ) -> str:
        finished_at = datetime.now(timezone.utc)
        session: Session = self.session_factory()
        try:
            row = session.get(OutboxEventRow, event_id)
            if row is None or row.dispatch_status != "IN_FLIGHT" or row.lease_owner != self.worker_id:
                session.rollback()
                return "LEASE_LOST"

            row.lease_owner = None
            row.lease_expires_at = None
            if success:
                row.dispatch_status = "PUBLISHED"
                row.published_at = finished_at
                row.next_attempt_at = None
                row.last_dispatch_error = None
                outcome = "PUBLISHED"
            else:
                row.last_dispatch_error = (f"{type(error).__name__}: {error}" if error else "unknown failure")[:2000]
                if permanent or row.dispatch_attempts >= self.max_attempts:
                    row.dispatch_status = "DEAD_LETTER"
                    row.next_attempt_at = None
                    outcome = "DEAD_LETTER"
                else:
                    delay = min(
                        self.base_backoff_seconds * (2 ** max(0, row.dispatch_attempts - 1)),
                        self.max_backoff_seconds,
                    )
                    row.dispatch_status = "RETRYABLE"
                    row.next_attempt_at = finished_at + timedelta(seconds=delay)
                    outcome = "RETRYABLE"
            session.commit()
            return outcome
        except Exception:
            session.rollback()
            raise
        finally:
            session.close()
