# DDD Context Map and Layer Crosswalk

- Document ID: `KAFIL-ARCH-DDD-0001`
- Version: 0.1.0
- Status: Proposed canonicalization; source alternatives preserved

## 1. Non-equivalence rule

A functional layer, a DDD bounded context, a module, and a deployable microservice are four different modeling concepts:

- **Functional layer:** capability grouping and functional responsibility.
- **Bounded context:** semantic boundary with a domain model and ownership of its write model.
- **Module:** source catalogue unit (69 items).
- **Microservice:** independently deployable runtime unit with explicit operational and data ownership.

No one-to-one relationship is assumed.

## 2. Source context models that must remain visible

### DA1 source model

Six bounded contexts are named:
1. Collection
2. Fusion
3. Knowledge
4. Decision
5. Planning
6. Simulation

### DM1 source model

A second six-context description names:
1. Collection
2. Fusion
3. Causal
4. Decision / DMDU
5. Digital Twin
6. Mosaic C2

These two source descriptions are not identical. In DM1, Planning appears to be represented within Decision/DMDU, while Causal is separated from Knowledge and Mosaic C2 is an explicit context. This is a source-level conflict, not a typo to silently normalize.

## 3. Proposed canonical bounded-context candidates

| Candidate BC | Domain responsibility | Primary layer alignment | Write ownership proposal | Status |
|---|---|---|---|---|
| BC-COL Collection | Source registration, authorization metadata, acquisition jobs, normalization intake | L1 | SourceRecord, IngestionJob | Proposed |
| BC-FUS Fusion | Entity/record resolution, relationships, temporal correlation, evidence assembly | L2 | FusionRecord, EntityLink, EvidencePackage | Proposed |
| BC-KNW Knowledge | Hypotheses, causal models, analytical claims, knowledge products | L3 | Hypothesis, Claim, CausalModel | Proposed |
| BC-DEC Decision Governance | Decision cases, criteria, risk assessments, decision rationale, approval record | L4 | DecisionCase, DecisionRecord, Approval | Proposed |
| BC-PLN Planning | Scenario portfolios, plans, resource assumptions, schedules, robustness assessments | L5 | Plan, ScenarioSet, PlanningConstraint | Proposed |
| BC-SIM Simulation | Digital-twin models, simulation runs, calibration, results, uncertainty | L6 | ModelVersion, SimulationRun, ResultSet | Proposed |
| BC-OPS Operations & Coordination | Governed workflow states, service alerts, operator collaboration, after-action records | L7 | WorkflowInstance, Alert, OperationalRecord | Proposed |

This seven-candidate map is an engineering proposal derived to preserve the seven functional responsibilities. It is not a claim that the source documents approved seven bounded contexts.

## 4. F0 treatment

F0 is a horizontal platform capability and shared integration/data fabric. It is not a domain bounded context by default and must not become an ownerless shared database.

Proposed capability slices:
- Event backbone and schema registry
- API and integration gateway
- Data catalog, lineage and quality metadata
- Evidence integrity and audit services
- Shared data-product distribution
- Identity, policy and access enforcement integration

Each slice must have explicit service ownership and persistence rules. Shared read models are published as governed data products; cross-context writes into another context's database are prohibited.

## 5. Entity-State Vector (ESV)

The source material describes ESV as a shared read-only kernel/data product. The following ownership rule is proposed:

- Fusion context owns the authoritative construction and versioning of an ESV snapshot.
- Consumers in Knowledge, Decision, Planning, Simulation, and Operations receive immutable, versioned projections.
- Consumers do not write directly to the ESV store.
- ESV schema changes use an explicit compatibility and migration policy.
- If future domain analysis establishes different ownership, record the change through an ADR.

Status: proposed, pending owner acceptance.

## 6. Context relationship patterns

| Upstream | Downstream | Pattern | Contract |
|---|---|---|---|
| Collection | Fusion | Published event / conformist consumer behind ACL | SourceRecordRegistered, IngestionCompleted |
| Fusion | Knowledge | Published data product / customer-supplier | EvidencePackagePublished, EntitySnapshotPublished |
| Knowledge | Decision | Published analytical product | AnalysisPackagePublished, HypothesisReviewed |
| Decision | Planning | Customer-supplier with approval boundary | DecisionContextApproved |
| Planning | Simulation | Request/reply plus asynchronous run events | SimulationRequested, SimulationCompleted |
| Simulation | Planning / Decision | Published result product | SimulationResultPublished |
| Operations | All contexts | Orchestration via contracts, not direct database access | WorkflowCommandRequested, WorkflowStateChanged |
| F0 | All contexts | Shared infrastructure and governed data distribution | Versioned schemas and platform events |

The operations context may coordinate workflow but must not bypass domain authorization or own other contexts' business facts.

## 7. Data ownership constraints

1. Each context owns its authoritative write model.
2. Cross-context data exchange occurs through APIs, events, or published immutable data products.
3. CQRS is applied only where read/write workload and consistency requirements justify it.
4. Anti-corruption layers isolate external source formats and legacy models.
5. No direct shared-table writes across bounded contexts.
6. Event consumers must be idempotent and maintain replay/recovery semantics.
7. Every published data product carries lineage, schema version, classification, quality status, and retention metadata.

## 8. Open decisions

- Decide whether the canonical context model is six contexts with subdomains or seven contexts as proposed.
- Confirm the owner of the Entity-State Vector and its lifecycle.
- Decide whether Causal is a subdomain within Knowledge or a separate bounded context.
- Decide whether Mosaic C2 is a domain context or an operations/application orchestration layer.
- Define aggregate roots and invariants only after source DM3/DM4 recovery; current detailed source material is incomplete.
