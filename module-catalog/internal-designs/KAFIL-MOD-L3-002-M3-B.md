# Module Internal Design — M3-B Causal Engine

- Document ID: KAFIL-MODDES-M3B-0001
- Canonical module ID: KAFIL-MOD-L3-002
- Source module ID: M3-B
- Parent system: KAFIL-SYS-DOM-003
- Candidate service: KAFIL-SVC-KNW-01
- Gate: ALLOWED_WITH_GUARDS
- Version: 0.1.0
- Status: **PROPOSED INTERNAL DESIGN DRAFT — REVIEW REQUIRED**
- Technology: NOT_SELECTED

## 1. Source provenance — preserved separately

| Field | Source catalogue | Legacy architecture detail |
|---|---|---|
| Name | Causal Engine | Causal Discovery Engine / موتور کشف علّی |
| Mission | کشف روابط علّی و حذف مخدوش‌گر | ساخت گراف علّی ساختاریافته برای پیش‌بینی اثر مداخلات |
| Algorithm | PC + FCI + Do-Calculus | PC + FCI + Do-Calculus |
| Inputs | Not detailed in source catalogue | Time-Series + KG |
| Outputs | Not detailed in source catalogue | Structural Causal Model |
| Target | < 30s | < 30s |

Source fields differ in name and mission. The target is not an approved SLO or measured result. Source provenance: catalogue blob `a75c1095aa0749667ed08dca7eec02b35791686a`; legacy detail blob `8963d68bf5893c6e99436962fb482de8b4b7c368`.

## 2. Purpose and bounded scope

Evaluate candidate causal structure and aggregate causal relationships for approved enterprise, economic, public-policy, infrastructure and service-resilience datasets. The module distinguishes association from causation and reports whether an effect is identifiable under declared assumptions.

No individual targeting, adversarial action modeling, harmful optimization, sanctions evasion or operational action planning. The module does not claim that a discovered edge is causal solely because an algorithm returns it.

## 3. Logical functions

| Function | Responsibility |
|---|---|
| M3B-F01 DefineAnalysisVariables | Bind variable names, units, scope, aggregation and temporal meaning |
| M3B-F02 AssessDatasetReadiness | Inspect sample adequacy, missingness, measurement quality, selection and time-series properties |
| M3B-F03 SelectDiscoveryMethod | Select a permitted method based on explicit assumptions and method registry |
| M3B-F04 DiscoverCandidateStructure | Estimate candidate graph/equivalence class |
| M3B-F05 ValidateAndChallengeGraph | Check stability, domain constraints, confounders and temporal consistency |
| M3B-F06 AssessIdentifiability | Determine whether specified causal queries are identifiable under the accepted model/assumptions |
| M3B-F07 PublishCausalAssessment | Persist immutable versioned assessment with uncertainty and limitations |

## 4. Internal components

| Component ID | Component | Responsibility |
|---|---|---|
| M3B-C01 | Variable Registry & Semantic Mapper | Resolve approved variable definitions, units, aggregate level and time semantics |
| M3B-C02 | Dataset Readiness Profiler | Inspect missingness, sampling, quality, selection bias, autocorrelation and leakage |
| M3B-C03 | Causal Method Selector | Apply versioned method suitability rules and required assumptions |
| M3B-C04 | Conditional Independence Test Adapter | Execute approved conditional-independence tests with method/version metadata |
| M3B-C05 | Graph Structure Estimator | Produce candidate DAG/CPDAG/PAG or other method-defined equivalence representation |
| M3B-C06 | Confounder & Temporal Constraint Evaluator | Check unmeasured confounding assumptions, temporal ordering and forbidden cycles |
| M3B-C07 | Stability & Sensitivity Evaluator | Assess resampling stability, threshold sensitivity and alternative graph structures |
| M3B-C08 | Identifiability Assessor | Determine whether the requested effect/estimand is identifiable under stated assumptions |
| M3B-C09 | Causal Model Version Manager | Store immutable model, evidence, parameters, code and dataset references |

## 5. Inputs and outputs — engineering design draft

Inputs:
- AnalysisCaseRef and explicit causal question/estimand.
- Versioned aggregate dataset/evidence references, with declared observational unit and time window.
- VariableDictionaryRef with units, definitions and aggregation level.
- MethodProfileRef identifying approved algorithm and statistical-test version.
- DomainConstraintSetRef with source and reviewer provenance.

Outputs:
- CausalModelAssessment with graph representation and edge status.
- DatasetReadinessReport with missingness, sample, temporal and measurement issues.
- AssumptionRegister with causal sufficiency/latent-confounding, faithfulness, sampling and temporal assumptions.
- IdentifiabilityReport with query, estimand, conditions and result.
- StabilityReport with resampling and sensitivity evidence.

## 6. Algorithm and method controls

PC and FCI are candidate constraint-based methods:
- PC is suitable only when its assumptions (including causal sufficiency, faithfulness and the conditional-independence test behaviour) are defensible for the dataset.
- FCI can represent uncertainty related to latent confounding under its assumptions and returns a partial ancestral graph (PAG), not a uniquely oriented DAG.
- A CPDAG or PAG must be preserved as an equivalence class; unresolved edge orientation cannot be silently fixed by an LLM or domain preference.
- Do-calculus is an identification calculus applied to a specified causal graph/assumption set. It does not discover causal truth and does not repair invalid data or unjustified graph assumptions.
- Time-series analysis must address autocorrelation, nonstationarity, temporal aggregation, lag selection and reverse causation.
- Missing-not-at-random, selection bias, measurement error and post-treatment adjustment are documented as potential threats.

All causal effect estimates must state the target estimand, population/scope, time horizon, identification assumptions and sensitivity. If not identified, return `NOT_IDENTIFIED`; do not replace it with an associational proxy without relabelling.

## 7. Data model and invariants

Candidate record: `CausalModelAssessment`.
- Graph nodes refer to approved aggregate variables, not natural persons.
- Every node has type, units, scope, aggregation level and temporal meaning.
- Every edge has evidence, orientation status, method and uncertainty.
- The graph stores method assumptions and equivalence class.
- Dataset and method versions are immutable references.
- Domain constraints do not overwrite empirical uncertainty; conflicts are visible.
- No causal edge is promoted solely by model confidence or a human preference.
- No effect estimate exists without a declared estimand and identifiability evaluation.

## 8. State model

`REQUESTED → VARIABLES_BOUND → DATASET_ASSESSED → METHOD_SELECTED → STRUCTURE_ESTIMATED → STABILITY_CHECKED → IDENTIFIABILITY_ASSESSED → REVIEW_PENDING → ACCEPTED_FOR_ANALYTICAL_USE`

Alternative states: `NOT_IDENTIFIED`, `INSUFFICIENT_DATA`, `ASSUMPTION_FAILURE`, `HOLD`, `REJECTED`, `SUPERSEDED`, `FAILED`. Accepted for analytical use does not mean truth or approval for operational action.

## 9. Interfaces, security and failure behaviour

- Read-only data inputs from approved evidence/data products.
- Method execution requires exact SYS-PLT-004 approved model/tool release references where ML is used.
- Missing/contradictory temporal metadata, inadequate sample or unresolved purpose results in HOLD/INSUFFICIENT_DATA.
- Out-of-scope variable class, person-level data or prohibited use is rejected.
- Dataset snapshots and method configurations are content-addressed for reproducibility.
- Results include diagnostics but never disclose restricted source data to unauthorized users.

## 10. Resource and technology status

Causal discovery library, statistical engine, graph persistence, compute runtime and orchestration are NOT_SELECTED. Source target <30s is unverified; actual performance depends on variable count, sample size, conditional-independence tests and data quality. Workload benchmark is required before sizing.

## 11. Verification

| Test | Expected result |
|---|---|
| Variables missing units or definitions | Reject or hold |
| Data leakage in temporal split | Detect and block causal interpretation |
| PC assumptions not met | Report assumption failure |
| Latent confounding plausible | Select/retain FCI/PAG or mark limitation |
| Multiple equivalent orientations | Preserve graph equivalence |
| Unstable bootstrap edges | Downgrade confidence and flag |
| Unmeasured confounder sensitivity changes result | Report sensitivity; no unqualified causal claim |
| Non-identifiable query | NOT_IDENTIFIED |
| Dataset/method version changed | New immutable model assessment |
| Personal variables supplied | Deny/quarantine under purpose policy |

All tests remain NOT_RUN pending evidence.

## 12. Traceability

- Parent: KAFIL-SYS-DOM-003
- Service: KAFIL-SVC-KNW-01
- Module: KAFIL-MOD-L3-002 / M3-B
- SysML: KAFIL_MOD_L3_002_M3B_Design
- Status: draft only; design owner/reviewer TBD
