# KAFIL-MOD-L3-001 — Hypothesis Generator

- Canonical module ID: `KAFIL-MOD-L3-001`
- Original source ID: `M3-A`
- Layer: `L3`
- Parent system: `KAFIL-SYS-DOM-003`
- Candidate service: `KAFIL-SVC-KNW-01` (proposed; gate conformance still requires review)
- Source implementation gate: `ALLOWED_WITH_GUARDS`
- Design version: 0.1.0
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source normalized catalogue: `module-catalog/69-module-source-catalog.json` (source blob `a75c1095aa0749667ed08dca7eec02b35791686a`)
- Legacy interface detail: `available`
- Source conflict fields: `name`, `mission`, `algorithm`
- Design owner / reviewer: TBD

## 1. Source statements and provenance

| Field | Source-preserved value |
|---|---|
| Source name | Hypothesis Generator |
| Source mission | تولید فرضیه از مشاهدات |
| Source algorithm/stack | Abduction + LLM + KG Grounding |
| Source target | < 10s (source target; unverified) |
| Source implementation boundary | ALLOWED_WITH_GUARDS — Generate candidate, falsifiable hypotheses from authorized aggregate observations and evidence graphs. Rank by evidence support, uncertainty and review priority—not by people, targets or recommended actions. |

Source discrepancies are retained in `traceability/module-source-discrepancies.csv` where present. Source targets are not measured SLI/SLOs. Source labels are not approved acceptance criteria.

## 2. Purpose, approved scope and constraints

**Purpose:** Generate candidate, falsifiable hypotheses from authorized aggregate observations and evidence graphs. Rank by evidence support, uncertainty and review priority—not by people, targets or recommended actions.

**Mandatory controls:** purpose-bound data access, verified provenance, least privilege, minimization, schema validation, immutable version lineage, audit, bounded resource quotas, HOLD/STOP and accountable human review where output is consequential.

**Explicit exclusions:** any source capability outside the recorded implementation gate; personal targeting/profiling; covert collection; autonomous consequential decisions; external actuation; policy bypass; unapproved cross-border transfer; treating model-generated output as fact. For defensive-only scope, no activity beyond the written authorization charter is permitted.

## 3. Functional specification

| Function | Responsibility | Trigger | Inputs | Outputs | Preconditions / postconditions |
|---|---|---|---|---|---|
| F01 Intake and scope | Validate request, actor, purpose and exact input versions. | Authorized request / scheduled batch | COP Anomalies | Validated input manifest or HOLD | Policy, source rights and schema must be valid; no processing on UNKNOWN scope. |
| F02 Core processing | Execute the bounded method described below. | Validated manifest | Pinned data/method/model version | Candidate result and diagnostics | All assumptions recorded; reproducible where feasible. |
| F03 Quality / uncertainty | Check quality, stability, limits and completeness. | Candidate result | Result + validation profile | Quality/uncertainty record | Failed validation cannot be labelled complete. |
| F04 Product assembly | Bind evidence, method, lineage and control receipt. | Quality-passed candidate | Results, provenance, policy receipt | Versioned candidate product | Missing mandatory lineage blocks publication. |
| F05 Review / publication | Route to reviewer or publish only approved low-risk product. | Candidate product | Exact digest and review rules | Published reference or HOLD | Human authorization is mandatory wherever policy or output risk requires it. |

## 4. Internal component structure

| Component ID | Component | Responsibility | State / storage | Failure boundary |
|---|---|---|---|---|
| `HYP-C01` | Observation Intake | Validate anomaly/evidence references, schema, source time, provenance and purpose. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `HYP-C02` | Context Grounder | Resolve only approved graph and aggregate context versions; expose missing/contradictory links. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `HYP-C03` | Hypothesis Candidate Generator | Generate multiple candidate explanations from bounded templates and approved language models. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `HYP-C04` | Evidence Support Evaluator | Attach supporting/refuting evidence, confidence limits and alternative explanations. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |
| `HYP-C05` | Human Review Publisher | Create versioned hypothesis packages for analyst review; never auto-promote a hypothesis to fact. | Component-owned versioned state; no cross-context writes. | Invalid input/result => quarantine this module run. |

## 5. Input/output contracts

**Source-preserved input labels**
- `COP Anomalies` — source-imported label; precise schema/semantics still require owner validation.

**Source-preserved output labels**
- `Ranked Hypotheses + Evidence` — source-imported label; type, grain, precision and acceptance status require validation.

**Derived envelope requirements (not source facts):** every input carries stable ID/version/digest, producer/owner, schema version, observation/effective time, provenance, classification, purpose, retention, quality and uncertainty metadata. Every output carries product/run ID, input digest set, method/model/prompt version where relevant, parameter manifest, created-at time, quality state, uncertainty, limitations, policy receipt and review status. Exact schemas remain TBD until producer/consumer owners approve them.

## 6. Processing and algorithm architecture

Abductive generation over a frozen context snapshot, followed by deterministic evidence-reference checks and calibrated support scoring. LLM output is untrusted candidate text. Use pinned model/prompt/graph versions, structured output schema, sampling parameters and reproducibility manifest. A rank is review ordering only, not an action priority or truth probability unless calibrated and validated.

Processing stages: (1) authorize and bind immutable inputs; (2) validate source, units, temporal semantics and quality; (3) construct a reproducible input snapshot; (4) execute the approved method profile; (5) evaluate robustness and uncertainty; (6) assemble provenance-bearing output; (7) route for human review/publication. A source algorithm name is a candidate method label, not a mandated implementation or performance result.

## 7. Data model, lifecycle and invariants

- Candidate records: `KAFIL-MOD-L3-001-Run`, `KAFIL-MOD-L3-001-InputManifest`, `KAFIL-MOD-L3-001-Result`, `KAFIL-MOD-L3-001-EvidenceRef`, `KAFIL-MOD-L3-001-QualityReport`, `KAFIL-MOD-L3-001-PublicationReceipt`.
- Lifecycle: `RECEIVED → VALIDATED → CONTEXT_BOUND → GENERATED → EVIDENCE_CHECKED → HUMAN_REVIEW → ACCEPTED_AS_HYPOTHESIS / REJECTED / HELD / EXPIRED`.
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
- Authorized, purpose-limited, aggregate/non-personal observation scope. No person-level profiling, target ranking, influence or coercive recommendations. Model outputs are advisory and must remain distinguishable from source evidence.

## 10. Resource and deployment profile

- Deployment intent: on-premises KAFIL runtime; logical deployment only, no host/product choice.
- Execution: bounded batch or asynchronous job by default; streaming only after measured freshness requirement and approved backpressure design.
- CPU/RAM/storage/network/accelerator: TBD from representative workload; no hardware is selected.
- Edge execution: NOT_ASSUMED; central-only unless a separate site-bound release and approved offline lease authorize a minimized profile.
- Source target `< 10s (source target; unverified)` is preserved as a source claim and is **not** a proposed or measured SLO. Availability, latency, throughput and recovery objectives require owner-approved workload definitions and benchmarks.
- Observability: run state, queue age, resource usage, quality state, error class and lineage completeness; payload minimized.

## 11. Verification plan

| Test ID | Objective | Method | Expected result | Status |
|---|---|---|---|---|
| KAFIL-MOD-L3-001-VV-01 | Gate and purpose enforcement | Negative authorization tests | Out-of-scope requests never execute. | NOT_RUN |
| KAFIL-MOD-L3-001-VV-02 | Input contract integrity | Schema/digest/provenance tests | Invalid/stale input is rejected or held. | NOT_RUN |
| KAFIL-MOD-L3-001-VV-03 | Method correctness | Golden datasets / benchmark cases | Reproducible outputs within owner-approved criteria. | NOT_RUN |
| KAFIL-MOD-L3-001-VV-04 | Uncertainty and edge cases | Missingness, drift, contradictory evidence and sensitivity tests | Uncertainty/limitations exposed; no false PASS. | NOT_RUN |
| KAFIL-MOD-L3-001-VV-05 | Failure and recovery | Duplicate, timeout, process restart and outbox replay | No duplicate side effect or silent data loss. | NOT_RUN |
| KAFIL-MOD-L3-001-VV-06 | Human review and traceability | Challenge/reject/hold and audit replay | Exact result version and authority remain traceable. | NOT_RUN |

## 12. Traceability and unresolved decisions

- Parent system: `KAFIL-SYS-DOM-003`; candidate service: `KAFIL-SVC-KNW-01`.
- Source: `module-catalog/69-module-source-catalog.json`; enriched I/O status: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`.
- Source discrepancy fields: name, mission, algorithm; do not overwrite source values during normalization.
- Candidate engineering requirement: `KAFIL-ENGREQ-L3-001-01` (to be reconciled with canonical requirements register; not yet approved).
- SysML structural element: `KAFIL_KAFIL_MOD_L3_001` (to be added to layer-specific module structure package).
- Open decisions: schema and data owner; exact quality thresholds; method/model qualification; reviewer/RACI; resource profile; protocol; source conflict disposition.
- Approval: none recorded. Design remains a draft pending System Owner, data owner, domain and security review.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L3_001_Internal_Architecture`
- Component type references in this module: `HYP_C01`, `HYP_C02`, `HYP_C03`, `HYP_C04`, `HYP_C05`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `c01` / `HYP_C01` | `c02` / `HYP_C02` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `c02` / `HYP_C02` | `c03` / `HYP_C03` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `c03` / `HYP_C03` | `c04` / `HYP_C04` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `c04` / `HYP_C04` | `c05` / `HYP_C05` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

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

