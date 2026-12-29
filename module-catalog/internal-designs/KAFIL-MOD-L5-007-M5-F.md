# KAFIL-MOD-L5-007 — Resource Allocation

- Canonical module ID: `KAFIL-MOD-L5-007`
- Original source ID: `M5-F`
- Layer: L5
- Parent system: `KAFIL-SYS-DOM-005`
- Candidate service: recorded in internal design register; proposed only
- Implementation gate: `GUARDED_HIGH_LEVEL`
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source I/O detail: `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`
- Source conflict fields: none indexed

## 1. Source provenance

| Field | Source value |
|---|---|
| Name | Resource Allocation |
| Mission | طرح‌ریزی تخصیص منابع بین سلول‌ها |
| Algorithm/stack | Convex / MILP Optimization |
| Source target | < 60s |

Conflicting name/mission/algorithm fields remain in the source discrepancy register. Source targets are not accepted SLOs or measured results.

## 2. Purpose, scope and gate

Compare aggregate resource envelopes across approved civilian service-continuity and resilience programmes under explicit budgets, capacity and fairness constraints. The source does not provide detailed I/O contracts; candidate contracts are engineering-derived.

GUARDED_HIGH_LEVEL: no person-level allocation, covert cell tasking, military/tactical resources, coercive prioritization or automatic transfer/expenditure. Use aggregate programme/service categories only.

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
| `RAL-C01` — Resource Catalogue Binder | Bind aggregate resource categories, availability, units, time windows and owner evidence. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `RAL-C02` — Programme Demand Model | Represent approved programme demand as ranges with provenance and uncertainty. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `RAL-C03` — Constraint & Fairness Registry | Load budget, capacity, minimum service, jurisdictional and fairness constraints approved by owners. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `RAL-C04` — Optimization & Scenario Comparator | Solve bounded convex/MILP alternatives and expose infeasibility and trade-offs. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |
| `RAL-C05` — Allocation Proposal Publisher | Publish advisory aggregate allocations with rationale, constraint slack and human approval gates. | Versioned component state only. | Invalid assumptions or non-convergent results => INDETERMINATE. |

## 5. Input/output contracts

**Source input labels**
- Source catalogue provides no I/O contract. Engineering-derived envelope: approved aggregate baselines, decision objectives, scenario drivers/uncertainties, resource envelopes, constraints and provenance.

**Source output labels**
- Source catalogue provides no I/O contract. Engineering-derived envelope: versioned scenario/plan comparison, assumptions, uncertainty, feasibility and limitations for review.

Every contract must carry ID/version/digest, owner, unit, time horizon, source lineage, purpose, classification, missingness, uncertainty and review status. Derived envelopes are not source facts.

## 6. Processing architecture

Optimization is limited to broad budget/capacity and service continuity portfolios. Hard legal and minimum-service constraints are non-compensatory. Display multiple Pareto alternatives and shadow prices; no single objective or hidden weighting. Any final allocation remains a human governance decision.

Common stages: authorization → immutable baseline binding → assumption/constraint validation → scenario/method execution → sensitivity/robustness checks → product and lineage assembly → human review. Model and parameter changes create new versions. No external command channel is provided.

## 7. Data model, lifecycle and invariants

- Candidate records: `KAFIL-MOD-L5-007-PlanningCase`, `KAFIL-MOD-L5-007-InputManifest`, `KAFIL-MOD-L5-007-ScenarioOrPlanSet`, `KAFIL-MOD-L5-007-Run`, `KAFIL-MOD-L5-007-UncertaintyReport`, `KAFIL-MOD-L5-007-ReviewPackage`.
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
| KAFIL-MOD-L5-007-VV-01 | Gate and policy | Restricted scope is rejected | NOT_RUN |
| KAFIL-MOD-L5-007-VV-02 | Data/unit/assumption quality | Invalid units and contradictory constraints fail closed | NOT_RUN |
| KAFIL-MOD-L5-007-VV-03 | Method correctness | Benchmark/golden scenario results reproduced | NOT_RUN |
| KAFIL-MOD-L5-007-VV-04 | Sensitivity/uncertainty | Robustness and parameter sensitivity are exposed | NOT_RUN |
| KAFIL-MOD-L5-007-VV-05 | Recovery/replay | Duplicate runs do not duplicate published effects | NOT_RUN |
| KAFIL-MOD-L5-007-VV-06 | Human control | No external action; exact review version is audited | NOT_RUN |

## 12. Traceability and open decisions

- Parent: `KAFIL-SYS-DOM-005`; candidate service remains as recorded in the source register.
- Source I/O status: `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`; source conflicts: none indexed.
- Candidate engineering requirement: `KAFIL-ENGREQ-L5-007-01` (not yet accepted into canonical requirements).
- SysML trace: `KAFIL_KAFIL_MOD_L5_007` to be incorporated in L5 behavioural/structural package.
- Open decisions: programme/service owner; canonical variable definitions; assumptions and data quality; uncertainty acceptance; scenario taxonomy; criteria; resource workload; interface schemas; reviewer/RACI.
- Approval: none recorded; Draft only.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L5_007_Internal_Architecture`
- Component type references: `RAL_C01`, `RAL_C02`, `RAL_C03`, `RAL_C04`, `RAL_C05`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `c01` / `RAL_C01` | `c02` / `RAL_C02` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `c02` / `RAL_C02` | `c03` / `RAL_C03` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `c03` / `RAL_C03` | `c04` / `RAL_C04` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `c04` / `RAL_C04` | `c05` / `RAL_C05` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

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

