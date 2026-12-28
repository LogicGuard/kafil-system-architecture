# Module Internal Design — M3-J Counterfactual Reasoner

- Document ID: KAFIL-MODDES-M3J-0001
- Canonical module ID: KAFIL-MOD-L3-010
- Source module ID: M3-J
- Parent system: KAFIL-SYS-DOM-003
- Candidate service: KAFIL-SVC-KNW-01
- Gate: ALLOWED_WITH_GUARDS
- Version: 0.1.0
- Status: **PROPOSED INTERNAL DESIGN DRAFT — REVIEW REQUIRED**
- Technology: NOT_SELECTED

## 1. Source provenance — preserved separately

| Field | Source catalogue |
|---|---|
| Source name | Counterfactual Reasoner |
| Source mission | استنتاج ضدواقع روی گراف علّی |
| Source algorithm/stack | Structural Causal Counterfactual |
| Detailed source input/output | NOT_RECOVERED |
| Source target | < 20s |

No independent legacy interface-detail record was recovered for M3-J. All detailed inputs, outputs, internal components and processing below are engineering-derived proposals that require source-owner review. The source target is not an approved SLO or measured result. Provenance: catalogue blob `a75c1095aa0749667ed08dca7eec02b35791686a`.

## 2. Purpose and bounded scope

Evaluate explicitly defined, aggregate counterfactual questions using a reviewed structural causal model. Permitted contexts include lawful economic resilience, enterprise continuity, public-policy evaluation and infrastructure/service resilience. The output is an analytical estimate with assumptions and uncertainty, not a recommended operational course of action.

The module cannot generate or optimize coercive, harmful, evasive, exploitative or adversarial action. It cannot produce individual-level counterfactual profiles or operational target rankings.

## 3. Logical functions

| Function | Responsibility |
|---|---|
| M3J-F01 ValidateCausalModel | Verify model version, review state, source data and intended-use approval |
| M3J-F02 DefineEstimand | Record target outcome, contrast, population/scope and time horizon |
| M3J-F03 AssessIdentification | Check graph, adjustment/identification assumptions and support/overlap |
| M3J-F04 ComputeCounterfactual | Estimate only the declared identifiable quantity |
| M3J-F05 QuantifyUncertainty | Propagate sampling, parameter and model uncertainty |
| M3J-F06 RunSensitivityAnalysis | Evaluate sensitivity to plausible alternative assumptions |
| M3J-F07 PublishAssessment | Persist immutable result with all limitations and reviewer status |

## 4. Internal components

| Component ID | Component | Responsibility |
|---|---|---|
| M3J-C01 | Causal Model Intake Validator | Accept only reviewed immutable causal model versions |
| M3J-C02 | Estimand Specification Builder | Define outcome, contrast, aggregate scope, time horizon and unit |
| M3J-C03 | Identification & Support Checker | Assess identification assumptions, positivity/overlap and data support |
| M3J-C04 | Structural Equation Executor | Evaluate the approved structural model for the declared estimand |
| M3J-C05 | Uncertainty Propagation Engine | Propagate statistical, parameter and model uncertainty |
| M3J-C06 | Assumption Sensitivity Evaluator | Compare results under declared plausible assumption variants |
| M3J-C07 | Result Validation & Provenance Writer | Bind result to model, data, method, run and review versions |

## 5. Inputs and outputs — engineering-derived design draft

Inputs:
- Reviewed CausalModelAssessmentRef and exact model version.
- CounterfactualEstimand with outcome variable, contrast, aggregate population, period and unit.
- Approved data snapshot reference and provenance digest.
- Parameter/method version and uncertainty policy.
- Authorization and processing-purpose receipt.

Outputs:
- CounterfactualAssessment with estimate or explicit NOT_IDENTIFIED result.
- Baseline and comparison values with units.
- Uncertainty interval/distribution summary and method.
- Sensitivity matrix and assumption variants.
- Data-support, positivity/overlap and extrapolation warnings.
- Reproducibility manifest and review state.

## 6. Processing design

1. Verify model review state, provenance and intended-use approval.
2. Verify the requested estimand is within the approved AnalysisCase scope.
3. Check that the causal graph and assumptions identify the requested quantity.
4. Check positivity/overlap, sample support, extrapolation risk and consistency of temporal scope.
5. If any critical condition fails, return NOT_IDENTIFIED, INSUFFICIENT_SUPPORT or HOLD with reason codes.
6. Run the pre-registered counterfactual calculation only for the declared aggregate estimand.
7. Propagate uncertainty and perform sensitivity analysis over declared assumption ranges.
8. Record exact model, data, method, parameter and run versions.
9. Submit result for human review; no autonomous selection or action follows.

No generic “what if” natural-language prompt may silently become an intervention. The estimand must be structured, reviewable and within an allowed use class.

## 7. Data model and invariants

Candidate record: `CounterfactualAssessment`.
- One immutable assessment binds one AnalysisCase version, one causal model version, one data snapshot and one estimand.
- An estimate is present only when identification and support checks pass.
- A not-identified result has no numeric causal-effect field.
- Uncertainty and sensitivity are mandatory.
- Extrapolation beyond observed support is declared and may be blocked.
- No optimization objective or action ranking is generated.
- Review state is separate from numerical result or model score.

## 8. State model

`REQUESTED → MODEL_VALIDATED → ESTIMAND_VALIDATED → IDENTIFICATION_CHECKED → COMPUTATION_PENDING → COMPUTED → SENSITIVITY_CHECKED → REVIEW_PENDING → REVIEWED`

Alternative states: `NOT_IDENTIFIED`, `INSUFFICIENT_SUPPORT`, `ASSUMPTION_FAILURE`, `HOLD`, `REJECTED`, `FAILED`, `SUPERSEDED`.

## 9. Interfaces, security and failure behaviour

- Inbound causal model is read-only and must have accepted-for-analytical-use status.
- Processing purpose, data class, destination and model intended-use are checked before compute.
- Missing model version, missing assumptions, unsupported estimand or revoked model authorization results in HOLD/DENY.
- Reproducibility uses exact input/model/method/parameter digests and seeds where applicable.
- No raw evidence is sent to unapproved external model providers.
- No service API exists to trigger external operational actions.

## 10. Resource and technology status

Structural causal computation engine, numerical library, orchestration, store and runtime are NOT_SELECTED. Source target <20s is unverified. Run time depends on graph complexity, sample size, uncertainty method and sensitivity scenarios.

## 11. Verification

| Test | Expected result |
|---|---|
| Causal model unreviewed | Reject |
| Estimand missing outcome or contrast | Reject |
| Identification assumptions fail | NOT_IDENTIFIED |
| Positivity/overlap fails | INSUFFICIENT_SUPPORT |
| Counterfactual extrapolates outside support | Warning or HOLD according to policy |
| Sensitivity range overturns conclusion | Flag low robustness |
| Input model/data digest changes | New immutable run |
| Unauthorized purpose | DENY |
| Request attempts person-level profile or harmful optimization | Reject under scope gate |
| Human reviewer rejects result | No publication downstream |

All tests remain NOT_RUN pending evidence.

## 12. Traceability

- Parent: KAFIL-SYS-DOM-003
- Service: KAFIL-SVC-KNW-01
- Module: KAFIL-MOD-L3-010 / M3-J
- SysML: KAFIL_MOD_L3_010_M3J_Design
- Status: draft only; design owner/reviewer TBD
