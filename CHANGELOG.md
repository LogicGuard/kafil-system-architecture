# Changelog

All notable architecture-baseline changes are recorded here. Entries describe repository artifacts, not deployed production capabilities.

## 2026-12-27 — Initial architecture engineering baseline

### System / architecture
- Established approved platform boundary, on-premises deployment and microservices decision records.
- Formalized L1–L7 functional architecture and horizontal F0 Common Data Fabric.
- Imported 69 source modules, preserving source IDs and unique canonical IDs.
- Imported 133 source diagram specifications across 15 categories.
- Recorded source catalogue discrepancies and partial module input/output detail.
- Created system context, logical architecture, DDD source-variant and F0 reconciliation views.

### Application / data
- Created 26 candidate service families mapping 68 modules; preserved one restricted source capability outside operational service decomposition.
- Created candidate service operating profiles, aggregate ownership proposals and dependency crosswalk.
- Created 15 proposed aggregate roots plus a separate read-only ESV data product.
- Added domain glossary, persistence model, data quality, data product governance, classification, retention and data lineage architecture.
- Added 23 JSON Schema drafts, an OpenAPI 3.1 logical API and an AsyncAPI 3.0 event catalogue.

### AI/ML, security and operations
- Added AI/ML and RAG architecture with model governance and human approval.
- Added STRIDE threat model and privacy / safety implementation boundaries.
- Added service operations, incident management, on-call, RACI and NIST-aligned lifecycle.
- Created per-service SLI/SLO placeholders for all 26 candidate services; none are measured or approved.

### Deployment / DevSecOps
- Added on-prem runtime zones, worker pools, service placement, capacity sizing and technology selection methodology.
- Added DevSecOps pipeline and software-supply-chain controls.
- Added SysML deployment and data persistence packages.

### Requirements / verification / validation
- Defined 17 top-level system requirements and 16 proposed derived architecture requirements.
- Allocated requirements to architecture and verification records.
- Added static repository validation, JSON Schema checks, YAML structure checks and GitHub Actions workflow.
- Static CI success recorded for the earlier baseline; latest post-deployment / data / derived-requirement update is subject to the current CI run.

### Not yet validated or approved
- SysML v2 parser execution and semantic validation.
- OpenAPI/AsyncAPI conformance validation with dedicated specification validators.
- Provider/consumer integration tests and live infrastructure deployment.
- Production service boundaries, owners, physical products, service SLOs and capacity numbers.
- Source recovery for missing batches and full expansion of the 90-claim source requirement inventory.
