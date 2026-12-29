# SYS-DOM-002 Internal Interface Architecture

- Document ID: KAFIL-IFARCH-DOM002-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED LOGICAL INTERFACE DESIGN — OWNER AND CONTRACT APPROVAL PENDING

## 1. Architecture boundary

SYS-DOM-002 transforms approved, purpose-limited source records into traceable, uncertainty-aware aggregate evidence products. It does not own source authorization, central identity, policy authoring, legal conclusions or downstream decisions.

The component inventory is fixed to the 12 logical roles in the System Definition. The detailed machine-readable interface rows are in \`system-catalog/SYS-DOM-002-internal-interface-control-register.csv\`.

## 2. Component responsibility and interfaces

| Component | Main input | Main output | Contract/control |
|---|---|---|---|
| DIE-C01 Evidence Intake Adapter | Authorized SourceRecord, producer identity and source-rights reference | Accepted intake envelope or quarantine request | SourceRecord; AuthorizationDecision |
| DIE-C02 Schema & Reference Normalizer | Accepted source envelope | Normalized source references, units, currencies and taxonomy | SourceRecord; NormalizedEvidenceReference |
| DIE-C03 Temporal Semantics Manager | Normalized timestamp/time fields | Valid-time, observed-time, ingest-time and effective-time facts | TemporalRelation |
| DIE-C04 Privacy & Scope Enforcement Adapter | Principal, purpose, classification, policy decision | Allow/deny/hold obligations and minimized scope | AuthorizationDecision; ProcessingPurpose; DataClassificationMarking |
| DIE-C05 Aggregate Domain Graph Builder | Permitted aggregate facts and time-qualified relations | Descriptive aggregate domain graph | AggregateDomainGraph |
| DIE-C06 Cross-Modal Evidence Fusion | Permitted non-personal modality descriptors | Aligned multimodal features and consistency observations | MultimodalEvidenceFeature |
| DIE-C07 Temporal Knowledge Graph Manager | Eligible aggregate facts and temporal links | Versioned temporal graph snapshots | TemporalRelation; TemporalDomainGraphSnapshot |
| DIE-C08 Trade & Rail Resilience Analytics | Aggregate trade flow and public/authorized rail metrics | Aggregate trade balance and resilience summaries | AggregateTradeBalanceSheet; RailCapacityResilienceSummary |
| DIE-C09 Evidence Quality & Conflict Manager | Products from C05-C08, source coverage and conflicts | Quality, uncertainty, coverage and conflict disposition | EvidenceQualityReport |
| DIE-C10 Evidence Provenance & Integrity Ledger | Product candidate and source lineage | Digest, integrity receipt and verification reference | EvidenceIntegrityReceipt |
| DIE-C11 Evidence Product Publisher | Quality-approved, integrity-recorded product | Versioned read-only publication request and event intent | EvidencePackage; DataProductEnvelope; DomainEvent |
| DIE-C12 Quarantine & Reconciliation Manager | Invalid, conflicting, incompatible or out-of-scope record | Quarantine and authorized replay/reconciliation state | QuarantineRecord; ReconciliationCase |

## 3. Logical flow

\`SYS-DOM-001 → C01 → C02 → C03 → {C05, C06, C07, C08} → C09 → C10 → C11 → SYS-PLT-001/F0 → SYS-DOM-003\`

C04 is a mandatory control gate before any join, fusion, graph construction or aggregate computation. C12 is the controlled exception path for quarantine and reconciliation. SYS-PLT-002 provides identity/authorization context; SYS-PLT-003 remains the author of purpose, classification and policy decisions; SYS-PLT-004 is the only model-release authority; SYS-PLT-006 owns platform observability.

## 4. Internal interface invariants

1. No processing without valid source authorization, identity/workload trust, purpose and data-class permission.
2. The source record is immutable; normalized values never silently replace source values.
3. All time axes remain distinct. Unknown time is not silently inferred.
4. Every derived relationship and multimodal feature carries source, transform, version, quality and uncertainty lineage.
5. Graph outputs are aggregate economic/institutional/sector descriptions, not natural-person identity or target graphs.
6. Trade and rail outputs remain aggregate resilience summaries; no individual routing, payment, settlement bypass or evasion instructions.
7. Quality and conflict review precedes integrity recording; integrity precedes publication.
8. Domain writes remain in SYS-DOM-002. F0 distributes contracts and products but does not become the domain writer.
9. Replay is idempotent, version-aware and requires renewed authorization; it cannot bypass validation.
10. A digest/Merkle receipt proves technical integrity, not factual truth or legal admissibility.

## 5. Explicit restricted boundaries

M2-A, M2-D and M2-F remain RESTRICTED_REDESIGN and do not receive operational component allocations, service endpoints, events or executable processing paths. The interface register only models approved evidence transformations. All privacy, source-rights and authorization failures must deny or hold.

## 6. Verification obligations

The 24 interface records require provider/consumer contract owners and tests. Initial V&V cases must cover:
- authorization, purpose, source-rights and policy-expiry deny/HOLD;
- schema, unit, currency and reference normalization;
- bitemporal correctness and supersession/retraction;
- privacy minimization before any fusion or graph construction;
- evidence provenance and edge-level lineage;
- conflict preservation, quality/coverage and uncertainty communication;
- aggregate trade/rail calculation and privacy thresholds;
- digest and Merkle proof correctness;
- transactional outbox, replay, deduplication and quarantine recovery;
- F0/L3 read-only publication and consumer rejection feedback.

**No physical protocol, broker topic, port number, storage product or deployment route is selected by this logical interface design.**
