# KAFIL Cross-System Behavioral Architecture and State Contracts

- Document ID: KAFIL-ARCH-BHV-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED BEHAVIORAL BASELINE — REVIEW AND MODEL VALIDATION REQUIRED
- Repository baseline: d026a67dc3d1afd42f7484856087bcb5d87a04f1

## 1. Modeling rules

These behavior models describe logical system interactions and lifecycle invariants. They are not deployed workflows, active interfaces or production procedures. Commands request work; events report accepted facts. Every externalized transition carries a stable subject version, correlation reference, purpose, classification and authorization evidence.

Each bounded context owns its aggregate lifecycle. A consumer never writes directly to another context's database. Cross-context handoffs use a versioned command, event or data-product reference and explicit acceptance/reconciliation. A request acknowledgement is not completion. Timeout produces UNKNOWN/INCOMPLETE unless an authoritative receipt proves the final state.

## 2. Authority and ownership matrix

| Concern | Authority | Domain behavior | Prohibited shortcut |
|---|---|---|---|
| Identity, principal, workload and authorization | SYS-PLT-002 | Issues identity/authorization decision context; PEPs enforce it | Treating network location or a catalogue reference as permission |
| Purpose, classification, privacy, retention and policy lifecycle | SYS-PLT-003 | Publishes approved signed policy and obligations | Domain service or F0 authoring its own policy |
| Contract, schema, data-product registration and lineage | SYS-PLT-001 F0 | Registers shared contract/product metadata and delivery references | Becoming the write owner for domain business facts |
| External API and connector mediation | SYS-PLT-005 | Mediates allow-listed external integrations | Direct external DB access or arbitrary egress |
| Model registry, model card, evaluation and release | SYS-PLT-004 | Signs/promotes model release versions | Simulation/domain module creating a release on its own |
| Runtime, platform telemetry, backup and technical audit | SYS-PLT-006 | Runs approved workloads and protects technical audit | Replacing domain decisions or domain event truth |
| Domain facts and aggregate invariants | Owning domain bounded context | Authors its own state transitions and domain events | F0, API gateway or another domain writing its aggregate |
| Human disposition | Authorized human decision-maker via SYS-DOM-004/007 | Approves/rejects/defers/holds exact package version | Model score, solver result or timeout auto-approving |
| Edge trust/fleet release | SYS-EDG-001 | Qualifies sites, signs site-bound release and lease | Edge node self-extending authority or policy |

## 3. Canonical cross-system flows

### 3.1 Source-to-data-product flow

1. SYS-DOM-001 requests source access through SYS-PLT-005 with source owner, legal basis, purpose and allowed fields.
2. SYS-PLT-002 authenticates the workload; SYS-PLT-003 evaluates purpose, class, retention and transfer obligations.
3. SYS-DOM-001 captures the source envelope; SYS-DOM-002 validates integrity, schema, provenance and evidence admissibility. Invalid or contradictory material is quarantined.
4. The owning domain creates its versioned data/evidence product. F0 validates and registers schema, product ID, lineage, digest, quality/freshness, classification and authorized consumers.
5. Consumers receive immutable product/event references and recheck their own authorization. Raw source material is not broadcast merely because a product exists.
Exit: complete lineage and a publication receipt. Any missing policy, unknown classification or integrity failure results in HOLD/quarantine.

### 3.2 Analysis-to-human-decision flow

1. SYS-DOM-003 creates an analysis package with source refs, method/model version, assumptions, uncertainty and limitations.
2. SYS-DOM-004 opens a decision case and binds exact analysis/option/criteria versions. Missing objective owner, criteria, units or authority leaves the case in DRAFT/INDETERMINATE.
3. The evaluation and explanation modules calculate transparent, reproducible comparisons; sensitivity and alternative explanations are visible.
4. The Doctrine Runtime module may evaluate signed constraints from SYS-PLT-003. It cannot author policy or grant authority. Its result is PASS_CANDIDATE, FAIL, INDETERMINATE or HOLD.
5. SYS-DOM-007 routes the exact package digest to an authorized human reviewer; requester/approver separation and quorum are checked. The reviewer may approve, reject, defer or hold.
6. SYS-DOM-004/007 persist an immutable decision record; F0 registers a reference. SYS-DOM-005 may consume only a current, scoped, human-approved decision context.
Exit: signed human disposition for the exact version. A PASS_CANDIDATE from a solver is not approval and cannot trigger execution.

### 3.3 Planning-to-simulation flow

1. SYS-DOM-005 binds a current approved decision context and defines aggregate objectives, assumptions, scenarios, constraints and resource budget.
2. SYS-DOM-006 validates simulation request, model release, data snapshot, purpose and runtime budget. SYS-PLT-004 is the model release authority.
3. SYS-PLT-006 starts a sandboxed, bounded, no-egress-by-default run only after authorization and resource checks.
4. The engine records model/code/config digests, seed, parameters, environment, inputs, diagnostics and run status.
5. Calibration or scenario outputs are validated for numerical correctness, uncertainty, reproducibility and model limitations. Partial runs remain INCOMPLETE.
6. Results are published to F0 with lineage and validation state, then returned to planning/analysis for human review.
Exit: an immutable validated simulation result. Simulation changes no real-world system state and never promotes its own model release.

### 3.4 Model lifecycle

Candidate model → registered candidate → intended-use/security/data review → independent evaluation → approval/signature → immutable release → bounded runtime/site compatibility check → revocation/retirement. Calibration results from SYS-DOM-006 are evidence inputs only. SYS-PLT-004 alone advances the model lifecycle. A revoked, expired or scope-incompatible release is denied; running work enters a safe stop/hold policy.

### 3.5 Federated Edge lifecycle

Central fleet enrolls a site/node, verifies attestation, qualifies the environment, signs a site profile and releases exact workload/model/policy manifests. Edge verifies signature, audience, sequence, lease and anti-rollback before starting. While disconnected, only the already-authorized scope within a valid signed lease is permitted. Edge may not extend lease, edit policy or enlarge export scope. Expired lease, time uncertainty or revocation stops protected work. Synchronization is bounded, signed, sequenced and idempotent. Gaps/conflicts enter HOLD; rejoin requires central authorization and independent requalification.

### 3.6 Defensive exercise and after-action flow

A defensive exercise starts only with a signed charter, exact asset/environment allow-list, time window, named owner, participant roles, independent reviewer and stop conditions. The exercise harness accepts only approved abstract injects and sanitized read-only evidence. Stop or charter expiry halts the exercise and creates a record. Findings flow to SYS-DOM-007, then AAR separates observation, interpretation, causal hypothesis and lesson. Remediation is a proposal until its owner accepts it; closure requires evidence.

## 4. Canonical state machines

### DecisionCase

| State | Allowed next state | Guard / evidence |
|---|---|---|
| DRAFT | VALIDATING, CANCELLED | Requester, purpose and case scope recorded |
| VALIDATING | AUTHORIZED, HELD, REJECTED | Inputs, schema, authority and policy verified |
| AUTHORIZED | EVALUATING, CANCELLED, EXPIRED | Exact input/criteria digests and current authorization |
| EVALUATING | IN_REVIEW, INDETERMINATE, FAILED | Evaluation and uncertainty report complete |
| IN_REVIEW | APPROVED, REJECTED, DEFERRED, HELD | Human disposition, authority, exact digest and SoD |
| APPROVED | SUPERSEDED, EXPIRED | Human approval remains scoped and current |
| HELD | VALIDATING, REJECTED, CANCELLED | Explicit hold-resolution evidence |
| DEFERRED | IN_REVIEW, EXPIRED, CANCELLED | Review resumed under current authority |
| REJECTED / CANCELLED / EXPIRED / SUPERSEDED | TERMINAL | New work requires a new case/version |

### SimulationRun

| State | Allowed next state | Guard / evidence |
|---|---|---|
| REQUESTED | VALIDATING, REJECTED | Idempotency key and requester |
| VALIDATING | AUTHORIZED, HELD, REJECTED | Model, data, purpose, scope and budget pass |
| AUTHORIZED | QUEUED, CANCELLED, EXPIRED | Signed execution envelope |
| QUEUED | RUNNING, CANCELLED, QUARANTINED | Runtime admission and lease valid |
| RUNNING | ANALYZING, INCOMPLETE, FAILED, CANCELLED, QUARANTINED | Runtime health and authorization remain valid |
| ANALYZING | COMPLETE, EXPLORATORY_ONLY, INCOMPLETE, FAILED | Numerical, provenance and validation evidence |
| COMPLETE | PUBLISHED, HELD | Complete immutable result and policy recheck |
| INCOMPLETE / FAILED / CANCELLED / QUARANTINED | TERMINAL_OR_REVIEW | No publication as a complete result |

### EdgeNode

| State | Allowed next state | Guard / evidence |
|---|---|---|
| UNENROLLED | ENROLLMENT_PENDING | Owner and delegated authority |
| ENROLLMENT_PENDING | ATTESTED, REJECTED, QUARANTINED | Fresh challenge and valid attestation |
| ATTESTED | QUALIFIED, QUARANTINED | Independent site qualification |
| QUALIFIED | RELEASE_STAGED | Signed site profile and compatible release |
| RELEASE_STAGED | ACTIVE, ROLLBACK, QUARANTINED | Signature, sequence, health and policy checks |
| ACTIVE | DISCONNECTED_WITHIN_LEASE, QUARANTINED, REVOKED, MAINTENANCE | Central policy and health |
| DISCONNECTED_WITHIN_LEASE | ACTIVE, LEASE_EXPIRED, QUARANTINED | Valid lease, trusted time and scope |
| LEASE_EXPIRED | MAINTENANCE, REJOIN_PENDING, QUARANTINED | No protected work; fresh central authorization required |
| REJOIN_PENDING | ACTIVE, QUARANTINED | Sync reconciliation, attestation and central rejoin approval |
| QUARANTINED / REVOKED | REJOIN_PENDING, DECOMMISSIONED | Independent remediation and central release only |

### DataProduct

| State | Allowed next state | Guard / evidence |
|---|---|---|
| DRAFT | VALIDATING, CANCELLED | Producer and product owner assigned |
| VALIDATING | REGISTERED, QUARANTINED, REJECTED | Schema, provenance, class, purpose and lineage checked |
| REGISTERED | PUBLISHED, SUSPENDED, RETIRED | Authorized consumer contract and release |
| PUBLISHED | SUSPENDED, SUPERSEDED, RETIRED | Policy/quality/owner lifecycle event |
| SUSPENDED | PUBLISHED, RETIRED | Issue resolution and owner approval |
| QUARANTINED / REJECTED / RETIRED | TERMINAL_OR_REVIEW | Controlled disposition; no silent resurrection |

## 5. Cross-cutting failure semantics

- Authorization or governance service unavailable: deny/HOLD protected processing; never fail open.
- Signature, digest, schema, version or sequence mismatch: quarantine affected item; preserve evidence.
- Timeout before authoritative receipt: outcome UNKNOWN/INCOMPLETE; reconcile before retry.
- Retry: bounded backoff, idempotency key and duplicate detection; no assumed exactly-once delivery.
- Outbox/inbox: reconcile durable sender/consumer state; no direct cross-service writes.
- Dependency outage: degrade optional capability, expose staleness/partial quality, preserve audit/security path.
- Resource saturation: enforce quotas and backpressure; stop intake before silent loss.
- Revocation/expiry: recheck at execution, read, publish and export boundaries; stop where required.
- Human review timeout: remains awaiting review or HOLD; never auto-approves.
- Safe stop: stop new work, cancel queued work, checkpoint only permitted state, record actor/time/reason and preserve integrity.

## 6. Model-based traceability and verification

Proposed derived engineering requirements and their verification methods are registered in traceability/architecture-derived-requirement-allocation.csv. They are not approved stakeholder requirements. Existing source requirements and architecture issues retain their original status until explicitly reconciled.

## 7. Behavioral view index

- 64: source-to-data-product publication sequence
- 65: human decision review sequence
- 66: planning and simulation run sequence
- 67: model governance and release sequence
- 68: Edge enrollment, release, offline and sync sequence
- 69: authorized defensive exercise and after-action sequence
- 70–73: DecisionCase, SimulationRun, EdgeNode and DataProduct state machines

## 8. Acceptance

Each behavior must be traced to accepted system requirements, service contracts, SysML action/state elements, failure tests and accountable owners. These diagrams are proposed logical views and must be parsed/rendered, reconciled against SysML and approved before visualization/simulation baseline freeze.
