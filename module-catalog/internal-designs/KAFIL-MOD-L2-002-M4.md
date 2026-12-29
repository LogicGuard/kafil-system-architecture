# Module Internal Design — Governed Multidomain Fusion

- Document ID: KAFIL-MODDES-M4-0001
- Canonical module ID: KAFIL-MOD-L2-002
- Source module ID: M4
- Source layer: L2 — Fusion
- Parent system: KAFIL-SYS-DOM-002
- Candidate service: KAFIL-SVC-FUS-04 (not an approved deployable boundary)
- Source implementation gate: ALLOWED_WITH_GUARDS
- Version: 0.1.0
- Status: **PROPOSED INTERNAL DESIGN DRAFT — REVIEW REQUIRED**
- Technology: **NOT SELECTED**
- System definition: docs/04-logical-architecture/systems/SYS-DOM-002-data-integration-evidence.md

## 1. Source provenance — preserved separately

| Field | Source catalogue / legacy value |
|---|---|
| Source name | S-Fusion (Multidomain Fusion Engine) |
| Source mission | Multidomain information fusion |
| Legacy mission | Combine text, satellite imagery, numeric and signal data into a unified state vector |
| Source algorithm/stack | Multimodal Cross-Attention + Bayesian Fusion |
| Source input label | IN-M4-01,ApprovedMultimodalEvidence,Authorized text, table, non-personal image and numeric evidence with provenance.,IN-M4-02,ModalitySchemaRegistry,Versioned parser, schema, ontology and quality-rule references.,IN-M4-03,PurposeAndDataClassReceipt,Approved modality purpose, data class, destination and retention reference. |
| Source output label | OUT-M4-01,GovernedDomainEvidenceProjection,Fused institution/economic/infrastructure evidence projection with lineage.,OUT-M4-02,CrossModalConflictSet,Cross-source/modality disagreement and resolution state.,OUT-M4-03,FusionQualityManifest,Parser/model version, coverage, calibration, uncertainty and modality limitations. |
| Source target | < 100ms |
| Provenance | LogicGuard/kafil.arch@main:src/engine/deliveryDocumentData.ts, blob a75c1095aa0749667ed08dca7eec02b35791686a; legacy architecture blob 8963d68bf5893c6e99436962fb482de8b4b7c368 |

The historical output label is Common Operational Picture. The current proposed design interprets output only as governed institutional/economic/infrastructure evidence projection; the historical term is preserved as source provenance, not operational authority.

Source target is preserved for provenance only; it is not an approved SLO or measured result.

## 2. Purpose and approved scope

Authorized text, tables, numeric records and non-personal images/documents only. No face recognition, biometrics, individual identification, personal tracking, tactical target tracking or person-centred command picture. Output is a governed evidence projection with conflicts and uncertainty, not a live operational picture.

FUS-04 is a candidate service with ALLOWED_WITH_GUARDS, but is not accepted or deployed. Media rights, modality scope, parser/model validation and privacy constraints remain required.

## 3. Logical function decomposition

| Function ID | Function | Responsibility |
|---|---|---|
| M4-F01 | IngestApprovedModalities | Accept only permitted modalities and purposes. |
| M4-F02 | NormalizeModalityPayloads | Normalize text/table/non-personal image structures. |
| M4-F03 | AlignEvidenceAcrossModalities | Align evidence while retaining exact source references. |
| M4-F04 | ResolveOrExposeConflicts | Make conflicts and uncertainty explicit. |
| M4-F05 | PublishGovernedProjection | Publish immutable governed evidence projection. |

## 4. Internal logical components

| Component ID | Component | Responsibility |
|---|---|---|
| M4-C01 | Approved Modality Gateway | Accept only registered modalities and approved non-personal assets with source rights and purpose. |
| M4-C02 | Modality Parsing & Normalization | Parse documents, tables and non-personal imagery into typed envelopes; preserve original references. |
| M4-C03 | Cross-Modal Alignment Engine | Align evidence at record/topic/institution/sector scope using approved schemas. |
| M4-C04 | Evidence Confidence & Conflict Resolver | Retain source conflicts, confidence, uncertainty and provenance; do not silently collapse disagreement. |
| M4-C05 | Governed Domain Projection Publisher | Publish versioned read-only evidence projection for authorized downstream use. |

These are logical components inside the module boundary. They are not separate processes, containers or microservices.

## 5. Input contracts — logical draft

| Input ID | Contract | Semantics |
|---|---|---|
| IN-M4-01 | ApprovedMultimodalEvidence | Authorized text, table, non-personal image and numeric evidence with provenance. |
| IN-M4-02 | ModalitySchemaRegistry | Versioned parser, schema, ontology and quality-rule references. |
| IN-M4-03 | PurposeAndDataClassReceipt | Approved modality purpose, data class, destination and retention reference. |

Every input envelope must retain source/record reference, schema ID/version, source digest, source/effective/observed/ingest timestamps as available, source authorization reference, purpose, classification, retention reference, correlation ID and provenance/quality metadata.

## 6. Output contracts — logical draft

| Output ID | Contract | Semantics |
|---|---|---|
| OUT-M4-01 | GovernedDomainEvidenceProjection | Fused institution/economic/infrastructure evidence projection with lineage. |
| OUT-M4-02 | CrossModalConflictSet | Cross-source/modality disagreement and resolution state. |
| OUT-M4-03 | FusionQualityManifest | Parser/model version, coverage, calibration, uncertainty and modality limitations. |

Every output carries canonical module ID/version, source versions/digests, transformation version, data quality, freshness, coverage, uncertainty, classification, purpose, retention metadata and review status.

## 7. Processing sequence

1. Receive an authorized L1/F0 envelope or approved read-only reference product.
2. Resolve source and consumer purpose against central authorization.
3. Validate schema, source digest, classification, version and temporal semantics.
4. Apply minimization and the allowed implementation boundary before transformation.
5. Perform only the module-specific functions listed above.
6. Preserve source conflicts, quality, uncertainty and provenance.
7. Quarantine invalid, expired, unauthorized or schema-incompatible content.
8. Publish an immutable versioned product through SYS-DOM-002/F0.
9. Route material uncertainty to accountable human review.

No direct cross-system database writes are permitted.

## 8. State model and failure behaviour

Logical states: RECEIVED → AUTHORIZATION_PENDING → VALIDATED → NORMALIZED → PROCESSING → QUALITY_REVIEW → PUBLISH_PENDING → PUBLISHED.

Alternative states: DENIED, QUARANTINED, REJECTED, FAILED_RETRYABLE, FAILED_TERMINAL, CANCELLED and CONFLICT_REVIEW_REQUIRED.

| Failure | Required behaviour |
|---|---|
| Authorization absent/expired | DENY/HOLD; no permissive fallback |
| Schema/version mismatch | Quarantine with exact schema/version reason |
| Integrity/provenance mismatch | Quarantine; do not publish |
| Data below safe aggregation threshold | Suppress or hold output |
| Conflicting source assertions | Preserve both references and conflict status |
| Processing failure | Bounded retry; preserve input and version references |
| F0 unavailable | Durable outbox/spool and idempotent retry |
| Human review unavailable | Remain pending; do not auto-approve |

## 9. Data and privacy boundary

- No natural-person entity model or graph is defined.
- Data products are limited to approved institutional/economic/organizational/system scopes.
- Source payload retention follows central classification/purpose policy.
- Sensitive payloads are not copied into logs, traces or audit messages.
- Deletion, legal hold and derived-output invalidation follow authoritative policy.
- Quality and uncertainty are not silently removed during transformation.

## 10. Interfaces and dependencies

| Interface class | Producer → Consumer | Payload | Status |
|---|---|---|---|
| Input evidence | L1/SYS-DOM-001/F0 → module | Authorized source envelope/product | LOGICAL_ONLY |
| Governance check | SYS-PLT-002/003 → module adapter | Identity/purpose authorization reference | LOGICAL_ONLY |
| Reference vocabulary | F0/governed product → module | Versioned schema/taxonomy/time vocabulary | LOGICAL_ONLY |
| Output | Module → SYS-DOM-002 publisher/F0 → L3 | Immutable versioned output product | LOGICAL_ONLY |
| Audit/telemetry | Module → SYS-PLT-006/003 | Minimized quality and audit metadata | LOGICAL_ONLY |

No API route, topic name, protocol, port or database product is selected.

## 11. Quality attributes and verification design

No source target is accepted as an SLO. Candidate measures include provenance completeness, schema/integrity pass rate, temporal consistency, quality/coverage, conflict preservation, output reproducibility, privacy enforcement and idempotent publication.

Verification families:
- source authorization and purpose denial cases;
- privacy/minimization negative tests;
- schema/version/integrity tests;
- source conflict preservation;
- deterministic replay and reproducibility;
- output lineage/uncertainty completeness;
- publication idempotency and recovery;
- consumer authorization rejection.

All tests remain NOT_RUN until a reviewed campaign is defined and executed.

## 12. Technology and implementation status

- Internal logical design: PROPOSED_INTERNAL_DESIGN_DRAFT.
- Schema/API/event contracts: logical draft only.
- Runtime/framework/database/message technology: NOT_SELECTED.
- Source implementation: not established.
- Integration and operational qualification: not established.
- Design owner, reviewer and System Owner acceptance: TBD.

## 13. Review and exit criteria

This draft may be promoted only after source conflicts are resolved or recorded as residuals, exact source/purpose/data scope is approved, input/output schemas are defined, privacy and security reviews are accepted, interfaces align with SYS-DOM-002/F0, verification evidence is produced and System Owner approval is recorded.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L2_002_M4_Design`
- Component type references in this module: `KAFIL_M4_ModalityGateway`, `KAFIL_M4_Parser`, `KAFIL_M4_Alignment`, `KAFIL_M4_ConflictEvaluator`, `KAFIL_M4_ProjectionPublisher`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `modalityGateway` / `KAFIL_M4_ModalityGateway` | `parser` / `KAFIL_M4_Parser` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `parser` / `KAFIL_M4_Parser` | `alignment` / `KAFIL_M4_Alignment` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `alignment` / `KAFIL_M4_Alignment` | `conflictEvaluator` / `KAFIL_M4_ConflictEvaluator` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `conflictEvaluator` / `KAFIL_M4_ConflictEvaluator` | `publisher` / `KAFIL_M4_ProjectionPublisher` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

The source-level SysML architecture declares each connector explicitly. Component responsibilities remain as specified in the module's functional decomposition above; the component type IDs here bind those responsibilities to the model elements.

### 14.2 Canonical artifact contract

- Producer port: `KAFIL_DataProductOutputPort`; consumer port: `KAFIL_DataProductInputPort`.
- Logical envelope: `KAFILDataEnvelope`.
- Canonical envelope fields: `envelopeId`, `schemaVersion`, `payloadReference`, `classification`, `purpose`, `correlationId`, `provenanceReference`.
- Domain payload schema remains owned by the parent system and must be selected from the canonical schema catalogue or formally added there.
- Data envelope is not an authorization token. Identity, operation authorization and purpose checks remain external governed dependencies.

### 14.3 Transaction, state and recovery semantics

Each hand-off is a versioned artifact boundary, not shared mutable state. The producer commits its owned artifact and publication intent atomically where an outbox is used; consumers deduplicate by stable envelope/correlation identity and record the consumed version. A failed validation is quarantined or rejected with a reason reference. Transient failure permits bounded retry; replay must be idempotent. Unknown authority, stale policy, integrity mismatch or missing provenance transitions to `HOLD`, never `PUBLISHED`.

### 14.4 Security and quality controls

- Least-privilege identity and purpose-bound authorization at ingress and privileged operations.
- Classification and minimization before downstream propagation.
- Immutable provenance references and reproducible component/method versions.
- Correlated audit/telemetry with payload redaction and bounded retention.
- Schema compatibility, temporal validity, data quality and uncertainty checks.
- Human approval where required by the parent system or module implementation gate.

### 14.5 Verification obligations

| Test family | Expected evidence | Status |
|---|---|---|
| Connector integrity | All 4 connectors resolve to typed producer/consumer ports | NOT_RUN |
| Contract compatibility | Envelope/schema version and payload semantics validated | NOT_RUN |
| Authorization and purpose | Deny, expiry and cross-scope tests block processing | NOT_RUN |
| Data quality and lineage | Missing, stale, conflicting or unprovenanced input held/quarantined | NOT_RUN |
| Recovery | Duplicate delivery, retry, restart and replay produce no duplicate effect | NOT_RUN |
| Audit and human control | Correlated evidence, reviewer and approval reference retained | NOT_RUN |

Technology remains `NOT_SELECTED`; no runtime, broker, database, framework, API route or deployment unit is approved by this logical design.

