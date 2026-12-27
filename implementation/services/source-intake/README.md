# KAFIL Source Intake — Vertical Slice 001

Status: prototype implementation; not production-approved.

Registers metadata for authorized public or contracted sources used in aggregate economic, institutional, infrastructure and enterprise-resilience analysis. It does not collect source content, identify natural persons, perform surveillance or authorize downstream decisions.

## Implemented

- FastAPI service; PostgreSQL runtime target and SQLite test mode.
- SourceRecord fields aligned to the current logical schema.
- Purpose and source-authorization binding; read/write scope checks.
- Idempotency key and request fingerprint.
- Atomic SourceRecord, idempotency receipt and SourceRecordRegistered outbox event.
- Liveness/readiness endpoints and API tests.

## Local run

Requires Python 3.12+.

    cd implementation/services/source-intake
    python -m venv .venv
    . .venv/bin/activate
    pip install -e '.[test]'
    KAFIL_DATABASE_URL='sqlite+pysqlite:///./source-intake-dev.db' KAFIL_AUTO_CREATE_SCHEMA=true uvicorn app.main:app --reload --port 8080

Tests:

    pip install -e '.[test]'
    pytest

API: GET /health/live, GET /health/ready, POST /v1/source-records, GET /v1/source-records/{source_record_id}. OpenAPI docs: /docs.

## Security limitation

The current service accepts gateway-injected context headers but does not cryptographically authenticate them. A production gateway/identity adapter must strip client-supplied X-KAFIL-* headers, validate OIDC/JWT claims and delegated authority, then inject verified context over a private authenticated service network. Direct untrusted exposure is prohibited.

## Event and persistence semantics

source_records, idempotency_keys and outbox_events commit in one transaction. An event publisher is not implemented; the outbox is the durable handoff point. Delivery must be at-least-once and consumers idempotent.

## Production blockers

1. OIDC/JWT verification and policy integration.
2. Alembic migrations; create_schema is local/test only.
3. Outbox dispatcher, broker integration and AsyncAPI conformance.
4. Source namespace/reference/revision uniqueness decision.
5. API contract tests against OpenAPI and JSON Schema.
6. Structured audit, OpenTelemetry, rate limiting and quotas.
7. Retention enforcement, legal hold and deletion workflow.
8. PostgreSQL integration, backup/restore and failure-injection tests.

Do not mark production-ready until these gates and site qualification pass.
