# KAFIL Simulation and Scenario Architecture — Modeling Readiness Baseline

- Document ID: `KAFIL-SIM-ARCH-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `PROPOSED_MODELING_BASELINE_PENDING_DOMAIN_REVIEW`
- Scope: SYS-DOM-005 Planning & Resilience Analysis; SYS-DOM-006 Simulation & Digital Twin; SYS-PLT-003 policy/purpose; SYS-PLT-004 model governance; SYS-PLT-006 runtime controls; F0 data/lineage.
- No implementation or deployment is authorized by this design.

## 1. Purpose and boundary

This architecture prepares KAFIL for visual scenario modeling and conceptual simulation. It defines model families, scenario information, parameter provenance, experiments, metrics, result validation and governance. It does not define production services, select simulation software, prescribe compute sizing or authorize live-system action.

Permitted modeling domains are aggregate civilian/economic resilience, business continuity, public-service continuity, lawful aggregate policy/program analysis, and owned/authorized service or infrastructure resilience. Model actors are synthetic classes or aggregate entities. Person-level profiling, target-specific optimization, coercive allocation, sanctions-evasion guidance, disruption sequencing, offensive cyber behavior and external actuation are outside the model boundary.

## 2. Simulation system responsibility

### SYS-DOM-005 — Planning & Resilience Analysis

- PLN-C01 owns ScenarioSet identity, scope, version and lifecycle.
- PLN-C02 owns assumptions, constraints, parameter-set references, units and evidence confidence.
- PLN-C03 owns high-level horizon and backcasting outputs.
- PLN-C04 owns robustness, sensitivity and uncertainty comparison.
- PLN-C05 owns aggregate resource/capacity envelopes.
- PLN-C06 owns high-level milestone and readiness dependency representations.
- PLN-C07 assembles versioned resilience plan packages for human review.

### SYS-DOM-006 — Simulation & Digital Twin

- SIM-C01 owns aggregate twin/model identity, semantic scope and version metadata.
- SIM-C02 binds approved aggregate observations to exact model versions and records calibration/drift evidence.
- SIM-C03 executes aggregate system-dynamics models.
- SIM-C04 executes synthetic aggregate economic agent-class models.
- SIM-C05 evaluates owned/authorized network and service continuity envelopes.
- SIM-C06 evaluates pre-registered aggregate impact/counterfactual estimands and emits NOT_IDENTIFIED when required assumptions fail.
- SIM-C07 orchestrates bounded, reproducible simulation jobs, resource quota and stop conditions.
- SIM-C08 validates structure, calibration, uncertainty, sensitivity and reproducibility; it may withhold output.
- SIM-C09 supports cooperative synthetic aggregate experiments under reviewed nonviolent objectives.

The component registers remain authoritative for exact responsibilities and interface records. Model-family allocations are proposed logical mappings, not new component IDs or implementation units.

## 3. Model family architecture

Six model families are catalogued in `simulation-modeling/model-family-catalog.json`:

1. Aggregate System Dynamics (SIM-C03): stocks, flows, feedback, delays and bounded state trajectories.
2. Aggregate Economic Agent-Class Model (SIM-C04): synthetic sector/institutional classes and aggregate interactions.
3. Owned Network & Service Resilience (SIM-C05): capacity, availability, continuity and recovery envelopes of authorized systems.
4. Aggregate Impact & Counterfactual (SIM-C06): causal estimands only when identification, positivity/support and confounding assumptions are defensible.
5. Cooperative Aggregate Experiment (SIM-C09): synthetic aggregate actors under nonviolent, cooperative or policy-evaluation objectives.
6. Federated Edge Availability & Rejoin (SIM-C05 model profile): aggregate site-class availability, offline leases, queues and synchronization convergence. This is a model profile over existing components, not an additional component or system.

A model family is not an executable artifact. A model version must also specify its intended use, structure, variables, equations/transition rules, parameter set, assumptions, units, data snapshot, calibration evidence, limitations and validation plan.

## 4. Canonical simulation information model

The modeling workspace shall distinguish these versioned entities:

| Entity | Owner | Purpose |
|---|---|---|
| TwinModel / ModelVersion | SYS-DOM-006; release authority SYS-PLT-004 | Model identity, structure, intended use, version, digest and status |
| ScenarioSet / ScenarioVersion | PLN-C01 | Bounded question, scope, horizon, alternatives and lifecycle |
| AssumptionSet | PLN-C02 | Evidence-backed or explicitly expert-assumed premises with confidence and sensitivity flags |
| ConstraintSet | PLN-C02; policy authority SYS-PLT-003 | Legal, ethical, capacity, data and model constraints |
| ParameterSet / ParameterValue | PLN-C02 | Typed values, units, bounds, uncertainty and provenance |
| DatasetSnapshot | Owning data context/F0 catalogue | Immutable data/product versions, lineage, temporal coverage and quality |
| CalibrationRun | SIM-C02 | Fit diagnostics, calibration data, method and drift |
| ExperimentDesign | SYS-DOM-005/006 | Method, replicas, seed strategy, output metrics, stop conditions and preregistration |
| SimulationRunManifest | SIM-C07 | Exact scenario/model/data/parameter/code/environment/policy/quota/seed binding |
| SimulationResult | SIM-C03..09 | Version-bound aggregate outcome, distribution, uncertainty and limitations |
| SimulationValidationReport | SIM-C08 | Gate results, evidence, exceptions and intended-use disposition |
| HumanAcceptanceRecord | SYS-DOM-004/007 | Independent acceptance of exact run/result digest for declared use |

The six v0.1 JSON Schemas under `interfaces/json-schema/*-v0.1.schema.json` define the candidate exchange contracts. The earlier `scenario-set.schema.json`, `simulation-run.schema.json` and `simulation-result.schema.json` remain legacy v1 contracts and do not yet carry the full v0.1 model-governance fields. Do not silently treat the legacy schema as complete.

## 5. Scenario definition and portfolio

A scenario must identify:
- the analytical question and permitted use;
- aggregation level and authorized domain;
- horizon, calendar and time-step;
- baseline snapshot and source lineage;
- assumptions and constraints with owner and confidence;
- typed parameter set and uncertainty representation;
- candidate model-family reference;
- output metrics and their units/definitions;
- stop conditions and prohibited-scope flags;
- policy decision and human review references.

The six initial scenario templates are in `simulation-modeling/scenario-portfolio.csv`: sector supply continuity, essential-service network continuity, public/enterprise service recovery, aggregate economic sensitivity, lawful aggregate policy/program counterfactual evaluation and federated Edge availability/rejoin. They are templates only. No scenario has been approved or parameterized.

## 6. Parameterization and uncertainty

The 25 parameter dimensions in `simulation-modeling/parameter-dimension-register.csv` are a typed inventory, not an assigned value set. Every parameter must record:
- canonical parameter ID and semantic definition;
- numeric/categorical/functional type;
- unit and temporal basis;
- source or expert-assumption provenance;
- baseline and admissible range, when justified;
- uncertainty representation/distribution and rationale;
- owner, review status and affected scenarios;
- sensitivity requirement.

Do not insert a guessed value merely to make a model run. Where data are unavailable, keep the parameter symbolic, run an explicitly qualitative/structural analysis, or classify the scenario as insufficient-data. Separate uncertainty into:
1. **Data uncertainty:** sampling, coverage, measurement error, missingness and source disagreement.
2. **Parameter uncertainty:** uncertain coefficient/range or distribution.
3. **Structural uncertainty:** alternative causal graphs, equations, network representations or boundary assumptions.
4. **Stochastic uncertainty:** randomness intrinsic to the experiment/agent process.

Report uncertainty by source. A single undifferentiated confidence score is not sufficient.

## 7. Experiment design

Six planned campaigns are registered in `simulation-modeling/experiment-campaign-register.csv`. The permitted experiment methods include:
- baseline calibration and validation;
- scenario comparison under fixed, reviewed assumptions;
- local/global sensitivity over approved ranges;
- Monte Carlo or other uncertainty propagation with pre-registered seed strategy;
- non-operational stress and boundary-condition tests;
- counterfactual analysis only with pre-registered estimand and causal identification gates;
- reproducibility reruns against exact source/model/data/parameter digests.

An experiment design must predefine run purpose, model version, data snapshot, parameter set, random seed strategy, replication rationale, output metrics, resource quota and stop conditions. Replicate count and numerical tolerances are owner decisions and are not set in this baseline.

## 8. Model calibration and validity

Before a result can be considered evidence for its intended use:
- verify source quality, lineage, time coverage, units and population/sector scope;
- check mathematical and dimensional consistency;
- compare calibration against independent hold-out evidence where available;
- examine residual structure and model drift;
- test sensitivity to parameters and structural assumptions;
- evaluate extreme/boundary conditions;
- verify reproducibility within explicitly declared tolerance;
- report all model limitations and out-of-scope conditions.

For causal/counterfactual models, predictive accuracy is not proof of causal identification. The estimand, treatment/intervention definition, temporal ordering, confounding assumptions, positivity/support and sensitivity analysis must be reviewed. If identification is not defensible, the result is `NOT_IDENTIFIED`; do not publish a numeric estimate.

## 9. Result and evidence model

A SimulationResult must bind:
- exact ScenarioVersion, ModelVersion and model artifact digest;
- dataset snapshot and transformation digests;
- ParameterSet and experiment design;
- run seed and execution manifest;
- metric IDs, values/distributions and units;
- data/parameter/structural/stochastic uncertainty;
- calibration and identification disposition;
- validation report, limitations and provenance;
- human acceptance record, if published for downstream decision use.

A result can have status `NOT_VALIDATED`, `IN_REVIEW`, `VALIDATED_FOR_INTENDED_USE`, `NOT_IDENTIFIED`, `HOLD` or `REJECTED`. Validation is specific to an intended use and exact model/data/parameter version; it is not a universal model approval.

## 10. Governance and safe operating semantics

- SYS-PLT-002 authenticates human, workload and device context.
- SYS-PLT-003 authorizes purpose, classification, retention, destinations and obligations.
- SYS-PLT-004 is authoritative for model/method registration, evaluation and signed release.
- SYS-PLT-006 supplies runtime quotas, observability and operational controls.
- SYS-DOM-006 owns simulation model semantics and run results.
- SYS-DOM-005 owns scenario and planning semantics.
- SYS-DOM-004 owns decision-case review and human decision record.

No component may approve its own model, purpose, experiment or result. A run can be scheduled only after the exact scenario, model, data, parameters, purpose, policy receipt, human approval and quota are bound. Any missing/expired authority yields HOLD. Model output cannot approve a plan or initiate external action. Result publication to F0/downstream consumers requires fresh policy and human acceptance of the exact result digest.

## 11. Visualization and simulation-tool hand-off

The visualization exchange package is organized as separate, joinable data models:
- `visualization/01-system-component-model.json`: partitions, 15 systems and 139 components.
- `visualization/02-system-interface-model.json`: 157 logical system interface classes.
- `visualization/03-cross-domain-trace-model.json`: 69 modules, 38 service candidates, 49 relationship recommendations, 113 requirements and 35 event recommendations.

The viewer must join records by stable canonical ID. Use semantic layers for partition/system/module/component/service/interface/requirement/scenario/model/experiment/result. Filter by maturity status, implementation gate and owner-review status. Candidate edges must render differently from accepted relationships; held/restricted edges must not be rendered as operational connections.

For simulation tools, ingest scenario, parameter, experiment and model-family schemas as independent typed records. The first simulation phase should be **model visualization and structural validation**, not execution. Display equations, stocks/flows, causal/assumption links, state transitions, network dependencies and parameter uncertainty before attempting runs.

## 12. Readiness and open decisions

Current modeling readiness:
- 15 proposed logical systems with 139 component records and 157 interface records;
- 69 functional source modules, of which 48 have internal-design draft paths and 21 remain restricted/excluded;
- 38 candidate service families, with 49 relationship recommendations still unaccepted;
- 113 requirements with 131 planned verification links; verification execution remains NOT_RUN;
- 6 candidate model families, 6 scenario templates, 25 parameter dimensions, 12 metrics, 6 experiment campaigns and 13 validation gates;
- 0 simulation runs executed and 0 model families accepted for intended use by this package.

Required next decisions:
1. System/domain owners approve system boundaries, model ownership and input/output authorities.
2. Domain owners approve aggregation definitions, units, data-product snapshots and scenario intended uses.
3. Model owners define mathematical structures/equations and admissible parameter ranges from sourced evidence.
4. SYS-PLT-004 approves model/method evaluation and release lifecycle.
5. SYS-PLT-003 approves policy, purpose, classification, retention and recipient scope.
6. V&V owners set acceptance thresholds and independent evidence plans.
7. The visualization/simulation tool adapter maps these stable IDs and typed schemas without inventing relations.

No software implementation or deployment is required to complete this modeling readiness phase.


## 13. System behavior and symbolic model structure

The visualization hand-off includes `visualization/04-system-behavior-model.json`, which records proposed state machines for all 15 logical systems (219 transitions pending owner review). The simulation-modeling workspace includes `simulation-modeling/model-structure-catalog.json`, which defines symbolic stocks/flows, synthetic aggregate classes, authorized network classes, causal-DAG node types, cooperative aggregate states and Edge queue/rejoin primitives. See `docs/12-simulation-modeling/02-model-structure-and-variable-semantics.md`. No numeric initial conditions, coefficients, causal arrows, calibration results or simulation runs are present or implied.
