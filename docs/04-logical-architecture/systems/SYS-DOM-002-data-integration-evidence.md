# KAFIL System Definition — Data Integration & Evidence
- Document ID: `KAFIL-SYSDEF-DOM-002`
- System ID: `KAFIL-SYS-DOM-002`
- Version: `0.2.0`
- Status: **PROPOSED SYSTEM DEFINITION — INTERNAL LOGICAL DESIGN DRAFT**
- Primary functional alignment: L2 — Fusion
- Candidate services: FUS-01…FUS-05 (not approved deployable boundaries)
- Diagram: DGM-028 — `docs/diagrams/28-data-integration-evidence-internal-architecture.mmd`

## 1. Mission and boundary

Transform approved, purpose-limited source records into consistent, traceable and uncertainty-aware economic, institutional, organizational and infrastructure evidence products. This system owns its normalization, permitted aggregate relationship construction, temporal semantics, multimodal evidence alignment, trade-flow aggregation and evidence-integrity records.

It does not own source authorization, platform identity, central policy, legal conclusions, decision authority or downstream analytical hypotheses.

**In scope:** authorized envelope validation; schema/reference normalization; temporal normalization; aggregate domain graphs; non-personal multimodal fusion; temporal graph facts; aggregate trade balance; public/authorized payment-rail resilience summaries; evidence digests/lineage; quality/conflict management; read-only evidence publication.

**Out of scope:** natural-person identity resolution/tracking/profiling; personal or target risk scoring; actor/cartel discovery; covert collection; payment/settlement bypass or evasion workflows; tactical/real-time common operational pictures; automated legal conclusions or consequential decisions; cross-system direct database writes.

## 2. External authorities and dependencies

| External system | Dependency | Authority boundary |
|---|---|---|
| SYS-DOM-001 | Validated source records and provenance | L2 never mutates source records |
| SYS-PLT-001 F0 | Contract/schema/lineage distribution and versioned product publication | Horizontal integration; not owner of all L2 domain data |
| SYS-PLT-002 | Identity/workload trust | L2 does not issue identities |
| SYS-PLT-003 | Purpose, data class, retention, privacy and allowed-use decisions | Deny/HOLD if unresolved or expired |
| SYS-PLT-004 | Centrally approved model/transform artifacts, where justified | L2 cannot approve or promote models |
| SYS-PLT-005 | Approved external/enterprise interface mediation | No arbitrary ingress/egress |
| SYS-PLT-006 | Runtime, audit, logs/metrics/traces, backup and recovery | Platform operations do not mutate L2 domain facts |
| L3 Knowledge | Consumes read-only evidence products | L3 owns hypotheses, claims and analysis |

## 3. Internal logical component architecture

These are logical components, not 12 deployable microservices.

| Component ID | Component | Responsibility |
|---|---|---|
| DIE-C01 | Evidence Intake Adapter | Receive approved source references/envelopes and validate producer identity/purpose |
| DIE-C02 | Schema & Reference Normalizer | Normalize schemas, units, currencies, taxonomies and version references |
| DIE-C03 | Temporal Semantics Manager | Preserve valid-time, observed-time, ingest-time and effective-time separately |
| DIE-C04 | Privacy & Scope Enforcement Adapter | Apply minimization/scope decisions from central policy; never author policy |
| DIE-C05 | Aggregate Domain Graph Builder | Build descriptive economic/institutional/sector relationships from permitted inputs |
| DIE-C06 | Cross-Modal Evidence Fusion | Align authorized text/table/numeric/non-personal image evidence |
| DIE-C07 | Temporal Knowledge Graph Manager | Apply versioned facts, assertions/retractions and temporal links |
| DIE-C08 | Trade & Rail Resilience Analytics | Compute aggregate trade balance and published rail capacity/resilience summaries |
| DIE-C09 | Evidence Quality & Conflict Manager | Preserve source conflicts, quality, coverage, confidence and uncertainty |
| DIE-C10 | Evidence Provenance & Integrity Ledger | Create canonical envelopes, digests, Merkle receipts and verification proofs |
| DIE-C11 | Evidence Product Publisher | Publish versioned read-only products and event intent to F0/L3 |
| DIE-C12 | Quarantine & Reconciliation Manager | Isolate invalid/incompatible data and handle authorized disposition/replay |

## 4. Module allocation and implementation gates

| Source module | Canonical ID | Gate | Current design disposition |
|---|---|---|---|
| M2 | KAFIL-MOD-L2-001 | ALLOWED_WITH_GUARDS | Proposed module draft |
| M4 | KAFIL-MOD-L2-002 | ALLOWED_WITH_GUARDS | Proposed module draft |
| M2-B | KAFIL-MOD-L2-004 | ALLOWED_WITH_GUARDS | Proposed module draft |
| M2-C | KAFIL-MOD-L2-005 | ALLOWED_WITH_GUARDS | Proposed module draft |
| M2-E | KAFIL-MOD-L2-007 | ALLOWED_WITH_GUARDS | Proposed module draft |
| M2-G | KAFIL-MOD-L2-009 | ALLOWED_WITH_GUARDS | Proposed module draft |
| M2-H | KAFIL-MOD-L2-010 | ALLOWED_WITH_GUARDS | Proposed module draft |
| M2-A | KAFIL-MOD-L2-003 | RESTRICTED_REDESIGN | Source-only; no operational internal design |
| M2-D | KAFIL-MOD-L2-006 | RESTRICTED_REDESIGN | Source-only; no operational internal design |
| M2-F | KAFIL-MOD-L2-008 | RESTRICTED_REDESIGN | Source-only; no operational internal design |

The three restricted records remain intact in the source catalogue and module allocation matrix. They are not converted into operational designs here.

## 5. Data ownership and core products

| Product | Proposed owner | Semantics |
|---|---|---|
| NormalizedEvidenceReference | SYS-DOM-002 | Normalized source reference with transformation/provenance |
| AggregateDomainGraph | SYS-DOM-002 | Aggregate sector/organization relationships |
| GovernedDomainEvidenceProjection | SYS-DOM-002 | Fused non-personal evidence projection |
| AggregateTradeBalanceSheet | SYS-DOM-002 / M2-B | Aggregate flow balance and discrepancies |
| RailCapacityResilienceSummary | SYS-DOM-002 / M2-C | Public/authorized rail capacity/resilience view |
| TemporalDomainGraphSnapshot | SYS-DOM-002 / M2-E | Time-bounded temporal view with valid/observed time |
| MultimodalEvidenceFeature | SYS-DOM-002 / M2-G | Non-identifying features and cross-modal consistency |
| EvidenceIntegrityReceipt | SYS-DOM-002 / M2-H | Digest, Merkle root and verification reference; not legal sufficiency |
| QuarantineRecord | SYS-DOM-002 | Restricted quarantine metadata and authorized disposition |

## 6. End-to-end data path

1. SYS-DOM-001/F0 provides a versioned evidence envelope.
2. Identity, purpose, source scope, schema and data class are checked. Unresolved authorization means DENY/HOLD.
3. DIE-C02/C03 normalize structure and temporal semantics while preserving original values and transformation versions.
4. DIE-C04 applies scope and privacy minimization before joins or analysis.
5. The seven guarded modules perform their bounded transformations only.
6. DIE-C09 records quality, coverage, conflict and uncertainty.
7. DIE-C10 creates digest/lineage evidence for source and derived products.
8. Invalid or out-of-scope records move to DIE-C12 quarantine.
9. DIE-C11 publishes versioned product/event intent to F0.
10. L3 receives evidence references and uncertainty; it owns downstream hypotheses and analytical conclusions.

## 7. State model and invariants

`RECEIVED → AUTHORIZATION_PENDING → VALIDATED → NORMALIZED → FUSION_PENDING → QUALITY_REVIEW → INTEGRITY_RECORDED → PUBLISH_PENDING → PUBLISHED`

Alternatives: `DENIED`, `QUARANTINED`, `REJECTED`, `CONFLICT_REVIEW_REQUIRED`, `FAILED_RETRYABLE`, `FAILED_TERMINAL`, `CANCELLED`.

Invariants:
1. No processing without valid source/purpose authorization.
2. No natural-person identity graph is created by the current approved design scope.
3. Source conflicts are preserved; normalized values never silently replace source statements.
4. Derived products are reproducible from source/version/transform references within retention policy.
5. Every graph edge and multimodal feature carries provenance, quality and uncertainty.
6. Domain writes remain inside L2; cross-system products are read-only.
7. M2-A/M2-D/M2-F remain restricted and receive no operational allocation.
8. Digest/Merkle integrity does not prove factual truth or legal admissibility.
9. Payment-rail data is used for public/authorized high-level resilience only; no bypass/evasion/routing advice.
10. Consequential decisions remain outside L2 and human-governed.

## 8. Interfaces, assurance and technology status

Legacy high-level interface classes remain in `system-catalog/SYS-DOM-002-interface-register.csv`; the detailed 24-row component and authority interaction register is `system-catalog/SYS-DOM-002-internal-interface-control-register.csv`. The SysML package `KAFIL_Data_Integration_Evidence_Architecture` adds 12 component roles and typed API/event/evidence/product/audit ports. No physical route, event topic, protocol, port number, database or storage engine is selected.

Candidate verification includes authorization/purpose deny cases, schema/integrity and temporal semantics, source conflict preservation, aggregate privacy, graph provenance, modality non-identification, trade/rail aggregate correctness, Merkle proof correctness, outbox/replay idempotency, and end-to-end L1→L2→F0→L3 contracts. All remain NOT_RUN.

**System status:** PROPOSED. **Technology:** NOT_SELECTED. **Implementation:** NOT_ESTABLISHED. **Integration and operational qualification:** NOT_ESTABLISHED.


## 9. SysML internal architecture

The proposed 12-component composition and its typed logical flows are captured in `sysml/02-structure/17_Data_Integration_Evidence_Architecture.sysml`. Shared interface types are maintained in `sysml/05-interfaces/06_System_Interface_Contracts.sysml`. The model remains proposed; parser, semantic and owner validation are required before acceptance.
