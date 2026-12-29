# KAFIL-SYS-DOM-004 — Decision Support & Human Review

- Status: `PROPOSED_SYSTEM_DEFINITION_DRAFT`; version 0.1.0
- Functional alignment: L4; partition: DOMAIN_CAPABILITY_SUBSYSTEM
- Component/interface registers: `system-catalog/SYS-DOM-004-component-register.csv`, `system-catalog/SYS-DOM-004-interface-register.csv`
- Proposed logical elements: 12 components / 14 interfaces
- Technology: `NOT_SELECTED`; verification: `NOT_VERIFIED`

## Mission and boundary

Support accountable human evaluation of lawful enterprise, economic, compliance and resilience options, retaining rationale, evidence and approvals.

### Included responsibilities

- Decision case and review package management
- Transparent multi-criteria comparison
- Risk and sensitivity review
- Evidence-linked explanation
- Human approval, rejection, deferral and audit record

### Explicit exclusions

- Autonomous consequential decisions
- Unreviewed action execution
- Coercive or harmful option optimization
- Bypassing separation of duties or policy controls

## Logical component decomposition

| ID | Name | Responsibility | Authority data | Inputs | Outputs | Dependencies | Trust boundary |
|---|---|---|---|---|---|---|---|
| DEC-C01 | Decision Case & Review Package Manager | Own versioned decision cases, review packages and controlled transitions. | DecisionCase; ReviewPackage; ReviewState | Authorized analysis packages; approved purpose; reviewer assignment | Versioned decision case and review-ready package | SYS-DOM-003; SYS-PLT-002; SYS-PLT-003; SYS-PLT-006 | Case data is scope-bound; only authorized human roles may review or approve. |
| DEC-C02 | Evidence & Provenance Binder | Bind immutable evidence, analysis and provenance references to each decision option. | DecisionEvidenceBinding; ProvenanceManifest | EvidencePackage and AnalysisPackage references; decision case | Evidence-linked option and review manifests | SYS-DOM-003; SYS-PLT-001; SYS-PLT-002 | Read-only evidence; no source fact mutation; missing provenance blocks review. |
| DEC-C03 | Option & Criteria Registry | Register decision options, criteria definitions, units, weights and constraints with versioned provenance. | OptionSet; CriteriaSet; WeightSet | Human-authored option references; approved criteria and constraints | Versioned option/criteria matrix | SYS-DOM-005; SYS-DOM-003; SYS-PLT-003 | Criteria and weights are transparent and reviewer-controlled; no hidden objective. |
| DEC-C04 | Multi-Criteria Evaluation Engine | Calculate transparent, reproducible comparative indicators for approved options. | EvaluationRun; ComparativeScorecard | Option matrix; versioned criteria/weights; approved method profile | Score components, trade-offs and ranked comparison where permitted | M4-B; M4-C; SYS-PLT-004 | Advisory only; disclose normalization/weight sensitivity; no autonomous selection or action. |
| DEC-C05 | Risk & Sensitivity Review | Assess aggregate option risks, uncertainty, sensitivity and evidence gaps. | OptionRiskAssessment; SensitivityReport | Option set; evidence references; assumptions and uncertainty | Risk dimensions, stress results and limitations | SYS-DOM-003; SYS-DOM-006; SYS-PLT-004 | No person-level risk scoring; do not present uncertain estimates as facts. |
| DEC-C06 | Explanation & Rationale Composer | Construct evidence-linked explanations showing criteria, assumptions, trade-offs and limitations. | DecisionExplanation; RationaleReference | Evaluation results; evidence map; assumptions and policy constraints | Traceable explanation and reviewer display manifest | M4-D; SYS-PLT-001; SYS-PLT-003 | Every assertion traces to evidence or is labeled as inference; no unsupported causal claim. |
| DEC-C07 | Human Approval & Decision Ledger | Record approve/reject/defer/hold decisions against exact case and option-set versions. | HumanDecisionRecord; ApprovalReceipt | Review package; authenticated authority; exact aggregate version | Immutable decision record and publication intent | SYS-PLT-002; SYS-PLT-003; SYS-PLT-006 | Author/reviewer separation; human-only approval; no control-plane actuation. |
| DEC-C08 | Purpose & Policy Eligibility Adapter | Obtain current SYS-PLT-003 purpose, action-class, classification, destination and retention decisions; cache no authority beyond expiry. | PolicyDecisionReference; PurposeEligibilityReceipt | DecisionCase purpose/scope; destination; classification; retention; authorization receipt | Versioned allow/deny/hold decision and policy reference | SYS-PLT-002; SYS-PLT-003; DEC-C01; DEC-C07 | External authority remains SYS-PLT-003; timeout/unknown/expired decision fails closed. |
| DEC-C09 | Method & Model Qualification Adapter | Resolve exact SYS-PLT-004 method/model version, approval state, intended use, limitations and admissible scope before evaluation. | MethodQualificationReceipt; ModelQualificationReceipt | Profile/version; model/version; declared purpose; data classification; planned analytical use | Version-bound approval and intended-use status; unapproved profiles block evaluation. | SYS-PLT-004; DEC-C04; DEC-C05 | No local approval, self-promotion or model release authority. |
| DEC-C10 | Decision Publication & Consumer Gate | Create immutable DecisionRecord publication intent only after valid human approval and fresh destination/consumer authorization. | DecisionPublicationIntent; PublicationReceipt | Exact approved DecisionCase version; human decision; recipient purpose/scope; retention; policy receipt | Immutable publication intent and acknowledgement reference; no downstream command. | DEC-C07; SYS-PLT-003; SYS-PLT-001; SYS-DOM-005 | No publication on HOLD/REJECT/stale version; read-only consumer handoff; no plan execution. |
| DEC-C11 | Audit, Retention & Legal-Hold Adapter | Bind immutable audit/provenance references, retention schedule, legal-hold and deletion disposition to decision records and derived outputs. | DecisionAuditReceipt; RetentionDispositionReference | Lifecycle and access events; purpose/classification; policy retention/legal-hold decision | Minimized audit events, retention and legal-hold reference state. | SYS-PLT-003; SYS-PLT-006; SYS-PLT-001; DEC-C01; DEC-C07 | No direct policy override; secrets/raw evidence minimized; hold state prevents destructive disposition. |
| DEC-C12 | Evaluation Reproducibility & Quality Ledger | Bind each evaluation to exact evidence/option/criteria/weight/method/model/software versions, normalization and rounding rules, and quality checks. | EvaluationProvenanceManifest; ReproductionCheck | DEC-C02..C05 outputs; criteria and weight versions; calculation implementation/version | Reproducible EvaluationRun manifest, difference report and quality status. | DEC-C02; DEC-C03; DEC-C04; DEC-C05; SYS-PLT-006 | Cannot alter source facts or promote a score; disclose deterministic/nondeterministic behavior and differences. |

Every component remains `PROPOSED_LOGICAL_COMPONENT`, technology `NOT_SELECTED`, verification `NOT_VERIFIED`.

## Logical interface decomposition

| ID | Producer | Consumer | Direction | Contract | Schema | Transport | Authorization | Failure |
|---|---|---|---|---|---|---|---|---|
| DEC-IF-001 | SYS-PLT-002 / SYS-PLT-003 | DEC-C01 / DEC-C07 | CONTROL_INBOUND | PrincipalPurposeAndAuthorityDecision | TBD | NOT_SELECTED | Verified identity plus current policy/purpose; fail closed. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-002 | SYS-DOM-003 / approved analysis publisher | DEC-C02 | INBOUND_EVIDENCE | AnalysisAndEvidenceReferenceBinding | TBD | NOT_SELECTED | Approved consumer scope; exact purpose/classification match; read-only. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-003 | Authorized human reviewer / decision sponsor | DEC-C01 / DEC-C03 | INBOUND_CASE_AND_OPTIONS | DecisionCaseAndOptionSet | TBD | NOT_SELECTED | Human role scope, case purpose and version-bound idempotency. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-004 | DEC-C03 | DEC-C04 | INTERNAL_EVALUATION | VersionedCriteriaAndOptions | TBD | NOT_SELECTED | Same decision case/version; schema and unit validation. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-005 | DEC-C04 / DEC-C05 | DEC-C06 | INTERNAL_EXPLANATION | EvaluationAndRiskEvidence | TBD | NOT_SELECTED | No unsupported values; source references retained. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-006 | DEC-C06 | DEC-C01 / DEC-C07 | INTERNAL_REVIEW_PACKAGE | DecisionReviewPackage | TBD | NOT_SELECTED | Reviewer permission and separation-of-duties check. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-007 | Authorized Human Approver | DEC-C07 | CONTROL_DECISION | HumanDecisionCommand | TBD | NOT_SELECTED | Authenticated decision authority; cannot approve own authored package. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-008 | DEC-C07 | SYS-DOM-005 / SYS-DOM-007 via F0 | OUTBOUND_APPROVED_DECISION | DecisionRecordPublished | TBD | NOT_SELECTED | Publish only after valid human approval and fresh policy decision. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-009 | DEC-C01..C07 | SYS-PLT-006 / SYS-PLT-003 | OUTBOUND_AUDIT | DecisionAuditAndTelemetry | TBD | NOT_SELECTED | Secret/raw payload redaction; audit purpose and retention enforced. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| DEC-IF-010 | DEC-C01 / DEC-C07 | DEC-C08 / SYS-PLT-003 | POLICY_REVALIDATION | DecisionPurposePolicyRevalidation | TBD | NOT_SELECTED | Fresh SYS-PLT-003 decision for exact case version and recipient; timeout, unknown, expired or deny => HOLD. | Policy receipt expiry, stale case version, or unavailable policy authority blocks review/publication; idempotent retry only within policy-defined budget. |
| DEC-IF-011 | DEC-C09 / SYS-PLT-004 | DEC-C04 / DEC-C05 | METHOD_MODEL_QUALIFICATION | ApprovedMethodAndModelQualification | TBD | NOT_SELECTED | SYS-PLT-004 authoritative approval; exact version and intended-use match; no local approval fallback. | Unknown, unapproved, suspended, revoked or mismatched profile/model => evaluation denied; status is not inferred from a non-empty reference. |
| DEC-IF-012 | DEC-C04 / DEC-C05 | DEC-C12 / DEC-C07 | REPRODUCIBILITY_MANIFEST | EvaluationReproducibilityManifest | TBD | NOT_SELECTED | Same immutable case and evidence versions; purpose and classification propagated; integrity digest validated. | Missing version/digest or reproduction mismatch marks result NOT_REPRODUCIBLE and blocks approval unless explicitly dispositioned by authorized reviewer. |
| DEC-IF-013 | SYS-DOM-007 / L7 workflow authority | DEC-C01 / DEC-C07 | WORKFLOW_STATE_EXCHANGE | DecisionReviewWorkflowState | TBD | NOT_SELECTED | SYS-DOM-007 owns workflow state and reviewer assignment; DEC cannot bypass workflow authorization. | Out-of-order, duplicate or stale workflow events are idempotently rejected/held; DEC has no direct workflow command authority. |
| DEC-IF-014 | SYS-PLT-001 / F0 authorized consumers | DEC-C10 / DEC-C07 | PUBLICATION_ACKNOWLEDGEMENT | DecisionRecordConsumerReceipt | TBD | NOT_SELECTED | Named consumer scope and fresh authorization; recipient independently re-evaluates policy. | No acknowledgement is not proof of receipt; bounded retry/dead-letter and duplicate eventId deduplication; no command or side-effect payload. |

Every interface remains `LOGICAL_ONLY_NOT_DESIGNED`; no transport, endpoint or concrete API/event contract is approved.

## Cross-system authority and controls

- SYS-PLT-002 remains authoritative for verified human/workload/device identity and authorization context.
- SYS-PLT-003 remains authoritative for purpose, classification, privacy, retention, legal hold and governance approvals.
- SYS-PLT-004 remains authoritative for model intended-use and release approval where AI/ML applies.
- F0 transports/indexes governed references; it does not take ownership of domain facts.
- Missing, stale, contradictory or unverifiable context produces DENY/HOLD.
- Human approval and separation of duties remain mandatory for consequential decisions/publication.

## Requirements and V&V

Trace every included responsibility and component to system/derived requirements, interfaces and verification cases. Verify ownership, payload semantics, source authority, purpose/classification, provenance, idempotency, failure/recovery, privacy, safety and human authority. All verification remains `NOT_RUN`; this document does not claim PASS.

## Open decisions and acceptance gates

1. Appoint named System Owner and component/interface owners.
2. Accept system boundary, responsibilities and exclusions.
3. Accept component data authority and interface producer/consumer ownership.
4. Type cross-system dependencies and establish an owner-approved contract reference.
5. Approve schema/API/event versions and producer/consumer responsibilities.
6. Complete security/privacy/safety and requirements allocation reviews.
7. Select technology only through ADR/trade study.
8. Execute independent verification and record objective evidence.

This document closes the initial logical decomposition artifact only, not semantic acceptance, service approval, production implementation or operational readiness.


## Internal component orchestration — proposed realization

### Governed decision lifecycle

1. **DEC-C01** creates the versioned DecisionCase and review package after authenticated sponsor/reviewer scope checks.
2. **DEC-C02** binds immutable evidence/analysis package IDs, versions, digests, lineage and uncertainty. Evidence remains read-only.
3. **DEC-C03** stores human-authored options, criteria, weights, units and constraints as independently versioned objects.
4. **DEC-C08** obtains a fresh purpose/action/classification/destination/retention decision from SYS-PLT-003 through the authorized identity context. Unknown, stale or expired policy results in HOLD.
5. **DEC-C09** resolves the exact method/model profile against SYS-PLT-004 approval and intended-use constraints. A local profile reference is not approval.
6. **DEC-C04 and DEC-C05** compute transparent comparative indicators, sensitivity and aggregate risk. They expose score decomposition, assumptions and uncertainty; they do not choose or execute an option.
7. **DEC-C06** constructs evidence-linked rationale, separating sourced fact, derived measure, inference and unresolved hypothesis.
8. **DEC-C12** binds the evaluation to exact evidence, option, criteria, weight, method, model, software, normalization, rounding and output versions. A non-reproducible run blocks approval pending an authorized disposition.
9. **DEC-C07** records the human decision against the exact case/evidence digest and enforces author/reviewer separation.
10. **DEC-C10** publishes only a valid approved decision record to the authorized destination after fresh policy revalidation and creates an immutable receipt.
11. **DEC-C11** binds minimized audit, retention and legal-hold references. Workflow state and reviewer assignment remain owned by SYS-DOM-007.

### Proposed state model

`DRAFT → EVIDENCE_BOUND → OPTIONS_VERSIONED → POLICY_ELIGIBLE → METHOD_QUALIFIED → EVALUATED → REPRODUCIBILITY_CHECKED → REVIEW_READY → HUMAN_DECIDED → PUBLICATION_ELIGIBLE → PUBLISHED`

Alternative states: `HOLD`, `REJECTED`, `DEFERRED`, `NOT_REPRODUCIBLE`, `EXPIRED`. Resume after HOLD requires fresh policy, identity, evidence-version and method/model revalidation. A decision approval for an older case version is invalid for a revised case.

### System invariants

- Human authority is the only approval authority. Model ranking, weights, scores or an LLM explanation never become approval.
- Criteria, normalization, weights, constraints and sensitivity are visible, versioned and reviewable.
- No hidden objective or coercive allocation; no person-level risk score or individual targeting.
- Every consequential assertion is tied to evidence or explicitly labeled inference/uncertainty.
- A publication is an immutable decision record, not an execution command or authorization to perform a downstream operation.
- SYS-PLT-003 owns policy; SYS-PLT-004 owns model/method release; SYS-DOM-007 owns workflow; SYS-DOM-004 owns decision case and decision record.

### Interface realization map

- `DEC-IF-001..003`: identity/authority, evidence references, sponsor-authored case and options.
- `DEC-IF-004..006`: criteria/options to evaluation, evaluation/risk to explanation, review-package assembly.
- `DEC-IF-007..008`: human decision command and immutable decision publication.
- `DEC-IF-009..011`: audit, fresh policy revalidation and approved method/model qualification.
- `DEC-IF-012..014`: reproducibility manifest, workflow-state exchange and consumer receipt.

All 14 interfaces remain logical drafts; no endpoint or transport is selected.

### Verification focus

Test author/approver separation, stale case version, altered evidence digest, missing provenance, invalid purpose, expired model approval, weight/criteria version drift, reproducibility mismatch, duplicate decision command, HOLD/resume, legal-hold and consumer-specific publication authorization. Approval must fail closed under every missing/ambiguous authority condition.
