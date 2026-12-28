from __future__ import annotations

import json
import os
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
from threading import Barrier, Lock
from uuid import uuid4

import pytest
from sqlalchemy import delete, select
from sqlalchemy.orm import sessionmaker

from app.main import OutboxEventRow, make_engine
from app.outbox_dispatcher import OutboxDispatcher


POSTGRES_URL = os.getenv("KAFIL_TEST_DATABASE_URL")
pytestmark = pytest.mark.skipif(not POSTGRES_URL, reason="KAFIL_TEST_DATABASE_URL is not configured")


def test_postgres_skip_locked_claims_distinct_events_for_parallel_workers() -> None:
    assert POSTGRES_URL is not None
    engine = make_engine(POSTGRES_URL)
    factory = sessionmaker(bind=engine, autoflush=False, expire_on_commit=False)
    event_ids = [str(uuid4()), str(uuid4())]
    now = datetime.now(timezone.utc)

    with factory() as session:
        for index, event_id in enumerate(event_ids):
            payload = {
                "eventId": event_id,
                "eventType": "AnalysisPackagePublished",
                "eventVersion": "1.0",
                "producerServiceId": "KAFIL-SVC-KNW-01",
                "aggregateId": f"CASE-PG-{index}",
                "aggregateVersion": 1,
                "schemaRef": "urn:kafil:schema:knw-analysis-event:1.0.0",
                "authorizationReceiptReference": "AUTH-PG-TEST",
                "purposeId": "aggregate-resilience-analysis",
                "classification": "INTERNAL",
                "retentionPolicyReference": "RET-KNW-001",
                "occurredAt": now.isoformat(),
                "correlationId": "corr-pg-outbox",
                "causationId": None,
                "idempotencyKey": f"idem-pg-{index}",
                "partitionKey": f"CASE-PG-{index}",
                "lineageReference": f"analysis-case:CASE-PG-{index}@1",
                "reviewDecisionReference": f"REVIEW-PG-{index}",
                "payloadReference": f"analysis-package:PKG-PG-{index}@1",
            }
            session.add(OutboxEventRow(
                event_id=event_id,
                aggregate_type="AnalysisCase",
                aggregate_id=f"CASE-PG-{index}",
                aggregate_version=1,
                event_type="AnalysisPackagePublished",
                event_version="1.0",
                occurred_at=now,
                payload_json=json.dumps(payload, sort_keys=True),
                correlation_id="corr-pg-outbox",
                dispatch_status="PENDING",
                dispatch_attempts=0,
            ))
        session.commit()

    claim_barrier = Barrier(2)
    seen_event_ids: list[str] = []
    seen_lock = Lock()

    class BarrierPublisher:
        def publish(self, event: dict) -> bool:
            with seen_lock:
                seen_event_ids.append(event["eventId"])
            claim_barrier.wait(timeout=10)
            return True

    publisher = BarrierPublisher()
    dispatchers = [
        OutboxDispatcher(factory, publisher, worker_id=f"pg-worker-{index}", batch_size=1)
        for index in range(2)
    ]
    try:
        with ThreadPoolExecutor(max_workers=2) as pool:
            reports = list(pool.map(lambda dispatcher: dispatcher.dispatch_once(), dispatchers))
        assert sum(report.claimed for report in reports) == 2
        assert sum(report.published for report in reports) == 2
        assert len(seen_event_ids) == 2
        assert set(seen_event_ids) == set(event_ids)
        with factory() as session:
            rows = session.execute(
                select(OutboxEventRow).where(OutboxEventRow.event_id.in_(event_ids))
            ).scalars().all()
            assert len(rows) == 2
            assert all(row.dispatch_status == "PUBLISHED" for row in rows)
            assert all(row.dispatch_attempts == 1 for row in rows)
    finally:
        with factory() as session:
            session.execute(delete(OutboxEventRow).where(OutboxEventRow.event_id.in_(event_ids)))
            session.commit()
        engine.dispose()
