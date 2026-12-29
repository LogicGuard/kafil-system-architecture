# L2 Service Realization — Fusion, Evidence and Aggregate Resilience

- Document ID: `KAFIL-ARCH-L2-REAL-0001`
- Version: 0.1.0
- Status: Proposed detailed design; service owners and security/privacy acceptance pending
- Parent system: `KAFIL-SYS-DOM-002`
- Context: `BC-FUS`
- Governing decisions: ADR-003, ADR-010, ADR-011, ADR-012, ADR-017 and ADR-018
- Source baseline: 69-module catalogue, candidate service operating profiles, DDD ownership reconciliation and module internal designs

## 1. Scope and design intent

This design decomposes the five eligible L2 service candidates FUS-03 through FUS-07. It does not activate restricted FUS-01/FUS-02, authorize collection feeds, settle ESV ownership, select technologies or approve deployment.

The design is intentionally restricted to:
- aggregate trade/economic reconciliation from public or specifically authorized institutional datasets;
- rights-aware processing of approved non-personal documents, tables, charts and imagery;
- integrity and lineage of evidence references;
- aggregate institutional/economic network and temporal projections;
- high-level published payment-rail capacity and service-continuity indicators.

Excluded: sanctions evasion or concealment, bypass or routing advice, transaction-level payment control, person-level identification/profiling/tracking, individual risk scores, restricted-source operational feeds, targeting, coercive optimization and automated consequential action.

## 2. Service decomposition and authority

| Service | Source modules | Gate | Candidate write owner | Products/events | Runtime candidate |
|---|---|---|---|---|---|
| FUS-03 Trade Flow Analysis | M2-B | ALLOWED_WITH_GUARDS | TradeFlowBalance | ReconciliationResult; TradeFlowReconciled | Batch analytical worker |
| FUS-04 Multimodal Fusion | M4, M2-G | ALLOWED_WITH_GUARDS | MultimodalObservation | FusionResult; FusionResultPublished | Asynchronous compute worker |
| FUS-05 Evidence & Lineage | M2-H | ALLOWED_WITH_GUARDS | EvidencePackage | EvidenceReference; EvidencePackagePublished | Durable append-oriented domain API |
| FUS-06 Aggregate Network & Temporal Projection | M2, M2-E | ALLOWED_WITH_GUARDS | No DDD aggregate root currently assigned; published read products only | GraphProjection, TemporalRelation; GraphProjectionPublished | Asynchronous aggregate projection |
| FUS-07 Payment Rail Capacity & Resilience Analytics | M2-C | ALLOWED_WITH_GUARDS | No DDD aggregate root currently assigned; published read product only | PaymentRailCapacityAssessment | Batch aggregate analytics |

All remain `CANDIDATE_PROFILE_NOT_APPROVED`. FUS-06 and FUS-07 have no direct control path into payment, settlement or infrastructure systems.

## 3. Shared L2 processing envelope

Every input and output uses a common envelope. Payload fields are service-specific; the envelope is mandatory:

```json
{
  "envelopeVersion": "1.0",
  "recordId": "opaque-stable-id",
  "recordType": "service-defined-type",
  "schemaRef": "schema-id@major.minor",
  "producer": {
    "systemId": "approved-system-id",
    "serviceId": "approved-service-id",
    "workloadIdentity": "verified-workload-reference"
  },
  "source": {
    "sourceRef": "authorized-source-reference",
    "sourceVersion": "source-version-or-null",
    "digest": "algorithm:digest",
    "observedAt": "RFC3339 timestamp or null",
    "effectiveFrom": "RFC3339 timestamp or null",
    "effectiveTo": "RFC3339 timestamp or null"
  },
  "governance": {
    "authorizationReceiptRef": "immutable-reference",
    "purposeId": "approved-purpose",
    "classification": "policy-defined-enum",
    "retentionPolicyRef": "policy-reference",
    "legalHoldRef": null,
    "aggregationProfileRef": "approved-profile"
  },
  "lineage": {
    "transformationId": "stable-id",
    "transformationVersion": "semver",
    "modelVersionRef": null,
    "parentRecordIds": []
  },
  "quality": {
    "coverage": null,
    "freshness": null,
    "confidence": null,
    "uncertainty": null,
    "limitations": []
  },
  "correlationId": "opaque-id",
  "causationId": null,
  "createdAt": "RFC3339 timestamp"
}
```

The example is illustrative, not a released JSON Schema. Do not place raw sensitive payloads, access tokens, secrets, or private source content in logs or event envelopes.

## 4. FUS-03 — Trade Flow Analysis

### 4.1 Internal components
- FUS03-C01 Authorized Aggregate Feed Adapter: accepts only a source/product with a valid authorization receipt and explicit aggregate scope.
- FUS03-C02 Unit, Currency and Taxonomy Harmonizer: converts using versioned reference data; retains original values and conversion provenance.
- FUS03-C03 Aggregate Flow Model: calculates descriptive balances by approved sector/commodity/time bucket. No hidden organization/person-level reconstruction.
- FUS03-C04 Reconciliation and Uncertainty Evaluator: reports gaps, contradictions, coverage, confidence and method limitations.
- FUS03-C05 Product Publisher: emits immutable versioned ReconciliationResult and TradeFlowReconciled through transactional outbox.

### 4.2 Aggregate and invariants
Candidate aggregate root: `TradeFlowBalance`.
- One aggregate version binds one measure, scope, reporting period, unit, currency basis, taxonomy version and calculation method.
- Raw reported values and normalized values remain separately traceable.
- Reconciliation discrepancies are explicit; they are never silently netted away.
- Missing observations are not interpreted as zero.
- A derived balance is not a statement of legal compliance or transaction legitimacy.
- Re-computation creates a new immutable result version; published versions are not overwritten.

### 4.3 State machine
`RECEIVED → AUTHORIZATION_CHECK → SCHEMA_VALIDATED → NORMALIZED → RECONCILING → QUALITY_REVIEW → PUBLISH_PENDING → PUBLISHED`.

Terminal/hold states: `DENIED`, `QUARANTINED`, `CONFLICT_REVIEW_REQUIRED`, `CANCELLED`, `FAILED_TERMINAL`. Retryable failures use bounded retries and idempotency keys.

### 4.4 Blocked integration
No approved Collection producer contract exists for FUS-03. No direct ingestion from COL-01/COL-02 or restricted source-trace services is permitted. Until an authorized upstream producer and contract are approved, FUS-03 remains unable to process production inputs.

## 5. FUS-04 — Multimodal Fusion

### 5.1 Internal components
- FUS04-C01 Rights-Aware Modality Gateway.
- FUS04-C02 Document/Table/Image Parser and Metadata Normalizer.
- FUS04-C03 Non-identifying Evidence Alignment Engine.
- FUS04-C04 Cross-Modal Conflict and Calibration Evaluator.
- FUS04-C05 Governed Projection Publisher.

### 5.2 Allowed modality scope
Authorized text, tables, charts, numeric records and non-personal imagery/documents. No face recognition, biometric inference, identity extraction, personal tracking, individual behaviour analysis or person-centred common operating picture. Asset rights, processing purpose, retention and destination are checked before parsing.

### 5.3 Aggregate and invariants
Candidate aggregate root: `MultimodalObservation`.
- Each modality component retains original source reference, digest, timestamp and parser/model version.
- Extraction is a hypothesis with confidence and limitations, not a replacement for the source.
- Contradictory modalities remain separate claims until reviewed.
- A model score cannot resolve a legal, factual or governance dispute by itself.
- Human review is required for material conflicts or low-confidence outputs.
- Reprocessing creates a new immutable version with exact parser/model provenance.

### 5.4 State machine
`RECEIVED → RIGHTS_AND_PURPOSE_CHECK → QUARANTINE_SCAN → PARSED → NORMALIZED → ALIGNED → CONFLICT_REVIEW → PUBLISH_PENDING → PUBLISHED`.
A conflict-free automatic transition is allowed only for pre-approved deterministic validation rules, not for material judgement or consequential decisions.

### 5.5 Blocked integration
No live source intake is approved. M4 and M2-G designs are drafts; source rights, parser/model evaluation, modality-specific privacy tests and approved producer contracts remain required.

## 6. FUS-05 — Evidence & Lineage

### 6.1 Internal components
- FUS05-C01 Evidence Reference Intake.
- FUS05-C02 Deterministic Canonicalizer.
- FUS05-C03 Digest/Merkle Adapter to F0 integrity primitives.
- FUS05-C04 EvidencePackage Lifecycle and Receipt Store.
- FUS05-C05 Verification and Read-Only Audit API.

### 6.2 Aggregate and invariants
Candidate aggregate root: `EvidencePackage`.
- A package version has an immutable manifest of evidence references, parent versions, source digests, transformations and quality/limitation statements.
- Integrity receipts prove that referenced bytes/manifest have not changed relative to the digest/signature scheme; they do not prove truth, provenance legitimacy or legal admissibility.
- Domain EvidencePackage lifecycle is owned by FUS-05 candidate; cryptographic primitive execution, key custody and signing authority remain in F0 / central PKI-HSM boundary.
- Corrections append a superseding version; they do not mutate a published package.
- Evidence source payloads are referenced, not copied by default.
- Retention, legal hold and deletion obligations propagate to manifests and derived references.

### 6.3 Event direction
FUS-05 subscribes to approved, versioned products from FUS-03, FUS-04 and FUS-06. Producers do not call FUS-05 synchronously to complete their own transaction. FUS-05 consumes through inbox/idempotent handlers and publishes `EvidencePackagePublished` only after manifest validation and integrity receipt completion.

### 6.4 State machine
`DRAFT → REFERENCES_VALIDATED → CANONICALIZED → INTEGRITY_PENDING → RECEIPT_RECORDED → REVIEW_PENDING → PUBLISHED`.
Any missing source authority, invalid digest, unresolved chain-of-custody issue or unavailable signer results in `HOLD` or `QUARANTINED`, never an unsigned publish fallback.

## 7. FUS-06 — Aggregate Network & Temporal Projection

### 7.1 Components
- FUS06-C01 Approved Product Intake.
- FUS06-C02 Sector/Institution Taxonomy Mapper.
- FUS06-C03 Aggregate Relationship Projection Builder.
- FUS06-C04 Temporal and Coverage Evaluator.
- FUS06-C05 Versioned Read-Model Publisher.

### 7.2 Product boundary
Outputs are aggregate sector/institutional/economic projections and temporal relations. No person nodes, personal edges, identity resolution, individual risk scores, actor/target ranking, or operational vulnerability propagation. Link prediction, if retained, is limited to descriptive aggregate candidate relationships, carries calibrated uncertainty and is labelled inferred rather than observed.

### 7.3 Ownership
FUS-06 owns publication lifecycle of `GraphProjection` and `TemporalRelation` as read products, not a shared entity kernel. ESV remains unassigned under ADR-003. FUS-06 is not an ESV producer and does not inherit canonical entity authority.

### 7.4 Blocked integration
The upstream source contract is TBD. No restricted FUS-01/FUS-02 feed is permitted. Product publication is held until source authority, taxonomy, aggregation thresholds, temporal semantics and consumer purpose are approved.

## 8. FUS-07 — Payment Rail Capacity & Resilience Analytics

### 8.1 Components
- FUS07-C01 Published Statistics Adapter.
- FUS07-C02 Metric and Reporting-Period Normalizer.
- FUS07-C03 Descriptive Capacity Indicator Builder.
- FUS07-C04 Coverage/Uncertainty Evaluator.
- FUS07-C05 Resilience Summary Publisher.

### 8.2 Product boundary
Uses public or specifically authorized aggregate statistics only. Produces coarse, retrospective/high-level availability, reported capacity, service continuity and data quality indicators. It does not model transaction paths, recommend payment routes, expose exploitable network topology, control settlement, identify counterparties or provide bypass/evasion guidance.

### 8.3 Ownership and failure
`PaymentRailCapacityAssessment` is a published read product; no aggregate root or event producer is assigned yet. Missing or stale data is represented as missing/stale, not as zero capacity. No inference of operational availability from publication silence. No automated external action.

## 9. Cross-service interaction model

Approved future direction, subject to contracts:
1. An authorized upstream producer publishes a versioned aggregate product.
2. FUS-03/FUS-04/FUS-06 consume only products permitted for their declared purpose and data class.
3. Each producer commits its domain result and outbox record atomically.
4. FUS-05 consumes published product events asynchronously and creates an evidence package referencing immutable source/product versions.
5. FUS-05 publishes EvidencePackagePublished only after integrity and manifest checks.
6. L3 KNW-01 may consume approved EvidencePackage references under a separate consumer-purpose grant; no ESV or restricted FUS-01 feed is implied.

There is no synchronous dependency cycle. The business workflow may be asynchronous and eventually consistent.

## 10. Event contract requirements

Every event must define:
- immutable event ID and event type/version;
- producer system/service/workload identity;
- aggregate/product ID and version;
- schema reference and compatibility policy;
- source and authorization receipt references;
- purpose, classification, retention and replay constraints;
- occurrence and publication timestamps;
- correlation and causation IDs;
- idempotency key and partition key;
- lineage, digest and quality metadata;
- consumer contract and failure/dead-letter handling.

Event names already in profiles are logical candidates only. No broker topic/channel is provisioned by this document.

## 11. Persistence and consistency patterns

Technology is deliberately not selected. Required logical pattern:
- service-owned persistence boundary per write aggregate;
- immutable product/version tables or object references for published read products;
- transactional outbox at each producer;
- inbox/deduplication at each consumer;
- schema registry and compatibility check in CI;
- object storage for large immutable assets, with metadata/manifest in service-owned database;
- no shared cross-service write database;
- no direct database access from AI agents or analytical notebooks;
- read replicas and caches must preserve classification, purpose and expiry metadata.

A technology decision requires measured workload, deployment constraints, backup/restore test, operator skill, licensing and threat-model evidence.

## 12. Failure, recovery and degraded mode

| Failure | Behaviour |
|---|---|
| Authorization/Purpose PDP unavailable | HOLD/DENY; no permissive fallback |
| Upstream source unavailable | Mark product stale/unavailable; bounded retry |
| Schema incompatible | Quarantine; do not coerce silently |
| Digest or signature mismatch | Quarantine and security/audit escalation |
| Duplicate event | Idempotent no-op with duplicate receipt |
| Event out of order | Buffer/reconcile by product version; never assume global ordering |
| Broker unavailable | Durable outbox; bounded spool; alert operator |
| FUS-05 unavailable | Producers continue only if their own publish contract allows; evidence capture is retried asynchronously; no producer↔evidence synchronous cycle |
| F0/PKI signer unavailable | Integrity-dependent publication remains HOLD |
| Retention/erasure conflict | Apply governance authority; block downstream export until resolved |
| Low-quality/conflicting data | Publish only with explicit limitation or hold according to product policy |

RPO/RTO, queue bounds, retry intervals and retention durations are not guessed; they require service criticality and business impact analysis.

## 13. Security and governance controls

- Central identity/trust authority: SYS-PLT-002.
- Governance/purpose/classification/retention authority: SYS-PLT-003.
- Model registry and release authority: SYS-PLT-004 under ADR-017.
- F0 PEPs enforce decisions at API, service, event, data product, export and Edge boundaries.
- Least privilege, workload identity, mTLS, signed policy bundles, key isolation, secrets management and audit evidence are mandatory design requirements.
- Derived products inherit purpose/classification/retention constraints; read-time filtering alone is insufficient.
- AI extraction and fusion outputs retain model version, evaluation evidence, uncertainty, limitations and human review status.
- No AI output grants permission, publishes an authoritative decision or initiates consequential external action.

## 14. Observability

Every transaction is correlated across `traceId`, `correlationId`, `eventId`, `productId`, `aggregateVersion`, `modelVersionRef` and `evidencePackageId`. Metrics include:
- authorized/denied/held input counts by reason (no sensitive payload labels);
- source freshness, coverage and schema failure rate;
- product publication latency and backlog age;
- event lag, duplicate rate, retry count and dead-letter volume;
- evidence manifest completeness and integrity verification outcomes;
- model/parser version and quality drift;
- retention/hold propagation failures.

No numeric SLO is asserted here. Service objectives follow criticality, workload measurements and owner acceptance.

## 15. Verification matrix

| ID | Verification | Expected evidence |
|---|---|---|
| L2-V01 | Reject missing/expired authorization | Negative integration test and policy decision receipt |
| L2-V02 | Prevent restricted COL/FUS source consumption | Contract test and dependency scan |
| L2-V03 | Preserve source/normalized values and unit conversions | Deterministic reconciliation fixtures |
| L2-V04 | Preserve cross-modal conflict and uncertainty | Golden test set and review-state assertions |
| L2-V05 | Reject person-identifying processing scope | Policy tests and model/parser evaluation |
| L2-V06 | Verify digest, manifest and Merkle membership | Cryptographic test vectors |
| L2-V07 | Demonstrate idempotent event replay | Duplicate/replay integration tests |
| L2-V08 | Demonstrate producer availability during FUS-05 outage | Outbox/backpressure/failure test |
| L2-V09 | Enforce purpose/classification propagation | End-to-end derived-product/export tests |
| L2-V10 | Prove ESV is not silently assigned to FUS-06 | Architecture consistency test |
| L2-V11 | Reject transaction routing/evasion/control outputs in FUS-07 | Scope/policy contract tests |
| L2-V12 | Verify restore, retention and legal-hold behaviour | Recovery and governance test evidence |

## 16. Open decisions and acceptance gates

- L2-OWN-01: assign accountable BC-FUS and service owners.
- L2-SRC-02: approve upstream public/contracted source contracts separately for FUS-03, FUS-04, FUS-06 and FUS-07.
- L2-ESV-03: resolve ADR-003 independently; no FUS-06 shortcut.
- L2-EVT-04: approve event schemas, producer authority, channels and replay policy.
- L2-DATA-05: approve retention, aggregation thresholds, classification and data-quality rules.
- L2-TECH-06: select storage, broker, compute and observability only after deployment/volume tests.
- L2-SEC-07: threat model and security/privacy review.
- L2-SYSML-08: align SysML v2 part definitions, ports, interfaces, states and allocations.
- L2-TEST-09: execute verification matrix and attach evidence.

## 17. Non-claims

No service is accepted or deployed. No input producer, event channel, ESV owner, technology, SLO, RPO/RTO, Edge placement or model is approved by this document. All source gates and prior ADR restrictions remain in force.
