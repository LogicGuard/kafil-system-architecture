# Module Internal Design — Payment Rail Capacity & Resilience Monitor

- Document ID: KAFIL-MODDES-M2C-0001
- Canonical module ID: KAFIL-MOD-L2-005
- Source module ID: M2-C
- Source layer: L2 — Fusion
- Parent system: KAFIL-SYS-DOM-002
- Candidate service: KAFIL-SVC-FUS-02 (not an approved deployable boundary)
- Source implementation gate: ALLOWED_WITH_GUARDS
- Version: 0.1.0
- Status: **PROPOSED INTERNAL DESIGN DRAFT — REVIEW REQUIRED**
- Technology: **NOT SELECTED**
- System definition: docs/04-logical-architecture/systems/SYS-DOM-002-data-integration-evidence.md

## 1. Source provenance — preserved separately

| Field | Source catalogue / legacy value |
|---|---|
| Source name | Payment Rail Tracker |
| Source mission | SPFS, CIPS, INSTEX |
| Legacy mission | Monitor published capacity and friction indicators for payment rails and bilateral settlement at high-level aggregate scope |
| Source algorithm/stack | Max-Flow Min-Cut Capacity |
| Source input label | IN-M2C-01,PublishedRailStatistics,Official/public availability, capacity and aggregate metrics.,IN-M2C-02,AuthorizedFinancialAggregate,Permitted aggregate financial data.,IN-M2C-03,RailReferenceCatalogue,Versioned system definitions, reporting entities, periods and units. |
| Source output label | OUT-M2C-01,RailCapacityResilienceSummary,High-level reported capacity/availability and trend summary.,OUT-M2C-02,RailQualityAndCoverage,Freshness, source coverage, gaps and uncertainty.,OUT-M2C-03,RailResilienceEvidence,Published source references and model/parameter version. |
| Source target | < 2s |
| Provenance | LogicGuard/kafil.arch@main:src/engine/deliveryDocumentData.ts, blob a75c1095aa0749667ed08dca7eec02b35791686a; legacy architecture blob 8963d68bf5893c6e99436962fb482de8b4b7c368 |

Source mission is a list of systems; legacy source describes monitoring. Both preserved. The term Capacity Map is interpreted only as a coarse published-statistics resilience product.

Source target is preserved for provenance only; it is not an approved SLO or measured result.

## 2. Purpose and approved scope

Only public or specifically authorized aggregate statistics and high-level continuity/resilience indicators. No bypass route, sanctions evasion, exploitation of payment-network weaknesses, specific transaction routing, operational node map or circumvention advice.

FUS-02 contains restricted M2-A/M2-F source modules and is service-gated RESTRICTED_REDESIGN. This allowed module draft cannot be deployed through FUS-02 until that service boundary is split/reapproved.

## 3. Logical function decomposition

| Function ID | Function | Responsibility |
|---|---|---|
| M2C-F01 | ValidateRailSourceScope | Validate public/authorized data and purpose. |
| M2C-F02 | NormalizeRailMetrics | Normalize metrics and reporting periods. |
| M2C-F03 | BuildPublishedNetworkView | Build descriptive published-information view. |
| M2C-F04 | AssessAggregateCapacity | Evaluate aggregate capacity/resilience only. |
| M2C-F05 | PublishResilienceSummary | Publish caveated resilience summary. |

## 4. Internal logical components

| Component ID | Component | Responsibility |
|---|---|---|
| M2C-C01 | Public/Authorized Rail Data Adapter | Ingest published or authorized statistics on system availability/capacity. |
| M2C-C02 | Rail Metric Normalizer | Normalize aggregate transaction rates, availability, reported delay and reporting periods. |
| M2C-C03 | Published Network Model Builder | Build a high-level descriptive model from public or approved published information. |
| M2C-C04 | Capacity & Resilience Evaluator | Assess reported aggregate capacity and non-operational resilience scenarios. |
| M2C-C05 | Rail Resilience Product Publisher | Publish aggregate capacity/availability indicators with limitations. |

These are logical components inside the module boundary. They are not separate processes, containers or microservices.

## 5. Input contracts — logical draft

| Input ID | Contract | Semantics |
|---|---|---|
| IN-M2C-01 | PublishedRailStatistics | Official/public availability, capacity and aggregate metrics. |
| IN-M2C-02 | AuthorizedFinancialAggregate | Permitted aggregate financial data. |
| IN-M2C-03 | RailReferenceCatalogue | Versioned system definitions, reporting entities, periods and units. |

Every input envelope must retain source/record reference, schema ID/version, source digest, source/effective/observed/ingest timestamps as available, source authorization reference, purpose, classification, retention reference, correlation ID and provenance/quality metadata.

## 6. Output contracts — logical draft

| Output ID | Contract | Semantics |
|---|---|---|
| OUT-M2C-01 | RailCapacityResilienceSummary | High-level reported capacity/availability and trend summary. |
| OUT-M2C-02 | RailQualityAndCoverage | Freshness, source coverage, gaps and uncertainty. |
| OUT-M2C-03 | RailResilienceEvidence | Published source references and model/parameter version. |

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
