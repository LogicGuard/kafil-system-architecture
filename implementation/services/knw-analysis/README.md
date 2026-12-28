# KAFIL KNW-01 — Governed Analysis Workflow

Status: executable vertical-slice prototype; not production-approved.

KNW-01 implements the guarded AnalysisCase → evidence binding → analyst hypothesis → independent review → immutable AnalysisPackage/outbox-intent path. It does not execute LLM hypothesis generation, causal discovery, counterfactual computation or downstream operational actions.

## Implemented control path

- Create/read AnalysisCase with an explicit aggregate scope, declared purpose, classification, retention reference and immutable FUS-05 EvidencePackage references.
- Bind EvidencePackage ID, exact package version, manifest digest and integrity receipt reference. Raw source payloads are not copied into KNW-01.
- FUS-05 verification defaults to DENY. Missing, negative or exception-throwing verifier responses produce HOLD; evidence is revalidated before hypotheses or publication.
- Record analyst-authored, falsifiable HypothesisCandidates with supporting/contradicting evidence, assumptions, gaps and uncertainty description.
- Record method-run requests only for the six registered KNW profile identifiers and exact catalog version 0.1.0.
- Enforce AnalysisCase owner-only writes, author/reviewer separation, exact aggregate-version review, purpose checks and named downstream consumer scopes.
- Publish an immutable AnalysisPackage and an AnalysisPackagePublished intent in the same database transaction after independent human acceptance.
- Use PostgreSQL as the runtime target, SQLite for fast tests, SQLAlchemy persistence, Alembic migrations 0001 and 0002, idempotency receipts and aggregate-version checks.

## Trust and governance adapters

All trust integrations are explicit ports in `app/adapters.py`; all defaults deny:

- `AuthorizationContextAdapter`: resolves a verified principal, scopes, purpose and authorization receipt. The runtime default rejects all request claims (401) until a trusted implementation is injected.
- `EvidencePackageVerifier`: validates the immutable FUS-05 package version, digest, integrity receipt and policy metadata. Default: DENY.
- `MethodProfileApprovalVerifier`: verifies the exact method-profile ID/version and purpose against the authoritative profile registry. Default: DENY.
- `ModelApprovalVerifier`: verifies exact model version, approval receipt, intended profile, purpose and classification against SYS-PLT-004. Default: DENY.
- `DatasetReadinessVerifier`: checks a version-bound readiness reference against dataset, scope, purpose and classification. Default: DENY.

A verifier must return the Boolean value `True`; exceptions, timeouts and malformed responses are treated as DENY. Successful governance receipts are reflected separately in the MethodRunRequest status fields. Even when all adapters are green, requests remain `RECORDED_NOT_EXECUTABLE_WORKER_NOT_IMPLEMENTED`: no method worker is included.

### Local-only header adapter

The `PrototypeHeaderAuthorizationContextAdapter` is untrusted and exists only for isolated tests/local demonstrations. It is not a production identity mechanism.

To enable it for local development only:

    export KAFIL_ENVIRONMENT=development
    export KAFIL_ALLOW_UNTRUSTED_TEST_HEADERS=true

Without both explicit settings, the application defaults to `DenyAllAuthorizationContextAdapter`. Production deployment must inject an OIDC/JWT or workload-identity adapter that verifies signatures, issuer, audience, expiry, authorization receipt, purpose and scopes; ingress must strip caller-supplied copies of all `X-KAFIL-*` headers.

## Transactional outbox relay

The outbox stores publication intent in the same transaction as the immutable package. `app/outbox_dispatcher.py` provides a broker-neutral at-least-once relay:

- Dispatch states: `PENDING`, `IN_FLIGHT`, `RETRYABLE`, `PUBLISHED`, `DEAD_LETTER`.
- Workers claim bounded batches under row locks and a time-limited lease. Expired leases can be recovered by another worker.
- A publisher adapter must return `True` only after durable broker acknowledgement. A false result or exception is not treated as publication.
- Failed sends use bounded exponential backoff; attempts are bounded and terminal failures enter `DEAD_LETTER`.
- The database records `published_at` only after broker acknowledgement. It is not inserted into the pending event payload.
- Delivery is at-least-once, not exactly-once. A crash after broker acknowledgement but before the database update can cause redelivery; consumers must deduplicate on stable `eventId`.

The dispatcher is implemented and tested, but no concrete Kafka, RabbitMQ, NATS or cloud-broker publisher is configured. No broker channel is provisioned.

Example integration point (a concrete publisher must be supplied by the deployment):

    from app.outbox_dispatcher import OutboxDispatcher

    dispatcher = OutboxDispatcher(
        app.state.session_factory,
        provider_specific_publisher,  # publish(event) returns True only after broker acknowledgement
    )
    report = dispatcher.dispatch_once()

## Local run

Requires Python 3.12+.

    cd implementation/services/knw-analysis
    python -m venv .venv
    . .venv/bin/activate
    pip install -e '.[test]'
    export KAFIL_DATABASE_URL='sqlite+pysqlite:///./knw-analysis-dev.db'
    export KAFIL_ENVIRONMENT=development
    export KAFIL_ALLOW_UNTRUSTED_TEST_HEADERS=true
    alembic upgrade head
    KAFIL_AUTO_CREATE_SCHEMA=false uvicorn app.main:app --reload --port 8081

Tests:

    pytest

The current CI gate runs 26 tests: API, adapter, SQLite outbox and PostgreSQL outbox concurrency tests. The PostgreSQL job validates Alembic migrations on PostgreSQL 17 and checks that two dispatchers claim distinct events with `FOR UPDATE SKIP LOCKED`. The 28-case KNW analytical/system verification matrix is separate and remains NOT_RUN.

API docs: `/docs`. Database schema creation is for local/test use only; production uses reviewed Alembic migrations. Never set the local-header environment flags in production.

## Remaining integration and acceptance gates

1. Production OIDC/JWT or workload identity adapter plus SYS-PLT-002/003 purpose/policy decision adapter.
2. Live FUS-05 evidence verifier for authoritative package, digest, receipt, purpose, classification and retention state.
3. Authoritative SYS-PLT-003 method-profile registry and SYS-PLT-004 model-release/approval adapter.
4. Dataset-readiness service and versioned readiness evidence.
5. Concrete broker publisher, schema registry, AsyncAPI/provider-consumer conformance, retry budget and operational DLQ handling.
6. PostgreSQL integration and concurrency/race/failover tests for row locking, leases and duplicate delivery.
7. Structured audit/telemetry, quotas, rate limiting, backup/restore and failure injection.
8. Enforced retention, legal-hold, deletion and derived-index propagation.
9. SysML v2 parser/semantic validation, independent requirement verification and security/privacy/causal-method governance acceptance.

Do not mark production-ready until all external integrations and system acceptance gates are implemented and independently verified.
