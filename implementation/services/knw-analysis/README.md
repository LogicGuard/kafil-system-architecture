# KAFIL KNW-01 — Governed Analysis Workflow

Status: executable vertical-slice prototype; not production-approved.

Implements the KNW-01 case/evidence-reference/hypothesis/review/publication control path. It does not execute LLM hypothesis generation, causal discovery, or counterfactual computation. Method-run requests are recorded as RECORDED_NOT_EXECUTED_WORKER_AND_SYS_PLT_004_VERIFIER_PENDING.

## Included in this slice

- Create/read AnalysisCase with declared aggregate scope, purpose, classification and retention reference.
- Bind immutable FUS-05 EvidencePackage references by package ID, version, manifest digest and integrity receipt reference. The slice stores references only; it does not ingest raw evidence payloads.
- Evidence verification adapter is fail-closed by default. Without a configured FUS-05 verifier, cases enter HOLD and cannot accept hypotheses or publish.
- Add analyst-authored HypothesisCandidate with falsifiable implication, supporting and contradicting references, assumptions and limitations.
- Record method-run requests only for one of the six registered profile IDs and exact catalog version. Persist profile status (`PROPOSED_NOT_APPROVED`), model approval status (`UNVERIFIED_BY_SYS_PLT_004`) and dataset-readiness status (`REFERENCE_ONLY_NOT_ASSESSED`) separately. No model or statistical algorithm is executed.
- Submit case for human review, enforce author/reviewer separation and exact aggregate-version review.
- On approved publication only, persist immutable AnalysisPackage and AnalysisPackagePublished transactional outbox event in one database transaction.
- PostgreSQL runtime target and SQLite tests; Alembic initial migration; idempotency keys and aggregate-version checks.
- Method requests are validated against the six versioned KNW catalogue identifiers (profile version 0.1.0); profile-family mismatch and unknown profiles are rejected.
- Accepted requests are audit receipts only: execution remains RECORDED_NOT_EXECUTABLE_WORKER_AND_GOVERNANCE_ADAPTERS_PENDING; profile approval is PROPOSED_NOT_APPROVED, SYS-PLT-004 approval is UNVERIFIED_BY_SYS_PLT_004, and dataset readiness remains REFERENCE_ONLY_NOT_ASSESSED.
- Method workers, model-release verification, dataset-readiness evaluation and broker dispatch are not implemented.

## Local run

Requires Python 3.12+.

    cd implementation/services/knw-analysis
    python -m venv .venv
    . .venv/bin/activate
    pip install -e '.[test]'
    export KAFIL_DATABASE_URL='sqlite+pysqlite:///./knw-analysis-dev.db'
    alembic upgrade head
    KAFIL_AUTO_CREATE_SCHEMA=false uvicorn app.main:app --reload --port 8081

Tests:

    pytest

API docs: /docs. Database schema creation is for local/test use only; production uses reviewed Alembic migrations.

## Trust and integration limitations

- X-KAFIL-* gateway headers are prototype context claims, not cryptographic authentication. Production ingress must strip caller-supplied copies, validate identity and authority and inject verified context over a private authenticated service network.
- The EvidenceVerifier callback defaults to DENY. A trusted FUS-05 adapter must verify exact package version, digest, integrity receipt, purpose and retention status before analysis or publication.
- Method profile and dataset-readiness requests are recorded but not independently verified. SYS-PLT-004 model/profile approval and a trusted readiness-validation adapter are not integrated; requests remain explicitly non-executable.
- No LLM, embedding, causal-discovery, counterfactual or agent runtime is included.
- No broker dispatcher exists. The outbox is the durable handoff point; delivery must be at-least-once and consumers idempotent.
- No direct cross-context database writes, external actions or actuation endpoints exist.

## Production blockers

1. Cryptographic OIDC/JWT identity adapter and SYS-PLT-003 policy enforcement.
2. FUS-05 evidence-verification adapter with signature/integrity and current authorization checks.
3. SYS-PLT-004 approved method/model registry integration and worker execution boundary.
4. Broker dispatcher, event schema registry and AsyncAPI/provider-consumer conformance.
5. PostgreSQL integration, concurrency/race testing and migration qualification.
6. Structured audit/telemetry, quotas, rate limiting, backup/restore and failure injection.
7. Approved retention, legal-hold, deletion and derived-index propagation.
8. Security, privacy, causal-method validity and human-governance review.

Do not mark production-ready until all blockers and system acceptance gates pass.
