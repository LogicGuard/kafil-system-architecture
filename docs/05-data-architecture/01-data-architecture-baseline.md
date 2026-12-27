# KAFIL Data Architecture Baseline

- Document ID: `KAFIL-ARCH-DATA-0001`
- Version: 0.1.0
- Status: Source-aligned design baseline; physical technology selection pending

## 1. Data architecture principles

1. Domain ownership takes precedence over shared-schema convenience.
2. Each bounded context owns its authoritative write model.
3. Cross-context reads use published APIs, events, or governed immutable projections.
4. CQRS is applied where justified by workload and consistency needs; it is not a blanket mandate.
5. Every data product carries provenance, schema version, classification, quality status, retention policy, and access policy.
6. Source records, evidence, analytical claims, decisions, and model outputs remain distinguishable.
7. Personal data is minimized and is excluded from person-level scoring, targeting, or covert tracking workflows.

## 2. Source conceptual model

The source model names the following concepts:
- Entity
- Relation (temporal)
- Event
- Evidence
- COA / option record
- Decision
- Scenario
- State Vector / Entity-State Vector (ESV)

The source lineage sequence is represented as:

`Source → Evidence → Claim → Event → State Vector → Option/Scenario → Decision`

This is a provenance chain, not a requirement that every record pass through every stage.

## 3. Proposed canonical ownership

| Concept / data product | Proposed owner | Consumers | Notes |
|---|---|---|---|
| SourceRecord | Collection | Fusion, Governance | Original source reference, collection timestamp, authorization basis, checksum and source metadata |
| IngestionJob | Collection | Operations, Audit | Job state and connector metadata |
| EntityRecord / EntityLink | Fusion | Knowledge, Decision, Planning, Simulation | Default scope is legal entities, organizations, assets or abstract system entities; natural-person identity is excluded from baseline use |
| TemporalRelation | Fusion | Knowledge, Simulation | Valid-time and transaction-time semantics required |
| EventRecord | Context of origin; normalized envelope in F0 | Multiple contexts | Event producer owns its business meaning |
| EvidencePackage | Fusion | Knowledge, Decision, Audit | Immutable reference to source material plus quality and lineage metadata |
| AnalyticalClaim / Hypothesis | Knowledge | Decision, Planning | Must include support, contradiction, confidence and method provenance |
| Entity-State Vector snapshot | Fusion (proposed) | L3–L7 | Read-only, versioned data product; ownership proposal requires ADR acceptance |
| DecisionCase / DecisionRecord | Decision | Planning, Operations, Audit | Human authorization, rationale, policy checks and immutable decision history |
| ScenarioSet / Plan | Planning | Simulation, Decision | Explicit assumptions, constraints, horizon, version and owner |
| SimulationModel / Run / Result | Simulation | Planning, Decision, Audit | Reproducible model version, parameters, seed, environment and validation status |
| WorkflowInstance / Alert | Operations | Authorized users and relevant contexts | Workflow owns operational state; it does not rewrite other contexts' business facts |
| AuditRecord | Governance / Audit service | Authorized auditors | Append-only or tamper-evident controls and governed retention |

## 4. Entity-State Vector (ESV) contract

The source calls ESV a shared read-only kernel. The proposal is:
- Fusion owns snapshot construction, canonical version and publication.
- Consumers receive immutable versioned projections.
- Consumer contexts cannot update the shared ESV record.
- ESV does not become an ownerless shared database.
- Each field has definition, units/domain, provenance, confidence/quality, valid-time, classification and access policy.
- Changes use schema compatibility review and migration notes.

Status: proposed; not yet accepted as an architecture decision.

## 5. Storage and streaming technology references

The source materials reference PostgreSQL, Neo4j, TimescaleDB, Milvus, Elasticsearch, MinIO, Redis and Kafka.

These are **candidate technologies from source material**, not approved selections. On-premises compatibility, supportability, security posture, operational complexity, backup/restore, licensing, data locality and workload fit must be evaluated before selection.

| Workload | Candidate technology class | Candidate source references |
|---|---|---|
| Transactional domain records | Relational OLTP | PostgreSQL |
| Temporal and graph relationships | Graph / time-series stores | Neo4j, TimescaleDB |
| Vector retrieval | Vector index | Milvus |
| Search and log indexing | Search index | Elasticsearch |
| Object/evidence storage | S3-compatible object store | MinIO |
| Cache and ephemeral state | In-memory key-value | Redis |
| Event streaming | Durable message log | Kafka |

## 6. Data classification and lifecycle

A single retention value must not be copied across all data. Establish a controlled matrix by data class:
- Public source records
- Licensed or contract-restricted source records
- Internal analytical products
- Confidential business information
- Personal data (minimize, segregate, and apply lawful basis/retention)
- Security and privileged-access logs
- Audit and decision records
- Model training, evaluation and telemetry data

Each class requires owner, purpose, legal basis, permitted users, storage zone, encryption, retention trigger, retention period, archival method, deletion process, legal hold and proof of deletion. Specific periods remain unresolved until policy/legal review.

## 7. Data quality and lineage

Minimum metadata:
- record identifier and source identifier
- producer/context and schema version
- observed/received/processed timestamps
- valid-time and transaction-time where relevant
- source provenance and collection authorization
- checksum/integrity reference
- quality score and quality dimensions
- confidence/uncertainty where inferred
- classification and purpose tags
- retention and deletion policy
- correlation/trace identifier

## 8. Consistency and integration rules

- No cross-context direct database writes.
- Event consumers must be idempotent and replay-safe.
- Use outbox/inbox or equivalent reliable publication patterns where required.
- Distinguish event time from processing time.
- Define ordering guarantees per aggregate/key; do not assume global ordering.
- Use explicit schema compatibility rules (backward, forward or full compatibility).
- Reconcile late and corrected events with versioned corrections, not silent mutation.
- Apply anti-corruption layers to external schemas.
- Keep a data lineage path from source to materialized decision-support outputs.

## 9. Open decisions

1. Accept or replace the proposed ESV owner.
2. Confirm bounded-context map and aggregate ownership.
3. Select physical technologies and topology for on-premises operation.
4. Approve data classification and retention matrix.
5. Define canonical Entity, Event, Evidence, Claim, Decision and Scenario schemas.
6. Define schema registry ownership and compatibility policy.
7. Determine data residency, backup and cross-domain transfer rules.
