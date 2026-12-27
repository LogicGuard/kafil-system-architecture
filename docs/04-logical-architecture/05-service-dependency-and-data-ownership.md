# Candidate Service Dependency and Data Ownership Matrix

- Document ID: `KAFIL-ARCH-SVC-0002`
- Version: 0.1.0
- Status: Proposed operating profiles; no runtime service is approved

## 1. Interpretation

This matrix adds data and event ownership to the candidate microservice decomposition. Every row is a candidate boundary. Aggregate roots, dependencies, and event names are design proposals, not deployed contracts. Service scope is the intersection of service and module gates; mixed-gate services remain non-deployable. DEC-02 and OPS-01 are restricted source-trace placeholders; DEC-05/OPS-06/OPS-07 are independent candidate boundaries. Generic WorkflowStateChanged is held; ExerciseCompleted belongs only to the proposed OPS-06 exercise-session lifecycle. KNW-02/03 are restricted source-trace placeholders; KNW-04/05/06 are independent candidates with no live producer or consumer contracts. FUS-01/FUS-02 and COL-01/COL-02 are restricted source-trace placeholders with no operational endpoints or producer events.

## 2. Candidate service profiles

| Service | Context | Layer | Aggregate roots | Produces | Candidate dependencies |
|---|---|---|---|---|---|
| `KAFIL-SVC-COL-01` Restricted Policy & Designation Monitoring — Source Trace Only | BC-COL | L1 | — | — (held) | — |
| `KAFIL-SVC-COL-02` Restricted Maritime & Crypto Observation — Source Trace Only | BC-COL | L1 | — | — (held) | — |
| `KAFIL-SVC-COL-03` Global Standards & Regulatory Change Monitor | BC-COL | L1 | StandardsDeltaProduct (read model) | No event assigned | Authorized public/contracted standards sources |
| `KAFIL-SVC-COL-04` Sales Channel Aggregate Analytics | BC-COL | L1 | SalesChannelAggregate (read model) | No event assigned | Authorized aggregate commercial data |
| `KAFIL-SVC-COL-05` Technology Market & Patent Trend Monitor | BC-COL | L1 | TechnologyTrendAggregate (read model) | No event assigned | Public/authorized patent and commercial aggregates |
| `KAFIL-SVC-COL-06` Economic Infrastructure Resilience Indicators | BC-COL | L1 | InfrastructureResilienceIndicator (read model) | No event assigned | Approved coarse-grained economic/infrastructure datasets |
| `KAFIL-SVC-FUS-01` Entity & Record Resolution — Restricted Source Trace | BC-FUS | L2 | — | EntitySnapshotPublished (held; no authorized consumer) | — |
| `KAFIL-SVC-FUS-02` Restricted Graph/Risk Scope — Source Trace Only | BC-FUS | L2 | — | — | — |
| `KAFIL-SVC-FUS-03` Trade Flow Analysis | BC-FUS | L2 | TradeFlowBalance | TradeFlowReconciled | FUS-05; no approved upstream observation feed |
| `KAFIL-SVC-FUS-04` Multimodal Fusion | BC-FUS | L2 | MultimodalObservation | FusionResultPublished | FUS-05; COL-01/COL-02 source paths held |
| `KAFIL-SVC-FUS-05` Evidence & Lineage | BC-FUS | L2 | EvidencePackage | EvidencePackagePublished | FUS-03, FUS-04, FUS-06 |
| `KAFIL-SVC-FUS-06` Aggregate Network & Temporal Projection | BC-FUS | L2 | Read model: GraphProjection / TemporalRelation | GraphProjectionPublished (candidate; not in AsyncAPI) | No approved upstream producer contract yet |
| `KAFIL-SVC-FUS-07` Payment Rail Capacity & Resilience Analytics | BC-FUS | L2 | Read model: PaymentRailCapacityAssessment | No event assigned | Approved aggregate datasets; no transaction-level feed |
| `KAFIL-SVC-KNW-01` Hypothesis & Causal Analysis | BC-KNW | L3 | AnalysisCase | AnalysisPackagePublished | FUS-05 |
| `KAFIL-SVC-KNW-02` Restricted Pattern Library — Source Trace Only | BC-KNW | L3 | — | — (held) | — |
| `KAFIL-SVC-KNW-03` Restricted Adversarial & Threat Analysis — Source Trace Only | BC-KNW | L3 | — | — (held) | — |
| `KAFIL-SVC-KNW-04` Governed Theory & Invariant Extraction | BC-KNW | L3 | TheoryInvariantProduct (read model) | No event assigned | FUS-05 evidence product; contract TBD |
| `KAFIL-SVC-KNW-05` Long-Horizon Trend Analysis | BC-KNW | L3 | LongHorizonTrendSeries (read model) | No event assigned | FUS-05 evidence product; contract TBD |
| `KAFIL-SVC-KNW-06` Authorized Defensive Vulnerability Assessment | BC-KNW | L3 | DefensiveVulnerabilityFinding (read model) | No event assigned | FUS-05 evidence; authorized scope proof required |
| `KAFIL-SVC-DEC-01` Decision Case & Workbench | BC-DEC | L4 | DecisionCase | DecisionCaseOpened, DecisionReviewCompleted | KNW-01, OPS-02; no RiskAssessmentPublished producer is currently authorized |
| `KAFIL-SVC-DEC-02` Restricted Option Design & Course-of-Action Scope — Source Trace Only | BC-DEC | L4 | — | — (held) | — |
| `KAFIL-SVC-DEC-03` Decision Explainability | BC-DEC | L4 | ExplanationPackage | ExplanationPublished | FUS-05, KNW-01, DEC-05 |
| `KAFIL-SVC-DEC-04` Decision Record & Audit | BC-DEC | L4 | DecisionRecord | DecisionRecorded, DecisionRecordCorrected | DEC-01, OPS-02, OPS-04 |
| `KAFIL-SVC-PLN-01` Scenario & Robust Planning | BC-PLN | L5 | ScenarioSet | ScenarioSetPublished, PlanEvaluated | DEC-04, SIM-01, SIM-02, SIM-03, SIM-04 |
| `KAFIL-SVC-PLN-02` Resource & Timeline Planning | BC-PLN | L5 | ResourcePlan | PlanSchedulePublished | PLN-01 |
| `KAFIL-SVC-SIM-01` Digital Twin & Calibration | BC-SIM | L6 | ModelVersion | ModelVersionPublished, ModelCalibrated | PLN-01, OPS-02, F0-SCHEMA |
| `KAFIL-SVC-SIM-02` Impact & Counterfactual Simulation | BC-SIM | L6 | SimulationRun | SimulationCompleted, SimulationResultPublished | SIM-01, PLN-01, F0-EVENT |
| `KAFIL-SVC-SIM-03` Economic System Simulation | BC-SIM | L6 | EconomicModelRun | EconomicSimulationCompleted | SIM-01, PLN-01, F0-EVENT |
| `KAFIL-SVC-SIM-04` Network & Strategic Scenario Analysis | BC-SIM | L6 | NetworkScenario | NetworkScenarioCompleted | SIM-01, PLN-01, F0-EVENT |
| `KAFIL-SVC-SIM-05` Multi-Agent Simulation Sandbox | BC-SIM | L6 | SimulationExperiment | AgentExperimentCompleted | SIM-01, PLN-01, F0-EVENT |
| `KAFIL-SVC-OPS-01` Restricted Mosaic & Second-Order Coordination — Source Trace Only | BC-OPS | L7 | — | — (held) | — |
| `KAFIL-SVC-OPS-02` Policy & Guardrail Runtime | BC-OPS | L7 | PolicyBundle | PolicyDecisionRecorded | F0-IAM, F0-SCHEMA, F0-AUDIT |
| `KAFIL-SVC-OPS-03` Operator Workspace | BC-OPS | L7 | WorkspaceView | WorkspaceStateUpdated | OPS-05, KNW-01, DEC-01, DEC-04, OPS-06 (ExerciseCompleted only) |
| `KAFIL-SVC-OPS-04` Operational Audit & Review | BC-OPS | L7 | OperationalRecord | OperationalRecordAppended, ReviewPublished | OPS-05, DEC-04, F0-AUDIT, OPS-06 (ExerciseCompleted only) |
| `KAFIL-SVC-OPS-05` Alert & Incident Management | BC-OPS | L7 | Alert | AlertRaised, AlertResolved, IncidentDeclared, IncidentClosed | OPS-04, F0-OBS |
| `KAFIL-SVC-DEC-05` Governed Multi-Criteria Option Evaluation | BC-DEC | L4 | Read model: OptionEvaluationScorecard | OptionsEvaluated (candidate) | KNW-01, OPS-02; human review required |
| `KAFIL-SVC-OPS-06` Human-Governed Team Exercise Coordination | BC-OPS | L7 | TeamExerciseSession | ExerciseCompleted (candidate) | DEC-01, DEC-04, OPS-02; human authorization mandatory |
| `KAFIL-SVC-OPS-07` Authorized Defensive Exercise Validation | BC-OPS | L7 | Read model: ExerciseValidationReport | No event assigned | OPS-06 ExerciseCompleted + FUS-05 evidence; authorized scope proof required |

## 3. Ownership and dependency constraints

1. A service may write only its own aggregate roots.
2. F0 services provide integration, schema, identity, lineage, audit and observability functions; they do not own all domain facts.
3. Consumers use typed APIs, events or published data products, not direct writes to another service's persistence.
4. Event names in this matrix are logical contract names; physical topics, partitions and retention are TBD.
5. Candidate dependency edges require failure-mode, latency, authorization and contract review.
6. Cross-context calls that become chatty should be redesigned around published immutable data products or asynchronous processing.
7. Service ownership, criticality, SLO and recovery profiles are TBD—not inferred from functional layer.

## 4. F0 capability profiles

The eight F0 candidates are cross-cutting infrastructure capabilities. Their responsibility and state ownership are recorded separately in `candidate-service-operating-profiles.json`.

## 5. Required approval fields per service

A service cannot be approved until its profile declares:
- domain and technical owner;
- authoritative write model and aggregate invariants;
- API and event schemas with version compatibility;
- authentication, authorization and data-classification policy;
- deployment profile and resource boundary;
- SLI/SLO, error budget and load model;
- dependency failure behavior and recovery objective;
- runbook, on-call route and evidence retention;
- implementation gate and legal/privacy review.

## 6. Cross-service data consistency

Use outbox/inbox or equivalent reliable publication where persistence and event emission must be atomic. Consumers are idempotent and replay-safe. State-changing commands use the owning service API and optimistic version checks. A service does not rely on global transaction semantics.
