# KAFIL-MOD-L6-003 — Counterfactual Engine

- Canonical module ID: `KAFIL-MOD-L6-003`
- Original source ID: `M6-C`
- Layer: L6
- Parent system: `KAFIL-SYS-DOM-006`
- Candidate service: module register; proposed only
- Implementation gate: `GUARDED_HIGH_LEVEL`
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source I/O detail: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`
- Source conflict fields: name, mission

## 1. Source provenance

| Field | Source-preserved value |
|---|---|
| Name | Counterfactual Engine |
| Mission | موتور ضدواقع شبیه‌سازی |
| Algorithm/stack | Abduction-Action-Prediction |
| Source target | < 1m (source target; unverified) |

Source values and conflict fields remain preserved in the catalogues. Source target is not a measured performance/SLO result. Source algorithm is a candidate method, not a technology mandate.

## 2. Purpose and operating boundary

Execute model-based counterfactual comparisons for aggregate economic and infrastructure scenarios using reviewed structural causal models and approved historical baselines.

GUARDED_HIGH_LEVEL: aggregate system-level explanatory analysis only. No individual treatment effects, coercive interventions, target-specific strategy, sanctions evasion or action plans.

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
| `CFX-C01` — SCM Release Binder | Verify exact model version, identification statement, validation status and assumptions. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `CFX-C02` — Historical Baseline Snapshot | Bind time-consistent aggregate factual observations and source digests. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `CFX-C03` — Counterfactual Scenario Validator | Check that requested hypothetical variables and ranges are inside approved model scope. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `CFX-C04` — Abduction / Prediction Runner | Compute candidate counterfactual distribution and sensitivity diagnostics. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |
| `CFX-C05` — Counterfactual Result Publisher | Publish observed/counterfactual comparison with uncertainty and caveats. | Versioned run/model evidence within this module only. | Invalid input or numerical failure => INCOMPLETE/FAILED. |

## 5. Inputs and outputs

**Source input labels**
- `SCM` — exact schema, unit, temporal semantics, provenance and authorized source need validation.
- `Historical Trace` — exact schema, unit, temporal semantics, provenance and authorized source need validation.

**Source output labels**
- `Counterfactual Delta` — output grain, model authority and validation status need confirmation.

All contracts carry stable IDs, schema/version/digest, units, time window, source owner, classification, purpose, model version, parameters, seed, runtime profile, uncertainty and validation status. Derived contracts must be approved by source/product owners.

## 6. Model and execution architecture

Implement abduction-action-prediction only when the SCM is identified and reviewed. Distinguish observation from intervention; do not imply that a hypothetical intervention is feasible or recommend its execution. Quantify uncertainty, alternative model structure and unobserved confounding.

Common execution envelope: signed request → approved model and data snapshot → parameter validation → isolated execution → numerical/model diagnostics → immutable result and lineage → review/publication. Model registry authority, release signing and intended-use approval remain with SYS-PLT-004. Calibration candidates are submitted to SYS-PLT-004; no local model promotion is allowed.

## 7. Data model and lifecycle

- Candidate records: `KAFIL-MOD-L6-003-Experiment`, `KAFIL-MOD-L6-003-RunDefinition`, `KAFIL-MOD-L6-003-Run`, `KAFIL-MOD-L6-003-ParameterSet`, `KAFIL-MOD-L6-003-Result`, `KAFIL-MOD-L6-003-ValidationReport`.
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
- GUARDED_HIGH_LEVEL: aggregate system-level explanatory analysis only. No individual treatment effects, coercive interventions, target-specific strategy, sanctions evasion or action plans.

## 10. Resource and deployment profile

On-premises simulation platform intent; no specific compute framework, GPU, accelerator, scheduler, database or numerical solver is selected. CPU/RAM/GPU, node count, parallelism, storage and runtime targets are TBD pending benchmark with representative workloads. Source target `< 1m (source target; unverified)` is not an accepted SLA. No Edge execution is assumed; any Edge model requires separate signed site release and bounded purpose approval.

## 11. Verification plan

| Test | Objective | Method | Status |
|---|---|---|---|
| KAFIL-MOD-L6-003-VV-01 | Gate/purpose enforcement | Negative scope and authorization tests | NOT_RUN |
| KAFIL-MOD-L6-003-VV-02 | Numerical correctness | Analytic/golden/reference cases and convergence tests | NOT_RUN |
| KAFIL-MOD-L6-003-VV-03 | Reproducibility | Re-run same immutable manifest and seed | NOT_RUN |
| KAFIL-MOD-L6-003-VV-04 | Sensitivity and uncertainty | Parameter, data-gap, drift and alternative-model tests | NOT_RUN |
| KAFIL-MOD-L6-003-VV-05 | Safety and resource bounds | Sandbox, no-egress, timeout, quota and STOP tests | NOT_RUN |
| KAFIL-MOD-L6-003-VV-06 | Publication integrity | Digest, provenance, revocation and idempotency tests | NOT_RUN |

## 12. Traceability and open decisions

- Parent system: `KAFIL-SYS-DOM-006`; candidate service mapping remains provisional.
- Source I/O status: `AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE`; source conflicts: name, mission.
- Candidate engineering requirement: `KAFIL-ENGREQ-L6-003-01` (reconcile with approved requirements register).
- SysML trace: `KAFIL_KAFIL_MOD_L6_003` to be linked to simulation structural/behavioral model.
- Open: canonical dataset schemas, aggregation levels, model owner, parameter authority, solver selection, validation/acceptance thresholds, resource envelope, recovery objective, privacy review and RACI.
- Approval: none recorded; design remains a draft.
