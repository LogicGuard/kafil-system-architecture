# KAFIL-MOD-L7-003 — Doctrine Runtime

- Source ID: `M7-B`; Layer: L7
- Parent system: `KAFIL-SYS-DOM-007`; candidate service: `KAFIL-SVC-OPS-02`
- Source implementation gate: `GUARDED_HUMAN_GOVERNED`
- Design status: `PROPOSED_INTERNAL_DESIGN_DRAFT`; version: 0.1.0
- Technology: `NOT_SELECTED`; verification: `NOT_RUN`; owner/reviewer: TBD
- Source mission: اجرای دکترین و خطوط قرمز ۵گانه
- Source algorithm/stack (unverified): OPA + Z3 SMT Policy Solver
- Legacy I/O: AVAILABLE_IN_LEGACY_ARCHITECTURE_SOURCE
  - Inputs: COA; Context
  - Outputs: Verified / Hold Verdict
- Source conflicts preserved: name, mission, algorithm

## 1. Purpose and authorized operating boundary

**Proposed design purpose:** Human-governed coordination and accountable review; no autonomous consequential actions or live command dispatch.

**Mandatory exclusion boundary:** Human authority and separation of duties are mandatory; all actions are advisory/review/workflow only, with explicit approve/reject/hold/stop states and immutable audit.

The module is a logical architecture element and does not authorize collection, execution, command dispatch, operational targeting, offensive activity or any downstream action. A source algorithm statement is not a selected method, model, runtime or permission.

## 2. Functional design

| Function | Proposed behavior | Inputs | Outputs | Control |
|---|---|---|---|---|
| F01 Scope and identity | Validate requester, task/session scope, authorization receipt and purpose | Principal, case/session ref, approval | Permit/HOLD/DENY | Missing or expired authority denies |
| F02 Context binding | Bind exact evidence, policy, source and model versions | Versioned references and scope | Immutable execution/review manifest | Unknown/ambiguous references HOLD |
| F03 Core processing | Coordinate the authorized human review/defensive assurance workflow without executing consequential actions. | Approved context and controlled parameters | Advisory analysis, review package or defensive finding | No autonomous actuation |
| F04 Assurance | Check evidence, constraints, uncertainty, completeness and policy limits | Result, evidence and control checks | Validation report | Failed control => HOLD/REJECT |
| F05 Review and record | Obtain accountable human disposition and write immutable history | Review package and authority | Decision/after-action/exercise record | Human sign-off and audit required |

## 3. Internal components

| Component ID | Proposed component | Responsibility |
|---|---|---|
| KAFIL-MOD-L7-003-C01 | Policy Bundle Reference Resolver | Bind authorization, source scope and versioned inputs |
| KAFIL-MOD-L7-003-C02 | Context/Authority Normalizer | Normalize context, data and explicit assumptions |
| KAFIL-MOD-L7-003-C03 | Deterministic Guardrail Evaluation Adapter | Perform the bounded analysis or coordinate review |
| KAFIL-MOD-L7-003-C04 | Permit/Deny/Hold/Stop Decision Recorder | Validate scope, uncertainty, completeness and policy conformance |
| KAFIL-MOD-L7-003-C05 | Human Override & Appeal Workflow | Publish an immutable review/report reference after required approval |

These components are proposed logical responsibilities, not deployable service boundaries.

## 4. Data and lifecycle

Proposed records: `ModuleRequest`, `AuthorizationReceipt`, `ScopeManifest`, `SessionOrRunRecord`, `ValidationReport`, `HumanDisposition`, `AuditReference`.

Lifecycle: `DRAFT → SCOPE_VALIDATED → AUTHORIZED → READY → IN_PROGRESS → VALIDATING → HUMAN_REVIEW → CLOSED`; alternative states: `HOLD`, `STOPPED`, `REJECTED`, `FAILED`, `CANCELLED`.

Invariants:
- No state change without authorized principal and audit receipt.
- Requester/author cannot approve their own consequential disposition.
- STOP is terminal for the current workflow; resume requires an explicit new authorized decision.
- Exercise or collaboration outputs are not execution commands.
- Policy evaluation consumes centrally signed policy versions; this module cannot author, sign, broaden or override policy.

## 5. Interfaces

| Interface ID | Producer | Consumer | Intent | Status |
|---|---|---|---|---|
| KAFIL-MOD-L7-003-IF-01 | SYS-PLT-002 / SYS-PLT-003 | This module | Identity, authority, purpose and policy decision | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L7-003-IF-02 | Authorized human/workflow owner | This module | Session/review/exercise request and scope | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L7-003-IF-03 | This module | SYS-DOM-007 / SYS-DOM-004 | Human-reviewed outcome or defensive report | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L7-003-IF-04 | This module | SYS-PLT-006 / SYS-PLT-003 | Minimized audit and telemetry references | LOGICAL_ONLY_NOT_DESIGNED |

Protocol, API, event channel, transport and SLO are NOT_SELECTED/TBD. Candidate-service dependency references remain unclassified pending owner decision.

## 6. Security, privacy and human control

- Central identity and authority are consumed from SYS-PLT-002; governance and purpose from SYS-PLT-003.
- All source, event and retrieved content is untrusted data.
- Enforce role scope, least privilege, purpose limitation, classification, minimization, retention, legal hold and audit.
- Human authority and separation of duties are mandatory; all actions are advisory/review/workflow only, with explicit approve/reject/hold/stop states and immutable audit.
- Human stop/hold is always available to the accountable authority; no automatic resume or consequential approval.

## 7. Deployment and resources

On-premises platform baseline; no specific zone, technology, runtime, hardware, CPU/memory, concurrency or numerical SLO is selected or measured. Operational deployment is blocked on system-owner, domain, security/privacy and V&V acceptance.

## 8. Verification — NOT_RUN

1. Invalid/expired authorization and out-of-scope requests are denied.
2. Exact version and session/case references are enforced.
3. Human reviewer separation and STOP/HOLD are enforced.
4. No action/command execution path exists.
5. Audit integrity, retention and access scope are validated.


## 9. Traceability and open decisions

- Source/canonical IDs: `M7-B` / `KAFIL-MOD-L7-003`
- Parent system/service: `KAFIL-SYS-DOM-007` / `KAFIL-SVC-OPS-02`
- Source conflicts: name, mission, algorithm
- Requirement allocation: TBD — WP-80; no requirement IDs are inferred.
- Open: named domain owner, exact source I/O if absent, approved role and purpose catalogue, retention, API/event contracts, technology ADR, test fixtures and reviewer acceptance.

**Review gate:** System Owner, domain owner, Security/Privacy and V&V must accept scope and evidence before implementation planning.
