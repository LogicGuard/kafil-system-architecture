# KAFIL Canonical Domain Glossary

- Document ID: `KAFIL-ARCH-DATA-0005`
- Version: 0.1.0
- Status: Proposed canonical vocabulary, derived from source models

## 1. Modeling convention

The glossary separates source terminology from canonical semantics. A source label does not automatically define a canonical entity, aggregate, table or microservice. Definitions below are proposed and must be reconciled with DA1/DM1 and legacy ontology records.

## 2. Core concepts

| Term | Canonical definition | Owner proposal | Key semantics |
|---|---|---|---|
| SourceRecord | A referenceable record received from an approved source, including source identity, authorization, timestamps, integrity and classification metadata | Collection | Immutable source reference; corrections create new versions |
| IngestionJob | A tracked execution instance that validates and processes a source record or batch | Collection | Idempotent job identity, status, retry and error metadata |
| Observation | A normalized statement about an aggregate enterprise/system/economic condition at a defined time | Collection / originating context | Includes unit, scope, source, quality and temporal semantics |
| EntityRecord | A canonical record for a legal entity, institution, enterprise system, infrastructure asset or abstract system | Fusion | Natural-person entities excluded from baseline operational model |
| EntityLink | A reviewed association between two canonical entity/system records with method, evidence and confidence | Fusion | Must expose uncertainty and reviewer status |
| TemporalRelation | A typed relationship between two entity/system records with valid time and transaction time | Fusion | Relationship type and temporal validity are explicit |
| EventRecord | A business fact or state change that occurred, distinct from a transport envelope | Producing context | Immutable event semantics and schema version |
| EvidenceReference | A reference to source material or data supporting or contradicting a claim | Fusion | Integrity, provenance, quality and access policy |
| EvidencePackage | A curated, versioned set of evidence references and lineage metadata | Fusion | Published as immutable, versioned evidence data product |
| AnalyticalClaim | A testable analytical statement that references supporting and contradicting evidence | Knowledge | Method, assumptions, confidence, uncertainty and review status required |
| Hypothesis | A provisional explanatory statement or candidate relationship that remains open to evidence and review | Knowledge | Never treated as an established fact without validation |
| CausalModel | A documented model of variables and causal assumptions used for aggregate/system-level causal analysis | Knowledge | Includes assumptions, identifiability limits, validation and version |
| Entity-State Vector (ESV) | An immutable, time-stamped snapshot/data product of selected canonical attributes for an approved legal entity or abstract system | Fusion proposed | Shared read-only consumer contract; owner pending ADR-003 |
| DecisionCase | A governed review case that contains issue context, alternatives, constraints, evidence and human review status | Decision Governance | State changes are authorized and audited |
| DecisionRecord | An immutable record of an authorized human decision, its rationale, evidence, policy result and approver | Decision Governance | Cannot be silently overwritten |
| ApprovalRecord | A distinct proof of the human authority and approval event bound to a decision/workflow version | Decision Governance | Authentication does not substitute for authority |
| ScenarioSet | A versioned group of high-level scenario assumptions and constraints | Planning | Assumptions and scope are explicit |
| PlanAlternative | A lawful enterprise/civilian resilience plan evaluated against declared criteria and constraints | Planning | No coercive, lethal or offensive action semantics |
| ModelVersion | A reproducible versioned simulation or ML model with owner, validation and usage restrictions | Simulation / AI governance | Model card and evaluation evidence required |
| SimulationRun | A reproducible execution record for a versioned model and parameter set | Simulation | Includes seed, environment, dataset and execution metadata |
| SimulationResult | A result package containing outputs, uncertainty, calibration and validity references | Simulation | Not treated as a fact or a decision |
| WorkflowInstance | A governed workflow state and transition history | Operations | Policy guarded; HOLD/STOP supported; human authority required |
| Alert | A signal requiring triage, ownership and possible response | Operations / producer | Alert is not automatically an incident |
| Incident | A declared service, defensive security, privacy, integrity, safety or compliance event | Operations / governance | Requires authority, impact, response record and closure evidence |
| AuditRecord | A tamper-evident record of actor, authority, event, target, time and correlation | Governance | Append-only semantics and controlled retention |
| DataProduct | A published, owned, versioned dataset or analytical object with contract and quality metadata | Producing context | Not an ownerless shared database |

## 3. Semantic distinctions

- Evidence is not a claim.
- A claim is not a hypothesis resolution.
- An entity link is not proof of identity.
- A model output is not an authoritative fact.
- An option recommendation is not an approval.
- Approval is not execution.
- A workflow command is not unrestricted control over another service.
- A service alert is not automatically an incident.
- A simulation outcome is conditional on model, assumptions, data, calibration and uncertainty.

## 4. Temporal semantics

Time-bearing domain records distinguish:
- `observedAt`: when the phenomenon was observed;
- `collectedAt`: when a source acquisition occurred;
- `receivedAt`: when KAFIL received the record;
- `processedAt`: when processing completed;
- `validFrom / validTo`: when the statement is considered valid in the modeled world;
- `recordedAt`: when the platform recorded the assertion;
- `publishedAt`: when a data product or event became available.

Do not collapse event time, valid time and processing time into one timestamp.

## 5. Identifier semantics

Every aggregate root and data product has a stable canonical identifier, an owner context and schema version. External source identifiers are preserved separately and are never treated as globally unique without namespace.

## 6. Open definitions

The following require owner review: the precise ESV field inventory, canonical Entity taxonomy, causal-model variable ontology, DecisionCase lifecycle, Scenario taxonomy, classification enum, legal-basis vocabulary and audit-retention schedule.
