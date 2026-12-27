# KAFIL Data Architecture Package

## Controlled documents

| ID | Artifact | Purpose |
|---|---|---|
| DA-BASE | [01-data-architecture-baseline.md](01-data-architecture-baseline.md) | Data architecture principles and baseline |
| DA-CONTRACT | [02-data-product-event-contracts.md](02-data-product-event-contracts.md) | Initial data/event contract catalogue |
| DA-CONSISTENCY | [03-consistency-and-integration-patterns.md](03-consistency-and-integration-patterns.md) | Transaction, outbox/inbox, idempotency, ordering and integration patterns |
| DA-CLASS | [04-data-classification-and-retention.md](04-data-classification-and-retention.md) | Proposed classification and retention matrix |
| DA-GLOSSARY | [05-canonical-domain-glossary.md](05-canonical-domain-glossary.md) | Canonical terms and semantic distinctions |
| DA-AGG | [06-aggregate-boundaries-and-invariants.md](06-aggregate-boundaries-and-invariants.md) | Proposed aggregate roots, invariants and ownership |
| DA-PERSIST | [07-logical-physical-persistence-architecture.md](07-logical-physical-persistence-architecture.md) | Context write stores and derived projections |
| DA-QUALITY | [08-data-quality-and-data-product-governance.md](08-data-quality-and-data-product-governance.md) | Ingestion controls, quality dimensions and Data Product Governance |
| DA-FLOW | [09-data-flow-and-lineage-architecture.md](09-data-flow-and-lineage-architecture.md) | L0/L1/L2 data flows and evidence lineage |
| DA-EVENT-PROCESS | [10-domain-events-and-process-model.md](10-domain-events-and-process-model.md) | Domain events, cross-context processes, saga boundaries and reliable delivery |

## SysML and interface artifacts

- [Canonical data contracts](../../sysml/05-interfaces/01_Canonical_Data_Contracts.sysml)
- [Domain model](../../sysml/05-interfaces/02_Domain_Model.sysml)
- [Persistence architecture](../../sysml/05-interfaces/03_Data_Persistence_Architecture.sysml)
- [JSON Schemas](../../interfaces/json-schema/README.md)
- [OpenAPI / AsyncAPI contracts](../../interfaces/README.md)

## Architecture rules

- Bounded contexts own authoritative write models.
- F0 provides horizontal integration and governance capabilities; it is not the owner of all business data.
- Search, vector, graph and cache stores are derived projections unless explicitly approved otherwise.
- Consumers use data contracts and source-version metadata.
- Event delivery is at-least-once by default; consumers must be idempotent.
- Data quality, classification, privacy, retention and lineage are mandatory product metadata.
- Aggregate ownership is reconciled separately from service deployment and data-product publication.
- Domain events are immutable facts; commands are validated requests and must not be used as unrestricted action execution.
- Source model conflicts and incomplete detail are recorded in the source/issue registers.
