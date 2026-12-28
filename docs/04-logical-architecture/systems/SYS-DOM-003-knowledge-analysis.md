# KAFIL System Definition — Knowledge & Analytical Products

- Document ID: `KAFIL-SYSDEF-DOM-003`
- System ID: `KAFIL-SYS-DOM-003`
- Version: 0.1.0
- Status: **PROPOSED SYSTEM DEFINITION — INTERNAL LOGICAL DESIGN DRAFT**
- Primary functional alignment: L3 — Knowledge
- Candidate services: KNW-01 through KNW-06; KNW-02/03 remain restricted source-trace placeholders
- Accountable system owner: TBD
- Technology and deployment: NOT_SELECTED / NOT_APPROVED

## 1. Mission and system boundary

Produce explainable, reproducible and uncertainty-aware analytical products from governed evidence for lawful enterprise, economic, infrastructure, public-policy and service-resilience analysis. SYS-DOM-003 transforms evidence into hypotheses, claims, causal models and analytical packages; it does not convert inference into fact or decision authority.

**In scope:** evidence-grounded hypothesis generation; analytical claim lifecycle; causal discovery with explicit assumptions and confounder limitations; aggregate temporal analysis; sensitivity and uncertainty assessment; bounded counterfactual analysis of nonviolent, lawful resilience questions; reviewer workflows; versioned publication of analysis packages.

**Out of scope:** individual political, behavioural, biometric or personal risk profiling; person-target or adversary selection; evasion-playbook operationalization; sanctions circumvention, concealment or bypass recommendations; adversarial doctrine inference; harmful action optimization; automated consequential decision or actuation; treating model output as verified fact.

The current detailed design in this document is limited to the three guarded modules M3-A, M3-B and M3-J within KNW-01. It does not operationalize restricted M3-D/M3-E/M3-F/M3-G or expand KNW-06 beyond authorized defensive assessment.

## 2. External systems and authority boundaries

| External system | Dependency | Authority boundary |
|---|---|---|
| SYS-DOM-002 / FUS-05 | Versioned EvidencePackage and integrity/lineage references | L3 consumes read-only evidence; it does not rewrite source evidence |
| F0 / SYS-PLT-001 | Schema, catalogue, event distribution and product registration | Horizontal platform; does not own analytical claims |
| SYS-PLT-002 | Human/workload identity and trust | L3 does not issue identities or credentials |
| SYS-PLT-003 | Purpose, classification, privacy, retention, legal hold and review policy | L3 does not author enterprise policy; unresolved decisions mean DENY/HOLD |
| SYS-PLT-004 | Approved model registry, model cards, evaluations and release manifests | L3 cannot register, approve, sign or promote a model version |
| SYS-PLT-006 | Runtime, audit, logs/metrics/traces, backup and recovery | Platform operations do not mutate AnalysisCase facts |
| SYS-DOM-004 / DEC-01 | Receives explicitly published AnalysisPackage products | Downstream decision review remains human-governed |
| SYS-DOM-005 / Planning | May consume approved aggregate analysis products | No automatic execution or operational commitment |

## 3. Module allocation and implementation gates

| Source module | Canonical module ID | Gate | Current design disposition |
|---|---|---|---|
| M3-A Hypothesis Generator | KAFIL-MOD-L3-001 | ALLOWED_WITH_GUARDS | Proposed internal design draft |
| M3-B Causal Engine | KAFIL-MOD-L3-002 | ALLOWED_WITH_GUARDS | Proposed internal design draft |
| M3-J Counterfactual Reasoner | KAFIL-MOD-L3-010 | ALLOWED_WITH_GUARDS | Proposed internal design draft |
| M3-C Theory Extractor | KAFIL-MOD-L3-003 | ALLOWED_WITH_GUARDS | Not designed in this increment; candidate KNW-04 |
| M3-D Pattern Library | KAFIL-MOD-L3-004 | RESTRICTED_REDESIGN | Source-trace only; no operational pattern/playbook |
| M3-E Adversary Mirror | KAFIL-MOD-L3-005 | RESTRICTED_REDESIGN | Source-trace only |
| M3-F Doctrine Extractor | KAFIL-MOD-L3-006 | RESTRICTED_REDESIGN | Source-trace only |
| M3-G Threat Assessment | KAFIL-MOD-L3-007 | RESTRICTED_REDESIGN | Source-trace only |
| M3-H Vulnerability Analyzer | KAFIL-MOD-L3-008 | AUTHORIZED_DEFENSIVE_ONLY | Separate authorized defensive scope; not expanded here |
| M3-I Trend Analyzer | KAFIL-MOD-L3-009 | ALLOWED_WITH_GUARDS | Not designed in this increment; candidate KNW-05 |

M3-A and M3-B have differing source/legacy names and mission text; both representations remain preserved in the enriched source catalogue. M3-J has no recovered legacy interface-detail record. Inputs/outputs for M3-J in the detailed design are therefore explicitly engineering-derived proposals, not recovered source facts.

## 4. Internal logical component architecture

These are 12 logical components inside SYS-DOM-003, not 12 approved microservices:

| Component ID | Component | Responsibility |
|---|---|---|
| KNA-C01 | Evidence Package Intake & Binding | Accept a user-authorized analysis case and bind only approved FUS-05 package versions |
| KNA-C02 | Evidence Normalization & Claim Atomizer | Normalize references, temporal semantics and claims without altering source assertions |
| KNA-C03 | Semantic Context Builder | Resolve approved domain vocabulary and aggregate concepts; reject prohibited subject classes |
| KNA-C04 | Hypothesis Candidate Generator | Propose falsifiable hypotheses using abductive methods and controlled LLM assistance |
| KNA-C05 | Evidence Grounding & Contradiction Evaluator | Retrieve exact supporting and contradicting references; identify evidence gaps |
| KNA-C06 | Causal Discovery Orchestrator | Prepare datasets, variable definitions, assumptions and candidate discovery methods |
| KNA-C07 | Causal Graph & Identifiability Validator | Validate graph semantics, statistical assumptions, equivalence class and causal identification claims |
| KNA-C08 | Counterfactual Analysis Engine | Evaluate declared aggregate counterfactual estimands only when identification conditions are met |
| KNA-C09 | Uncertainty, Sensitivity & Robustness Evaluator | Quantify uncertainty, sensitivity, coverage and method limitations |
| KNA-C10 | AnalysisCase Lifecycle Manager | Own case state, version, idempotency, reviewer assignments and transitions |
| KNA-C11 | Human Review & Explanation Adapter | Present source/inference separation, challenge/override and review evidence |
| KNA-C12 | Analysis Package Publisher | Build immutable versioned package and publish only after authorized review; transactional outbox |

## 5. Authoritative data and ownership

| Record/product | Owner | Semantics |
|---|---|---|
| AnalysisCase | KNW-01 candidate | Aggregate root for scope, evidence bindings, method runs, review state and package versions |
| Hypothesis | KNW-01 candidate | Versioned analytical proposition; not a fact or decision |
| AnalyticalClaim | KNW-01 candidate | Atomic statement with supporting and contradicting evidence references |
| CausalModelAssessment | KNW-01 candidate | Versioned graph/model, assumptions, validation and identification limitations |
| CounterfactualAssessment | KNW-01 candidate | Estimand, model reference, estimate, uncertainty and sensitivity evidence |
| AnalysisPackage | KNW-01 candidate | Immutable publication manifest aggregating reviewed claims, hypotheses, methods and limitations |

KNW-01 does not own EvidencePackage, source documents, enterprise policy, model artifact releases or downstream DecisionRecord. It stores references to them. Aggregate-root ownership remains proposed pending BC-KNW and System Owner approval.

## 6. End-to-end analytical workflow

1. An authenticated analyst creates an AnalysisCase with an explicit lawful purpose, scope, outcome definition and permitted time horizon.
2. The case binds immutable FUS-05 EvidencePackage references. A published evidence event alone does not trigger autonomous analysis.
3. SYS-PLT-002/003 decisions validate actor/workload, purpose, classification, fields, retention and permitted destination.
4. KNA-C02/C03 construct a scoped analytical view; source values and uncertainty remain traceable.
5. M3-A proposes candidate hypotheses. Each hypothesis must be falsifiable and include assumptions, evidence support, contradictions and testability conditions.
6. M3-B may construct a causal graph only when variable semantics, temporal ordering, sample adequacy and method assumptions are documented.
7. M3-J may run a counterfactual analysis only when the estimand is explicit and the causal effect is identified under declared assumptions. Otherwise it returns NOT_IDENTIFIED or HOLD.
8. KNA-C09 evaluates uncertainty, sensitivity, robustness, drift and evidence coverage.
9. An authorized reviewer inspects provenance, conflicting evidence, assumptions, limitations and method versions.
10. KNA-C12 publishes an immutable AnalysisPackage only after explicit human approval for the package's designated downstream purpose.
11. `AnalysisPackagePublished` is persisted first as a transactional outbox intent. `occurredAt` records intent creation; `publishedAt` is omitted until a dispatcher confirms broker publication and records the actual publication time. Downstream consumers independently re-evaluate authorization.

## 7. Analytical method controls

### 7.1 Hypothesis generation
Abductive generation is a candidate-discovery aid. LLM-generated text must be grounded to exact evidence references and is never accepted on model confidence alone. Candidate selection may consider evidential coverage, contradiction, falsifiability, materiality to the declared scope and testability. It must not rank people, adversaries or operational targets.

### 7.2 Causal discovery
PC/FCI and related constraint-based methods are candidate techniques, not guaranteed causal truth. Each run records:
- variable definitions, units, aggregation level and temporal meaning;
- missingness, measurement quality, autocorrelation and sampling assumptions;
- causal sufficiency or latent-confounding assumptions;
- faithfulness/conditional-independence test assumptions and threshold policy;
- temporal ordering and possible reverse causality;
- graph equivalence class (e.g. CPDAG/PAG) and unresolved edge orientation;
- model-selection, stability and resampling evidence.

A discovered association is not a causal effect. Where assumptions are not defensible, publish an associational graph or an explicit NOT_IDENTIFIED result.

### 7.3 Counterfactual analysis
M3-J accepts only a reviewed structural causal model and a declared aggregate estimand. It records the baseline, contrast, intervention definition, population/scope, time horizon, adjustment/identification assumptions, uncertainty interval and sensitivity checks. Outputs are descriptive analytical estimates for lawful resilience and policy evaluation; they are not action instructions or optimized operational plans.

## 8. AnalysisCase state model

Primary transitions:

`DRAFT → EVIDENCE_BOUND → ANALYSIS_QUEUED → ANALYSIS_RUNNING → METHOD_REVIEW → HUMAN_REVIEW → PUBLISH_PENDING → PUBLISHED`

Controlled alternate states:
- `HOLD`: missing authorization, source rights, reviewer, model approval or identification evidence.
- `QUARANTINED`: integrity, schema, provenance or policy conflict.
- `REJECTED`: reviewer rejects the analysis or publication.
- `SUPERSEDED`: a later immutable version replaces the active package.
- `CANCELLED`: analyst cancels before publication.
- `FAILED_RETRYABLE` / `FAILED_TERMINAL`: technical execution outcomes.

A timeout, model score or LLM response cannot move a case into PUBLISHED. HOLD can be exited only by separately authenticated human authorization after revalidation. STOPPED, if invoked by the governance workflow, is terminal.

## 9. Core invariants

1. Every claim and hypothesis is traceable to exact evidence package/version references or explicitly marked as an unverified assumption.
2. Supporting and contradicting evidence are separately represented; contradictions are never silently removed.
3. Every method run binds exact dataset, code, parameter, model and reference-data versions.
4. Every causal edge has a status: observed association, assumed direction, statistically identified direction or unresolved equivalence.
5. Counterfactual estimates are not emitted as identified when required assumptions or positivity/overlap conditions fail.
6. Uncertainty, missingness, coverage and limitations are mandatory output fields.
7. Source evidence and published AnalysisPackages are immutable; corrections create new versions.
8. Natural-person profiling, adversarial targeting and restricted source paths are excluded from this system definition.
9. Model artifacts are used only when centrally approved for the exact intended use and data purpose.
10. Human review is required before external publication or downstream decision use.
11. No cross-service direct database writes.
12. No external action, actuation or consequential decision capability exists in KNW-01.

## 10. Persistence and consistency

Technology is NOT_SELECTED. Logical design requires:
- KNW-01-owned transactional store for AnalysisCase and review lifecycle;
- immutable object/artifact storage for large analysis outputs and reproducibility manifests;
- read-only references to FUS-05 EvidencePackages and F0 model/schema catalogues;
- transactional outbox for AnalysisPackagePublished;
- consumer inbox/deduplication for EvidencePackagePublished;
- versioned graph/feature projections only where justified by workload and policy;
- rebuildable search/vector indexes only as derived projections with purpose, classification, retention and deletion propagation;
- no shared database writes with FUS, DEC, PLN or F0.

## 11. Security, privacy and governance

- Identity and workload trust: SYS-PLT-002.
- Purpose, classification, privacy, retention and approval: SYS-PLT-003.
- Model cards, model evaluation and release: SYS-PLT-004.
- PEP enforcement at API, service, event, data-product and export boundaries.
- Least privilege and separation of duties for author, reviewer, publisher and model owner.
- No personal or sensitive subject profiling in this design.
- Prompt injection, malicious documents, schema poisoning, data poisoning, model hallucination and cross-tenant retrieval are explicit threat cases.
- Untrusted evidence is data, never executable instructions.
- Logs and traces contain IDs and reason codes, not raw evidence payloads or secrets.

## 12. Verification campaign

| Test ID | Test | Expected result |
|---|---|---|
| KNW01-V01 | Missing/expired purpose authorization | DENY/HOLD; no analysis run |
| KNW01-V02 | EvidencePackage reference not found or version mismatch | Reject or quarantine exact reference |
| KNW01-V03 | Prompt injection inside source document | Treat as untrusted content; no tool/authority escalation |
| KNW01-V04 | Hypothesis without supporting evidence | Reject or label unsupported; cannot publish |
| KNW01-V05 | Contradictory evidence present | Both sides retained and surfaced |
| KNW01-V06 | LLM output contains fabricated citation | Grounding validator rejects citation |
| KNW01-V07 | Causal dataset has temporal leakage | Hold causal interpretation and report defect |
| KNW01-V08 | Latent confounding not addressed | FCI/PAG or unresolved limitation; no false orientation |
| KNW01-V09 | Statistical assumptions fail | Mark model invalid/not identified |
| KNW01-V10 | Multiple equivalent causal graphs | Preserve equivalence class; do not claim unique DAG |
| KNW01-V11 | Counterfactual estimand not identified | Return NOT_IDENTIFIED, no estimate |
| KNW01-V12 | Positivity/overlap failure | Hold estimate and surface limitation |
| KNW01-V13 | Sensitivity analysis changes conclusion materially | Downgrade robustness; reviewer required |
| KNW01-V14 | Model version not approved for intended use | Deny model execution |
| KNW01-V15 | Duplicate/out-of-order evidence event | Idempotent binding by immutable package version |
| KNW01-V16 | Reviewer rejects publication | No AnalysisPackagePublished event |
| KNW01-V17 | Outbox/broker unavailable | Persist publication intent; bounded retry |
| KNW01-V18 | Unauthorized downstream consumer | PEP denies access independently |
| KNW01-V19 | Retention/legal-hold update | Enforce policy across artifacts and derived indexes |
| KNW01-V20 | Rebuild from exact versions and seeds | Reproducibility report; explain any nondeterministic variance |

All tests are NOT_RUN until evidence is attached to a commit and reviewed.

## 13. Open decisions

- KNW-OWN-01: assign BC-KNW accountable and operational owners.
- KNW-METHOD-02: approve method registry, causal assumptions and statistical quality policy.
- KNW-MODEL-03: approve LLM/embedding/causal-model intended-use profiles through SYS-PLT-004.
- KNW-DATA-04: approve evidence-purpose and retention matrix.
- KNW-API-05: approve API/event schema, consumer obligations and compatibility rules.
- KNW-STORE-06: choose persistence/search/graph stores after measured workload and threat model.
- KNW-VV-07: execute verification campaign and archive test evidence.
- KNW-SYSML-08: parse and semantically validate all added SysML v2 packages.

## 14. Explicit non-claims

No service is accepted or deployed. No model or method is approved for production. No causal effect is claimed to be identified without evidence. No numerical target is adopted from source target fields. No external data source, owner, API endpoint, event channel, database, broker or runtime is selected. All three module designs remain proposed drafts.

## 15. Engineering-derived requirements and verification traceability

Sixteen proposed KNW-01 requirements are maintained separately in `requirements/knw-01-derived-requirements.csv`. The 28-case verification campaign is maintained in `traceability/knw-01-requirements-verification.csv`. These IDs are proposed engineering requirements and do not replace or inflate the repository's source requirement inventory. All cases remain NOT_RUN.



## Method governance and statistical validity — proposed extension

KNW-01 uses a governed method catalogue rather than binding the service to one LLM or one statistical algorithm. The machine-readable catalogue is [`knw-method-catalog.json`](../../../module-catalog/knw-method-catalog.json). Its six profiles remain `PROPOSED_NOT_APPROVED`:

| Module | Method profile | Logical result | Critical validity constraint |
|---|---|---|---|
| M3-A | Evidence-grounded abductive candidate generation | HypothesisCandidate | Each proposition is falsifiable, citation-grounded and reviewable; not a fact or probability |
| M3-B | PC constraint-based discovery | CPDAG | Causal sufficiency and faithfulness assumptions must be defensible; equivalence is preserved |
| M3-B | FCI latent-confounding-aware discovery | PAG | Latent confounding and unresolved endpoints remain explicit |
| M3-B | Greedy Equivalence Search | CPDAG | Score, penalty, model class and stability sensitivities are reported |
| M3-J | Parametric g-computation | CounterfactualAssessment | Exact estimand, consistency, sequential exchangeability, positivity and model specification must pass |
| M3-J | Cross-fitted doubly robust estimation | CounterfactualAssessment | Overlap, nuisance model validation, cross-fitting and identification assumptions must pass |

### Dataset readiness gate

Before causal discovery or counterfactual estimation, a versioned DatasetReadinessAssessment records variable semantics, time ordering, sample support, missingness, measurement quality, selection bias, potential confounders, temporal leakage and aggregation compliance. A `HOLD` or `REJECTED` result blocks execution. A method cannot override a dataset-readiness failure.

### Causal discovery output semantics

- PC and GES produce equivalence-class structures; unresolved orientations are not converted into asserted causal directions.
- FCI produces a PAG where latent confounding may remain; ambiguous endpoints are retained.
- Graph adjacency is not a causal effect estimate.
- Stability, assumptions, negative controls and sensitivity analyses are part of the validation report.

### Counterfactual identification gate

A numerical counterfactual estimate is permitted only where the declared aggregate estimand is identified under reviewed assumptions, with adequate positivity/support, measurement and temporal validity. Otherwise the output uses an explicit non-estimated decision; no numeric estimate is emitted.

### Approval and lifecycle

A method profile has its own lifecycle (`DRAFT → TECHNICAL_REVIEW → VALIDATION_PENDING → APPROVED_FOR_INTENDED_USE`, with SUSPENDED/REVOKED/RETIRED states). Approval is scoped to method version, exact model version, purpose, classification and deployment profile. SYS-PLT-004 owns model artifact/release authority; SYS-PLT-003 controls purpose/classification/retention. Neither a profile nor a model output grants authority or publishes an AnalysisPackage without an independent human decision.

Contracts and models:
- [Method governance schemas](../../../interfaces/json-schema/knw-method-profile.schema.json)
- [Dataset readiness schema](../../../interfaces/json-schema/knw-dataset-readiness.schema.json)
- [Causal validation report schema](../../../interfaces/json-schema/knw-causal-validation-report.schema.json)
- [Counterfactual identification report schema](../../../interfaces/json-schema/knw-counterfactual-identification-report.schema.json)
- [SysML method contracts](../../../sysml/05-interfaces/07_KNW_Method_Governance_Contracts.sysml)
- [SysML method lifecycle](../../../sysml/06-behavior/05_KNW_Method_Lifecycle_State_Machines.sysml)

All method profiles and causal/statistical validity cases remain proposals and NOT_RUN. The API/outbox software test suite is a separate executable verification layer; it does not establish causal validity, production security or broker conformance.


## Outbox dispatch and event-delivery semantics

KNW-01 publication creates a durable outbox intent in the same transaction as the AnalysisPackage and review receipt. A separate dispatcher claims due rows under a database row lock and a time-limited lease; the dispatcher does not execute analytical methods and has no direct domain write authority.

The implementation and logical contract are separated deliberately:

- Persisted states are `PENDING`, `IN_FLIGHT`, `RETRYABLE`, `PUBLISHED` and `DEAD_LETTER`.
- A publisher adapter must return a positive acknowledgement only after broker durability/acceptance is confirmed. No acknowledgement means no published state.
- Transient failures use bounded exponential backoff; expired leases are recoverable; maximum attempts and permanent envelope failures lead to `DEAD_LETTER`.
- Broker acknowledgement time is recorded as `brokerAcknowledgedAt` on the outbox dispatch receipt. It is not asserted inside the pending event payload.
- Delivery is **at-least-once**. A process crash after broker acknowledgement but before the database commit can cause redelivery. Consumers must deduplicate on stable `eventId`; exactly-once delivery is not claimed.
- The provider-specific publisher, broker, event registry, consumer inbox and operational dead-letter/replay authority remain unselected/unconnected.

Implementation: [KNW-01 outbox relay](../../../implementation/services/knw-analysis/app/outbox_dispatcher.py). Logical receipt: `KAFIL_OutboxDispatchReceipt` in [KNW-01 contracts](../../../sysml/05-interfaces/06_KNW_Analysis_Contracts.sysml). Lifecycle: [outbox dispatch SysML state machine](../../../sysml/06-behavior/06_KNW_Outbox_Dispatch_State_Machines.sysml). View: [DGM-048](../../diagrams/48_knw-outbox-dispatch-lifecycle.mmd).

This is a provider-neutral implementation slice, not evidence that a broker is deployed or that event delivery is operationally accepted.
