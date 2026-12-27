# Aggregate Boundaries, Ownership and Invariants

- Document ID: `KAFIL-ARCH-DATA-0006`
- Version: 0.2.0
- Status: Proposed DDD aggregate model

## 1. Aggregate design principles

- An aggregate is a transactional consistency boundary, not a synonym for a service or data table.
- Each aggregate has one root and protects invariants through the owning context.
- Other contexts reference aggregate IDs and consume published facts; they do not update another context's aggregate.
- Large or slow work is performed asynchronously and records a job/run aggregate.
- Immutable evidence and decision histories are append-oriented; corrections are new versions/events.
- Avoid one platform-wide aggregate or global transaction.

## 2. Proposed aggregate catalogue

The catalogue defines **15 proposed aggregate roots**. The ESV Snapshot Product is tracked separately as a **read-only published data product**, not counted as a sixteenth aggregate root.

| Context candidate | Aggregate root | Core invariants | Main commands | Published events |
|---|---|---|---|---|
| BC-COL | SourceRecord | Source is authorized for declared purpose; source namespace and reference are stable; integrity digest recorded; corrections versioned | RegisterSourceRecord, ValidateSourceRecord, MarkSourceRecordUnavailable | SourceRecordRegistered, SourceRecordRejected, SourceRecordVersionPublished |
| BC-COL | IngestionJob | One job ID; state transition valid; retry does not duplicate records; terminal state recorded with error/result | StartIngestion, RetryIngestion, CompleteIngestion, FailIngestion | IngestionStarted, IngestionCompleted, IngestionFailed |
| BC-FUS | EntityRecord | Canonical identity scoped to non-person legal/system entity; merge/split decisions evidence-backed and reviewed; provenance retained | CreateEntityRecord, ProposeEntityLink, ReviewEntityLink, CorrectEntityRecord | EntityRecordCreated, EntitySnapshotPublished |
| BC-FUS | EvidencePackage | All evidence references resolve; integrity metadata present; quality and lineage recorded; published version immutable | CreateEvidencePackage, ValidateEvidence, PublishEvidencePackage | EvidencePackagePublished, EvidencePackageWithdrawn |
| BC-FUS | ESV Snapshot Product (published data product; not an aggregate root) | Snapshot version immutable; owner and schema version explicit; consumers read-only; quality and validity metadata present | BuildSnapshot, ValidateSnapshot, PublishSnapshot | EntitySnapshotPublished |
| BC-KNW | AnalysisCase | Claims reference evidence; support and contradiction separate; assumptions, method version and uncertainty included; review state explicit | CreateHypothesis, AddEvidenceReference, EvaluateClaim, PublishAnalysis | AnalysisCaseUpdated, AnalysisPackagePublished |
| BC-KNW | CausalModel | Variable definitions, assumptions, data lineage and version required; causal inference distinguished from correlation | DefineCausalModel, EvaluateAssumptions, RunCausalAnalysis, PublishCausalResult | CausalModelVersionPublished, CausalAnalysisCompleted |
| BC-DEC | DecisionCase | Every case has accountable owner; submitted version immutable; approval only by authorized human; policy result and evidence bound to version | OpenDecisionCase, SubmitForReview, ApproveDecision, RejectDecision, PlaceOnHold | DecisionCaseOpened, DecisionContextApproved, DecisionRejected, DecisionHeld |
| BC-DEC | DecisionRecord | Decision record references a case version, human authority, rationale, evidence and policy evaluation; no silent edits | RecordDecision, AppendDecisionCorrection, ArchiveDecision | DecisionRecorded, DecisionRecordCorrected, DecisionArchived |
| BC-PLN | ScenarioSet | Versioned assumptions and constraints; scope and horizon defined; source references retained | CreateScenarioSet, ReviseScenarioSet, SubmitScenarioReview | ScenarioSetPublished, ScenarioSetSuperseded |
| BC-PLN | PlanAlternative | Plan has declared purpose, criteria, constraints, risk and review state; only permitted lawful scope | CreatePlanAlternative, EvaluatePlan, ComparePlans, SubmitPlanForReview | PlanEvaluated, PlanReviewRequested |
| BC-SIM | ModelVersion | Model has owner, code/config/data lineage, model card, evaluation result and approval state | RegisterModelVersion, EvaluateModel, ApproveModelVersion, DeprecateModel | ModelVersionRegistered, ModelVersionApproved, ModelVersionDeprecated |
| BC-SIM | SimulationRun | Run binds model version, input/scenario, parameter set, seed and environment; results immutable after completion | SubmitSimulationRun, CancelSimulationRun, CompleteSimulationRun | SimulationRequested, SimulationCompleted, SimulationFailed |
| BC-OPS | WorkflowInstance | Every transition valid; policy and actor authorization checked; HOLD cannot autonomously resume; STOP terminal | RequestWorkflowTransition, PlaceWorkflowOnHold, ResumeWorkflow, StopWorkflow | WorkflowStateChanged, WorkflowHeld, WorkflowStopped |
| BC-OPS | Alert | Owner assigned; lifecycle transition valid; duplicate and dismissal rationale recorded; closure evidenced | RaiseAlert, TriageAlert, AcknowledgeAlert, ResolveAlert, CloseAlert | AlertRaised, AlertAcknowledged, AlertResolved |
| BC-OPS | Incident | Declaration authority and impact rationale present; response actions authorized; evidence preserved; closure validated | DeclareIncident, UpdateIncidentImpact, RecordResponse, ValidateRecovery, CloseIncident | IncidentDeclared, IncidentUpdated, IncidentRecovered, IncidentClosed |

## 3. Consistency boundaries

Strong consistency is required inside each aggregate transaction for its invariants. Between contexts, data exchange is asynchronous by default; synchronous API calls are used for bounded validation, policy and authority checks.

Cross-context coordination uses process managers/sagas only when a long-running workflow requires it. Each participant owns its state and validates incoming commands.

## 4. Data ownership constraints

- Fusion owns EntityRecord and EvidencePackage write models.
- Knowledge owns analysis claims and causal models.
- Decision Governance owns DecisionCase and DecisionRecord.
- Planning owns ScenarioSet and PlanAlternative.
- Simulation owns ModelVersion and SimulationRun.
- Operations owns WorkflowInstance, Alert and Incident operational state.
- Governance owns identity, policy, classification and audit records.
- F0 transports and distributes contracts; it does not own all domain records.
- ESV snapshot owner remains a proposal under ADR-003.

## 5. Cross-aggregate references

Use canonical IDs and immutable version references. Never duplicate the authoritative write model in downstream context. A context may materialize a read projection with source owner, schema version, refresh time, classification and provenance.

## 6. Concurrency and versioning

- Optimistic concurrency/version checks on state transitions.
- ETags or aggregate version numbers for API updates.
- Idempotency keys on command submission.
- Event IDs and causation/correlation IDs for asynchronous propagation.
- Explicit conflict responses; never silently last-write-wins for decisions or approvals.
- Use append-only correction records for evidence and decision history.

## 7. Approval and HOLD invariants

1. Authentication is not authorization.
2. Approval requires an actor whose delegated authority covers the action/scope.
3. No approval is inferred from silence, timeout, model confidence or system status.
4. HOLD is a protected state and only an authenticated human authority may resume after revalidation.
5. STOP is terminal for the workflow instance.
6. Rejected/held/approved states remain auditable.


## 8. Service-level ownership reconciliation

The earlier 15-root conceptual catalogue is preserved; it is not replaced by the 26 candidate service profiles. The service profiles use a finer decomposition and include objects that may be read models or published products rather than aggregates.

See:
- [DDD ownership reconciliation](../../module-catalog/ddd-ownership-reconciliation.json)
- [Domain model realization and ownership](../04-logical-architecture/06-domain-model-realization-and-ownership.md)
- [ADR-010](../../architecture-decisions/ADR-010-aggregate-and-data-product-authority.md)

Current review disposition: 22 aggregate-root candidates, three read-model/data-product reviews and one policy ownership conflict across the 26 service profiles. These are all proposed, not accepted. The 15 legacy context-level root names and three cross-cutting governance candidates remain preserved as separate inventories.

Policy bundles remain centrally authored, signed, approved and revoked. OPS-02 is a runtime evaluation/enforcement candidate, not an authoring authority. ESV remains a separate immutable read-only product pending ADR-003.
