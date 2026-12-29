# KAFIL-SYS-DOM-004 — Decision Support & Human Review

- System ID: `KAFIL-SYS-DOM-004`
- Document ID: `KAFIL-SYS-DOM-004-SDD-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: **PROPOSED SYSTEM DEFINITION DRAFT — SYSTEM OWNER / DOMAIN / SECURITY REVIEW REQUIRED**
- Partition: `KAFIL-PART-DOM-01`
- Functional alignment: `L4`
- Component register: `system-catalog/KAFIL-SYS-DOM-004-component-register.csv`
- Interface register: `system-catalog/KAFIL-SYS-DOM-004-interface-register.csv`

## 1. Mission and scope

Support accountable human evaluation of lawful enterprise, economic, compliance and resilience options, retaining rationale, evidence, uncertainty and exact-version approvals.

This document defines logical responsibilities only. It does not approve service boundaries, endpoints, deployment units, technologies or production operations.

**Inputs**
- Reviewed analysis packages and evidence references.
- Human-declared objectives, criteria, constraints and weight provenance.
- Governance policy, decision authority and separation-of-duties requirements.
- High-level plan/scenario alternatives when authorized.

**Outputs**
- Versioned decision cases and option comparison packages.
- Sensitivity, uncertainty and trade-off reports.
- Human approval, rejection, deferral or hold records bound to exact versions.
- Decision rationale and audit references for authorized planning hand-off.

**Explicit exclusions**
- Autonomous consequential decisions or automatic execution.
- Coercive, harmful or adversarial option optimization.
- Hidden score weights, silent criteria changes or unreviewed actions.
- Bypassing separation of duties, source restrictions or policy controls.

## 2. Internal logical decomposition

| Component | Name | Responsibility | Candidate authoritative state | Dependencies |
|---|---|---|---|---|
| `DEC-C01` | Decision Case Intake & Scope Gate | Create a bounded case with requester, purpose, authority, scope, deadline and evidence; reject unsupported requests. | DecisionCase; DecisionScope | SYS-PLT-002/003; SYS-DOM-003 |
| `DEC-C02` | Objective, Criteria & Constraint Registry | Version objectives, criteria, weights, hard constraints, rationale, owner and conflict-resolution rules. | DecisionObjectiveSet; CriteriaSet | Decision authority; SYS-PLT-003 |
| `DEC-C03` | Option Set & Alternative Registry | Register human-proposed or system-generated high-level alternatives with origin, assumptions and exclusion reasons. | OptionSet; OptionAlternative | SYS-DOM-005; SYS-DOM-003 |
| `DEC-C04` | Multi-Criteria Evaluation Engine | Run transparent, reproducible comparisons against approved criteria without selecting or executing an option. | EvaluationRun; Scorecard | SYS-PLT-004; SYS-DOM-003 |
| `DEC-C05` | Sensitivity & Uncertainty Analyzer | Evaluate ranking stability, weight sensitivity, missing data, uncertainty intervals and scenario dependence. | SensitivityReport; UncertaintyProfile | SYS-DOM-003; SYS-DOM-006 |
| `DEC-C06` | Evidence & Explanation Binder | Bind every material score/claim to evidence, method version, criterion rationale and limitation. | DecisionEvidenceBundle; ExplanationRecord | SYS-DOM-002/003 |
| `DEC-C07` | Human Review & Approval Workflow | Route cases to authorized reviewers; enforce requester/approver separation, quorum, deferral and challenge. | DecisionReview; HumanApproval | SYS-PLT-002/003; SYS-DOM-007 |
| `DEC-C08` | Decision Record & Audit Publisher | Record final human disposition, rationale, dissent, conditions, expiry and linked evidence immutably. | DecisionRecord; DecisionHistory | SYS-PLT-001; SYS-PLT-006 |

Components are logical architecture roles, not a required one-component/one-microservice mapping. Persistence and deployment topology remain unselected.

## 3. Data ownership and governance

- Each write model is authoritative only within its owning component/context. Cross-system consumers receive versioned contracts and references, never direct database write access.
- Source/business facts remain with their originating authority. Derived products bind input IDs/digests, transformations, method/model version, parameters, time window and provenance.
- Classification, processing purpose, recipient scope and retention metadata are mandatory at read, compute, publish and export boundaries.
- Unknown/conflicting classification, expired purpose, missing authority or unavailable policy produces HOLD/DENY for protected processing.
- Retention/deletion/legal hold is governed by SYS-PLT-003 and the accountable data owner; no global duration is invented.
- Cross-system hand-off uses durable outbox/inbox or equivalent, stable idempotency keys and explicit reconciliation; no distributed DB transaction is assumed.

## 4. Logical interface catalogue

| Interface | Producer → consumer | Contract | Payload semantics | Authorization | Failure rule |
|---|---|---|---|---|---|
| `DEC-IF-001` | SYS-DOM-003/005 → DEC-C01 | `DecisionReviewPackageRef` | Package digest, lineage, assumptions, uncertainty and allowed purpose. | Product read authorization; requester/authority validated. | Missing provenance/scope mismatch => HOLD. |
| `DEC-IF-002` | Authorized requester → DEC-C01 | `DecisionCaseRequest` | Request ID, intended decision, requester, purpose, declared authority, scope and review class. | Authenticated principal; delegated authority verified; requester cannot approve. | Invalid/expired authority => reject and audit. |
| `DEC-IF-003` | DEC-C01 → DEC-C02 | `DecisionObjectiveProposal` | Case/version, criterion, units, direction, weight rationale and owner. | Human-owned, explicit and versioned; no implicit weights. | Missing/conflicting criteria => remain DRAFT. |
| `DEC-IF-004` | DEC-C02/C03 → DEC-C04 | `OptionEvaluationInput` | Option-set digest, criteria digest, method version, constraints and missingness policy. | Authorized options; method registered; policy constraints retained. | Hard constraint violation => infeasible, never silently reweight. |
| `DEC-IF-005` | DEC-C04 → DEC-C05 | `EvaluationResult` | Per-criterion values, calculation trace, uncertainty and exclusions. | Advisory only; method provenance required. | Numerical instability/incomplete input => INDETERMINATE. |
| `DEC-IF-006` | DEC-C05/C06 → DEC-C07 | `DecisionReviewBundle` | Options, scorecard, sensitivity, uncertainty, evidence, limitations and exact digest. | Independent reviewer and separation of duties required. | No quorum => HOLD; never auto-approve. |
| `DEC-IF-007` | DEC-C07 → DEC-C08 | `HumanDecisionDisposition` | Approve/reject/defer/hold, actor, authority, timestamp, rationale, conditions and dissent. | Cryptographic identity and authority; dual approval when policy requires. | Signature/digest mismatch => reject. |
| `DEC-IF-008` | DEC-C08 → SYS-DOM-005 | `ApprovedDecisionContextRef` | Decision version, approved scope, constraints, rationale, expiry and evidence digest. | Human approval mandatory; consumer rechecks policy/expiry. | Stale/expired scope rejected; no action authority implied. |
| `DEC-IF-009` | DEC-C08 → SYS-PLT-001 F0 | `DecisionRecordPublishedCandidate` | Decision record digest, human disposition, approval refs, class and lineage. | F0 contract validation; consumer authorization enforced. | Outbox retry; publication failure does not alter decision state. |
| `DEC-IF-010` | SYS-PLT-002/003 → DEC-C01/C07/C08 | `DecisionAuthorizationContext` | Principal, delegation, purpose, policy version, approval obligations and SoD verdict. | Central identity and policy enforcement. | Unknown authority/policy => HOLD/DENY. |

All interfaces are logical drafts. Protocol, endpoint, broker topic, schema version, timeout, retry schedule, ordering and replay rules require producer/consumer review and a controlled contract decision. A command/request is not a fact that already occurred.

## 5. Behaviour and lifecycle

Object-specific state machines must be refined in SysML. Minimum shared state semantics are: `DRAFT → VALIDATED → AUTHORIZED → EXECUTING / IN_REVIEW → COMPLETED`; exception/terminal states include `REJECTED`, `HELD`, `CANCELLED`, `FAILED`, `QUARANTINED` and `RETIRED` as applicable. Every transition records actor, policy/authority receipt, object version and correlation ID.

| Operating mode | Required behaviour |
|---|---|
| Normal | Execute only a version-pinned operation inside approved scope. |
| Degraded | Preserve authoritative state, reduce optional functions and expose partial/stale quality. |
| Disconnected | Use only valid signed cached scope/lease; bounded buffering; never expand authority. |
| Maintenance | Named operator, approved change, bounded window and rollback reference. |
| Recovery | Reconcile durable state, integrity, sequence and receipts before resuming. |
| HOLD/quarantine | Stop protected processing; preserve evidence; require authorized human disposition. |
| Safe shutdown | Stop new work, flush only permitted state, record final health. |

## 6. Security, privacy and human control

- SYS-PLT-002 owns identity, authentication and authorization decision context; trusted PEPs enforce decisions and obligations.
- SYS-PLT-003 owns governance policy, purpose, classification, minimization, retention and human-authority controls; this system cannot grant itself permission.
- SYS-PLT-004 owns model registry and release lifecycle; a domain system may submit candidate references but cannot promote/sign a platform model version.
- Human review is required for consequential decisions; analytical, evaluation and simulation output is advisory.
- Source implementation gates are binding. This system definition cannot widen a module/service gate. Restricted/excluded elements remain non-operational.
- Audit is append-oriented and integrity-checkable; raw sensitive payloads, secrets and credentials are not logged by default.

## 7. Failure handling

| Failure | Required response | Recovery evidence |
|---|---|---|
| Identity/purpose/policy unavailable | Deny/HOLD protected operations. | Fresh central authorization receipt. |
| Invalid or conflicting input | Quarantine; no silent coercion/overwrite. | Source-owner reconciliation and new version. |
| Duplicate/out-of-order request | Idempotency and version/sequence validation. | Prior receipt or reconciled operation record. |
| Downstream dependency unavailable | Bounded retry/backpressure; no unbounded queue. | Durable outbox and reconciliation status. |
| Partial execution/time-out | Mark INCOMPLETE/UNKNOWN, not successful. | Retry only if safe/idempotent; preserve failure record. |
| Integrity/signature failure | Stop affected work and quarantine boundary. | Independent verification and approved recovery. |
| Resource saturation | Quota, controlled shedding and protected audit/security paths. | Capacity/incident review; no silent data loss. |

## 8. Quality attributes and verification

| Attribute | Verification scenario | Acceptance basis | Status |
|---|---|---|---|
| Correctness | Duplicate, late, out-of-order and conflicting inputs. | No duplicate business effect; explicit invariant checks. | NOT_RUN |
| Provenance | Trace every material output to inputs/method/policy. | Complete digest and lineage chain. | NOT_RUN |
| Security | Expired, unauthorized, cross-purpose and restricted-gate requests. | Denied actions never execute. | NOT_RUN |
| Resilience | Dependency loss, restart and storage pressure. | Bounded recovery, no silent loss, unknown state exposed. | NOT_RUN |
| Performance/capacity | Versioned representative workload on named hardware. | Measured p50/p95/p99, throughput and resource profile. | NOT_MEASURED |
| Availability/recovery | Owner-defined service tier and failure domain. | Approved SLI/SLO plus tested RTO/RPO. | NOT_APPROVED |
| Human governance | Challenge, defer, reject and exact-version approval. | Immutable review/authority trace. | NOT_RUN |

## 9. Acceptance gate and unresolved decisions

- Confirm accountable System Owner, domain/data owner and security/privacy reviewers.
- Reconcile all source IDs and the dual-catalogue field discrepancies.
- Approve aggregate/write ownership, service boundaries and producer/consumer contracts.
- Allocate requirements and verification cases to every component/interface.
- Resolve critical open issues; retain explicit source-unavailable disposition where source evidence cannot be recovered.
- Execute pinned SysML v2 parser and semantic validation.

**Current maturity remains `PROPOSED_SYSTEM_DEFINITION_DRAFT`; no architecture acceptance, implementation or deployment is claimed.**
