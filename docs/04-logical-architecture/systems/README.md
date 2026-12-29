# KAFIL Logical System Definition Sheets

All 15 logical system candidates now have system-definition drafts. Every entry remains `PROPOSED_SYSTEM_DEFINITION_DRAFT`; document coverage must not be interpreted as owner acceptance, implementation, technology selection or qualification.

| System ID | System | Definition artifact | Status |
|---|---|---|---|
| `KAFIL-SYS-DOM-001` | Source Acquisition & Registration | [SYS-DOM-001-source-acquisition-registration.md](SYS-DOM-001-source-acquisition-registration.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-DOM-002` | Data Integration & Evidence | [SYS-DOM-002-data-integration-evidence.md](SYS-DOM-002-data-integration-evidence.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-DOM-003` | Knowledge & Analytical Products | [SYS-DOM-003-knowledge-analytical-products.md](SYS-DOM-003-knowledge-analytical-products.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-DOM-004` | Decision Support & Human Review | [SYS-DOM-004-decision-support-human-review.md](SYS-DOM-004-decision-support-human-review.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-DOM-005` | Planning & Resilience Analysis | [SYS-DOM-005-planning-resilience-analysis.md](SYS-DOM-005-planning-resilience-analysis.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-DOM-006` | Simulation & Digital Twin | [SYS-DOM-006-simulation-digital-twin.md](SYS-DOM-006-simulation-digital-twin.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-DOM-007` | Workflow & Accountable Coordination | [SYS-DOM-007-workflow-accountable-coordination.md](SYS-DOM-007-workflow-accountable-coordination.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-PLT-001` | Common Data Fabric (F0) | [SYS-PLT-001-common-data-fabric.md](SYS-PLT-001-common-data-fabric.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-PLT-002` | Identity, Access & Trust Services | [SYS-PLT-002-identity-access-trust.md](SYS-PLT-002-identity-access-trust.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-PLT-003` | Governance, Privacy & Assurance | [SYS-PLT-003-governance-privacy-assurance.md](SYS-PLT-003-governance-privacy-assurance.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-PLT-004` | AI/ML Enablement & Model Governance | [SYS-PLT-004-ai-ml-model-governance.md](SYS-PLT-004-ai-ml-model-governance.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-PLT-005` | Integration & API Mediation | [SYS-PLT-005-integration-api-mediation.md](SYS-PLT-005-integration-api-mediation.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-PLT-006` | Platform Runtime & Service Operations | [SYS-PLT-006-platform-runtime-service-operations.md](SYS-PLT-006-platform-runtime-service-operations.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-EDG-001` | Central Edge Fleet & Release Management | [SYS-EDG-001-central-edge-fleet-release-management.md](SYS-EDG-001-central-edge-fleet-release-management.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |
| `KAFIL-SYS-EDG-002` | Federated Edge Site Execution | [SYS-EDG-002-federated-edge-site-execution.md](SYS-EDG-002-federated-edge-site-execution.md) | PROPOSED_SYSTEM_DEFINITION_DRAFT |

## Controlled registers

Each new system definition is accompanied by a component register and interface register under `system-catalog/`. Existing systems retain their prior registers. Candidate component counts are logical architecture elements, not deployable service or host counts. Interface protocols, endpoint addresses, schema versions and technology remain subject to controlled review.

## Integrated views

- [System-of-systems logical view](../../diagrams/48-kafil-system-of-systems-logical-view.mmd)
- [Internal views 49–57](../../diagrams/)
- [Architecture completion program](../../00-governance/07-architecture-completion-program.md)

SysML v2 structure packages are registered in `sysml/model-manifest.json`; parser validation is still `NOT_PARSER_VALIDATED`.

- [SYS-DOM-002 internal interface architecture](SYS-DOM-002-internal-interface-architecture.md) — 12 component roles, 24 typed logical interface/control records, and explicit restricted-scope boundaries.
