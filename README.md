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

- 69/69 source modules imported with original identifiers and provenance.
- Seven-layer functional SysML structure created; F0 is modeled horizontally.
- 17 top-level system requirements modeled and allocated to architecture views.
- System-context SysML model created.
- 26 candidate service families map 68 modules; one source capability is explicitly excluded from operational service decomposition.
- Eight F0 cross-cutting service candidates are tracked separately.
- Initial event and synchronous API ports/interfaces modeled.
- On-premises deployment, data ownership, security, integration and verification baselines documented.
- SysML textual files are **not parser-validated yet**. No production service or performance target is claimed as implemented or verified.

## Repository map

- `architecture-decisions/` — Architecture Decision Records
- `docs/00-governance/` — engineering baseline, modeling rules and identifiers
- `docs/01-system-context/` — system boundary, actors and external interactions
- `docs/03-functional-architecture/` — L1–L7 functional architecture
- `docs/04-logical-architecture/` — logical architecture, DDD context map and service decomposition
- `docs/05-data-architecture/` — data ownership, data products and integration patterns
- `docs/07-security-governance/` — security, privacy, safety and governance controls
- `docs/08-deployment-infrastructure/` — on-premises deployment, environments and network segmentation
- `docs/10-verification-validation/` — verification and validation plan
- `module-catalog/` — source-preserving 69-module catalogue, candidate service catalogue and crosswalks
- `requirements/` — system requirements baseline
- `source-register/` — provenance and recovery status of source artifacts
- `sysml/` — textual SysML v2 source models
- `traceability/` — requirement, module and service traceability

## Key engineering artifacts

| Purpose | Artifact |
|---|---|
| Full 69-module source catalogue | [69-module-source-catalog.json](module-catalog/69-module-source-catalog.json) |
| Module implementation gates | [implementation-boundary-matrix.md](module-catalog/implementation-boundary-matrix.md) |
| Candidate service catalogue | [candidate-service-catalog.json](module-catalog/candidate-service-catalog.json) |
| Module-to-service crosswalk | [module-to-service-crosswalk.csv](module-catalog/module-to-service-crosswalk.csv) |
| Seven-layer SysML structure | [01_Functional_Architecture.sysml](sysml/02-structure/01_Functional_Architecture.sysml) |
| System requirements SysML | [01_System_Requirements.sysml](sysml/03-requirements/01_System_Requirements.sysml) |
| System context SysML | [01_System_Context.sysml](sysml/01-context/01_System_Context.sysml) |
| Candidate service SysML | [01_Candidate_Service_Architecture.sysml](sysml/04-application/01_Candidate_Service_Architecture.sysml) |
| Requirement traceability | [requirements-to-architecture.csv](traceability/requirements-to-architecture.csv) |
| Verification plan | [01-architecture-validation-plan.md](docs/10-verification-validation/01-architecture-validation-plan.md) |

## Repository principles

1. Preserve source capabilities, identifiers, diagrams, and requirements; do not silently delete or rename source material.
2. Keep source statements distinct from engineering interpretations and newly approved decisions.
3. Every requirement and model element should have a stable identifier and traceable provenance.
4. Distinguish a functional module from a deployable microservice.
5. Mark performance figures as targets or unverified claims until measured.
6. Validate SysML models with a conformant SysML v2 parser before baseline release.
7. Apply privacy, legal, safety, and human-oversight gates to implementation. Preserve restricted source capability records without turning them into actionable harmful workflows.

## Change control

Use focused commits. Do not overwrite source-derived statements with interpretations. Record material architectural changes as ADRs and update traceability links.
