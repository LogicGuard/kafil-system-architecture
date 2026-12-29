# KAFIL-SYS-DOM-002 — Data Integration & Evidence

- Status: `PROPOSED_SYSTEM_DEFINITION_DRAFT`; version 0.1.0
- Functional alignment: L2; partition: DOMAIN_CAPABILITY_SUBSYSTEM
- Component/interface registers: `system-catalog/SYS-DOM-002-component-register.csv`, `system-catalog/SYS-DOM-002-interface-register.csv`
- Proposed logical elements: 12 components / 12 interfaces
- Technology: `NOT_SELECTED`; verification: `NOT_VERIFIED`

## Mission and boundary

Transform authorized records into consistent, traceable and uncertainty-aware institutional or system-level evidence products.

### Included responsibilities

- Schema normalization and data-quality reconciliation
- Corporate, institutional and non-person system-record deduplication where authorized
- Temporal and aggregate relationship construction
- Evidence package assembly and lineage references
- Conflict, uncertainty and provenance preservation

### Explicit exclusions

- Natural-person identity resolution
- Covert tracking or targeting
- Unverified assertion of legal evidentiary sufficiency
- Direct writes into another domain's authoritative store

## Logical component decomposition

| ID | Name | Responsibility | Authority data | Inputs | Outputs | Dependencies | Trust boundary |
|---|---|---|---|---|---|---|---|
| DIE-C01 | Evidence Intake Adapter | Accept approved envelope/reference and validate producer identity/purpose | Intake receipt | L1/F0 envelope, correlation, authorization ref | Accepted/denied intake receipt | SYS-PLT-002; SYS-PLT-003; F0 | Fail closed when identity/purpose cannot be validated |
| DIE-C02 | Schema & Reference Normalizer | Normalize schema, taxonomy, units, currencies and source-version metadata | Normalization metadata | Authorized envelope and reference vocabularies | Normalized evidence reference and transformation metadata | F0 schema registry; approved taxonomy | Preserve original value, source schema and transformation version |
| DIE-C03 | Temporal Semantics Manager | Separate valid-time, observed-time, ingest-time and effective-time | Temporal metadata | Source timestamps and temporal contract | Normalized temporal fields and temporal quality flags | F0 schema registry | No implicit timestamp substitution; unknown time remains unknown |
| DIE-C04 | Privacy & Scope Enforcement Adapter | Apply centrally supplied purpose, class, minimization and scope constraints | Processing decision ref | Authorization receipt, policy version, data class | Allowed field/scope projection or DENY/HOLD | SYS-PLT-002; SYS-PLT-003 | Cannot author or expand policy; fail closed |
| DIE-C05 | Aggregate Domain Graph Builder | Build descriptive economic/institutional/sector graph products from allowed records | AggregateDomainGraph | Normalized authorized domain facts | Versioned aggregate graph snapshot | M2 module; taxonomy; temporal manager | No natural-person nodes, target ranking or actor discovery |
| DIE-C06 | Cross-Modal Evidence Fusion | Align approved text/table/numeric/non-personal image evidence | FusionProjection | Approved modality references/features | GovernedDomainEvidenceProjection and conflict set | M4 and M2-G; approved parsers | No face/biometric/person recognition |
| DIE-C07 | Temporal Knowledge Graph Manager | Apply versioned facts and relationships with temporal validity and retract/assert semantics | TemporalDomainGraph | Authorized fact references | Temporal snapshot, lineage and conflict set | M2-E; graph model; F0 | No person graph; all edges retain source/quality/time |
| DIE-C08 | Trade & Rail Resilience Analytics | Produce aggregate trade balance and public/authorized rail capacity/resilience products | Trade/Rail summary products | Authorized public/aggregate financial and trade data | Balance sheets and resilience summaries | M2-B; M2-C | No bypass, evasion or transaction routing advice |
| DIE-C09 | Evidence Quality & Conflict Manager | Retain source conflicts, quality, coverage, uncertainty and review status | QualityAssessment; ConflictSet | Module outputs and source evidence refs | Quality/uncertainty metadata and review tasks | All modules; SYS-PLT-003 | No silent conflict overwrite or confidence inflation |
| DIE-C10 | Evidence Provenance & Integrity Ledger | Create canonical envelopes, digests, Merkle receipts and verification proofs | IntegrityReceipt; LineageProof | Evidence refs, digest inputs, integrity policy and signing-service ref | Integrity receipt, proof and audit metadata | M2-H; central key service; F0 | No private signing key in module; integrity does not equal truth/legal admissibility |
| DIE-C11 | Evidence Product Publisher | Publish versioned, read-only products to F0 and approved L3 consumers | PublicationIntent; ProductVersion | Quality-approved product and integrity reference | ProductPublished event intent and data-product manifest | F0; outbox; SYS-PLT-006 | Idempotent publication; no direct consumer DB writes |
| DIE-C12 | Quarantine & Reconciliation Manager | Isolate invalid/incompatible envelopes and coordinate authorized resolution | QuarantineRecord; DispositionRecord | Validation/quality failures and reviewer decision | Quarantine state, replay or terminal disposition | SYS-PLT-002; SYS-PLT-003; SYS-PLT-006 | No direct analytical access to quarantine; human-approved release |

Every component remains `PROPOSED_LOGICAL_COMPONENT`, technology `NOT_SELECTED`, verification `NOT_VERIFIED`.

## Logical interface decomposition

| ID | Producer | Consumer | Direction | Contract | Schema | Transport | Authorization | Failure |
|---|---|---|---|---|---|---|---|---|
| DIE-IF-001 | SYS-DOM-001 / F0 | DIE-C01 | INBOUND | AuthorizedEvidenceEnvelope | TBD | NOT_SELECTED | Producer identity, purpose, consumer scope and data class verified | DENY/HOLD if producer or purpose invalid |
| DIE-IF-002 | SYS-PLT-002 / SYS-PLT-003 | DIE-C01 / DIE-C04 | CONTROL | PrincipalAndPurposeDecision | TBD | NOT_SELECTED | Central authoritative identity and policy decision; fail closed | Unresolved/expired decision => DENY/HOLD |
| DIE-IF-003 | F0 Schema Registry / Reference Products | DIE-C02 / DIE-C03 | INBOUND | SchemaAndReferenceVocabulary | TBD | NOT_SELECTED | Versioned trusted registry reference | Unknown schema => quarantine; no silent coercion |
| DIE-IF-004 | DIE-C02 / DIE-C03 / DIE-C04 | L2 module adapters | INTERNAL | NormalizedScopedEvidence | TBD | NOT_SELECTED | Only fields in approved scope are released | Invalid temporal or purpose data rejected/quarantined |
| DIE-IF-005 | M2 / M4 / M2-B / M2-C / M2-E / M2-G / M2-H | DIE-C09 | INBOUND | ModuleEvidenceProduct | TBD | NOT_SELECTED | Module output scope and purpose enforced | Incomplete provenance or policy mismatch => hold |
| DIE-IF-006 | Approved L2 module outputs | DIE-C10 | INBOUND | EvidenceIntegrityInput | TBD | NOT_SELECTED | Approved integrity policy and signing-service identity | Canonicalization/digest mismatch => integrity failure |
| DIE-IF-007 | DIE-C09 / DIE-C10 | DIE-C11 | INTERNAL | QualityApprovedEvidenceProduct | TBD | NOT_SELECTED | Only quality-reviewed product is publishable | Missing integrity or policy metadata => no publication |
| DIE-IF-008 | DIE-C11 | F0 / L3 Knowledge | OUTBOUND | EvidenceProductPublished | TBD | NOT_SELECTED | Consumer authorization is separately evaluated | At-least-once outbox; idempotent consumer and durable receipts required |
| DIE-IF-009 | DIE-C01…DIE-C11 | DIE-C12 | INTERNAL | QuarantineCase | TBD | NOT_SELECTED | Role-scoped quarantine and human-approved disposition | Quarantine cannot be bypassed by retry or direct publish |
| DIE-IF-010 | DIE-C11 / DIE-C12 | SYS-PLT-006 / SYS-PLT-003 | OUTBOUND | QualityAndAuditTelemetry | TBD | NOT_SELECTED | Service identity; payload and secret redaction | Bounded buffering, retry and loss alerting TBD |
| DIE-IF-011 | DIE-C05 / DIE-C06 / DIE-C07 | F0 Data Product Catalogue | OUTBOUND | DomainGraphAndFusionProductManifest | TBD | NOT_SELECTED | Registered product owner and schema approval | Incompatible schema version => publication hold |
| DIE-IF-012 | DIE-C08 | F0 / L3 / L5 approved consumers | OUTBOUND | TradeAndRailResilienceProduct | TBD | NOT_SELECTED | Purpose/class/destination allow-list | No use for unauthorized routing or evasion workflows |

Every interface remains `LOGICAL_ONLY_NOT_DESIGNED`; no transport, endpoint or concrete API/event contract is approved.

## Cross-system authority and controls

- SYS-PLT-002 remains authoritative for verified human/workload/device identity and authorization context.
- SYS-PLT-003 remains authoritative for purpose, classification, privacy, retention, legal hold and governance approvals.
- SYS-PLT-004 remains authoritative for model intended-use and release approval where AI/ML applies.
- F0 transports/indexes governed references; it does not take ownership of domain facts.
- Missing, stale, contradictory or unverifiable context produces DENY/HOLD.
- Human approval and separation of duties remain mandatory for consequential decisions/publication.

## Requirements and V&V

Trace every included responsibility and component to system/derived requirements, interfaces and verification cases. Verify ownership, payload semantics, source authority, purpose/classification, provenance, idempotency, failure/recovery, privacy, safety and human authority. All verification remains `NOT_RUN`; this document does not claim PASS.

## Open decisions and acceptance gates

1. Appoint named System Owner and component/interface owners.
2. Accept system boundary, responsibilities and exclusions.
3. Accept component data authority and interface producer/consumer ownership.
4. Type cross-system dependencies and establish an owner-approved contract reference.
5. Approve schema/API/event versions and producer/consumer responsibilities.
6. Complete security/privacy/safety and requirements allocation reviews.
7. Select technology only through ADR/trade study.
8. Execute independent verification and record objective evidence.

This document closes the initial logical decomposition artifact only, not semantic acceptance, service approval, production implementation or operational readiness.


## Internal component orchestration — proposed realization

### Processing path and collaboration

1. **DIE-C01 intake** accepts only an authorized source/evidence envelope from SYS-DOM-001/F0. It records an intake receipt and binds producer, purpose, correlation and source revision; it does not interpret source truth.
2. **DIE-C02 and DIE-C03 normalization** resolve the declared schema/reference vocabulary and separately preserve valid-time, observed-time, ingest-time and effective-time. Normalization records a transformation version and preserves original values.
3. **DIE-C04 scope enforcement** applies the centrally supplied decision from SYS-PLT-002/003. It produces an allowed/minimized projection or DENY/HOLD; it cannot broaden policy.
4. **DIE-C05/C06/C07 analytical construction** produces aggregate domain graphs, cross-modal projections and temporal knowledge snapshots from authorized normalized facts. These outputs are independent products; they do not write into source-owner stores.
5. **DIE-C08 resilience analytics** consumes authorized aggregate trade/rail/capacity data and produces descriptive balance and continuity products only.
6. **DIE-C09 quality/conflict management** assembles source coverage, disagreement, missingness, uncertainty and review status. Unresolved conflict is retained as a first-class product state.
7. **DIE-C10 integrity ledger** binds the final canonical envelope and product references to digests, lineage and signing-service receipts. A valid digest proves integrity of the referenced content, not truth or legal admissibility.
8. **DIE-C11 publication** accepts only quality-reviewed, integrity-bound products and emits an immutable publication intent through the controlled outbox to F0/approved L3 consumers.
9. **DIE-C12 quarantine** receives invalid schema, policy, temporal, quality or integrity cases from any preceding stage. Only a separately authorized reviewer can release or terminally disposition a quarantined case.

### Proposed processing state model

`RECEIVED → AUTHORITY_CHECKED → SCHEMA_VALIDATED → NORMALIZED → SCOPE_MINIMIZED → PRODUCT_BUILT → QUALITY_REVIEWED → INTEGRITY_SEALED → PUBLICATION_PENDING → PUBLISHED`

Alternative terminal/holding states are `DENIED`, `QUARANTINED`, `HOLD_REVIEW` and `REJECTED`. A retry does not bypass a prior quarantine or change the source revision. A re-opened item must retain its prior state history and use a new processing attempt ID.

### Invariants and component contracts

- Source references and original values remain immutable; corrections append a new source revision.
- Every normalized attribute carries source schema, transformation version, units and temporal meaning.
- Unknown time, missing units, conflicting evidence and incomplete coverage remain explicit; they are never silently imputed.
- A graph edge or fused attribute must retain provenance, quality and temporal validity; the system does not create natural-person graphs or identity resolutions.
- Product publication is idempotent and owner-scoped; downstream consumers receive versioned read-only products.
- No analytical worker receives unminimized/quarantined input; no consumer gets direct database access.

### Interface realization map

- `DIE-IF-001..004`: intake, identity/purpose validation, trusted vocabularies and normalized scoped envelope.
- `DIE-IF-005..007`: candidate module evidence, integrity input and quality-approved publication input.
- `DIE-IF-008`: published evidence product/event to F0 and authorized L3.
- `DIE-IF-009..010`: quarantine and minimized operational/governance telemetry.
- `DIE-IF-011..012`: graph/fusion and trade/rail resilience data products.

All interfaces remain logical; schema version, protocol and deployment are unselected. The source interface-register status is not promoted by this proposed flow.

### Verification focus

Test policy denial before normalization release, unknown schema quarantine, temporal-field separation, normalization reproducibility, conflict retention, aggregate-only output, provenance completeness, digest mismatch, quarantine non-bypass, publication idempotency and stale consumer authorization. Every test requires a named requirement, fixture and recorded result before the system can pass verification.
