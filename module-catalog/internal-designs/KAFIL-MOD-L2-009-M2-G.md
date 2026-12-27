# Module Internal Design — Governed Multimodal Evidence Fusion

- Document ID: KAFIL-MODDES-M2G-0001
- Canonical module ID: KAFIL-MOD-L2-009
- Source module ID: M2-G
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
| Source name | Multimodal Fusion |
| Source mission | Multimedia text/image/numeric fusion |
| Legacy mission | NOT_RECOVERED |
| Source algorithm/stack | Economic CLIP-like Encoder |
| Source input label | IN-M2G-01,AuthorizedDocumentAsset,Permitted non-person document, chart, table or image.,IN-M2G-02,ModalityProcessingPolicy,Approved processing, retention, redaction and purpose rules.,IN-M2G-03,FeatureSchemaVersion,Feature schema and parser/model version. |
| Source output label | OUT-M2G-01,MultimodalEvidenceFeature,Non-identifying structured feature with provenance and uncertainty.,OUT-M2G-02,CrossModalConsistencyReport,Consistency/conflict and extraction-quality report.,OUT-M2G-03,SourceAssetDigestReference,Digest, sourceRef, parser/model version and retention metadata. |
| Source target | < 200ms |
| Provenance | LogicGuard/kafil.arch@main:src/engine/deliveryDocumentData.ts, blob a75c1095aa0749667ed08dca7eec02b35791686a; legacy architecture blob 8963d68bf5893c6e99436962fb482de8b4b7c368 |

Detailed legacy I/O was not recovered. This design is derived from source module name and algorithm label and requires review.

Source target is preserved for provenance only; it is not an approved SLO or measured result.

## 2. Purpose and approved scope

Authorized non-personal documents, charts, tables and imagery only. No face recognition, biometric matching, identity extraction, personal tracking or individual behavior analysis.

FUS-04 is a candidate allowed-with-guards service, but no parser/model, media rights or runtime is selected.

## 3. Logical function decomposition

| Function ID | Function | Responsibility |
|---|---|---|
| M2G-F01 | ValidateAssetAndPurpose | Validate rights, purpose and asset scope. |
| M2G-F02 | NormalizeAssetMetadata | Normalize asset metadata. |
| M2G-F03 | ExtractNonIdentifyingFeatures | Extract approved non-identifying features. |
| M2G-F04 | CompareModalityEvidence | Compare consistency and confidence. |
| M2G-F05 | PublishFeatureAndDigest | Publish feature and digest references. |

## 4. Internal logical components

| Component ID | Component | Responsibility |
|---|---|---|
| M2G-C01 | Authorized Asset Intake | Receive approved non-personal documents/images with source reference and checksum. |
| M2G-C02 | Format & Metadata Normalizer | Normalize format, metadata, time, source and document structure. |
| M2G-C03 | Non-identifying Feature Extractor | Extract non-identifying features for authorized institutional/document/asset classification. |
| M2G-C04 | Cross-Modal Consistency Evaluator | Assess consistency and disagreement between text, image and table evidence. |
| M2G-C05 | Evidence Reference Publisher | Publish feature/evidence reference with digest and original-source link. |

These are logical components inside the module boundary. They are not separate processes, containers or microservices.

## 5. Input contracts — logical draft

| Input ID | Contract | Semantics |
|---|---|---|
| IN-M2G-01 | AuthorizedDocumentAsset | Permitted non-person document, chart, table or image. |
| IN-M2G-02 | ModalityProcessingPolicy | Approved processing, retention, redaction and purpose rules. |
| IN-M2G-03 | FeatureSchemaVersion | Feature schema and parser/model version. |

Every input envelope must retain source/record reference, schema ID/version, source digest, source/effective/observed/ingest timestamps as available, source authorization reference, purpose, classification, retention reference, correlation ID and provenance/quality metadata.

## 6. Output contracts — logical draft

| Output ID | Contract | Semantics |
|---|---|---|
| OUT-M2G-01 | MultimodalEvidenceFeature | Non-identifying structured feature with provenance and uncertainty. |
| OUT-M2G-02 | CrossModalConsistencyReport | Consistency/conflict and extraction-quality report. |
| OUT-M2G-03 | SourceAssetDigestReference | Digest, sourceRef, parser/model version and retention metadata. |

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
