# KAFIL-SYS-DOM-005 — Planning & Resilience Analysis

- System ID: `KAFIL-SYS-DOM-005`
- Document ID: `KAFIL-SYS-DOM-005-SDD-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: **PROPOSED SYSTEM DEFINITION DRAFT — SYSTEM OWNER / DOMAIN / SECURITY REVIEW REQUIRED**
- Partition: `KAFIL-PART-DOM-01`
- Functional alignment: `L5`
- Component register: `system-catalog/KAFIL-SYS-DOM-005-component-register.csv`
- Interface register: `system-catalog/KAFIL-SYS-DOM-005-interface-register.csv`

## 1. Mission and scope

Compare high-level continuity, capacity, resilience and recovery scenarios using explicit assumptions, bounded models and non-coercive objectives.

This document defines logical responsibilities only. It does not approve service boundaries, endpoints, deployment units, technologies or production operations.

**Inputs**
- Human-approved decision context and declared objectives.
- Validated system/economic models and aggregate baseline indicators.
- Resource, timeline, jurisdictional and policy constraints.
- Simulation outputs with uncertainty and validation references.

**Outputs**
- Versioned high-level plan alternatives and scenario sets.
- Assumption, dependency and resource-envelope records.
- Robustness, sensitivity and uncertainty reports.
- Review-ready planning packages with no external actuation.

**Explicit exclusions**
- Targeted operational action plans or coercive resource allocation.
- Optimization intended to cause real-world harm or evade legal restrictions.
- Automatic execution of plans or external commands.
- Hidden use of restricted source capabilities.

## 2. Internal logical decomposition

| Component | Name | Responsibility | Candidate authoritative state | Dependencies |
|---|---|---|---|---|
| `PLN-C01` | Planning Request & Authority Intake | Register request, accountable sponsor, approved decision context, purpose and horizon. | PlanningRequest; PlanningScope | SYS-DOM-004; SYS-PLT-002/003 |
| `PLN-C02` | Objectives, Constraints & Resource Envelope | Model declared resilience objectives, hard constraints, resource envelopes, dependencies and policy bounds. | PlanningObjectiveSet; ResourceEnvelope | SYS-DOM-004; resource owners |
| `PLN-C03` | Scenario & Assumption Manager | Create versioned high-level scenarios with baseline, uncertainty assumptions, horizon and data provenance. | ScenarioSet; ScenarioAssumption | SYS-DOM-003; SYS-DOM-006 |
| `PLN-C04` | Horizon & Backcasting Analyzer | Compare aggregate continuity pathways and timelines; retain uncertainty and feasibility limits. | HorizonAnalysis; BackcastPath | SYS-DOM-006 |
| `PLN-C05` | Resilience Portfolio Comparator | Compare broad continuity portfolios across capacity, redundancy, substitutability and recovery. | ResiliencePortfolio; PortfolioMetric | SYS-DOM-003/006 |
| `PLN-C06` | Robustness & Sensitivity Analyzer | Measure sensitivity to uncertain parameters, model structure and scenario assumptions. | RobustnessAssessment; SensitivityRange | SYS-PLT-004 |
| `PLN-C07` | Plan Alternative Packager | Assemble versioned, explainable alternatives with provenance, dependencies, resource envelope and limitations. | PlanAlternative; PlanEvaluationPackage | SYS-DOM-004; SYS-PLT-001 |
| `PLN-C08` | Human Review & Handoff Adapter | Route alternatives for human review and pass only approved context to decision/simulation systems. | PlanReview; PlanningHandoff | SYS-DOM-004; SYS-DOM-007 |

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
| `PLN-IF-001` | SYS-DOM-004 → PLN-C01 | `ApprovedDecisionContextRef` | Approval ID, digest, scope, objectives, constraints, authority and expiry. | Exact-version approval and purpose check. | Expired/revoked context => reject. |
| `PLN-IF-002` | SYS-DOM-003 → PLN-C02 | `ResilienceBaselineRef` | Aggregate indicators, units, time coverage, quality, confidence and provenance. | Aggregate/system scope; class/purpose enforced. | Missing units/time coverage => non-comparable. |
| `PLN-IF-003` | PLN-C01/C02 → PLN-C03 | `ScenarioDefinition` | Baseline, assumptions, exogenous variables, horizon, uncertainty and owner. | Every assumption declared; no hidden objective. | Contradictory/unbounded assumptions => validation failure. |
| `PLN-IF-004` | PLN-C03 → SYS-DOM-006 | `SimulationRunRequest` | Scenario digest, model ref, parameter ranges, horizon, resource budget and purpose. | Typed command/request; simulation engine rechecks scope and authority. | No model/purpose approval => reject; idempotency required. |
| `PLN-IF-005` | SYS-DOM-006 → PLN-C04/C06 | `SimulationResultRef` | Run ID, model/scenario digests, distributions, uncertainty and validation limits. | Only complete integrity-checked run results. | Partial/failed results not treated as outcomes. |
| `PLN-IF-006` | PLN-C04/C05/C06 → PLN-C07 | `PlanAnalysisBundle` | Feasibility, resource envelope, dependencies, sensitivity and assumptions. | Every metric has source, units, method and uncertainty. | Inconsistent parameter sets => suspend package. |
| `PLN-IF-007` | PLN-C07 → SYS-DOM-004 | `PlanReviewPackageRef` | Alternatives, criteria, resource bounds, scenarios and limitations. | Human decision support only; no execution interface. | Publication retry; approval state unchanged. |
| `PLN-IF-008` | PLN-C08 → SYS-DOM-007 | `PlanningReviewWorkItem` | Case, reviewer role, due date, plan digest and checklist. | Authorized human workflow; separation of duties. | Workflow unavailable => AWAITING_REVIEW. |
| `PLN-IF-009` | SYS-PLT-002/003 → PLN-C01/C03/C07 | `PlanningPolicyReceipt` | Purpose, permitted scenario dimensions, class, allowed consumers and expiry. | Central PDP; obligations mandatory. | Missing policy/purpose => HOLD. |
| `PLN-IF-010` | PLN-C07 → SYS-PLT-001 | `PlanAlternativePublishedCandidate` | Plan/version/digest, owner, assumptions, provenance, schema and policy ref. | F0 contract validation and product governance. | Outbox retry; no direct DB write into another context. |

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
