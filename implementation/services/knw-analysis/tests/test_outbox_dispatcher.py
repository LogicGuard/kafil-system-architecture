from __future__ import annotations

import json
from datetime import datetime, timedelta, timezone

from sqlalchemy import select
from sqlalchemy.orm import sessionmaker

from app.main import Base, OutboxEventRow, make_engine
from app.outbox_dispatcher import OutboxDispatcher


def database():
    engine = make_engine("sqlite+pysqlite:///:memory:")
    Base.metadata.create_all(engine)
    factory = sessionmaker(bind=engine, autoflush=False, expire_on_commit=False)
    return engine, factory


def event_payload(event_id: str) -> dict:
    now = datetime.now(timezone.utc).isoformat()
    return {
        "eventId": event_id,
        "eventType": "AnalysisPackagePublished",
        "eventVersion": "1.0",
        "producerServiceId": "KAFIL-SVC-KNW-01",
        "aggregateId": "CASE-OUTBOX-001",
        "aggregateVersion": 3,
        "schemaRef": "urn:kafil:schema:knw-analysis-event:1.0.0",
        "authorizationReceiptReference": "AUTH-OUTBOX-001",
        "purposeId": "aggregate-resilience-analysis",
        "classification": "INTERNAL",
        "retentionPolicyReference": "RET-KNW-001",
        "occurredAt": now,
        "correlationId": "corr-outbox-001",
        "causationId": None,
        "idempotencyKey": "idem-outbox-001",
        "partitionKey": "CASE-OUTBOX-001",
        "lineageReference": "analysis-case:CASE-OUTBOX-001@2",
        "reviewDecisionReference": "REVIEW-OUTBOX-001",
        "payloadReference": "analysis-package:PKG-OUTBOX-001@1",
    }


def insert_outbox_event(factory: sessionmaker, event_id: str = "EVENT-OUTBOX-001", **overrides) -> None:
    payload = event_payload(event_id)
    with factory() as session:
        session.add(OutboxEventRow(
            event_id=event_id,
            aggregate_type="AnalysisCase",
            aggregate_id="CASE-OUTBOX-001",
            aggregate_version=3,
            event_type="AnalysisPackagePublished",
            event_version="1.0",
            occurred_at=datetime.now(timezone.utc),
            payload_json=json.dumps(payload, sort_keys=True),
            correlation_id="corr-outbox-001",
            dispatch_status=overrides.get("dispatch_status", "PENDING"),
            dispatch_attempts=overrides.get("dispatch_attempts", 0),
            lease_owner=overrides.get("lease_owner"),
            lease_expires_at=overrides.get("lease_expires_at"),
        ))
        session.commit()


class RecordingPublisher:
    def __init__(self, *, acknowledgements: list[bool] | None = None):
        self.acknowledgements = list(acknowledgements or [True])
        self.events: list[dict] = []

    def publish(self, event: dict) -> bool:
        self.events.append(dict(event))
        if self.acknowledgements:
            return self.acknowledgements.pop(0)
        return True


def test_dispatcher_marks_published_only_after_broker_acknowledgement() -> None:
    engine, factory = database()
    insert_outbox_event(factory)
    publisher = RecordingPublisher()
    dispatcher = OutboxDispatcher(factory, publisher, worker_id="worker-test-1")

    report = dispatcher.dispatch_once()

    assert report.claimed == 1
    assert report.published == 1
    assert report.retryable == 0
    assert report.dead_letter == 0
    assert len(publisher.events) == 1
    assert publisher.events[0]["eventId"] == "EVENT-OUTBOX-001"
    assert "publishedAt" not in publisher.events[0]
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        assert row.dispatch_status == "PUBLISHED"
        assert row.dispatch_attempts == 1
        assert row.published_at is not None
        assert row.lease_owner is None
        assert row.lease_expires_at is None
    engine.dispose()


def test_dispatcher_accepts_omitted_optional_causation_id() -> None:
    engine, factory = database()
    insert_outbox_event(factory)
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        payload = json.loads(row.payload_json)
        payload.pop("causationId")
        row.payload_json = json.dumps(payload)
        session.commit()

    publisher = RecordingPublisher()
    dispatcher = OutboxDispatcher(factory, publisher, worker_id="worker-optional-field")
    report = dispatcher.dispatch_once()

    assert report.published == 1
    assert len(publisher.events) == 1
    assert "causationId" not in publisher.events[0]
    engine.dispose()


def test_dispatcher_retries_unacknowledged_event_with_bounded_backoff() -> None:
    engine, factory = database()
    insert_outbox_event(factory)
    publisher = RecordingPublisher(acknowledgements=[False, True])
    dispatcher = OutboxDispatcher(
        factory, publisher, worker_id="worker-test-2",
        base_backoff_seconds=1, max_backoff_seconds=4,
    )

    first = dispatcher.dispatch_once()
    assert first.retryable == 1
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        assert row.dispatch_status == "RETRYABLE"
        assert row.published_at is None
        assert row.next_attempt_at is not None
        retry_at = row.next_attempt_at

    second = dispatcher.dispatch_once(now=retry_at + timedelta(seconds=2))
    assert second.published == 1
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        assert row.dispatch_status == "PUBLISHED"
        assert row.dispatch_attempts == 2
        assert row.published_at is not None
    engine.dispose()


def test_dispatcher_moves_permanently_invalid_envelope_to_dead_letter() -> None:
    engine, factory = database()
    insert_outbox_event(factory)
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        payload = json.loads(row.payload_json)
        payload["publishedAt"] = datetime.now(timezone.utc).isoformat()
        row.payload_json = json.dumps(payload)
        session.commit()

    publisher = RecordingPublisher()
    dispatcher = OutboxDispatcher(factory, publisher, worker_id="worker-test-3")
    report = dispatcher.dispatch_once()

    assert report.dead_letter == 1
    assert not publisher.events
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        assert row.dispatch_status == "DEAD_LETTER"
        assert row.last_dispatch_error is not None
        assert row.published_at is None
    engine.dispose()


def test_dispatcher_dead_letters_an_incomplete_contract_before_publish() -> None:
    engine, factory = database()
    insert_outbox_event(factory)
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        payload = json.loads(row.payload_json)
        payload.pop("reviewDecisionReference")
        row.payload_json = json.dumps(payload)
        session.commit()

    publisher = RecordingPublisher()
    dispatcher = OutboxDispatcher(factory, publisher, worker_id="worker-invalid-contract")
    report = dispatcher.dispatch_once()

    assert report.claimed == 1
    assert report.dead_letter == 1
    assert not publisher.events
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        assert row.dispatch_status == "DEAD_LETTER"
        assert "reviewDecisionReference" in (row.last_dispatch_error or "")
        assert row.published_at is None
    engine.dispose()


def test_dispatcher_recovers_expired_worker_lease() -> None:
    engine, factory = database()
    now = datetime.now(timezone.utc)
    insert_outbox_event(
        factory,
        dispatch_status="IN_FLIGHT",
        dispatch_attempts=1,
        lease_owner="worker-that-crashed",
        lease_expires_at=now - timedelta(seconds=5),
    )
    publisher = RecordingPublisher()
    dispatcher = OutboxDispatcher(factory, publisher, worker_id="worker-recovery")

    report = dispatcher.dispatch_once(now=now)

    assert report.claimed == 1
    assert report.published == 1
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        assert row.dispatch_status == "PUBLISHED"
        assert row.dispatch_attempts == 2
        assert row.published_at is not None
    engine.dispose()


def test_dispatcher_dead_letters_after_maximum_failed_attempts() -> None:
    engine, factory = database()
    insert_outbox_event(factory)
    publisher = RecordingPublisher(acknowledgements=[False])
    dispatcher = OutboxDispatcher(factory, publisher, worker_id="worker-test-4", max_attempts=1)

    report = dispatcher.dispatch_once()

    assert report.dead_letter == 1
    with factory() as session:
        row = session.get(OutboxEventRow, "EVENT-OUTBOX-001")
        assert row is not None
        assert row.dispatch_status == "DEAD_LETTER"
        assert row.next_attempt_at is None
        assert row.published_at is None
    engine.dispose()
