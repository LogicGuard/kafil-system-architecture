# KAFIL-MOD-L3-002 — Causal Engine

- Canonical module ID: `KAFIL-MOD-L3-002`
- Original source ID: `M3-B`
- Layer: `L3`
- Parent system: `KAFIL-SYS-DOM-003`
- Candidate service: `KAFIL-SVC-KNW-01` (proposed; gate conformance still requires review)
- Source implementation gate: `ALLOWED_WITH_GUARDS`
- Design version: 0.1.0
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source normalized catalogue: `module-catalog/69-module-source-catalog.json` (source blob `a75c1095aa0749667ed08dca7eec02b35791686a`)
- Legacy interface detail: `available`
- Source conflict fields: `name`, `mission`
- Design owner / reviewer: TBD

## 1. Source statements and provenance

| Field | Source-preserved value |
|---|---|
| Source name | Causal Engine |
| Source mission | کشف روابط علّی و حذف مخدوش‌گر |
| Source algorithm/stack | PC + FCI + Do-Calculus |
| Source target | < 30s (source target; unverified) |
| Source implementation boundary | ALLOWED_WITH_GUARDS — Produce candidate structural causal models for aggregate economic, institutional and infrastructure relationships from governed temporal datasets; distinguish discovery, identification and causal interpretation. |

Source discrepancies are retained in `traceability/module-source-discrepancies.csv` where present. Source targets are not measured SLI/SLOs. Source labels are not approved acceptance criteria.

## 2. Purpose, approved scope and constraints

**Purpose:** Produce candidate structural causal models for aggregate economic, institutional and infrastructure relationships from governed temporal datasets; distinguish discovery, identification and causal interpretation.

**Mandatory controls:** purpose-bound data access, verified provenance, least privilege, minimization, schema validation, immutable version lineage, audit, bounded resource quotas, HOLD/STOP and accountable human review where output is consequential.

**Explicit exclusions:** any source capability outside the recorded implementation gate; personal targeting/profiling; covert collection; autonomous consequential decisions; external actuation; policy bypass; unapproved cross-border transfer; treating model-generated output as fact. For defensive-only scope, no activity beyond the written authorization charter is permitted.

## 3. Functional specification

| Function | Responsibility | Trigger | Inputs | Outputs | Preconditions / postconditions |
|---|---|---|---|---|---|
| F01 Intake and scope | Validate request, actor, purpose and exact input versions. | Authorized request / scheduled batch | Time-Series + KG | Validated input manifest or HOLD | Policy, source rights and schema must be valid; no processing on UNKNOWN scope. |
| F02 Core processing | Execute the bounded method described below. | Validated manifest | Pinned data/method/model version | Candidate result and diagnostics | All assumptions recorded; reproducible where feasible. |
| F03 Quality / uncertainty | Check quality, stability, limits and completeness. | Candidate result | Result + validation profile | Quality/uncertainty record | Failed validation cannot be labelled complete. |
| F04 Product assembly | Bind evidence, method, lineage and control receipt. | Quality-passed candidate | Results, provenance, policy receipt | Versioned candidate product | Missing mandatory lineage blocks publication. |
| F05 Review / publication | Route to reviewer or publish only approved low-risk product. | Candidate product | Exact digest and review rules | Published reference or HOLD | Human authorization is mandatory wherever policy or output risk requires it. |

## 4. Internal component structure

| Component ID | Component | Responsibility | State / storage | Failure boundary |
|---|---|---|---|---|
| `CAE-C01` | Temporal Dataset Binder | Bind immutable series, entity/variable definitions, units, temporal grain and lineage. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `CAE-C02` | Variable Quality & Missingness Analyzer | Assess missingness, lags, measurement changes, selection bias and temporal comparability. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `CAE-C03` | Causal Structure Candidate Builder | Run approved constraint-based discovery profiles and record assumptions/conditional-independence diagnostics. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `CAE-C04` | Identification & Confounder Review | Record confounders, instruments where justified, identifiability and sensitivity limits. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `CAE-C05` | SCM Registry Adapter | Publish versioned candidate graphs with evidence and independent-review status. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |

## 5. Input/output contracts

**Source-preserved input labels**
- `Time-Series + KG` — source-imported label; precise schema/semantics still require owner validation.

**Source-preserved output labels**
- `Structural Causal Model` — source-imported label; type, grain, precision and acceptance status require validation.

**Derived envelope requirements (not source facts):** every input carries stable ID/version/digest, producer/owner, schema version, observation/effective time, provenance, classification, purpose, retention, quality and uncertainty metadata. Every output carries product/run ID, input digest set, method/model/prompt version where relevant, parameter manifest, created-at time, quality state, uncertainty, limitations, policy receipt and review status. Exact schemas remain TBD until producer/consumer owners approve them.

## 6. Processing and algorithm architecture

Use PC/FCI-style structure discovery only as candidate generation; Do-calculus applies only when causal assumptions and graph identification conditions are explicit. Separate correlation, discovered graph, identified estimand and validated causal effect. Include bootstrap/stability diagnostics, alternative graph sets and sensitivity to latent confounding. Never treat a graph as proof.

Processing stages: (1) authorize and bind immutable inputs; (2) validate source, units, temporal semantics and quality; (3) construct a reproducible input snapshot; (4) execute the approved method profile; (5) evaluate robustness and uncertainty; (6) assemble provenance-bearing output; (7) route for human review/publication. A source algorithm name is a candidate method label, not a mandated implementation or performance result.

## 7. Data model, lifecycle and invariants

- Candidate records: `KAFIL-MOD-L3-002-Run`, `KAFIL-MOD-L3-002-InputManifest`, `KAFIL-MOD-L3-002-Result`, `KAFIL-MOD-L3-002-EvidenceRef`, `KAFIL-MOD-L3-002-QualityReport`, `KAFIL-MOD-L3-002-PublicationReceipt`.
- Lifecycle: `DATA_BOUND → QUALITY_ASSESSED → STRUCTURE_CANDIDATES → IDENTIFICATION_REVIEW → SENSITIVITY_CHECKED → HUMAN_VALIDATION → PUBLISHED / INCONCLUSIVE / HELD`.
- Invariants: exact source/model/method versions are immutable per run; every output is traceable; retry cannot duplicate a publication; rejected/held runs remain auditable; UNKNOWN is never converted to PASS.
- Idempotency: stable request/run key and input digest; duplicate request returns prior receipt.
- Consistency: run state is authoritative inside this module context; output publication uses durable outbox; no distributed transaction across systems.
- Retention/deletion: SYS-PLT-003 policy and data owner determine retention; derived data follows lineage and legal-hold propagation.
- Replay: only from same authorized snapshot and pinned execution manifest; changed data/model creates a new run/version.

## 8. Interfaces and dependencies

| Interface | Producer | Consumer | Contract | Protocol | Authorization | Error / recovery |
|---|---|---|---|---|---|---|
| IF-01 Input | Parent system/data product | F0 / module intake | Approved input manifest | NOT_SELECTED | SYS-PLT-002/003 PDP + PEP | Invalid/stale => HOLD; no fallback source. |
| IF-02 Model/method | SYS-PLT-004 or approved method catalogue | Core processor | Immutable approved method/model ref | NOT_SELECTED | Intended-use and scope checked | Revoked/expired => stop. |
| IF-03 Result | Core processor | Quality evaluator | Typed candidate result + diagnostics | Internal logical | Workload identity | Partial/malformed => INCOMPLETE. |
| IF-04 Publication | Module output adapter | SYS-PLT-001 F0 / parent consumer | Versioned product/event candidate | NOT_SELECTED | Product owner, purpose, class, recipient and policy checked | Durable outbox; retry idempotently. |
| IF-05 Review | Module | SYS-DOM-004 / SYS-DOM-007 | Review package + exact digest | NOT_SELECTED | Authorized reviewer / separation of duties | No reviewer/quorum => HOLD. |

Dependencies: parent logical system `KAFIL-SYS-DOM-003`; proposed service `KAFIL-SVC-KNW-01`; SYS-PLT-001 F0; SYS-PLT-002 identity/trust; SYS-PLT-003 governance/privacy; SYS-PLT-004 where model artefacts are used; SYS-PLT-006 runtime/observability. No direct database coupling.

## 9. Security, privacy and safety

- Gate `ALLOWED_WITH_GUARDS` is binding. A service cannot widen it.
- All reads, compute, model loading, publication and export must be purpose- and classification-authorized.
- Untrusted text and model output cannot create authority, policy, schema or approval.
- Minimize fields and resolution; default to aggregate outputs and suppression where small cohorts or re-identification risk arise.
- Audit decision metadata, versions and digests; do not log secrets or raw sensitive payloads by default.
- Fail closed to HOLD/DENY for stale policy, unknown class, missing source rights, invalid integrity or scope drift.
- Human review is required for disputed/low-confidence/high-impact outputs.
- Aggregate system/economic variables only; no individual treatment effect, targeting or person-level causal profiling. Counterfactual or intervention estimates are advisory and bounded to lawful policy/resilience analysis.

## 10. Resource and deployment profile

- Deployment intent: on-premises KAFIL runtime; logical deployment only, no host/product choice.
- Execution: bounded batch or asynchronous job by default; streaming only after measured freshness requirement and approved backpressure design.
- CPU/RAM/storage/network/accelerator: TBD from representative workload; no hardware is selected.
- Edge execution: NOT_ASSUMED; central-only unless a separate site-bound release and approved offline lease authorize a minimized profile.
- Source target `< 30s (source target; unverified)` is preserved as a source claim and is **not** a proposed or measured SLO. Availability, latency, throughput and recovery objectives require owner-approved workload definitions and benchmarks.
- Observability: run state, queue age, resource usage, quality state, error class and lineage completeness; payload minimized.

## 11. Verification plan

| Test ID | Objective | Method | Expected result | Status |
|---|---|---|---|---|
| KAFIL-MOD-L3-002-VV-01 | Gate and purpose enforcement | Negative authorization tests | Out-of-scope requests never execute. | NOT_RUN |
| KAFIL-MOD-L3-002-VV-02 | Input contract integrity | Schema/digest/provenance tests | Invalid/stale input is rejected or held. | NOT_RUN |
| KAFIL-MOD-L3-002-VV-03 | Method correctness | Golden datasets / benchmark cases | Reproducible outputs within owner-approved criteria. | NOT_RUN |
| KAFIL-MOD-L3-002-VV-04 | Uncertainty and edge cases | Missingness, drift, contradictory evidence and sensitivity tests | Uncertainty/limitations exposed; no false PASS. | NOT_RUN |
| KAFIL-MOD-L3-002-VV-05 | Failure and recovery | Duplicate, timeout, process restart and outbox replay | No duplicate side effect or silent data loss. | NOT_RUN |
| KAFIL-MOD-L3-002-VV-06 | Human review and traceability | Challenge/reject/hold and audit replay | Exact result version and authority remain traceable. | NOT_RUN |

## 12. Traceability and unresolved decisions

- Parent system: `KAFIL-SYS-DOM-003`; candidate service: `KAFIL-SVC-KNW-01`.
- Source: `module-catalog/69-module-source-catalog.json`; enriched I/O status: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`.
- Source discrepancy fields: name, mission; do not overwrite source values during normalization.
- Candidate engineering requirement: `KAFIL-ENGREQ-L3-002-01` (to be reconciled with canonical requirements register; not yet approved).
- SysML structural element: `KAFIL_KAFIL_MOD_L3_002` (to be added to layer-specific module structure package).
- Open decisions: schema and data owner; exact quality thresholds; method/model qualification; reviewer/RACI; resource profile; protocol; source conflict disposition.
- Approval: none recorded. Design remains a draft pending System Owner, data owner, domain and security review.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L3_002_Internal_Architecture`
- Component type references: `CAE_C01`, `CAE_C02`, `CAE_C03`, `CAE_C04`, `CAE_C05`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `c01` / `CAE_C01` | `c02` / `CAE_C02` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `c02` / `CAE_C02` | `c03` / `CAE_C03` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `c03` / `CAE_C03` | `c04` / `CAE_C04` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `c04` / `CAE_C04` | `c05` / `CAE_C05` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

Each connector binds the component responsibilities described in this module's functional decomposition to explicit SysML producer and consumer ports.

### 14.2 Canonical artifact contract

- Producer: `KAFIL_DataProductOutputPort`; consumer: `KAFIL_DataProductInputPort`.
- Envelope: `KAFILDataEnvelope` with `envelopeId`, `schemaVersion`, `payloadReference`, `classification`, `purpose`, `correlationId` and `provenanceReference`.
- Domain payload schema is owned by the parent system and must be bound to the canonical schema catalogue before implementation.
- The envelope is not an authorization token; identity, operation authorization and purpose checks remain governed dependencies.

### 14.3 Transaction, state and recovery semantics

Each hand-off is a versioned artifact boundary, not shared mutable state. The producer commits its owned artifact and publication intent atomically where an outbox is used; consumers deduplicate by stable envelope/correlation identity and record the consumed version. Failed validation is quarantined or rejected with a reason reference. Transient failure permits bounded retry; replay must be idempotent. Unknown authority, stale policy, integrity mismatch or missing provenance transitions to `HOLD`, never `PUBLISHED`.

### 14.4 Security and quality controls

- Least-privilege identity and purpose-bound authorization at ingress and privileged operations.
- Classification and minimization before downstream propagation.
- Immutable provenance references and reproducible component/method versions.
- Correlated audit/telemetry with payload redaction and bounded retention.
- Schema compatibility, temporal validity, data quality and uncertainty checks.
- Human approval where required by the parent system or module gate.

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

