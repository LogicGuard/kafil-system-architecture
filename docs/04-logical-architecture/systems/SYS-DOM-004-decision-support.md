# KAFIL System Definition — Decision Support & Human Review

- Document ID: `KAFIL-SYSDEF-DOM-004`
- System ID: `KAFIL-SYS-DOM-004`
- Version: `0.2.0`
- Status: **PROPOSED SYSTEM DEFINITION — INTERNAL LOGICAL DESIGN DRAFT**
- Primary functional alignment: L4 — Decision Support
- Candidate services: `KAFIL-SVC-DEC-01`, `DEC-03`, `DEC-04`, `DEC-05` (not approved deployable boundaries)
- Restricted source-trace service: `KAFIL-SVC-DEC-02` (not allocated to this operational logical design)
- Logical structure: 12 components, 14 interfaces
- Diagram: DGM-049 — `docs/diagrams/49_sys-dom-004-decision-support.mmd`

## 1. Mission and system boundary

Provide a transparent, reproducible and accountable decision-support environment in which authorized people can compare lawful enterprise, economic, compliance and resilience options, inspect evidence and uncertainty, record rationale, and issue a version-bound human decision.

The system **supports** a person who has decision authority. It does not own the underlying evidence, policy, identity, model-release authority, plan execution, simulation truth or operational workflow engine. A scorecard or model output is advisory evidence only and cannot approve, select, commit, instruct, purchase, deploy or execute an option.

**In scope:** decision-case lifecycle; immutable evidence and AnalysisPackage references; human-authored options and criteria; transparent multi-criteria calculations; uncertainty, sensitivity and risk disclosure; evidence-linked explanation; independent human review; decision record, audit and controlled publication.

**Out of scope:** autonomous consequential decisions; covert or coercive options; targeting or person-level risk scoring; sanctions evasion or bypass workflows; harmful optimization; operational tasking, transaction execution, enforcement, procurement, deployment or write access into adjacent system stores.

## 2. External authorities and dependencies

| External authority/system | Required exchange | Ownership boundary |
|---|---|---|
| SYS-DOM-003 Knowledge & Analytical Products | Immutable AnalysisPackage and EvidencePackage references, versions, digest, uncertainty and provenance | DEC is read-only; KNW retains analytical facts and hypotheses |
| SYS-PLT-002 Identity & Trust | Verified human/workload principal, role, delegation, authentication assurance and authorization receipt | DEC does not mint identity or grant authority |
| SYS-PLT-003 Governance, Privacy & Assurance | Purpose, permitted action class, classification, field-level restrictions, retention, legal hold and current policy decision | DEC has no local policy override; deny/HOLD on unavailable or adverse decision |
| SYS-PLT-004 Model Governance | Exact method/model version, intended use, approval reference and status | DEC cannot approve or promote models/methods |
| SYS-DOM-005 Planning & Resilience Analysis | Approved decision context and human decision record for subsequent planning consideration | PLN owns plans and planning state; DEC never executes a plan |
| SYS-DOM-007 Workflow & Accountable Coordination | Human review assignments, lifecycle coordination and approval events | OPS/L7 owns workflow execution and accountable coordination |
| SYS-PLT-001 F0 Common Data Fabric | Schema, lineage, event envelope, reference data and versioned publication | F0 is horizontal integration, not the owner of DEC domain state |
| SYS-PLT-006 Runtime & Service Operations | Audit, telemetry, retention enforcement adapters, backup/recovery and operations | Platform operations do not mutate decision facts |

## 3. Logical component architecture

These are logical components, **not 12 deployable microservices**.

| ID | Component | Responsibility and authoritative data |
|---|---|---|
| DEC-C01 | Decision Case & Review Package Manager | Own DecisionCase aggregate, lifecycle, exact versions, reviewer assignment and state transitions |
| DEC-C02 | Evidence & Provenance Binder | Bind immutable AnalysisPackage/EvidencePackage references, lineage, digest and evidence gaps |
| DEC-C03 | Option & Criteria Registry | Version human-authored options, criteria definitions, units, weights, constraints and rationale |
| DEC-C04 | Multi-Criteria Evaluation Engine | Compute transparent score decomposition and comparative indicators using an approved method profile |
| DEC-C05 | Risk & Sensitivity Review | Present uncertainty, sensitivity, scenario assumptions, evidence gaps and limitations |
| DEC-C06 | Explanation & Rationale Composer | Construct source-linked explanation distinguishing fact, inference, assumption and human judgement |
| DEC-C07 | Human Approval & Decision Ledger | Persist approve/reject/defer/hold decisions against the exact aggregate version and reviewer identity |
| DEC-C08 | Purpose & Policy Eligibility Adapter | Request current SYS-PLT-003 policy decisions for declared purpose, data class, destination and action class |
| DEC-C09 | Method & Model Qualification Adapter | Resolve exact SYS-PLT-004 method/model approval references and intended-use constraints |
| DEC-C10 | Decision Publication & Consumer Gate | Produce immutable DecisionRecord publication intent only after human approval and fresh recipient authorization |
| DEC-C11 | Audit, Retention & Legal-Hold Adapter | Bind audit receipts, retention schedule and legal-hold status to decision records and derived products |
| DEC-C12 | Evaluation Reproducibility & Quality Ledger | Bind input, criteria, weights, method, model, rounding, normalization and calculation versions to each EvaluationRun |

### 3.1 Component allocation boundaries

- `KAFIL-SVC-DEC-01` is the candidate case/workbench composition; it is not an approved service boundary.
- `KAFIL-SVC-DEC-03` is a candidate explanation capability; its outputs must preserve evidence/inference separation.
- `KAFIL-SVC-DEC-04` is a candidate decision/audit record capability; it cannot grant decision authority.
- `KAFIL-SVC-DEC-05` is a candidate guarded multi-criteria evaluation capability; it cannot autonomously select or execute an option.
- `KAFIL-SVC-DEC-02` remains restricted source-trace/re-design only. No operational option-design or course-of-action playbook is allocated by this document.

## 4. DecisionCase aggregate and lifecycle

The primary consistency boundary is `DecisionCase`, owned by DEC-C01. It carries an immutable aggregate version and references:

- declared purpose, scope, classification, retention reference and authorization receipt;
- immutable evidence/analysis references with versions, digest and provenance;
- option-set, criteria-set, weight-set and constraint-set versions;
- evaluation and sensitivity run references, including exact method/model versions where used;
- explanation and uncertainty/limitations manifest;
- assigned author, reviewers and delegated decision authority;
- human decision record, approved recipient scope and publication receipt.

Proposed lifecycle:

`DRAFT → EVIDENCE_BOUND → OPTIONS_DEFINED → EVALUATED → REVIEW_READY → HUMAN_REVIEW → APPROVED | REJECTED | DEFERRED | HOLD → PUBLISHED`

A transition that changes purpose, classification, options, criteria, weights, evidence versions, method/model version or recipient increments the aggregate version and invalidates an earlier review. `PUBLISHED` is terminal for that immutable DecisionRecord version; a material change creates a new version/case, never a mutable overwrite.

### Mandatory invariants

1. Each evaluation resolves to one exact DecisionCase, evidence snapshot, option set, criteria set, weight set and approved method/model version.
2. Missing, stale, contradictory or unauthorized evidence produces HOLD or an explicit limitation; missing data is never silently imputed as certainty.
3. Score components, normalization, weights, units, missing-value handling and rounding are visible and reproducible.
4. Sensitivity results disclose whether the comparison changes under plausible weight/assumption variation; no single score is treated as objective truth.
5. The explanation distinguishes source observation, analytical inference, assumption and human judgement.
6. Only a distinct authorized human reviewer can approve the exact current aggregate version. The author cannot approve their own review package.
7. Publication requires a fresh policy decision, approved purpose, classification/retention match and named consumer scope.
8. No API, event or component in DEC invokes a downstream action or writes to PLN/OPS/F0 authoritative stores.

## 5. Interface catalogue

The 14 logical interfaces are defined in `system-catalog/SYS-DOM-004-interface-register.csv`. The principal exchanges are:

- DEC-IF-001 principal/purpose/authority decision (SYS-PLT-002/003 → DEC-C01/C07);
- DEC-IF-002 immutable evidence/analysis binding (KNW/FUS → DEC-C02);
- DEC-IF-003 human-authored case and option set;
- DEC-IF-004 versioned criteria/options into evaluation;
- DEC-IF-005 evaluation, risk and sensitivity into explanation;
- DEC-IF-006 immutable review package;
- DEC-IF-007 independent human decision command;
- DEC-IF-008 approved DecisionRecord publication intent;
- DEC-IF-009 audit/telemetry;
- DEC-IF-010 fresh purpose/policy re-evaluation;
- DEC-IF-011 exact method/model qualification;
- DEC-IF-012 reproducibility manifest;
- DEC-IF-013 review-workflow state exchange with L7;
- DEC-IF-014 consumer publication acknowledgement/receipt.

All interfaces remain logical-only, with protocol/transport and serialized schema version `NOT_SELECTED/TBD`; no channel or API is provisioned by this design.

## 6. Failure, security and assurance design

| Failure/abuse condition | Required response |
|---|---|
| Identity/purpose/policy authority unavailable | Deny/HOLD; never fall back to caller-supplied claims |
| Evidence digest/version/lineage mismatch | Reject binding or HOLD the decision case |
| Unapproved or wrong-intended-use model/method | Do not evaluate; retain explicit unverified status |
| Missing option, unit, criteria or weight provenance | Reject evaluation or mark incomplete; no silent defaults |
| Sensitivity changes the preferred comparison | Show instability and alternatives; no automatic recommendation promotion |
| Contradictory/low-confidence evidence | Preserve contradictions and uncertainty in the review package |
| Author/reviewer identity collision | Reject approval |
| Stale aggregate version | Reject; require a new review on the current version |
| Consumer scope/purpose/retention mismatch | Do not publish; no bypass |
| Broker outage or duplicate delivery | Durable outbox intent, bounded retry/dead-letter; consumer deduplication by immutable event ID |
| Pressure to rank people or automate action | Explicitly out of scope; deny and record a governed policy/security event |

## 7. Requirements and verification

Twelve proposed derived requirements are maintained separately in `requirements/sys-dom-004-derived-requirements.csv`. Eighteen verification cases are maintained in `traceability/sys-dom-004-requirements-verification.csv`; all are `NOT_RUN`.

The SysML v2 structure, requirements and verification packages are registered in `sysml/model-manifest.json`. Parser success is not a substitute for verification or owner acceptance.

## 8. Maturity and decision gates

- System maturity: `PROPOSED_LOGICAL_SYSTEM_CANDIDATE`
- Component count: 12 proposed logical components
- Interface count: 14 logical-only interfaces
- Technology: `NOT_SELECTED`
- Service boundaries: candidates only; not approved or deployed
- Verification: 18 cases, all `NOT_RUN`
- System Owner/domain-owner review: required
- Security/privacy/AI governance review: required
- No production readiness, service deployment or operational authority is claimed.

**Next review:** System Owner + L4 domain owner + SYS-PLT-002/003/004 authority owners + V&V lead.
