# KAFIL Executable Implementation Workspace

Status: initial vertical-slice prototype; not a production-ready platform.

KAFIL will be implemented through end-to-end vertical slices. Every production-complete service must include domain invariants, API/event contracts, persistence and migrations, authorization/audit, automated tests, container/deployment assets, telemetry and recovery evidence.

## First slice: Source Intake

Registers metadata for authorized public or contracted sources used in aggregate economic, institutional, infrastructure and enterprise-resilience analysis. It does not implement covert collection, person-level tracking, identity resolution or unrestricted ingestion.

Included: registration/retrieval API, purpose binding, authorization context, idempotency, atomic aggregate + transactional-outbox write, PostgreSQL runtime target and SQLite tests.

Not yet included: cryptographic OIDC/JWT verification, production migrations, broker dispatcher, object storage, telemetry, signed deployment or site qualification.

Authorization context headers are a trusted-gateway contract, not authentication. Production ingress must strip client-supplied copies, validate identity and authority, then inject verified claims over a private authenticated service network. Direct untrusted exposure is prohibited.

Code: services/source-intake. This is a prototype, not a production deployment.
