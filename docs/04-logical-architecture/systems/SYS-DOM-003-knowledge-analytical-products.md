# KAFIL-SYS-DOM-003 — Knowledge & Analytical Products

- System ID: `KAFIL-SYS-DOM-003`
- Document ID: `KAFIL-SYS-DOM-003-SDD-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: **PROPOSED SYSTEM DEFINITION DRAFT — SYSTEM OWNER / DOMAIN / SECURITY REVIEW REQUIRED**
- Partition: `KAFIL-PART-DOM-01`
- Functional alignment: `L3`
- Component register: `system-catalog/KAFIL-SYS-DOM-003-component-register.csv`
- Interface register: `system-catalog/KAFIL-SYS-DOM-003-interface-register.csv`

## 1. Mission and scope

Produce explainable, reproducible and uncertainty-aware analytical products from governed evidence for enterprise, economic, infrastructure and service-resilience contexts.

This document defines logical responsibilities only. It does not approve service boundaries, endpoints, deployment units, technologies or production operations.

**Inputs**
- Versioned evidence packages with provenance and integrity references from SYS-DOM-002.
- Governed data products, historical aggregates and temporal snapshots.
- Approved analytical methods/model releases and applicable purpose, classification and retention obligations.
- Human-authored research questions, hypotheses, assumptions and declared scope.

**Outputs**
- Versioned analysis packages with evidence lineage and uncertainty.
- Hypothesis, claim and causal-analysis records with explicit status.
- Aggregate trend, dependency and resilience findings.
- Explanation, reproducibility and limitation statements for accountable human review.

**Explicit exclusions**
- Individual political, behavioural or personal risk profiling.
- Sanctions-evasion, adversarial doctrine or harmful optimization playbooks.
- Target selection, coercive planning or personal risk scoring.
- Treating correlations, model output or unreviewed claims as verified facts.

## 2. Internal logical decomposition

| Component | Name | Responsibility | Candidate authoritative state | Dependencies |
|---|---|---|---|---|
| `KNW-C01` | Governed Evidence Intake & Scope Validator | Validate evidence version/digest, provenance, classification, purpose and authorized analytical scope. | AnalysisEvidenceSet; EvidenceAdmissibilityDecision | SYS-DOM-002; SYS-PLT-002/003 |
| `KNW-C02` | Hypothesis & Claim Registry | Maintain versioned hypotheses/claims, supporting and refuting evidence, authorship, falsification conditions and review state. | Hypothesis; Claim; ClaimReview | SYS-DOM-002; SYS-PLT-003 |
| `KNW-C03` | Analytical Method & Assumption Catalogue | Version methods, assumptions, applicability, preconditions, limitations and independent validation status. | AnalyticalMethodVersion; AssumptionSet | SYS-PLT-004; domain reviewers |
| `KNW-C04` | Causal Analysis & Confounder Assessment | Represent causal hypotheses, variables, confounders, identification assumptions and sensitivity limits without overstating causality. | CausalAnalysis; CausalGraphVersion | SYS-DOM-002; SYS-PLT-004 |
| `KNW-C05` | Temporal & Aggregate Trend Analytics | Compute reproducible aggregate trends, structural breaks, time comparisons and cohort-level indicators under approved thresholds. | TrendAnalysisRun; AggregateIndicator | SYS-DOM-002; SYS-PLT-001 |
| `KNW-C06` | Economic & Infrastructure Resilience Analytics | Assess system-level dependencies, concentration, substitutability and continuity indicators from authorized aggregate evidence. | ResilienceAssessment; DependencyMetric | SYS-DOM-002; SYS-DOM-006 |
| `KNW-C07` | Explanation & Uncertainty Composer | Bind outputs to evidence, method, assumptions, intervals, alternative explanations and limitations. | AnalyticalExplanation; UncertaintyStatement | KNW-C02..C06; SYS-PLT-004 |
| `KNW-C08` | Analytical Product Publisher & Lineage Adapter | Register and publish reviewed analytical products with immutable version, schema, classification, purpose and lineage. | AnalysisPackage; ProductPublicationReceipt | SYS-PLT-001/002/003 |
| `KNW-C09` | Research Reproducibility Workspace | Capture specifications, parameter sets, review comments and reproduction manifests without unrestricted data export. | ResearchWorkspace; ReproductionManifest | SYS-PLT-006; SYS-PLT-003 |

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
| `KNW-IF-001` | SYS-DOM-002 → KNW-C01 | `GovernedEvidenceSetRef` | Immutable evidence IDs/digests, provenance, class, purpose, retention and integrity receipt. | Verified workload identity; approved purpose/product read grant; no unrestricted raw pull. | Invalid digest, expired purpose or unknown class => HOLD. |
| `KNW-IF-002` | KNW-C01 → KNW-C02 | `HypothesisEvidenceBinding` | Hypothesis ID/version, evidence IDs and supports/refutes/context relation. | Evidence set must pass intake; immutable references only. | Conflicts create a new reviewable revision; no destructive overwrite. |
| `KNW-IF-003` | KNW-C03 → KNW-C04 | `CausalMethodExecutionSpec` | Method/version, variables, assumptions, confounders and identification conditions. | Method approved for declared purpose; model reference approved by SYS-PLT-004. | Failed identification => no causal claim; retain descriptive result only. |
| `KNW-IF-004` | KNW-C01 → KNW-C05 | `GovernedAggregateSeries` | Time bounds, units, aggregation, cohort threshold, source versions and quality. | Aggregate-only scope; minimum-cohort obligations enforced. | Sparse cohort or temporal leakage => suppress/HOLD. |
| `KNW-IF-005` | KNW-C05 → KNW-C06 | `ResilienceIndicatorSet` | Trend, concentration, dependency, substitution and continuity indicators with intervals. | System/economic scope; no person-targeting dimensions. | Inconsistent units/time windows => reject comparison. |
| `KNW-IF-006` | KNW-C04/C05/C06 → KNW-C07 | `AnalyticalResultBundle` | Results, method/model digest, assumptions, uncertainty and diagnostics. | Approved method/model references only; advisory outputs. | Missing provenance/uncertainty => not review-ready. |
| `KNW-IF-007` | KNW-C07 → KNW-C08 | `AnalysisPackageCandidate` | Claims, evidence, methods, limits, class, purpose, owner and schema. | Human review required for high-impact or external products. | Rejection returns to draft; timeout never publishes. |
| `KNW-IF-008` | KNW-C08 → SYS-PLT-001 F0-C03/C04 | `AnalysisPackagePublishedCandidate` | Product ID/version/digest, schema, lineage, classification, purpose and allowed consumers. | F0 validates contract; consumer authorization remains SYS-PLT-002. | Registry outage => durable outbox; no DB coupling. |
| `KNW-IF-009` | SYS-PLT-004 → KNW-C03/C04/C07 | `ApprovedModelReference` | Model/version/digest, card, intended-use, evaluation and compatibility references. | SYS-PLT-004 remains release authority. | Revoked/expired/purpose-mismatched model => HOLD. |
| `KNW-IF-010` | SYS-PLT-002/003 → KNW-C01/C05/C08 | `ProcessingAuthorizationReceipt` | Principal, purpose, product, operation, class, obligations and policy digest/expiry. | Central PDP and trusted PEP at read/compute/publish boundaries. | PDP unavailable or stale => deny/hold. |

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
