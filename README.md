# KAFIL — System Architecture & Engineering

Authoritative engineering workspace for the KAFIL platform: system context, requirements, architecture, SysML v2 models, interfaces, verification, deployment, governance, and traceability.

## Approved architecture baseline

| Decision | Baseline |
|---|---|
| System boundary | KAFIL platform |
| Deployment | On-premises |
| Software architecture | Microservices |
| Functional architecture | Seven layers, L1–L7 |
| Common Data Fabric | F0, horizontal cross-cutting fabric; not an eighth layer |
| Information flow | L1 → L7 |
| Command / feedback flow | L7 → lower layers, subject to authorization and human control |
| Design system | High-density, hybrid, teal accent |

## Engineering status (2026-12-27)

- 69/69 source modules imported with unique canonical IDs and original source identifiers.
- 133/133 diagram specifications imported across 15 source categories.
- Partial interface details available for 42 modules; 27 modules have no detailed input/output record in the legacy architecture source.
- The two source module catalogues disagree in at least one field for all 42 matched records; both versions are preserved with a discrepancy register.
- 17 top-level system requirements modeled and allocated to six SysML verification cases.
- 16 proposed engineering-derived architecture requirements linked to parent requirements and verification methods, maintained separately from source requirements.
- Source code states a 90-requirement total (50 IR + 40 OR), but all 90 fully expanded requirement statements are not present in the recovered model data. Eight explicit legacy requirement examples are recorded separately.
- 26 candidate service families map 68 modules; L7/M7-D remains in the source register and is excluded from operational service decomposition.
- Candidate operating profiles define proposed aggregate ownership, logical events and service dependencies; owner, persistence, criticality and SLO remain TBD.
- 13 ontology entities and 13 legacy SysML engineering records imported with source status explicitly unverified.
- DA1/DM1 bounded-context conflicts and competing F0 decompositions are machine-registered and preserved.
- Eight F0 cross-cutting service candidates are tracked separately.
- 15 proposed aggregate roots plus one separate read-only ESV data product are catalogued.
- 23 draft JSON Schemas, an OpenAPI 3.1 logical API contract and an AsyncAPI 3.0 logical event contract are present. All interfaces remain proposed and are not provisioned endpoints/topics.
- SysML structure, context, requirements, data contracts, domain model, application interfaces, behavior and verification-case definitions created.
- On-premises runtime topology, service placement, technology trade study, capacity-sizing method and DevSecOps supply-chain architecture documented.
- Data persistence, data quality, data product governance, source-to-decision data lineage and domain/fabric topology documented.
- STRIDE threat model and trust-boundary controls recorded.
- Per-service SLI/SLO register created for all 26 candidate services; all objectives remain unmeasured and unapproved.
- Service operations, NIST-aligned incident response, alert routing, on-call and RACI frameworks documented.
- Architecture issue register currently tracks 23 open items.
- **SysML parser validation has not yet been executed.** OpenAPI/AsyncAPI YAML parsing and structural checks are being added to CI; a dedicated OpenAPI/AsyncAPI specification validator is not yet configured.
- No production service or performance target is claimed as implemented or verified.

## Repository map

- `architecture-decisions/` — ADR-001 through ADR-005
- `docs/00-governance/` — baseline, modeling rules and identifiers
- `docs/01-system-context/` — system boundary and context
- `docs/03-functional-architecture/` — L1–L7 functional architecture and atlas index
- `docs/04-logical-architecture/` — logical architecture, DDD context map and service decomposition
- `docs/05-data-architecture/` — ownership, data products, integration, classification, retention, glossary, aggregates, persistence, quality and lineage
- `docs/06-ai-ml-architecture/` — AI/ML lifecycle, model governance and RAG
- `docs/07-security-governance/` — security, privacy, safety, STRIDE threat model and governance controls
- `docs/08-deployment-infrastructure/` — on-premises topology, runtime placement, technology trade study, capacity sizing and DevSecOps
- `docs/09-operational-architecture/` — behavioral workflow, service operations, incident, on-call and RACI baselines
- `docs/10-verification-validation/` — validation plan, verification cases, quality attributes and service SLO design
- `docs/diagrams/` — 13 controlled Mermaid architecture views
- `interfaces/` — JSON Schema, OpenAPI and AsyncAPI logical contracts
- `module-catalog/` — source-preserving 69-module catalogue, enriched catalogue and service crosswalks
- `requirements/` — system, derived architecture and source requirement inventories
- `source-register/` — source lineage, diagram atlas and archived legacy snapshots
- `sysml/` — textual SysML v2 source models
- `traceability/` — requirements, modules, services and diagrams
- `tooling/` — static consistency and contract checks
- `validation/` — issue register and evidence tracking

## Primary engineering artifacts

| Purpose | Artifact |
|---|---|
| Full 69-module source catalogue | [69-module-source-catalog.json](module-catalog/69-module-source-catalog.json) |
| 69-module enriched catalogue | [69-module-enriched-catalog.json](module-catalog/69-module-enriched-catalog.json) |
| Candidate microservice catalogue | [candidate-service-catalog.json](module-catalog/candidate-service-catalog.json) |
| Candidate service operating profiles | [candidate-service-operating-profiles.json](module-catalog/candidate-service-operating-profiles.json) |
| Module-to-service crosswalk | [module-to-service-crosswalk.csv](module-catalog/module-to-service-crosswalk.csv) |
| Service dependency matrix | [service-dependency-matrix.csv](traceability/service-dependency-matrix.csv) |
| Implementation boundary matrix | [implementation-boundary-matrix.md](module-catalog/implementation-boundary-matrix.md) |
| 133 source diagram specifications | [diagram-atlas-133.json](source-register/diagram-atlas-133.json) |
| Source discrepancy register | [module-source-discrepancies.csv](traceability/module-source-discrepancies.csv) |
| System requirements SysML | [01_System_Requirements.sysml](sysml/03-requirements/01_System_Requirements.sysml) |
| Derived architecture requirements | [02_Derived_Architecture_Requirements.sysml](sysml/03-requirements/02_Derived_Architecture_Requirements.sysml) |
| Requirements index | [README.md](requirements/README.md) |
| Functional SysML model | [01_Functional_Architecture.sysml](sysml/02-structure/01_Functional_Architecture.sysml) |
| Domain SysML model | [02_Domain_Model.sysml](sysml/05-interfaces/02_Domain_Model.sysml) |
| Application/service SysML model | [01_Candidate_Service_Architecture.sysml](sysml/04-application/01_Candidate_Service_Architecture.sysml) |
| Behavioral SysML model | [01_Governed_Workflow_State_Machines.sysml](sysml/06-behavior/01_Governed_Workflow_State_Machines.sysml) |
| Verification-case SysML | [01_Verification_Cases.sysml](sysml/07-verification/01_Verification_Cases.sysml) |
| JSON Schema drafts (22) | [interfaces/json-schema](interfaces/json-schema) |
| OpenAPI 3.1 logical API | [kafil-platform.openapi.yaml](interfaces/openapi/kafil-platform.openapi.yaml) |
| AsyncAPI 3.0 event catalogue | [kafil-events.asyncapi.yaml](interfaces/asyncapi/kafil-events.asyncapi.yaml) |
| SysML v2 toolchain selection | [03-sysml-v2-toolchain-selection.md](docs/00-governance/03-sysml-v2-toolchain-selection.md) |
| On-prem runtime topology | [03-onprem-runtime-topology.md](docs/08-deployment-infrastructure/03-onprem-runtime-topology.md) |
| Capacity sizing methodology | [06-capacity-sizing-methodology.md](docs/08-deployment-infrastructure/06-capacity-sizing-methodology.md) |
| STRIDE threat model | [02-threat-model-stride.md](docs/07-security-governance/02-threat-model-stride.md) |
| Service SLO register | [service-slo-register.csv](traceability/service-slo-register.csv) |
| Data architecture index | [README.md](docs/05-data-architecture/README.md) |
| Domain glossary | [05-canonical-domain-glossary.md](docs/05-data-architecture/05-canonical-domain-glossary.md) |
| Aggregate boundaries | [06-aggregate-boundaries-and-invariants.md](docs/05-data-architecture/06-aggregate-boundaries-and-invariants.md) |
| DDD aggregate catalogue | [ddd-aggregate-catalog.json](module-catalog/ddd-aggregate-catalog.json) |
| Architecture issue register | [architecture-issue-register.md](validation/architecture-issue-register.md) |

## Engineering principles

1. Preserve source statements, identifiers and diagram specifications; do not silently delete or normalize disagreements.
2. Keep source facts distinct from derived engineering interpretations and accepted decisions.
3. Distinguish functional layers, DDD bounded contexts, modules and deployable services.
4. F0 is horizontal and does not own all domain data.
5. Every requirement and model element should have stable identity and source/verification traceability.
6. Treat performance figures as stated targets, unverified claims or validated measurements.
7. Validate SysML with a version-pinned conformant parser before baseline release.
8. Apply privacy, legal, safety and human-oversight gates to all implementation work.

## Change control

Use focused commits. Accepted decisions change only through an explicit ADR revision. Source-derived statements remain separately traceable. Verification status must be backed by committed evidence.
