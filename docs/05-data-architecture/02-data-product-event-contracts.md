# Initial Data Product and Event Contract Catalogue

- Catalogue ID: `KAFIL-IF-DATA-0001`
- Version: 0.1.0
- Status: Proposed logical contracts; not yet API schemas

## 1. Contract envelope

Every published event/data product should carry:
- `contract_name`
- `schema_version`
- `message_id`
- `correlation_id`
- `causation_id` (when applicable)
- `producer_context`
- `occurred_at`
- `published_at`
- `classification`
- `purpose`
- `provenance_ref`
- `payload`

Security and authorization metadata must be enforced by trusted transport and policy services; a payload field alone is not an authorization control.

## 2. Initial event catalogue

| Event | Producer | Consumer examples | Purpose |
|---|---|---|---|
| SourceRecordRegistered | Collection | Fusion | Notify that an approved source record is available |
| IngestionCompleted | Collection | Operations, Fusion | Report ingestion outcome and quality summary |
| EvidencePackagePublished | Fusion | Knowledge, Audit | Publish a versioned evidence package reference |
| EntitySnapshotPublished | Fusion | Knowledge, Planning, Simulation | Publish a governed entity/system snapshot |
| AnalysisPackagePublished | Knowledge | Decision | Publish an analytical package with uncertainty and provenance |
| DecisionContextApproved | Decision | Planning, Operations | Publish a human-approved decision context |
| SimulationRequested | Planning | Simulation | Request a bounded simulation run |
| SimulationCompleted | Simulation | Planning, Decision, Audit | Report completion and reproducibility metadata |
| SimulationResultPublished | Simulation | Planning, Decision | Publish a validated result set |
| WorkflowCommandRequested | Operations | Owning context | Request a permitted workflow transition |
| WorkflowStateChanged | Operations | Relevant subscribers | Publish governed workflow status |
| AlertRaised | Operations / monitored service | On-call and relevant owner | Create an operational alert |
| AlertResolved | Operations / monitored service | On-call and audit | Record resolution and evidence |

The term “command” in `WorkflowCommandRequested` refers only to an authorized business/operational workflow transition. It must not be used as a generic mechanism to execute external or harmful actions.

## 3. API boundaries

| API family | Owner | Operations | Contract requirement |
|---|---|---|---|
| Source Intake API | Collection | Register, validate, and retrieve ingestion status | Source authorization, quotas, idempotency |
| Evidence Query API | Fusion | Query published evidence packages | Access policy, provenance, pagination |
| Analytical Product API | Knowledge | Retrieve claims and analysis packages | Evidence references, uncertainty and model version |
| Decision Record API | Decision | Create/review/approve decision records | Role/authority checks, policy evaluation, immutable history |
| Scenario API | Planning | Manage scenario sets and assumptions | Versioning, constraints and reproducibility |
| Simulation API | Simulation | Submit, cancel, inspect runs | Bounded resource quotas, run isolation, model provenance |
| Workflow API | Operations | Manage alert and workflow state | Explicit state machine, owner, idempotency and audit |
| Audit Query API | Governance | Query authorized audit records | Immutable source, purpose-limited disclosure |

## 4. Compatibility policy

- Additive optional fields may be backward compatible when consumers tolerate unknown fields.
- Removing or changing the meaning/type of a field requires a new major schema version or an explicit migration plan.
- Event names are immutable; semantic changes require a new version or a new event.
- Consumers must reject unknown critical versions safely and route them to quarantine/dead-letter handling.
- Producers must publish schema and compatibility metadata before enabling a new version.
- Contract tests are mandatory at producer and consumer boundaries.

## 5. Reliability semantics

- Delivery is at-least-once unless a contract explicitly proves stronger semantics.
- Consumers must be idempotent on `message_id` or aggregate key.
- Retries use bounded exponential backoff and jitter; retry exhaustion routes to an observable dead-letter workflow.
- Ordering is guaranteed only within a declared partition or aggregate key.
- Eventual consistency windows must be documented per data product.
- Replay and backfill must be authorized, rate-limited and audited.

## 6. Not yet specified

This catalogue deliberately does not invent REST paths, JSON schemas, Kafka topics, database table names, authentication claims or numerical QoS values. Those require the detailed context ownership and deployment decisions.
