# KAFIL — System Architecture & Engineering

Authoritative engineering workspace for the KAFIL platform: system context, requirements, architecture, SysML v2 models, interfaces, verification, deployment, governance, and traceability.

## Architecture baseline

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

## Repository principles

1. Preserve source capabilities, identifiers, diagrams, and requirements; do not silently delete or rename source material.
2. Keep source statements distinct from engineering interpretations and newly approved decisions.
3. Every requirement and model element should have a stable identifier and traceable provenance.
4. Distinguish a functional module from a deployable microservice. The source catalogue contains 69 modules; this is not yet a validated count of 69 services.
5. Mark performance figures as targets or unverified claims until measured.
6. Treat SysML models as drafts until validated with a conformant SysML v2 parser/toolchain.
7. Apply privacy, legal, safety, and human-oversight gates to implementation. Preserve restricted source capability records without turning them into actionable harmful workflows.

## Repository map

- `docs/` — engineering documentation and architecture descriptions
- `sysml/` — SysML v2 textual models
- `requirements/` — requirement catalogue and status
- `source-register/` — source lineage and recovery status
- `module-catalog/` — 69-module source catalogue
- `traceability/` — source-to-requirement-to-model crosswalks
- `architecture-decisions/` — Architecture Decision Records (ADRs)
- `validation/` — validation plans, evidence, and open issues

## Current maturity

Initial baseline established. System context, requirements decomposition, detailed service boundaries, and parser validation remain in progress.

## Change control

Use focused commits. Do not overwrite source-derived statements with interpretations. Record material architectural changes as ADRs and update traceability links.
