# KAFIL-MOD-L6-008 — Network Simulation

- Source ID: `M6-H`; Layer: L6
- Parent: `KAFIL-SYS-DOM-006`; candidate service: `KAFIL-SVC-SIM-04`
- Implementation gate: `GUARDED_HIGH_LEVEL`
- Design status: `PROPOSED_INTERNAL_DESIGN_DRAFT`; version: 0.1.0
- Technology / verification: `NOT_SELECTED / NOT_RUN`
- Source provenance: `LogicGuard/kafil.arch` / `src/engine/deliveryDocumentData.ts` / blob `a75c1095aa0749667ed08dca7eec02b35791686a`

## 1. Source record (not an approved specification)

**Mission:** شبیه‌سازی شبکه مالی و تجاری (۱۰⁵–۱۰⁷ گره)

**Algorithm/stack statement (source claim only):** PyTorch Geometric Simulation

**Legacy source I/O:** NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE
- Inputs: UNKNOWN — not recovered
- Outputs: UNKNOWN — not recovered

Source conflicts preserved: None listed; reconciliation still required.. No source method, target or quantitative claim is approved by this draft.

## 2. Bounded purpose and explicit exclusions

System-level simulation for nonviolent economic, enterprise, infrastructure and service-continuity resilience analysis. Use aggregate variables and synthetic or aggregate actor classes only. Disclose assumptions, calibration, temporal semantics, uncertainty, sensitivity and model limitations.

Prohibited: personal profiling; individual or target ranking; tactical or operational optimization; disruption, coercion or deprivation optimization; instructions for circumventing sanctions, financial controls or export restrictions; live actuation; and treating simulated outputs as authorization.

## 3. Logical processing design

| Stage | Responsibility | Required evidence | Output |
|---|---|---|---|
| Scope gate | Bind approved scenario, data purpose, classification and model intended use | Authorization and purpose decision | Run eligible / HOLD |
| Model/data gate | Resolve exact model/twin/dataset versions, variable semantics, time units and provenance | Model card, data readiness, calibration state | Immutable run manifest |
| Simulation | Execute the source-stated candidate method only after separate method/model approval | Approved parameters, synthetic/aggregate fixture, environment | Run output or explicit failure |
| Assurance | Validate stability, convergence, sensitivity, calibration and uncertainty | Independent validation fixtures | Validation report |
| Publication | Package aggregate output and limitations for human review | Review receipt and destination policy | Immutable result package or HOLD |

## 4. Internal components

| Component ID | Component | Responsibility |
|---|---|---|
| KAFIL-MOD-L6-008-C01 | Aggregate Network Snapshot Binder | Bind scope and exact versioned references |
| KAFIL-MOD-L6-008-C02 | Topology/Capacity Model Registry | Validate variables, units, temporal semantics and input quality |
| KAFIL-MOD-L6-008-C03 | Network Resilience Simulator | Execute bounded aggregate simulation |
| KAFIL-MOD-L6-008-C04 | Bottleneck Sensitivity & Recovery Analyzer | Validate uncertainty, stability, sensitivity and safe scope |
| KAFIL-MOD-L6-008-C05 | Network Resilience Report | Publish versioned result with provenance and limitations |

These are logical components, not deployable services or selected technologies.

## 5. Data and state

Proposed records: `SimulationRequest`, `ScenarioSnapshot`, `ModelVersionRef`, `DatasetSnapshotRef`, `ParameterSet`, `SimulationRun`, `ValidationReport`, `ResultPackage`.

Lifecycle: `DRAFT → SCOPE_VALIDATED → MODEL_DATA_VALIDATED → QUEUED → RUNNING → VALIDATING → REVIEW_REQUIRED → RELEASED`; alternative states: `HOLD`, `FAILED`, `CANCELLED`, `NOT_IDENTIFIED`, `REJECTED`.

Invariants:
- Exact input/model/code/environment versions are immutable for each run.
- A missing calibration/identification/positivity/coverage condition produces explicit HOLD or NOT_IDENTIFIED, never a fabricated numeric estimate.
- Output granularity remains aggregate; synthetic actor models are not mapped back to named people.
- Simulation cannot invoke operational systems or change real-world state.

## 6. Interfaces

| ID | Producer | Consumer | Intent | Status |
|---|---|---|---|---|
| KAFIL-MOD-L6-008-IF-01 | SYS-DOM-005 / approved analyst | This module | Bounded scenario/run request | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L6-008-IF-02 | SYS-DOM-002 / SYS-DOM-003 | This module | Governed aggregate data and evidence refs | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L6-008-IF-03 | SYS-PLT-004 / SYS-PLT-003 | This module | Exact model, method and purpose approval | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L6-008-IF-04 | This module | SYS-DOM-005 / SYS-DOM-004 | Validated result package | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L6-008-IF-05 | This module | SYS-PLT-006 / F0 | Minimized audit/telemetry references | LOGICAL_ONLY_NOT_DESIGNED |

No protocol, API, topic or transport is selected. Candidate-service dependency edges remain unclassified pending owner review.

## 7. Security, privacy and safe failure

SYS-PLT-002 authenticates workload/user identity; SYS-PLT-003 authorizes purpose, classification and retention; SYS-PLT-004 approves the exact model and intended use. The module must reject raw personal data unless a separate lawful, privacy-reviewed scope is explicitly accepted; this draft's default operating boundary is aggregate data. All source/retrieved content is untrusted. Quotas, timeouts, deterministic replay, idempotency, HOLD and STOP are mandatory.

## 8. Deployment and resources

On-premises deployment is the platform baseline. This module has no approved runtime placement, accelerator, CPU/memory, storage, concurrency, scaling or SLO. All are `NOT_SELECTED / NOT_MEASURED` until a workload model and technology trade study are approved.

## 9. Verification plan — NOT_RUN

- Scope and authorization negative tests.
- Input schema, unit, time semantics and provenance tests.
- Reproducibility and model/data version binding.
- Aggregate granularity and privacy boundary tests.
- Stability, convergence, calibration, sensitivity and uncertainty tests.
- Fail-closed behavior on unavailable model/policy/data approval.
- No live side effect or action endpoint test.

## 10. Traceability and open decisions

Parent system `KAFIL-SYS-DOM-006`; service `KAFIL-SVC-SIM-04`; canonical/source IDs `KAFIL-MOD-L6-008` / `M6-H`. Requirement allocation is pending WP-80; do not invent requirement links. Source input/output details, method-owner, approved data readiness criteria, exact benchmark fixtures, capacity envelope and deployment zone remain open. System Owner, Domain Owner, AI/ML Governance and Security/Privacy review are required before this draft advances.
