# KAFIL Logical Architecture Package

## Controlled documents

| ID | Artifact | Purpose |
|---|---|---|
| LA-BASE | [01-logical-architecture-baseline.md](01-logical-architecture-baseline.md) | Logical architecture views and L1–L7 responsibilities |
| LA-DDD | [02-ddd-context-map.md](02-ddd-context-map.md) | DA1/DM1 reconciliation and candidate context/layer crosswalk |
| LA-SVC | [03-candidate-microservice-decomposition.md](03-candidate-microservice-decomposition.md) | 38 candidate service families and F0 capabilities |
| LA-SOURCE | [04-bounded-context-source-reconciliation.md](04-bounded-context-source-reconciliation.md) | Source conflict register and context acceptance gate |
| LA-OWNERSHIP | [05-service-dependency-and-data-ownership.md](05-service-dependency-and-data-ownership.md) | Candidate service dependencies, write ownership and outputs |
| LA-DOMAIN | [06-domain-model-realization-and-ownership.md](06-domain-model-realization-and-ownership.md) | Aggregate/service ownership reconciliation and central authority boundaries |
| LA-SYSDEC | [07-system-decomposition-architecture.md](07-system-decomposition-architecture.md) | Proposed 3-partition / 15-logical-system decomposition and module allocation |
| LA-SYSDEF-TPL | [08-system-definition-sheet-template.md](08-system-definition-sheet-template.md) | Controlled template for the detailed definition of each logical system |
| LA-GATE | [09-service-module-gate-conformance.md](09-service-module-gate-conformance.md) | Crosswalk audit of service gates, module gates and restricted producer dependencies |
| LA-GATE-SEM | [../00-governance/06-implementation-gate-semantics.md](../00-governance/06-implementation-gate-semantics.md) | Typed gate semantics, additional-control rule and fail-closed conformance cases |
| LA-SYS-DOM-001 | [systems/SYS-DOM-001-source-acquisition-registration.md](systems/SYS-DOM-001-source-acquisition-registration.md) | First detailed logical system definition and 11-component internal design draft |
| LA-SYS-DOM-002 | [systems/SYS-DOM-002-data-integration-evidence.md](systems/SYS-DOM-002-data-integration-evidence.md) | Proposed L2 internal architecture with 12 logical components and 12 interface classes |
| LA-SYS-DOM-003 | [systems/SYS-DOM-003-knowledge-analysis.md](systems/SYS-DOM-003-knowledge-analysis.md) | Proposed L3 Knowledge & Analytical Products architecture with 12 logical components and 12 interface classes |
| LA-SYS-PLT-001 | [systems/SYS-PLT-001-common-data-fabric.md](systems/SYS-PLT-001-common-data-fabric.md) | Proposed F0 six-component horizontal fabric, source crosswalk and 12 interface classes |
| LA-MOD-L1-GUARDED | [../../module-catalog/internal-designs/README.md](../../module-catalog/internal-designs/README.md) | Four proposed internal design sheets for guarded L1 modules M1-E, M1-F, M1-G and M1-I |
| LA-MOD-L2-GUARDED | [../../module-catalog/internal-designs/l2-README.md](../../module-catalog/internal-designs/l2-README.md) | Seven proposed internal design sheets for guarded L2 modules; FUS-02 service boundary remains restricted |

## Architecture rules

- Platform boundary, on-premises deployment and microservices remain the approved baseline.
- Functional layers, bounded contexts, modules, aggregates, services and deployment units are distinct.
- DA1 and DM1 remain preserved source variants; the seven-context L1–L7 mapping is still an engineering proposal.
- Candidate service boundaries and aggregate ownership are not production approvals.
- F0 is horizontal technical fabric and does not own all domain facts.
- Cross-context writes use the owning context's contract; shared database writes are prohibited.
- Consequential decisions remain human-authorized, policy-checked and auditable.
- The 15 logical systems in LA-SYSDEC are candidates, not accepted system boundaries. The 69 source-module allocations are provisional traceability links by primary functional layer.
- SYS-DOM-001 now has an 11-component logical design draft, 12 logical interfaces, and lifecycle/failure models; no technology or deployable service boundary is selected.

| LA-SYS-PLT-002 | [systems/SYS-PLT-002-identity-access-trust.md](systems/SYS-PLT-002-identity-access-trust.md) | Proposed identity, workload/device trust, ABAC/PDP and revocation architecture |
| LA-SYS-PLT-003 | [systems/SYS-PLT-003-governance-privacy-assurance.md](systems/SYS-PLT-003-governance-privacy-assurance.md) | Proposed policy, purpose, classification, privacy, retention and assurance architecture |


| LA-MOD-L3-GUARDED | [../../module-catalog/internal-designs/l3-README.md](../../module-catalog/internal-designs/l3-README.md) | Three proposed guarded L3 module designs for M3-A, M3-B and M3-J; remaining L3 gates preserved |
