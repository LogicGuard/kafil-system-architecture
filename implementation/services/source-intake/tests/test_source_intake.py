from fastapi.testclient import TestClient
from app.main import create_app


def client() -> TestClient:
    return TestClient(create_app("sqlite+pysqlite:///:memory:", create_schema=True))


AUTH = {
    "X-KAFIL-Principal": "test-operator",
    "X-KAFIL-Scopes": "source-record:write source-record:read",
    "X-KAFIL-Purpose": "aggregate-resilience-analysis",
    "X-KAFIL-Authorization-Ref": "AUTH-TEST-001",
}
PAYLOAD = {
    "sourceRecordId": "SRC-TEST-0001",
    "sourceSystemId": "PUBLIC-ECONOMIC-API",
    "sourceReference": "dataset/revision/2026-12",
    "collectedAt": "2026-12-27T00:00:00Z",
    "receivedAt": "2026-12-27T00:01:00Z",
    "sourceAuthorizationRef": "AUTH-TEST-001",
    "contentDigest": "sha256:example-digest",
    "schemaVersion": "1.0.0",
    "classification": "INTERNAL",
    "purposeTag": "aggregate-resilience-analysis",
    "qualityStatus": "PENDING_VALIDATION",
    "retentionPolicyRef": "RET-TEST-001",
}


def test_register_and_read_source_record() -> None:
    with client() as c:
        created = c.post("/v1/source-records", json=PAYLOAD,
                         headers={**AUTH, "Idempotency-Key": "idem-test-0001"})
        assert created.status_code == 201
        fetched = c.get("/v1/source-records/SRC-TEST-0001", headers=AUTH)
        assert fetched.status_code == 200
        assert fetched.json()["purposeTag"] == PAYLOAD["purposeTag"]


def test_registration_requires_gateway_context() -> None:
    with client() as c:
        response = c.post("/v1/source-records", json=PAYLOAD,
                           headers={"Idempotency-Key": "idem-test-0002"})
        assert response.status_code == 401


def test_registration_rejects_purpose_mismatch() -> None:
    with client() as c:
        response = c.post("/v1/source-records", json=PAYLOAD,
            headers={**AUTH, "X-KAFIL-Purpose": "different-purpose",
                     "Idempotency-Key": "idem-test-0003"})
        assert response.status_code == 403


def test_idempotent_replay_returns_original_resource() -> None:
    with client() as c:
        headers = {**AUTH, "Idempotency-Key": "idem-test-0004"}
        first = c.post("/v1/source-records", json=PAYLOAD, headers=headers)
        replay = c.post("/v1/source-records", json=PAYLOAD, headers=headers)
        assert first.status_code == 201
        assert replay.status_code == 200
        assert replay.json()["sourceRecordId"] == first.json()["sourceRecordId"]


def test_idempotency_key_reuse_with_different_payload_conflicts() -> None:
    with client() as c:
        headers = {**AUTH, "Idempotency-Key": "idem-test-0005"}
        first = c.post("/v1/source-records", json=PAYLOAD, headers=headers)
        changed = {**PAYLOAD, "sourceReference": "different-revision"}
        replay = c.post("/v1/source-records", json=changed, headers=headers)
        assert first.status_code == 201
        assert replay.status_code == 409


def test_timestamps_must_be_timezone_aware() -> None:
    with client() as c:
        invalid = {**PAYLOAD, "collectedAt": "2026-12-27T00:00:00"}
        response = c.post("/v1/source-records", json=invalid,
                          headers={**AUTH, "Idempotency-Key": "idem-test-0006"})
        assert response.status_code == 422


def test_registration_persists_outbox_event_atomically() -> None:
    from sqlalchemy import select
    from app.main import OutboxEventRow

    app = create_app("sqlite+pysqlite:///:memory:", create_schema=True)
    with TestClient(app) as c:
        response = c.post("/v1/source-records", json=PAYLOAD,
                          headers={**AUTH, "Idempotency-Key": "idem-test-outbox"})
        assert response.status_code == 201
        with app.state.session_factory() as session:
            events = session.execute(select(OutboxEventRow)).scalars().all()
            assert len(events) == 1
            assert events[0].event_type == "SourceRecordRegistered"
            assert events[0].aggregate_id == PAYLOAD["sourceRecordId"]


def test_payload_matches_authoritative_source_record_json_schema() -> None:
    import json
    from pathlib import Path
    from jsonschema import Draft202012Validator, FormatChecker

    repository_root = Path(__file__).resolve().parents[4]
    schema_path = repository_root / "interfaces" / "json-schema" / "source-record.schema.json"
    schema = json.loads(schema_path.read_text(encoding="utf-8"))
    Draft202012Validator.check_schema(schema)
    Draft202012Validator(schema, format_checker=FormatChecker()).validate(PAYLOAD)


def test_openapi_exposes_registered_source_record_routes() -> None:
    app = create_app("sqlite+pysqlite:///:memory:", create_schema=True)
    spec = app.openapi()
    assert "/v1/source-records" in spec["paths"]
    assert "post" in spec["paths"]["/v1/source-records"]
    assert "/v1/source-records/{source_record_id}" in spec["paths"]
    assert "get" in spec["paths"]["/v1/source-records/{source_record_id}"]
