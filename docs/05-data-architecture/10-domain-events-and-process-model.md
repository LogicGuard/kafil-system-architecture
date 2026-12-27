# Domain Event and Cross-Context Process Model

- Document ID: `KAFIL-ARCH-DATA-0010`
- Version: 0.2.0
- Status: Proposed logical event/process catalogue; no broker topics or production workflows provisioned

## 1. Event semantics

A domain event is an immutable fact that has occurred in the owning context. It is not a command, transport receipt, database row or permission grant.

Every event envelope must identify:
- event/message ID and schema version;
- producer context and authoritative aggregate ID/version;
- occurred-at, published-at and recorded-at timestamps;
- correlation ID and causation ID;
- classification, purpose and provenance reference;
- payload with only the minimum fields required by authorized consumers.

Transport metadata does not replace domain authorization. A consumer validates schema, producer authority, purpose and access policy independently.

## 2. Core bounded process chains

### P-01 — Authorized source intake to evidence publication

`RegisterSourceRecord` → candidate `SourceRecordRegistered` → intake validation → candidate `IngestionCompleted` → separately approved downstream processing.

The former Fusion-resolution continuation is held: `EntitySnapshotPublished` remains a candidate event from restricted FUS-01 with no authorized consumer. The source-to-ingestion event chain is also not a live feed: COL-01/COL-02 are mixed-gate candidate boundaries and their producer paths are unresolved.

Boundaries:
- Collection owns source registration and ingestion state.
- FUS-01/M2-D is a restricted source-trace candidate only; it has no approved runtime or authorized consumer path.
- Evidence-package publication remains a separate FUS-05 proposal, with inputs subject to producer-boundary approval.
- The process is asynchronous after the source registration command is accepted.
- Failed, incomplete or unauthorized input is rejected or quarantined; it is not promoted as evidence.
- Evidence packages are immutable once published; correction or withdrawal creates a new version/event.

### P-02 — Evidence to governed analysis

`EvidencePackagePublished` → Knowledge case creation/update → `AnalysisPackagePublished` or `RiskAssessmentPublished`.

Boundaries:
- Knowledge references immutable evidence package IDs and versions.
- Claims preserve support, contradiction, assumptions, method version and uncertainty.
- A model or analyst output remains an analytical claim, not an authoritative fact or decision.
- This workflow is bounded to aggregate enterprise, economic, infrastructure and system-resilience analysis.

### P-03 — Analysis to human decision record

`AnalysisPackagePublished` → Decision case opened → policy/authority validation → human review → `DecisionReviewCompleted` → human authorization → `DecisionRecorded` or `DecisionHeld` / `DecisionRejected`.

Boundaries:
- Decision Governance owns the case and decision record.
- Policy evaluation can deny or hold a requested transition; it cannot grant human delegated authority by itself.
- Approval is bound to the exact case version, evidence references, rationale and authorized human actor.
- Silence, timeout, model confidence or workflow state never implies approval.

### P-04 — Planning to bounded simulation

Approved decision context → `ScenarioSetPublished` → `SimulationRequested` → isolated run → `SimulationCompleted` / `SimulationFailed` → `SimulationResultPublished`.

Boundaries:
- Planning owns scenario assumptions and high-level alternatives.
- Simulation owns model version and run reproducibility.
- Results are conditional on model, parameters, inputs and uncertainty; they are not facts or approvals.
- Workloads are quota-bounded and isolated. Only centrally approved models and permitted uses are eligible.

### P-05 — Governed operations and incident handling

Typed workflow request → OPS-02 policy evaluation → OPS-01 state validation → `WorkflowStateChanged` / `WorkflowHeld` / `WorkflowStopped`; service signals may separately produce `AlertRaised`, and a human-authorized process may declare an incident.

Boundaries:
- Operations owns workflow, alert and incident lifecycle only.
- It does not update the authoritative business state of Collection, Fusion, Knowledge, Decision, Planning or Simulation.
- HOLD requires authenticated human revalidation before resume; STOP is terminal.
- Commands are constrained to workflow state transitions and authorized administrative operations, not general external action execution.

## 3. Event-to-owner register

| Event | Authoritative producer | Consumer intent | Consistency |
|---|---|---|---|
| SourceRecordRegistered | Collection | Intake to Fusion | At-least-once, idempotent |
| IngestionCompleted | Collection | Completion status and authorized downstream processing | At-least-once |
| EntitySnapshotPublished | FUS-01 / Fusion candidate | Held candidate entity-state projection; producer gate RESTRICTED_REDESIGN and no authorized consumer | Not an authorized product/feed |
| EvidencePackagePublished | Fusion | Evidence reference for Knowledge / audit | Immutable product |
| AnalysisPackagePublished | Knowledge | Decision review input | Versioned analytical product |
| RiskAssessmentPublished | Knowledge | Decision context input | Versioned analytical product |
| DecisionCaseOpened | Decision | Workflow/read-model update | Domain fact |
| DecisionReviewCompleted | Decision | Human review milestone | Domain fact; not approval |
| DecisionRecorded | Decision | Planning/Operations/audit | Human-authorized immutable record |
| ScenarioSetPublished | Planning | Simulation input | Versioned product |
| SimulationRequested | Planning | Bounded computation request | Idempotent request |
| SimulationCompleted | Simulation | Completion and run metadata | Domain fact |
| SimulationResultPublished | Simulation | Planning/Decision analysis | Immutable result product |
| PolicyDecisionRecorded | OPS-02 runtime | Enforcement/audit trace | Policy evaluation fact |
| WorkflowStateChanged | Operations | Authorized subscribers | Aggregate-version ordered |
| AlertRaised / AlertResolved | Operations or monitored service | Triage and response | Idempotent lifecycle events |
| IncidentDeclared / IncidentClosed | Operations | Governance and operational review | Human-authorized lifecycle facts |

The event list is a proposed domain-process view and is not proof of current AsyncAPI coverage. `EntitySnapshotPublished` is retained in AsyncAPI for source traceability, but its only candidate producer is restricted FUS-01 and its authorized consumer list is empty. No ESV producer is thereby approved. The exact contract coverage and ownership gaps are recorded in [event-contract-gap-register.json](../../interfaces/event-contract-gap-register.json). It does not create broker topics, guarantee delivery beyond the documented baseline, or supersede the OpenAPI/AsyncAPI draft contracts.

## 4. Outbox/inbox and idempotency

For a state change that must publish an event:
1. Validate actor, authority, policy, command version and aggregate preconditions.
2. Commit aggregate state and outbox record atomically.
3. Publish from the outbox with bounded retry and observable delivery state.
4. Consumer validates schema, producer, purpose, authorization and aggregate version.
5. Consumer commits local state and inbox/idempotency receipt atomically.
6. Poison or incompatible messages are quarantined with owner and remediation path.
7. Replay requires explicit authorization, bounded scope and audit evidence.

Delivery is at-least-once by default. Global event ordering is not assumed. Ordering is defined per aggregate or partition key.

## 5. Saga/process-manager rules

A saga is justified only when a long-running process crosses multiple context owners. The process manager owns only process state and timeout/compensation logic; every participant retains its own aggregate authority.

A saga must define:
- start event and correlation key;
- participating contexts and typed requests;
- timeout, retry and cancellation behavior;
- compensation or safe-stop semantics;
- HOLD/STOP control and human escalation;
- process audit trail and replay constraints.

No saga may bypass a context's authorization, write into another context's database or turn an analytical event into an external action.

## 6. Unresolved contract decisions

Physical topic names, schema IDs, partition keys, ordering windows, retention durations, retry quotas and numerical latency objectives remain TBD. Provider/consumer fixtures and contract-conformance tests must be added before any interface is implementation-approved.


## 7. AsyncAPI coverage and producer ownership gaps

The current AsyncAPI baseline has 20 channels: 13 domain messages and seven Edge messages. The 28 candidate service profiles declare 37 distinct produced logical event names. Name-level comparison shows:

- 11 service-produced domain events already represented in AsyncAPI.
- 26 service-produced event names are not yet represented in AsyncAPI.
- Two existing AsyncAPI domain messages, `DecisionContextApproved` and `SimulationRequested`, lack a producer mapping in the candidate service profiles.
- Six additional transition names in this process view are still process-model candidates and are not yet in the 28-service produced-event list.

These counts identify contract work; they do not imply that missing events should all become separate topics. Semantic deduplication, event-versus-command classification, authoritative producer, payload, consumer need and lifecycle must be reviewed before changing AsyncAPI. The register is statically checked against the current profile and AsyncAPI documents in CI.
