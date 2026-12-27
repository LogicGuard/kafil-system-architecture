# KAFIL System Definition — Source Acquisition & Registration

- Document ID: `KAFIL-SYSDEF-DOM-001`
- System ID: `KAFIL-SYS-DOM-001`
- Version: `0.1.0`
- Date: `2026-12-27`
- Status: **PROPOSED SYSTEM DEFINITION — INTERNAL LOGICAL DESIGN DRAFT**
- Parent: KAFIL Domain Capability Subsystem
- Primary functional alignment: L1 — Collection
- Candidate service references: `KAFIL-SVC-COL-01`, `KAFIL-SVC-COL-02` (not approved boundaries)
- Companion diagram: `docs/diagrams/22-source-acquisition-internal-architecture.mmd`

## 1. Mission and system boundary

Provide a controlled, auditable and repeatable path for registering approved sources, executing allow-listed connectors, validating incoming records, preserving provenance and publishing accepted source-record facts to the KAFIL data fabric.

The system is the **source registration and ingestion boundary**. It is not the authority that decides whether a data source is legally permissible, and it is not an open-ended collection or discovery engine.

### Included responsibilities

1. Source and connector metadata registration.
2. Reference to centrally governed source authorization, purpose and data-class decisions.
3. Versioned allow-listed connector configuration.
4. Bounded ingestion job scheduling and lifecycle management.
5. Execution of specifically approved connector adapters.
6. Ingestion envelope construction, schema/integrity/quality validation.
7. SourceRecord persistence with provenance and version references.
8. Quarantine, rejection, retry and recovery state.
9. Reliable publication intent through a transactional outbox to F0.
10. Minimized operational telemetry and auditable state transitions.

### Explicit exclusions

- Arbitrary crawling, unapproved scraping or open-world source discovery.
- Covert acquisition, personal surveillance, targeting or person-level profiling.
- Local creation of legal permission or policy exceptions.
- Connector-side transformation that hides original source provenance.
- Direct writes to Fusion, Knowledge or other domain-owned databases.
- Publishing an uncommitted or unvalidated record.
- Automatic release of quarantined content.
- Any external consequential action.

## 2. System context and external dependencies

| External system / authority | Interaction | Authority boundary |
|---|---|---|
| Approved source/provider | Supplies authorized data through a registered provider interface | Provider identity and source permissions must be verifiable |
| Source owner / authorized administrator | Registers or pauses connector and reviews source configuration | Human role; cannot bypass governance controls |
| SYS-PLT-002 Identity, Access & Trust | Provides service/workload identity and authorization enforcement integration | This system does not issue platform identities |
| SYS-PLT-003 Governance, Privacy & Assurance | Provides source-purpose/data-class decision and retention/processing controls | Governance service is authoritative; unresolved reference means deny/hold |
| SYS-PLT-001 F0 Common Data Fabric | Receives versioned facts, schema references and lineage metadata | F0 transports/governs contracts; it does not own SourceRecord business truth |
| SYS-PLT-005 Integration & API Mediation | Mediates approved enterprise/source interfaces | No arbitrary ingress or egress |
| SYS-PLT-006 Platform Runtime & Service Operations | Supplies runtime, secrets integration, metrics, logs, traces, backup and incident handling | Platform operations do not alter domain facts |

## 3. Internal logical component architecture

The internal design is divided into three logical planes. These are design groupings, not process/container/deployment assignments.

### 3.1 Control plane

| Component ID | Component | Responsibility |
|---|---|---|
| SAA-C01 | Source Registry & Catalogue | Source metadata, connector identity, state and revision history |
| SAA-C02 | Authorization Reference Adapter | Resolve source/purpose authorization against SYS-PLT-003; never author policy |
| SAA-C03 | Connector Configuration Manager | Version and approve allow-listed adapter configuration; store secret handles only |
| SAA-C04 | Ingestion Job Orchestrator | Schedule, start, pause, cancel and track bounded ingestion jobs |

### 3.2 Data plane

| Component ID | Component | Responsibility |
|---|---|---|
| SAA-C05 | Approved Connector Runtime | Execute registered adapters only against approved provider interfaces |
| SAA-C06 | Ingestion Gateway & Envelope Builder | Bind source/job identity, digest, timestamps, schema and correlation metadata |
| SAA-C07 | Schema, Integrity & Quality Validator | Validate contract/version, integrity, timestamps and basic quality rules |
| SAA-C08 | SourceRecord & Provenance Manager | Persist the authoritative source record and provenance reference |
| SAA-C09 | Quarantine & Failure Disposition Manager | Isolate invalid/incompatible material and manage approved disposition |

### 3.3 Integration and cross-cutting adapters

| Component ID | Component | Responsibility |
|---|---|---|
| SAA-C10 | Transactional Outbox Publisher | Publish committed source-record facts to F0 with idempotent retry |
| SAA-C11 | Connector Observability & Audit Adapter | Emit minimized operational metrics, traces and audit references |

Machine-readable component responsibilities are maintained in `system-catalog/SYS-DOM-001-component-register.csv`.

## 4. Principal end-to-end data path

1. An authorized administrator registers a source/connector profile in SAA-C01.
2. SAA-C02 resolves the authorization reference against the central governance authority. A missing, expired or unresolvable reference yields DENY/HOLD.
3. SAA-C03 stores a reviewed, versioned connector configuration and credential handle; no secret is stored in the source catalogue.
4. SAA-C04 creates a bounded ingestion job with connector version, scope, schedule, quota and expiry.
5. SAA-C05 executes only the approved adapter using the expected service identity and allow-listed network destination.
6. SAA-C06 creates an ingestion envelope containing source reference, job reference, event/capture timestamps, schema reference, digest and correlation ID.
7. SAA-C07 validates schema, integrity, source scope, timestamp semantics and quality constraints.
8. Accepted data is persisted by SAA-C08 together with provenance references and a transactional outbox intent.
9. Invalid or unauthorized data is routed to SAA-C09; no direct publication path exists from quarantine.
10. SAA-C10 publishes the committed `SourceRecordRegistered` fact to F0. Delivery is retryable and consumers must be idempotent.
11. SAA-C11 emits minimized telemetry and audit references throughout the lifecycle.

A failure before authoritative commit must not create a published domain fact. A publication failure after commit must retain an outbox item and retry within a bounded policy.

## 5. Logical state models

### 5.1 Connector lifecycle

`DRAFT → REVIEW_PENDING → APPROVED → ENABLED`

Permitted control transitions:
- `ENABLED → PAUSED`
- `PAUSED → ENABLED` only after a fresh authorization and configuration check
- `APPROVED/ENABLED/PAUSED → REVOKED`
- `REVOKED → RETIRED`

No connector can move to ENABLED solely because a configuration file exists. Source purpose, rights, credentials, data class, destination, schema and accountable source owner must be checked.

### 5.2 Ingestion job lifecycle

`REQUESTED → AUTHORIZATION_PENDING → AUTHORIZED → QUEUED → RUNNING → VALIDATING → ACCEPTED`

Terminal or controlled outcomes:
- `REJECTED` — source or policy authorization failed.
- `QUARANTINED` — integrity, schema, quality or policy mismatch requires review.
- `FAILED_RETRYABLE` — transient provider/runtime failure, with bounded retry.
- `FAILED_TERMINAL` — unrecoverable connector or contract failure.
- `CANCELLED` — authorized cancellation before completion.

State changes require a correlation ID, actor/service identity, reason code, timestamp and audit reference. Duplicate job requests must be handled idempotently.

## 6. Logical data ownership

| Data object | Proposed owner | Semantics | Notes |
|---|---|---|---|
| SourceRegistration | SYS-DOM-001 | Authoritative connector/source metadata and lifecycle | Does not represent legal authorization |
| ConnectorConfiguration | SYS-DOM-001 | Versioned approved adapter configuration | Secrets held elsewhere; reference only |
| IngestionJob | SYS-DOM-001 | Authoritative job state and attempt history | Idempotent state transitions |
| SourceRecord | SYS-DOM-001 | Authoritative accepted source record reference/payload according to retention policy | Exact storage split TBD |
| ProvenanceRecord | SYS-DOM-001 with F0 lineage integration | Source, time, schema, digest and transformation references | Must not be silently rewritten |
| QuarantineRecord | SYS-DOM-001 | Quarantine metadata and disposition status | Payload access is restricted |
| OutboxRecord | SYS-DOM-001 | Publication intent tied to committed state | Same transaction as accepted record |
| AuthorizationDecision | SYS-PLT-003 | Authoritative purpose/source/data-class decision | Only a reference/receipt is retained here |

### 6.1 Idempotency and uniqueness

The source catalogue does not yet define a universal natural key that is valid for every provider. The design therefore requires a connector-specific stable source key and revision semantics to be declared before enabling that connector.

Candidate deduplication dimensions are source namespace, provider record reference, provider revision and payload digest. The final uniqueness invariant and database constraint must be set only after source semantics are verified. No global unique-key assumption is accepted yet.

## 7. Logical interface catalogue

Twelve logical interfaces are registered in `system-catalog/SYS-DOM-001-interface-register.csv`. The current contracts identify interaction direction and information semantics only.

**Not selected:** HTTP/gRPC/broker protocol, routes, ports, message topic, database engine, connector runtime, scheduler, object store or secrets product.

For every interface, the implementation design must specify identity, authorization, purpose, schema/version, correlation, timeout, retry, idempotency, ordering, error handling, observability and compatibility rules.

## 8. Security, privacy and safe operation

1. Each connector runs under a unique workload identity with least privilege.
2. Egress is restricted to registered provider endpoints and approved network destinations.
3. Connector configuration contains secret references, not plaintext credentials.
4. Source scope, purpose, licensing and data class are checked centrally and at job start.
5. A missing/expired policy or trust assertion fails closed.
6. Raw payload data is not copied into logs, traces or metrics.
7. Retention and deletion derive from the approved data-class policy; this system must not invent a universal retention period.
8. Quarantined data is not visible to analytical consumers until approved disposition.
9. A connector can be paused or revoked without shutting down unrelated source connectors.
10. No record is treated as truth solely because it passed ingestion validation; downstream systems preserve source quality and uncertainty.

## 9. Operating modes

| Mode | Entry condition | Permitted operation | Exit condition |
|---|---|---|---|
| NORMAL | Platform, trust and governance services healthy | Approved jobs and connectors | Failure or operator control |
| DEGRADED | Provider unavailable, temporary F0 disruption or partial runtime fault | Bounded retry and durable outbox buffering within configured limits | Dependency recovery or safe stop |
| PAUSED | Source/connector pause, expired source scope, quota or maintenance | No new execution; finish/stop current job according to policy | Revalidation and authorized resume |
| QUARANTINE | Integrity/schema/policy violation or suspicious connector behaviour | Isolate affected item/connector and preserve audit evidence | Human-authorized disposition |
| MAINTENANCE | Authorized change window | Configuration, patch and controlled recovery | Validation complete |
| SAFE_STOP | Identity, authorization, integrity or critical boundary cannot be trusted | Stop protected ingestion and publication | Requalification and accountable approval |

## 10. Failure and recovery model

| Failure | Required response |
|---|---|
| Identity/authentication invalid | Reject request; stop connector/job; alert trust monitoring |
| Authorization reference missing, expired or unavailable | DENY/HOLD; no permissive fallback |
| Provider unavailable | Bounded retry; do not broaden source scope |
| Schema or data-contract mismatch | Quarantine with schema/version reason |
| Integrity digest mismatch | Quarantine; record integrity failure |
| Duplicate payload/job | Idempotent acknowledgement or prior result reference |
| Persistence transaction failure | Roll back record/provenance/outbox together |
| F0 unavailable after commit | Retain outbox item; bounded retry and age telemetry |
| Queue/storage quota exceeded | Pause affected connector or enter degraded mode; do not silently discard |
| Credential compromise | Revoke connector credential reference, pause adapter, preserve audit trail |

## 11. Quality attributes and measurable evidence

Numeric performance targets are not set in this design. Source catalogue latency labels are not accepted as service SLOs.

Candidate measures:
- ingestion success and rejection ratio by approved source;
- p50/p95 time from provider receipt to validated record;
- age of oldest pending outbox record;
- schema incompatibility and quarantine rate;
- duplicate suppression rate;
- retry count and connector pause count;
- provenance completeness;
- unapproved egress attempts;
- recovery time following provider/F0 outage.

Targets require per-source workload profiles, legal/data constraints, capacity tests and measured evidence.

## 12. Source module disposition

L1 contains 12 source module records. Their source implementation gates remain unchanged:

| Gate | Count in L1 | Disposition in this system design |
|---|---:|---|
| ALLOWED_WITH_GUARDS | 4 | Generic ingestion infrastructure can support only the approved aggregate/public/enterprise scope, after purpose and source approval |
| RESTRICTED_REDESIGN | 8 | Preserve source IDs; do not design or operationalize the restricted source-specific capability in this package |

The module internal-design register retains all canonical/source IDs. Four modules classified `ALLOWED_WITH_GUARDS` now have proposed internal-design drafts: M1-E, M1-F, M1-G and M1-I. Their design status is `PROPOSED_INTERNAL_DESIGN_DRAFT`; the drafts do not authorize deployment or select technology. The other eight L1 modules remain `NOT_DESIGNED` under `RESTRICTED_REDESIGN`. The common source registration and ingestion system design is separate from the module-specific analytical designs.

## 12.1 L1 internal design drafts

The four guarded L1 module drafts are indexed in `module-catalog/internal-designs/README.md`. Their source-specific inputs, outputs, logical components and bounded processing flows remain proposals pending review; their source conflicts are preserved. The eight restricted L1 modules are deliberately not given operational internal designs.

## 13. Existing implementation evidence

A Source Intake vertical-slice prototype exists in `implementation/services/source-intake/`. It demonstrates an initial API/persistence path only.

It is not production evidence. The following remain open from the architecture conformance audit:
- production authentication and authoritative source-purpose authorization resolution;
- path/auth/response conformance between OpenAPI and FastAPI;
- connector configuration, bounded runtime and source lifecycle;
- concurrency-safe provider identity/revision uniqueness;
- production outbox dispatcher and F0 broker publication;
- end-to-end event contract verification;
- PostgreSQL integration, migration/recovery, backup/restore and failure-injection evidence.

The prototype must be aligned with this system definition before it is treated as a realization of SYS-DOM-001.

## 14. Verification and acceptance campaign

| Test family | Required evidence | Status |
|---|---|---|
| Source authorization | Deny/hold on missing, expired, wrong-purpose or wrong-source authorization | NOT_DEFINED |
| Connector lifecycle | Allowed state transitions, separation of duties, revocation and no auto-enable | NOT_RUN |
| Connector isolation | Egress allow-list, service identity, secret redaction, quota enforcement | NOT_RUN |
| Schema/integrity | Version mismatch, malformed payload, bad digest, timestamp and quality failures | NOT_RUN |
| Provenance | Source, job, connector version, schema, digest and timestamp traceability | NOT_RUN |
| Idempotency/concurrency | Duplicate jobs/records and concurrent same-key submissions | NOT_RUN |
| Transactional consistency | Record/provenance/outbox atomicity and crash between commit/publish | NOT_RUN |
| Quarantine | No direct consumer path, reviewed release/discard and immutable reason trail | NOT_RUN |
| Recovery | Provider outage, F0 outage, retry exhaustion, quota exhaustion and safe stop | NOT_RUN |
| Integration | Provider → accepted record → F0 event → idempotent consumer | NOT_RUN |

## 15. Exit criteria for this system definition

This document may become an accepted system baseline only when:
1. source batch provenance relevant to L1 has been recovered and conflicts reconciled;
2. source registration, authorization and connector lifecycle ownership is accepted;
3. all L1 module dispositions are reviewed without violating implementation gates;
4. every component has an owner, input/output contract, state and failure boundary;
5. data keys, record versioning, lineage and retention are approved;
6. interface contracts are complete and validated;
7. a threat/privacy review is accepted;
8. the prototype conformance gaps are either closed or explicitly excluded;
9. verification evidence is produced;
10. the System Owner records approval.

## 16. References

- `docs/04-logical-architecture/07-system-decomposition-architecture.md`
- `docs/04-logical-architecture/08-system-definition-sheet-template.md`
- `module-catalog/69-module-source-catalog.json`
- `module-catalog/69-module-enriched-catalog.json`
- `module-catalog/module-internal-design-register.csv`
- `traceability/module-to-system-allocation.csv`
- `system-catalog/SYS-DOM-001-component-register.csv`
- `system-catalog/SYS-DOM-001-interface-register.csv`
- `docs/06-ai-ml-architecture/05-federated-edge-intelligence-reference-architecture.md`
- `docs/08-deployment-infrastructure/11-central-edge-interface-control-document.md`
- `docs/00-governance/05-architecture-conformance-audit.md`
