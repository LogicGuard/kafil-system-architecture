# KAFIL Logical and Physical Data Persistence Architecture

- Document ID: `KAFIL-ARCH-DATA-0007`
- Version: 0.1.0
- Status: Proposed data-platform mapping; product selection and physical schema pending

## 1. Data architecture principles

1. Each bounded context owns its authoritative write model.
2. A database engine is a persistence technology, not a domain owner.
3. Search, graph, vector and cache indexes are projections unless explicitly designated as authoritative aggregates.
4. Contexts publish immutable, versioned data products and domain events.
5. Consumers do not write directly into another context's database.
6. Cross-context consistency is eventual by default; local aggregate invariants remain strongly consistent.
7. Every persistent object has an owner, schema version, classification, purpose, provenance and retention reference.
8. No platform-wide shared writable schema.

## 2. Logical store allocation

| Context candidate | Authoritative write model | Candidate persistence technology | Read projections / derived stores | Notes |
|---|---|---|---|---|
| BC-COL | SourceRecord, IngestionJob, ObservationBatch metadata | Relational OLTP (PostgreSQL candidate) | Object store for source artifacts; event backbone for status | Raw source material and metadata have different lifecycle and access rules |
| BC-FUS | EntityRecord, EntityLink, EvidencePackage metadata | Relational OLTP (PostgreSQL candidate) | Graph projection (Neo4j candidate), temporal store (TimescaleDB candidate), object store for evidence | Fusion owns entity/evidence records; graph indexes are projections unless later accepted otherwise |
| BC-KNW | AnalysisCase, Hypothesis, CausalModel | Relational OLTP (PostgreSQL candidate) | Vector index (Milvus candidate), graph read projection, object store for model artifacts | Claims retain supporting and contradicting evidence references |
| BC-DEC | DecisionCase, DecisionRecord, ApprovalRecord | Relational OLTP with append-oriented audit integration | Read-model cache and immutable audit archive | Human approval bound to decision version; no silent overwrite |
| BC-PLN | ScenarioSet, PlanAlternative | Relational OLTP (PostgreSQL candidate) | Object store for large scenario payloads; analytics projections | Scenario assumptions and version history are immutable references |
| BC-SIM | ModelVersion metadata, SimulationRun metadata | Relational OLTP + object store | Timeseries/columnar result store, search index for metadata | Model weights, run inputs and outputs have separate owners and lifecycle |
| BC-OPS | WorkflowInstance, Alert, Incident | Relational OLTP with event history | Operational search projection and observability pipeline | State transitions validated by workflow owner and policy |
| Governance | AccessPolicy, ClassificationPolicy, AuditRecord | Identity/policy store and append-only audit store | Security analytics/search projection | Governance owns policies and audit records, not all domain data |

## 3. F0 persistence boundaries

| F0 capability | Owns | Must not own |
|---|---|---|
| Event backbone | Transport offsets, broker metadata and delivery state | Authoritative business aggregates |
| Schema registry | Schema versions, compatibility and ownership metadata | Domain state |
| Data catalog / lineage | Data-product metadata, lineage and classification references | Authoritative source records or decisions |
| ESV data product | Distribution metadata and immutable snapshot versions, subject to ADR-003 | Consumer write models |
| Evidence integrity ledger | Integrity proofs, hashes and append-only verification metadata | Evidence content interpretation or decision authority |
| API / integration gateway | Routing, authentication mediation, quotas and API telemetry | Domain business state |
| Identity / policy integration | Tokens/claims adapter, policy decision references and enforcement integration | Business aggregates owned by contexts |
| Observability / audit pipeline | Operational telemetry and audit transport/indexes | Uncontrolled alteration or deletion of original audit records |

## 4. Physical data platform candidates

Legacy references include:
- PostgreSQL for relational transactional state;
- Neo4j for graph projection / graph query;
- TimescaleDB for time-series data;
- Milvus for vector retrieval;
- Elasticsearch for text/search and selected log indexes;
- MinIO or S3-compatible object storage for evidence, artifacts and datasets;
- Redis for cache and bounded online state;
- Kafka for durable event streaming.

All names are candidates. A single physical product may support more than one logical store only where isolation, lifecycle, backup, performance and ownership remain explicit.

## 5. Relational schema ownership

The physical database layout remains TBD. Candidate patterns:
- separate database per bounded context for strong isolation;
- separate schemas and credentials only where the data owner and failure-domain model justify shared cluster hosting;
- independent migration history per context;
- service-specific database roles; no shared application superuser;
- row-level security only as an additional safeguard, not a replacement for service/API authorization;
- explicit data retention and deletion procedures.

Do not create a shared `kafil` schema writable by every microservice.

## 6. Graph, vector and search projections

- Graph projections carry source aggregate ID, source version, projection version, update timestamp and provenance.
- Vector chunks carry document/source reference, chunk ID, embedding model/version, classification, purpose, ACL/entitlement reference, source timestamp and deletion marker.
- Search documents carry source version, classification, permitted consumers, retention and index lifecycle.
- Cache entries are disposable projections unless a service contract explicitly defines their durable semantics.
- Rebuild procedures must be possible from authorized source-of-truth data and published events.

## 7. Temporal and bitemporal semantics

For time-dependent records, distinguish:
- valid time: when the fact is considered true in the modeled domain;
- transaction time: when the platform recorded the assertion;
- source observation time;
- collection/receipt time;
- processing and publication time.

Where corrections are required, preserve prior versions and correction provenance. Avoid silently rewriting historical assertions.

## 8. Data lineage

The intended evidence lineage is:

`Authorized Source → SourceRecord → Observation / EntityRecord → EvidenceReference → EvidencePackage → AnalyticalClaim / AnalysisPackage → DecisionCase → ApprovalRecord / DecisionRecord → ScenarioSet / PlanAlternative → SimulationRun / SimulationResult → AuditRecord`

This lineage is not a claim that every workflow must pass through every object. It is the reference trace chain for products and decisions that use source evidence.

## 9. Database availability and recovery

For each authoritative store define:
- replication topology;
- consistency and transaction semantics;
- backup method and restore point;
- RPO/RTO;
- point-in-time recovery requirements;
- schema migration compatibility;
- encryption and credential rotation;
- retention, legal hold and deletion behavior;
- failover and reintegration procedure.

No physical cluster count or product-specific topology is approved yet.
