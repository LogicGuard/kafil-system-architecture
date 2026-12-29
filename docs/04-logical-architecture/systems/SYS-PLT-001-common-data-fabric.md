# KAFIL System Definition — Common Data Fabric (F0)

- Document ID: KAFIL-SYSDEF-PLT-001
- System ID: KAFIL-SYS-PLT-001
- Version: 0.1.0
- Date: 2026-12-27
- Status: **PROPOSED INTERNAL LOGICAL ARCHITECTURE — REVIEW REQUIRED**
- Parent: Platform Foundation Subsystem
- Span: L1–L7 (horizontal); never L8
- Source register: source-register/f0-source-variants.json
- Machine-readable reconciliation: system-catalog/f0-architecture-reconciliation.json
- Component register: system-catalog/F0-component-register.csv
- Interface register: system-catalog/F0-interface-register.csv
- Source/capability crosswalk: traceability/f0-source-to-canonical-crosswalk.csv
- Companion diagram: DGM-029 — docs/diagrams/29-common-data-fabric-internal-architecture.mmd

## 1. Mission and system boundary

F0 provides the shared, governed data and integration substrate through which KAFIL domain systems exchange versioned facts, discover contracts/data products, resolve schema compatibility, distribute immutable read-only products and invoke technical integrity primitives.

F0 is **not** a domain system, global business database, shared write kernel or eighth functional layer. Domain systems remain the authoritative owners of their facts, write models, transaction boundaries and correction semantics.

### Included responsibilities

1. Event transport, routing, retention and authorized replay for approved domain events.
2. Versioned schema and interface-contract registration/discovery/compatibility decisions.
3. Data product metadata catalogue, ownership metadata and lineage-reference indexing.
4. Governed publication/distribution and read-only serving of immutable, versioned data products.
5. Technical integrity primitives and integration with central signing/key services.
6. Enforcement integration with central identity and policy authorities for event and data-product access.

### Explicit exclusions

- Owning or mutating any domain's authoritative business write model.
- Acting as a global transaction coordinator or shared domain database.
- Authoring, approving, signing, broadening or revoking identity/access/classification policy.
- Owning the API gateway or general external integration gateway.
- Owning central observability/runtime operations or the protected audit authority.
- Treating event delivery, broker acknowledgement, schema validation or a digest as proof of business acceptance or factual truth.
- Creating an operational ESV store or publisher before ESV ownership and ADR-003 are resolved.
- Adding any module to the 69-module vertical functional catalogue.

## 2. Source variants and reconciliation

The source register preserves three materially different variants:

| Variant | Source count | Recovered content | Current treatment |
|---|---:|---|---|
| F0-ARCH-2 | 2 | F0-A Event Streaming Bus; F0-B Entity-State Store | Both source elements retained; F0-A maps conceptually to the event backbone; F0-B is only a conditional read-side product/store concern |
| F0-ENGINES-PLUS-LEDGER | 7 | Six engines plus one evidence ledger; exact engine names and definitions not recovered | Six recovery placeholders plus one ledger placeholder; no names or duties invented |
| F0-CANDIDATE-CAPABILITIES | 8 | Eight engineering capability slices | Reconciled into F0 internal responsibilities and adjacent platform-system ownership; proposal only |

The six unnamed engines are represented as UNRECOVERED-ENGINE-01…06 **recovery handles**, not recovered source identifiers. Their contents remain unresolved until the relevant original source batches are recovered.

### 2.1 Eight-candidate allocation

| Candidate capability | Proposed disposition | Rationale |
|---|---|---|
| Event Backbone | F0-C01 | Core cross-domain event transport |
| Schema Registry | F0-C02 | Shared contract/version governance |
| Data Catalog & Lineage | F0-C03 | Shared metadata and lineage-reference discovery |
| ESV Data Product | Product, not internal F0 service; conditional F0-C04 read serving | Owner and producer unassigned; former FUS-01 producer pointer withdrawn; FUS-06 GraphProjection is not ESV; ADR-003 remains open |
| Evidence Integrity Ledger | Split: F0-C05 technical primitives; SYS-DOM-002/FUS-05 domain evidence records | Prevent duplicate ownership of EvidencePackage/IntegrityReceipt |
| API & Integration Gateway | SYS-PLT-005 | General API mediation is an adjacent platform system |
| Identity & Policy Integration | SYS-PLT-002 and SYS-PLT-003; F0-C06 consumes decisions | Identity/policy authority must remain central |
| Observability & Audit Pipeline | SYS-PLT-006 and SYS-PLT-003 | F0 emits telemetry; runtime observability and protected audit remain adjacent |

This is a responsibility allocation proposal, not acceptance of service or deployment boundaries.

## 3. Internal logical component architecture

The six components below are logical responsibilities. They do not imply six independently deployed microservices.

| Component | Responsibility | Owns | Does not own |
|---|---|---|---|
| F0-C01 Event Backbone | Publish/route/retain/deliver approved domain events; offsets and controlled replay | Transport state, routing/retention metadata | Domain facts, producer transaction or consumer business acceptance |
| F0-C02 Schema Registry & Contract Governance | Immutable schema/AsyncAPI version references, compatibility and lifecycle | Contract artefact metadata and approval state | Payload meaning, legal purpose or domain data |
| F0-C03 Data Product Catalogue & Lineage Index | Discover products, owners, versions, schemas, classifications, purposes, freshness and lineage references | Catalogue metadata/index | Source facts, evidence content or authoritative domain lineage statements |
| F0-C04 Versioned Product Distribution & Read Serving | Deliver immutable read-only product versions to authorized consumers | Publication and delivery receipts | Product authoring, content correction or ESV ownership |
| F0-C05 Integrity Infrastructure Adapter | Canonicalization/hash/Merkle/signature-verification primitives and protected-store integration | Technical operation references | EvidencePackage or domain IntegrityReceipt lifecycle |
| F0-C06 Trust & Policy Enforcement Adapter | Apply central identity/policy decisions to broker and product operations | Transient enforcement metadata | Policy authoring, trust-root custody or authority to expand scope |

### 3.1 Adjacent platform systems

- SYS-PLT-005 owns API/integration gateway and external protocol mediation.
- SYS-PLT-002 owns platform/workload/device identity trust.
- SYS-PLT-003 owns purpose, data classification, retention/privacy and policy governance decisions.
- SYS-PLT-006 owns runtime operations, platform observability and operational recovery.
- SYS-PLT-003 remains accountable for protected audit policy; domain producers remain accountable for originating facts.

F0-C06 is an integration adapter, not an alternative authority.

## 4. Domain data ownership and product rules

### 4.1 Domain write ownership

A domain producer writes its authoritative state in its own bounded transaction. If an event must be emitted for that state change, the producer records an outbox item in the **same local transaction**. A separate publisher delivers the event to F0 after commit.

F0 does not open cross-domain database transactions, write into source/domain databases, repair or reinterpret domain payloads, declare a fact accepted because a broker acknowledged it, or overwrite/retract an earlier domain fact.

The event backbone is a transport and distribution substrate, not the source of truth.

### 4.2 Product ownership

A product owner is accountable for product meaning, content, versioning, correction and retention. F0 registers its descriptor and supports governed distribution. A consumer reads an immutable version and does not mutate it.

### 4.3 ESV disposition

The source F0-B Entity-State Store and the engineering ESV candidate are not yet a resolved design. The immutable, versioned, read-only ESV concept remains only a product candidate. No owner or producer is approved. The former candidate pointer KAFIL-SVC-FUS-01 / BC-FUS is withdrawn: FUS-01/M2-D is now a restricted source-trace placeholder with no operational data model or runtime. FUS-06's GraphProjection is a separate aggregate read-model candidate and must not be conflated with ESV.

FUS-01 is RESTRICTED_REDESIGN and has been reduced to source trace only; it is not an eligible ESV producer. FUS-06 is not an ESV producer by implication. Therefore this package authorizes **no operational ESV producer, no F0-owned ESV store and no live ESV serving path**. F0-C04 may serve an approved ESV version only after a distinct eligible producer, product owner, purpose/scope, schema and ADR-003 acceptance are recorded.

## 5. Evidence integrity boundary

F0-C05 provides technical integrity primitives (canonicalization, digest, Merkle proof and signature verification integration). The candidate SYS-DOM-002/FUS-05 Evidence & Lineage domain service owns the business evidence package and its domain integrity receipt lifecycle, subject to future ownership approval.

A digest, Merkle root or cryptographic signature proves only the corresponding integrity/authenticity property under the selected canonicalization and key policy. It does not prove that the underlying assertion is true, complete or legally admissible.

Private signing keys remain in an approved central key service/HSM boundary. The integrity primitive caller receives a verifiable result/reference, not unrestricted key material.

## 6. Event backbone semantics

### 6.1 Producer and consumer responsibilities

1. Producer commits its domain write and outbox atomically.
2. Producer publisher authenticates using its workload identity and presents the approved contract/channel reference.
3. F0-C02 resolves the exact schema and compatibility status.
4. F0-C06 evaluates current publish permission and purpose/class constraints.
5. F0-C01 validates routing metadata and delivers the event to authorized subscribers.
6. Consumer validates schema, authorization and business preconditions; handles duplicates idempotently.
7. Consumer records its own processing result/inbox state in its own local transaction.
8. Replay requires explicit authorization and audit; replay does not change original event identity or business occurrence time.

**Candidate delivery semantics:** at-least-once. Exactly-once business effects are not assumed. Ordering, where required, is scoped to a producer-defined aggregate/partition key; global ordering is not provided.

### 6.2 Event versus command

An event records a fact that has occurred. A command/request asks a consumer to perform or evaluate work. These are not interchangeable.

The current AsyncAPI SimulationRequested channel is still marked as a producer/command semantic gap in the event contract gap register. This F0 design does not silently reclassify it. DecisionContextApproved likewise still requires exact authoritative producer mapping.

### 6.3 Current event coverage gap

The 38 candidate service profiles report 31 distinct produced event names:
- eight map to current AsyncAPI domain messages;
- 23 service-produced names are not yet represented in AsyncAPI;
- five existing AsyncAPI domain messages have no candidate-service publisher mapping.

A separate system-level candidate producer exists for `PolicyBundlePublished`: SYS-PLT-003/GOV-C10 publishes an immutable signed bundle reference to SYS-PLT-002/PDP and trusted enforcement consumers. This event is not counted as a service-produced event. Fourteen domain message contracts and seven Edge message contracts are now catalogued. None of these counts proves a broker, runtime, endpoint or production publisher exists.

The remaining five service-producer gaps are `DecisionContextApproved`, `SimulationRequested`, `SourceRecordRegistered`, `IngestionCompleted` and `WorkflowStateChanged`. The two Collection events and generic WorkflowStateChanged are held because their former source-service candidates are restricted placeholders. DecisionContextApproved requires an authoritative human-decision producer mapping; SimulationRequested requires explicit command-versus-event modelling.


## 7. Schema and contract lifecycle

Proposed lifecycle:

DRAFT → OWNER_REVIEW → COMPATIBILITY_CHECK → APPROVED → PUBLISHED → DEPRECATED → RETIRED

Rules:
- Schema and event-contract owners remain domain/system owners.
- F0-C02 stores and serves immutable schema/contract references and compatibility results.
- JSON Schema Draft 2020-12 and AsyncAPI 3.0 are the current logical contract formats in the repository; validators and runtime registry product are not yet selected.
- Backward compatibility is evaluated against declared producer/consumer use, not assumed from semantic version alone.
- Breaking changes require a new major schema version or new contract identity, parallel coexistence/migration and consumer contract evidence.
- Historical published payloads are not rewritten to fit new schemas.
- Unknown or incompatible schema versions cause rejection/quarantine/hold, not silent coercion.

## 8. Data product catalogue and lineage index

A product descriptor should record at minimum:
- stable product ID and owner context/system;
- product name, purpose, data classification and allowed consumer scope;
- immutable product version and schema ID/version;
- producer identity, source references and transformation/model version references;
- lineage links and integrity reference;
- quality/freshness/coverage metadata and uncertainty reference;
- retention/deletion policy reference;
- publication state, timestamp and deprecation/revocation state.

The catalogue indexes declared lineage references; it does not invent ancestry or own domain facts. If any source reference is missing, lineage is marked incomplete.

## 9. Logical interfaces

Twelve interface classes are captured in system-catalog/F0-interface-register.csv. No physical protocol, topic, port, broker, schema-registry product, catalogue database, object store or key-management product is selected.

Each interface needs a producer and consumer owner, schema ID/version, classification, purpose, access decision, idempotency, ordering, timeout/retry, failure and recovery semantics, telemetry and compatibility policy before implementation.

## 10. Current event-envelope contract gaps

The existing event envelope JSON Schema requires event ID/type, schema version, producer context, correlation ID, occurred/published timestamps, classification, purpose and payload. It allows extra properties and does not currently require several semantics needed for robust F0 operations, including aggregate/resource identity and aggregate version; producer-defined partition/ordering key where ordering is required; idempotency/deduplication contract semantics; explicit data-product or schema reference binding rules; replay authorization/audit correlation; and event retention/consumer purpose policy references.

This package records these as proposed contract gaps. It does **not** edit the shared event schema or AsyncAPI payloads without producer-owner review.

## 11. Failure, recovery and safe operation

| Condition | F0 behaviour |
|---|---|
| Producer identity/publish permission invalid | Reject; record security/audit reference |
| Schema unknown/incompatible | Reject or quarantine; no silent coercion |
| Consumer authorization absent/expired | Deny subscription/delivery according to approved policy |
| Broker unavailable | Producers retain outbox locally; bounded retry; no domain write loss |
| Duplicate delivery | At-least-once delivery; consumer idempotency required |
| Poison message / repeated failure | Bounded retry, quarantine/DLQ candidate, owner notification; no silent drop |
| Replay request lacks authorization | Deny; preserve audit record |
| Product owner revokes/retires version | Stop new unauthorized reads; maintain historical retention/legal-hold policy |
| Catalogue/lineage index unavailable | Do not invent metadata; mark discovery unavailable and use approved degraded procedure |
| Integrity/key service unavailable | Protected integrity operation fails closed; domain owner retains pending state |

## 12. Technology and implementation status

- Event broker: NOT_SELECTED / NOT_PROVISIONED.
- Schema registry runtime: NOT_SELECTED; schema files in repository are controlled drafts, not proof of deployed registry.
- Data catalogue/lineage service: NOT_IMPLEMENTED.
- Product serving/storage pattern: NOT_SELECTED.
- Integrity store/key service: NOT_SELECTED.
- F0 services and deployment units: NOT_APPROVED.
- API gateway, identity provider, policy engine and audit/observability platforms are adjacent system candidates and not selected.
- Verification: NOT_RUN.
- System Owner acceptance: NOT_RECORDED.

## 13. Exit criteria

This system definition may be accepted only after:
1. the six unnamed F0 engines are recovered or explicitly accepted as unrecoverable source gaps;
2. F0-A/F0-B source semantics and the eight engineering candidates are reconciled by an owner decision;
3. ESV owner/producer and ADR-003 are resolved; FUS-01 remains excluded unless a separate future scope is approved, and FUS-06 GraphProjection is not treated as ESV;
4. domain EvidencePackage/IntegrityReceipt ownership is separated from F0 technical primitives;
5. event producers, command/event semantics and all 37 candidate event names receive owner dispositions;
6. envelope metadata and schema compatibility rules are approved;
7. data product, lineage, retention, replay and DLQ models are complete;
8. the F0 component/interface boundaries and adjacent platform ownership are accepted;
9. technology decisions, deployment topology, SLO/load model and failure recovery are approved and measured;
10. SysML v2 parse/semantic validation and provider/consumer contract tests pass;
11. the System Owner records approval.

## 14. References

- source-register/f0-source-variants.json
- system-catalog/f0-architecture-reconciliation.json
- traceability/f0-source-to-canonical-crosswalk.csv
- interfaces/event-contract-gap-register.json
- interfaces/asyncapi/kafil-events.asyncapi.yaml
- interfaces/json-schema/event-envelope.schema.json
- sysml/05-interfaces/03_Data_Persistence_Architecture.sysml
- module-catalog/ddd-ownership-reconciliation.json
- docs/04-logical-architecture/05-service-dependency-and-data-ownership.md
- docs/04-logical-architecture/systems/SYS-DOM-002-data-integration-evidence.md


## 14. Internal component interaction and interface design

The six F0 logical component parts are connected through five internal hand-offs and seven system-boundary mappings. See `system-catalog/F0-component-internal-flow-register.csv`.

| Flow | Producer → consumer | Contract | Responsibility |
|---|---|---|---|
| F0-IF-001 | Event backbone → Product distribution | Event publisher/subscriber | Route committed domain events |
| F0-IF-002 | Schema registry → Data-product catalogue | Typed data-product ports | Bind schema versions and compatibility metadata |
| F0-IF-003 | Catalogue → Product distribution | Typed data-product ports | Supply ownership and lineage references |
| F0-IF-004 | Integrity infrastructure → Product distribution | Evidence output/input | Supply integrity-checked evidence references |
| F0-IF-005 | Trust/policy adapter → Product distribution | Typed policy-decision reference | Enforce external policy result before distribution |

Boundary mappings are recorded separately. F0 consumes policy decisions; it does not author, approve or revoke policy. It transports committed events and immutable products; it does not own domain write models. Protected audit authority remains external.

All hand-offs require schema compatibility, classification, purpose, provenance and correlation checks. Unknown policy or integrity failure produces HOLD/REJECT, not permissive publication. Technology remains NOT_SELECTED and verification remains NOT_RUN.
