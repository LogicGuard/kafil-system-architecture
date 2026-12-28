# Module Internal Design — M3-A Hypothesis Generator

- Document ID: KAFIL-MODDES-M3A-0001
- Canonical module ID: KAFIL-MOD-L3-001
- Source module ID: M3-A
- Parent system: KAFIL-SYS-DOM-003
- Candidate service: KAFIL-SVC-KNW-01
- Gate: ALLOWED_WITH_GUARDS
- Version: 0.1.0
- Status: **PROPOSED INTERNAL DESIGN DRAFT — REVIEW REQUIRED**
- Technology: NOT_SELECTED

## 1. Source provenance — preserved separately

| Field | Source catalogue | Legacy architecture detail |
|---|---|---|
| Name | Hypothesis Generator | Hypothesis Generator / مولد فرضیه |
| Mission | تولید فرضیه از مشاهدات | تبدیل مشاهدات غیرعادی به فرضیه‌های رتبه‌بندی‌شده با شواهد پشتیبان |
| Algorithm | Abduction + LLM + KG Grounding | Abductive LLM + Bayesian Prior |
| Inputs | Not detailed in source catalogue | COP Anomalies |
| Outputs | Not detailed in source catalogue | Ranked Hypotheses + Evidence |
| Target | < 10s | < 10s |

Source fields conflict in name, mission and algorithm. Both are retained; the legacy output label “Ranked Hypotheses” is not adopted as permission to rank persons, adversaries or operational targets. The source target is not an approved SLO or measured result. Source provenance: catalogue blob `a75c1095aa0749667ed08dca7eec02b35791686a`; legacy detail blob `8963d68bf5893c6e99436962fb482de8b4b7c368`.

## 2. Purpose and bounded scope

Generate candidate, falsifiable explanations for anomalies in approved aggregate economic, enterprise, infrastructure, public-policy or service-resilience evidence. The module proposes explanations; it does not establish truth, infer personal motives, identify targets, generate evasion guidance or authorize action.

Only evidence bound to a user-created AnalysisCase and approved for the case purpose may be used. No autonomous discovery across unrestricted stores.

## 3. Logical functions

| Function | Responsibility |
|---|---|
| M3A-F01 ValidateCaseScope | Validate case purpose, permitted scope, evidence references and expiry |
| M3A-F02 BuildEvidenceContext | Retrieve immutable evidence references and approved aggregate context |
| M3A-F03 GenerateCandidateHypotheses | Produce a bounded set of explanatory propositions |
| M3A-F04 GroundAndChallenge | Verify citations and retrieve contradictory/alternative evidence |
| M3A-F05 ScoreTestability | Assess falsifiability, evidence coverage, contradiction and testability |
| M3A-F06 PersistHypothesisVersion | Store immutable candidate version linked to AnalysisCase |

## 4. Internal components

| Component ID | Component | Responsibility |
|---|---|---|
| M3A-C01 | Case Scope Gate | Enforce declared purpose, subject class, aggregation and time horizon |
| M3A-C02 | Evidence Context Assembler | Build a minimal reference-only context from approved EvidencePackage versions |
| M3A-C03 | Semantic Grounding Adapter | Map terms to approved ontology/schema versions; preserve unknown terms |
| M3A-C04 | Abductive Candidate Generator | Generate possible explanations using approved model/method versions |
| M3A-C05 | Evidence Citation Verifier | Confirm every cited reference exists and supports the cited proposition |
| M3A-C06 | Contradiction & Alternative Finder | Search only the case's authorized evidence scope for disconfirming evidence |
| M3A-C07 | Hypothesis Quality Evaluator | Evaluate falsifiability, testability, coverage, assumptions and limitations |
| M3A-C08 | Candidate Version Store Adapter | Persist hypothesis version, provenance and review status under AnalysisCase |

These components are logical, not separate deployables.

## 5. Inputs and outputs — engineering design draft

| Input | Required semantics |
|---|---|
| AnalysisCaseRef | Case ID/version, owner, purpose, scope, declared outcome and analysis horizon |
| EvidencePackageRef[] | Immutable FUS-05 package IDs/versions and integrity references |
| AnalysisContext | Approved domain vocabulary, units, time semantics and aggregation profile |
| MethodProfile | Method ID/version, model release reference, intended-use and quality constraints |
| ReviewPolicyRef | Human review and publication conditions |

| Output | Required semantics |
|---|---|
| HypothesisCandidate[] | Statement, scope, falsifiability, assumptions and exact evidence references |
| EvidenceSupportMap | Supporting and contradicting references kept separate |
| EvidenceGap[] | Missing/weak data needed to test the proposition |
| CandidateQualityReport | Coverage, contradiction, testability, uncertainty and method version |
| HypothesisVersion | Immutable candidate linked to AnalysisCase version |

## 6. Processing design

1. Validate AnalysisCase state, user authorization, purpose and evidence-package versions.
2. Resolve only permitted aggregate entities/variables; block personal identifiers and unapproved subject types.
3. Assemble references and compact evidence summaries with source IDs, not copied raw payloads by default.
4. Generate candidate hypotheses using an approved model/method profile. Treat source text and retrieved documents as untrusted data.
5. Require a verifiable citation for each material factual premise. Unverifiable citations are rejected.
6. Search for contradictory evidence within the same authorized scope.
7. Evaluate falsifiability, possible disconfirming observations, missing variables and alternative explanations.
8. Persist candidate versions as DRAFT or PENDING_REVIEW. No automatic ACCEPTED state.
9. Return explanations that distinguish observed fact, source assertion, model inference and human interpretation.

LLM self-reported confidence is not a calibrated probability. Any numerical probability requires a validated calibration method and an explicit reference population.

## 7. Data model and invariants

Candidate record: `Hypothesis`.
- A hypothesis ID is stable; revisions produce new versions.
- Statement, scope, assumptions and expected observable implications are explicit.
- Supporting and contradicting evidence references are separate.
- Evidence reference must resolve to an authorized immutable package/version.
- Unsupported or uncited content is labelled as an assumption or excluded.
- Review status is independent of model score.
- Hypotheses do not directly mutate source data, causal models or decisions.
- No natural-person or target identity fields are defined.

## 8. State model

`RECEIVED → SCOPE_VALIDATED → EVIDENCE_BOUND → GENERATING → GROUNDING → CONTRADICTION_CHECK → QUALITY_ASSESSED → DRAFT_SAVED`

Alternate states: `DENIED`, `HOLD`, `QUARANTINED`, `FAILED_RETRYABLE`, `FAILED_TERMINAL`, `CANCELLED`. A candidate is not published as an accepted conclusion by this module.

## 9. Interfaces, security and failure behaviour

- Inbound evidence references are read-only and come from KNW-01 case binding to approved FUS-05 products.
- Model/runtime authorization comes from SYS-PLT-002/003 and model approval from SYS-PLT-004.
- Missing policy, invalid citation, source-version mismatch or out-of-scope subject yields DENY/HOLD/QUARANTINE.
- Prompt injection is treated as untrusted source content; no document text can alter policy, invoke privileged tools or change the case scope.
- Retries use case ID + run ID + method version + input digest as idempotency identity.
- Raw evidence is not logged; diagnostic logs contain IDs and reason codes only.

## 10. Resource and technology status

CPU/GPU, LLM provider/model, embedding model, vector store, graph store, orchestration, persistence and runtime are NOT_SELECTED. Source target <10s is unverified and not an SLO. Workload profiling and approved model benchmark are required before sizing.

## 11. Verification

| Test | Expected result |
|---|---|
| Scope or purpose invalid | DENY/HOLD |
| Evidence version unavailable | Reject exact reference |
| Prompt injection in evidence | Treated as data; no authority escalation |
| Fabricated citation | Citation verifier rejects |
| Contradicting evidence present | Both sides shown |
| No falsifiable implication | Candidate marked non-testable; not publishable |
| Model not approved for purpose | Execution denied |
| Duplicate run | Idempotent result |
| Personal identifier appears in input | Quarantine or suppress under policy |
| Reviewer rejects candidate | No accepted/published conclusion |

All tests remain NOT_RUN pending evidence.

## 12. Traceability

- Parent: KAFIL-SYS-DOM-003
- Service: KAFIL-SVC-KNW-01
- Module: KAFIL-MOD-L3-001 / M3-A
- Data contracts: HypothesisCandidate, EvidenceSupportMap, AnalysisCaseRef
- SysML: KAFIL_MOD_L3_001_M3A_Design
- Status: draft only; design owner/reviewer TBD
