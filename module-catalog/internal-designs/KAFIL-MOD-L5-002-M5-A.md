# KAFIL-MOD-L5-002 — Scenario Generator

- Canonical module ID: `KAFIL-MOD-L5-002`
- Original source ID: `M5-A`
- Layer: L5
- Parent system: `KAFIL-SYS-DOM-005`
- Candidate service: recorded in internal design register; proposed only
- Implementation gate: `GUARDED_HIGH_LEVEL`
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source I/O detail: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`
- Source conflict fields: name, mission, algorithm

## 1. Source provenance

| Field | Source value |
|---|---|
| Name | Scenario Generator |
| Mission | تولید سناریو (کیفی + کمی) |
| Algorithm/stack | Cross-Impact Balance + LLM |
| Source target | < 60s |

Conflicting name/mission/algorithm fields remain in the source discrepancy register. Source targets are not accepted SLOs or measured results.

## 2. Purpose, scope and gate

Generate a small, coherent set of high-level scenarios around a limited set of critical uncertainties, grounded in approved causal/knowledge graphs and explicitly stated assumptions.

GUARDED_HIGH_LEVEL: non-operational civilian/economic resilience and lawful public-policy scope only. No adversarial strategy optimization or scenario-to-action execution.

All design elements are aggregate, high-level and non-actuating. No output is a command. The source gate cannot be widened by a service or consumer.

## 3. Functional requirements

| Function | Description | Input | Output | Control |
|---|---|---|---|---|
| F01 | Bind authorized scope, baseline and approved versions. | Approved request and evidence refs | Immutable input manifest | Policy/owner/scope check. |
| F02 | Normalize variables, units, temporal horizon and constraints. | Input manifest | Validated model input | Reject unit mismatch and hidden assumptions. |
| F03 | Execute scenario/planning method. | Pinned model and parameters | Candidate scenario/plan result | Reproducible seed/config; bounded scope. |
| F04 | Assess robustness and trade-offs. | Candidate results | Uncertainty and feasibility profile | Expose uncertainty; no single hidden score. |
| F05 | Publish for accountable review. | Versioned package | Review product or HOLD | Human decision; no actuation. |

## 4. Internal components

| Component | Responsibility | Owned records | Failure boundary |
|---|---|---|---|
| `SCG-C01` — Uncertainty Selection & Provenance | Bind the approved uncertainty set, graph version and selection rationale. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `SCG-C02` — Cross-Impact Matrix Builder | Define pairwise influence assumptions, direction, strength and evidence status. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `SCG-C03` — Consistency Solver | Find internally consistent combinations and report infeasible assumptions. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `SCG-C04` — Narrative Composer | Generate concise scenario narratives from structured variables; LLM cannot add unbound facts. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `SCG-C05` — Scenario Review & Version Registry | Publish scenario set with comparison, provenance, alternative narratives and review status. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |

## 5. Input/output contracts

**Source input labels**
- `L3 Causal Graph` — schema, unit, owner and source version require validation.

**Source output labels**
- `Scenario Set` — grain, confidence and acceptance criteria require validation.

Every contract must carry ID/version/digest, owner, unit, time horizon, source lineage, purpose, classification, missingness, uncertainty and review status. Derived envelopes are not source facts.

## 6. Processing architecture

Cross-Impact Balance is the primary consistency mechanism. LLM narrative generation is constrained to the structured scenario state and must return source references for factual claims. Record solver constraints and alternatives; never hide scenario selection logic.

Common stages: authorization → immutable baseline binding → assumption/constraint validation → scenario/method execution → sensitivity/robustness checks → product and lineage assembly → human review. Model and parameter changes create new versions. No external command channel is provided.

## 7. Data model, lifecycle and invariants

- Candidate records: `KAFIL-MOD-L5-002-PlanningCase`, `KAFIL-MOD-L5-002-InputManifest`, `KAFIL-MOD-L5-002-ScenarioOrPlanSet`, `KAFIL-MOD-L5-002-Run`, `KAFIL-MOD-L5-002-UncertaintyReport`, `KAFIL-MOD-L5-002-ReviewPackage`.
- Lifecycle: `DRAFT → VALIDATED → AUTHORIZED → RUNNING → ANALYZED → IN_REVIEW → PUBLISHED / HELD / REJECTED / FAILED`.
- Invariants: every result binds exact inputs, method, parameters, seed and model version; scenario assumptions are explicit; all constraints visible; no silent relaxation; UNKNOWN is not PASS.
- Idempotency: stable run ID and input digest; outbox publication is replay-safe.
- Consistency: module run state is authoritative only within its domain; cross-context references are immutable IDs/versions.
- Retention: governance and data-owner policy; lineage must remain auditable after source retention expiry where lawful.

## 8. Interfaces and dependencies

| Interface | Producer | Consumer | Contract | Transport | Auth / failure |
|---|---|---|---|---|---|
| IF-01 | SYS-DOM-003 / SYS-DOM-004 | Module | Evidence, objective, option and assumption refs | NOT_SELECTED | Purpose/grant checked; stale input => HOLD. |
| IF-02 | Module | SYS-DOM-006 | Scenario/parameterized simulation request where applicable | NOT_SELECTED | Exact approved scenario and model scope; idempotent run request. |
| IF-03 | Module | SYS-DOM-004 / SYS-DOM-007 | ReviewPackageRef | NOT_SELECTED | Human workflow; no automatic execution. |
| IF-04 | Module | SYS-PLT-001 F0 | Versioned product candidate | NOT_SELECTED | Product owner/classification/purpose checked; durable outbox. |

Dependencies: `KAFIL-SYS-DOM-005`; SYS-PLT-001 F0; SYS-PLT-002 identity; SYS-PLT-003 governance; SYS-PLT-004 model approval where ML is used; SYS-PLT-006 runtime. No cross-domain database write.

## 9. Security and governance

- Enforce aggregate/system-level scope and explicit purpose; no person-level or target-specific dimensions.
- Keep assumptions, parameter ranges, model versions and objective/criteria visible and immutable per run.
- No stealth, coercion, adversarial or harmful optimization; no sanctions-evasion recommendations.
- No action dispatch, execution or authority escalation. A planning output requires human review.
- Policy, classification, minimization, retention and data export are centrally governed; stale/unknown policy => HOLD.
- Preserve provenance, uncertainty and alternative explanations; audit model, method and decision versions.

## 10. Resource and deployment profile

On-premises logical execution; batch or asynchronous scenario runs; CPU/GPU, memory, storage and concurrency are TBD pending representative workloads. Source target `< 60s` is not an SLO. No simulation engine, optimization solver, database or deployment unit is selected. Edge execution is not assumed.

## 11. Verification plan

| Test | Objective | Expected evidence | Status |
|---|---|---|---|
| KAFIL-MOD-L5-002-VV-01 | Gate and policy | Restricted scope is rejected | NOT_RUN |
| KAFIL-MOD-L5-002-VV-02 | Data/unit/assumption quality | Invalid units and contradictory constraints fail closed | NOT_RUN |
| KAFIL-MOD-L5-002-VV-03 | Method correctness | Benchmark/golden scenario results reproduced | NOT_RUN |
| KAFIL-MOD-L5-002-VV-04 | Sensitivity/uncertainty | Robustness and parameter sensitivity are exposed | NOT_RUN |
| KAFIL-MOD-L5-002-VV-05 | Recovery/replay | Duplicate runs do not duplicate published effects | NOT_RUN |
| KAFIL-MOD-L5-002-VV-06 | Human control | No external action; exact review version is audited | NOT_RUN |

## 12. Traceability and open decisions

- Parent: `KAFIL-SYS-DOM-005`; candidate service remains as recorded in the source register.
- Source I/O status: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`; source conflicts: name, mission, algorithm.
- Candidate engineering requirement: `KAFIL-ENGREQ-L5-002-01` (not yet accepted into canonical requirements).
- SysML trace: `KAFIL_KAFIL_MOD_L5_002` to be incorporated in L5 behavioural/structural package.
- Open decisions: programme/service owner; canonical variable definitions; assumptions and data quality; uncertainty acceptance; scenario taxonomy; criteria; resource workload; interface schemas; reviewer/RACI.
- Approval: none recorded; Draft only.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L5_002_Internal_Architecture`
- Component type references: `SCG_C01`, `SCG_C02`, `SCG_C03`, `SCG_C04`, `SCG_C05`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `c01` / `SCG_C01` | `c02` / `SCG_C02` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `c02` / `SCG_C02` | `c03` / `SCG_C03` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `c03` / `SCG_C03` | `c04` / `SCG_C04` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `c04` / `SCG_C04` | `c05` / `SCG_C05` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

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

