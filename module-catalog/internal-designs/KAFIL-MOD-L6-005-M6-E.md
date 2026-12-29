# KAFIL-MOD-L6-005 — MARL Engine

- Canonical module ID: `KAFIL-MOD-L6-005`
- Original source ID: `M6-E`
- Layer: L6
- Parent system: `KAFIL-SYS-DOM-006`
- Candidate service: module register; proposed only
- Implementation gate: `GUARDED_HIGH_LEVEL`
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source I/O detail: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`
- Source conflict fields: name, mission, algorithm, target

## 1. Source provenance

| Field | Source-preserved value |
|---|---|
| Name | MARL Engine |
| Mission | موتور یادگیری چندعاملی |
| Algorithm/stack | MADDPG / QMIX / PPO Self-Play |
| Source target | Async training (source target; unverified) |

Source values and conflict fields remain preserved in the catalogues. Source target is not a measured performance/SLO result. Source algorithm is a candidate method, not a technology mandate.

## 2. Purpose and operating boundary

Evaluate cooperative, non-actuating multi-agent simulation policies for aggregate service continuity, resource sharing and resilience experiments. The source phrase self-play and learned policy weights are narrowed to sandboxed cooperative simulations; no real-world policy deployment.

GUARDED_HIGH_LEVEL: no rival/ally/target adversarial gameplay, coercive strategies, exploit learning, sanctions evasion or real-world actuation. Synthetic abstract service/sector agents only; human approval for every experiment.

The module runs only in the governed simulation boundary. A simulation result is not an operational command, approval or fact about the real world.

## 3. Functional decomposition

| Function | Responsibility | Input | Output | Guard |
|---|---|---|---|---|
| F01 | Bind approved model, dataset, scenario and run scope. | Immutable refs + authorization receipt | Run manifest | Model/purpose/scope validated. |
| F02 | Validate input schema, unit, time, assumptions and quality. | Run manifest | Validated simulation input | Inconsistent or stale data => HOLD. |
| F03 | Execute bounded model/method. | Pinned model/parameters/seed | Candidate outputs | Sandbox, quotas and no-egress default. |
| F04 | Evaluate numerical/model quality. | Candidate outputs | Diagnostics and uncertainty | Incomplete/unvalidated output not marked PASS. |
| F05 | Publish reproducible result. | Output + lineage + review | Immutable result ref | Human review when required; no external actuation. |

## 4. Internal component structure

| Component | Responsibility | Owned state | Failure boundary |
|---|---|---|---|
| `MARL-C01` — Sandbox Experiment Charter | Record authorized purpose, synthetic agents, environment and explicit non-actuation boundary. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `MARL-C02` — Cooperative Agent/Action Schema | Define aggregate service or sector agents and bounded, non-coercive action vocabulary. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `MARL-C03` — Reward & Constraint Registry | Version reward components, hard safety constraints and multi-objective fairness criteria. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `MARL-C04` — Training & Evaluation Orchestrator | Run deterministic-seed experiments in isolated simulation with bounded budgets. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `MARL-C05` — Policy Evaluation & Candidate Export | Evaluate stability, constraint satisfaction and generalization; export research artifact only. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |

## 5. Inputs and outputs

**Source input labels**
- `Reward Shaping` — exact schema, unit, temporal semantics, provenance and authorized source need validation.
- `Twin` — exact schema, unit, temporal semantics, provenance and authorized source need validation.

**Source output labels**
- `Learned Policy Weights` — output grain, model authority and validation status need confirmation.

All contracts carry stable IDs, schema/version/digest, units, time window, source owner, classification, purpose, model version, parameters, seed, runtime profile, uncertainty and validation status. Derived contracts must be approved by source/product owners.

## 6. Model and execution architecture

Use MARL only for cooperative aggregate resilience experiments under explicit hard constraints. Reward shaping is versioned and reviewed for proxy failures, reward hacking, unfair distribution and unsafe emergent behaviour. Compare to non-learning baselines and retain full training/evaluation seeds. Candidate weights are not production policies and cannot be deployed by this module.

Common execution envelope: signed request → approved model and data snapshot → parameter validation → isolated execution → numerical/model diagnostics → immutable result and lineage → review/publication. Model registry authority, release signing and intended-use approval remain with SYS-PLT-004. Calibration candidates are submitted to SYS-PLT-004; no local model promotion is allowed.

## 7. Data model and lifecycle

- Candidate records: `KAFIL-MOD-L6-005-Experiment`, `KAFIL-MOD-L6-005-RunDefinition`, `KAFIL-MOD-L6-005-Run`, `KAFIL-MOD-L6-005-ParameterSet`, `KAFIL-MOD-L6-005-Result`, `KAFIL-MOD-L6-005-ValidationReport`.
- Lifecycle: `DRAFT → VALIDATED → AUTHORIZED → QUEUED → RUNNING → ANALYZED → VALIDATED_RESULT / EXPLORATORY_ONLY / INCOMPLETE / FAILED / CANCELLED`.
- Invariants: every run is pinned to data/model/code/config digest and random seed; output units match contract; no run starts without authorization/resource budget; incomplete output is never labelled complete.
- Idempotency: stable run request ID; retries require deterministic execution or a new run ID.
- Consistency: run aggregate owns status and result manifest; artifact store stores immutable payloads; publish by durable outbox.
- Reproducibility: capture environment, engine build, solver, precision, dependencies, seeds and parameter files.
- Retention: governance policy and model/data owners; no indefinite raw source duplication.

## 8. Interfaces and dependencies

| Interface | Producer | Consumer | Contract | Transport | Auth / failure |
|---|---|---|---|---|---|
| IF-01 | SYS-DOM-002/003/005 | Module | AggregateDataSnapshot / ScenarioRef | NOT_SELECTED | Product read grant; invalid digest => HOLD. |
| IF-02 | SYS-PLT-004 | Module | ApprovedModelReleaseRef | NOT_SELECTED | Signed/versioned intended use; revoked => reject. |
| IF-03 | SYS-DOM-005 | Module | SimulationRunRequest | NOT_SELECTED | Approved purpose and human context; idempotent. |
| IF-04 | Module | SYS-DOM-005/003 | SimulationResultRef | NOT_SELECTED | Complete result only; lineage/quality attached. |
| IF-05 | Module | SYS-PLT-004 | CalibratedModelCandidateRef (where applicable) | NOT_SELECTED | Candidate only; central review and release. |

Dependencies: `KAFIL-SYS-DOM-006`; SYS-PLT-001 F0; SYS-PLT-002 identity/authorization; SYS-PLT-003 governance/privacy; SYS-PLT-004 model governance; SYS-PLT-006 runtime and isolated execution. No external actuation path.

## 9. Security, safety and governance

- Simulation datasets and model uses are authorized for exact purpose and scenario scope.
- Aggregate/system-level representation only; no identifiable people, target lists or operational deployment.
- Engine runs are sandboxed, quota-bounded and no-egress by default; cancellation and STOP controls are independent of solver progress.
- Source model outputs are untrusted until schema, completeness, numerical and validation checks pass.
- Model cards, intended use, evaluation, uncertainty and limitations accompany results.
- Policy expiry, model revocation, data-rights expiry or integrity failure causes HOLD/STOP and preserves run evidence.
- GUARDED_HIGH_LEVEL: no rival/ally/target adversarial gameplay, coercive strategies, exploit learning, sanctions evasion or real-world actuation. Synthetic abstract service/sector agents only; human approval for every experiment.

## 10. Resource and deployment profile

On-premises simulation platform intent; no specific compute framework, GPU, accelerator, scheduler, database or numerical solver is selected. CPU/RAM/GPU, node count, parallelism, storage and runtime targets are TBD pending benchmark with representative workloads. Source target `Async training (source target; unverified)` is not an accepted SLA. No Edge execution is assumed; any Edge model requires separate signed site release and bounded purpose approval.

## 11. Verification plan

| Test | Objective | Method | Status |
|---|---|---|---|
| KAFIL-MOD-L6-005-VV-01 | Gate/purpose enforcement | Negative scope and authorization tests | NOT_RUN |
| KAFIL-MOD-L6-005-VV-02 | Numerical correctness | Analytic/golden/reference cases and convergence tests | NOT_RUN |
| KAFIL-MOD-L6-005-VV-03 | Reproducibility | Re-run same immutable manifest and seed | NOT_RUN |
| KAFIL-MOD-L6-005-VV-04 | Sensitivity and uncertainty | Parameter, data-gap, drift and alternative-model tests | NOT_RUN |
| KAFIL-MOD-L6-005-VV-05 | Safety and resource bounds | Sandbox, no-egress, timeout, quota and STOP tests | NOT_RUN |
| KAFIL-MOD-L6-005-VV-06 | Publication integrity | Digest, provenance, revocation and idempotency tests | NOT_RUN |

## 12. Traceability and open decisions

- Parent system: `KAFIL-SYS-DOM-006`; candidate service mapping remains provisional.
- Source I/O status: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`; source conflicts: name, mission, algorithm, target.
- Candidate engineering requirement: `KAFIL-ENGREQ-L6-005-01` (reconcile with approved requirements register).
- SysML trace: `KAFIL_KAFIL_MOD_L6_005` to be linked to simulation structural/behavioral model.
- Open: canonical dataset schemas, aggregation levels, model owner, parameter authority, solver selection, validation/acceptance thresholds, resource envelope, recovery objective, privacy review and RACI.
- Approval: none recorded; design remains a draft.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L6_005_Internal_Architecture`
- Component type references: `MARL_C01`, `MARL_C02`, `MARL_C03`, `MARL_C04`, `MARL_C05`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `c01` / `MARL_C01` | `c02` / `MARL_C02` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `c02` / `MARL_C02` | `c03` / `MARL_C03` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `c03` / `MARL_C03` | `c04` / `MARL_C04` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `c04` / `MARL_C04` | `c05` / `MARL_C05` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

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

