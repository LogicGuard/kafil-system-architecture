# KAFIL — Architecture Master Index

- Document ID: KAFIL-GOV-ARCH-INDEX-0001
- Version: 0.2.0
- Date: 2026-12-29
- Status: MASTER NAVIGATION INDEX — DRAFT ARCHITECTURE BASELINE
- Repository baseline: 1648abf2af0760614a5c80eab1e3108128e227e7

## 1. Architecture baseline

- System boundary: KAFIL platform.
- Deployment intent: on-premises.
- Software architecture style: microservices, with service boundaries subject to DDD/owner acceptance.
- Functional architecture: L1–L7.
- F0: horizontal common data fabric, not an eighth layer.
- Edge: centrally governed fleet and federated site execution.
- All architecture changes remain proposed until owner, security, domain and verification gates pass.

## 2. System architecture

- [Architecture completion program](07-architecture-completion-program.md)
- [Module design coverage and restricted dispositions](08-module-design-coverage-and-restricted-disposition.md)
- [DDD/service boundary audit](../04-logical-architecture/10-ddd-service-boundary-audit.md)
- [DDD aggregate write-model reconciliation](../04-logical-architecture/18-ddd-aggregate-write-model-reconciliation.md)
- [Proposed ADR-018 — DDD aggregate and projection boundary](../../architecture-decisions/ADR-018-ddd-write-model-vs-projection-boundaries.md)
- [Cross-system behavioral architecture](../04-logical-architecture/11-cross-system-behavioral-architecture.md)
- [On-prem deployment architecture](../04-logical-architecture/12-onprem-deployment-architecture.md)
- [Quality attributes and NFR architecture](../04-logical-architecture/13-quality-attribute-and-nfr-architecture.md)
- [Interface control standard](../04-logical-architecture/14-interface-control-and-contract-standard.md)
- [Enterprise data architecture](../04-logical-architecture/15-enterprise-data-architecture.md)
- [Consolidated interface control register](../04-logical-architecture/16-consolidated-interface-control-register.md)
- [OpenAPI / AsyncAPI contracts](../../interfaces/)
- [Service dependency topology audit](../04-logical-architecture/17-service-dependency-topology-audit.md)
- [Consolidated interface control register](../04-logical-architecture/16-consolidated-interface-control-register.md)
- [Enterprise data architecture](../04-logical-architecture/15-enterprise-data-architecture.md)
- [Platform operations, SRE and recovery](../04-logical-architecture/systems/SYS-PLT-006-platform-operations-sre-recovery-detailed-design.md)
- [Architecture verification and visualization readiness](10-architecture-verification-and-visualization-readiness.md)

## 3. Detailed system designs

### Domain systems
- [SYS-DOM-003 Knowledge & Analytical Products](../04-logical-architecture/systems/SYS-DOM-003-knowledge-analytical-products.md)
- [SYS-DOM-004 Decision Support & Human Review](../04-logical-architecture/systems/SYS-DOM-004-decision-support-human-review.md)
- [SYS-DOM-005 Planning & Resilience](../04-logical-architecture/systems/SYS-DOM-005-planning-resilience-analysis.md)
- [SYS-DOM-006 Simulation & Digital Twin](../04-logical-architecture/systems/SYS-DOM-006-simulation-digital-twin.md)
- [SYS-DOM-007 Workflow & Coordination](../04-logical-architecture/systems/SYS-DOM-007-workflow-accountable-coordination.md)

### Platform and Edge
- [SYS-PLT-001 F0 Data Fabric detail](../04-logical-architecture/systems/SYS-PLT-001-f0-data-fabric-detailed-design.md)
- [SYS-PLT-004 AI/ML model governance detail](../04-logical-architecture/systems/SYS-PLT-004-mlops-model-governance-detailed-design.md)
- [SYS-PLT-006 Platform Operations/SRE/Recovery detail](../04-logical-architecture/systems/SYS-PLT-006-platform-operations-sre-recovery-detailed-design.md)
- [SYS-EDG-001 Central Edge Fleet](../04-logical-architecture/systems/SYS-EDG-001-central-edge-fleet-release-management.md)
- [SYS-EDG-002 Federated Edge Site Execution](../04-logical-architecture/systems/SYS-EDG-002-federated-edge-site-execution.md)

## 4. Module architecture and traceability

- [Seven-layer module internal flow design](../03-functional-architecture/02-seven-layer-module-internal-flow-design.md)
- [Module internal component-flow register](../../module-catalog/module-internal-component-flow-register.csv)
- [Restricted redesign envelope register](../../module-catalog/restricted-design-dispositions/restricted-design-envelope-register.csv)
- [F0 component internal-flow register](../../system-catalog/F0-component-internal-flow-register.csv)

- [All module internal design drafts](../../module-catalog/internal-designs/README.md)
- [Restricted module disposition register](../../module-catalog/restricted-module-disposition.csv)
- [Module → system → service trace](../../traceability/module-design-service-system-trace.csv)
- [Module → derived requirement allocation](../../traceability/module-derived-requirement-allocation.csv)
- [System-level derived architecture requirements](../../traceability/architecture-derived-requirement-allocation.csv)
- [DDD aggregate write ownership register](../../module-catalog/ddd-aggregate-write-ownership-register.csv)
- [Service accountability register](../../module-catalog/service-accountability-register.csv)

## 5. Security, AI and operations

- [Security trust-boundary threat model](../05-security/01-security-trust-boundary-threat-model.md)
- [AI model risk and LLM/RAG guardrails](../05-security/02-ai-model-risk-and-llm-guardrails.md)
- [Model governance lifecycle](../04-logical-architecture/systems/SYS-PLT-004-mlops-model-governance-detailed-design.md)
- [Service operations and recovery register](../../system-catalog/SYS-PLT-006-service-operations-recovery-register.csv)
- [Quality attribute scenarios](../../traceability/quality-attribute-scenarios.csv)
- [Model lifecycle register](../../system-catalog/SYS-PLT-004-model-lifecycle-register.csv)
- [Consolidated interface inventory](../../system-catalog/consolidated-interface-control-register.csv)

## 6. SysML and diagram atlas

- [SysML model manifest](../../sysml/model-manifest.json)
- [SysML package dependency / validation register](../../sysml/package-dependency-and-validation-register.csv)
- [Diagram source coverage register](../../docs/diagrams/diagram-coverage-register.csv)
- [System-of-systems logical view](../../docs/diagrams/48-kafil-system-of-systems-logical-view.mmd)
- Diagram IDs 48–78 cover system, module, behavior, F0, model/data, deployment/security and candidate service views.

## 7. Decision records

- [Architecture decision register](../../architecture-decisions/README.md)
- [Owner appointment and architecture acceptance pack](13-owner-appointment-and-architecture-acceptance-pack.md)
- [Visualization and simulation phase entry plan](15-visualization-and-simulation-phase-entry-plan.md)
- [Diagram-to-SysML traceability proposal](../../traceability/diagram-to-sysml-package-candidate-map.csv)
- [Diagram-to-SysML traceability review method](16-diagram-to-sysml-traceability-review.md)
- [Machine-readable owner acceptance register](../../governance/architecture-owner-appointment-and-acceptance-register.csv)
- [Static consistency audit](12-architecture-static-consistency-audit.md)
- [Legacy issue reassessment](../../validation/architecture-issue-reassessment-register.csv)
- [Static audit checks](../../validation/architecture-static-audit.csv)
- Proposed ADR-012: F0 horizontal data fabric.
- Proposed ADR-013: DDD aggregate ownership before service freeze.
- Proposed ADR-014: event delivery semantics.
- Proposed ADR-015: model release and Edge lease.
- Proposed ADR-016: on-prem trust zones.
- Proposed ADR-017: AI model risk and LLM/RAG boundary.

## 8. Current maturity

Document coverage is broad but draft. No claim is made that the architecture is fully accepted, SysML parsed, diagrams rendered, SLOs measured, contracts activated, services deployed or system verified. The formal gate is in [Architecture Verification and Visualization Readiness](10-architecture-verification-and-visualization-readiness.md).

- [SYS-DOM-002 internal interface architecture](../04-logical-architecture/systems/SYS-DOM-002-internal-interface-architecture.md)
- [SYS-DOM-002 interface control register](../../system-catalog/SYS-DOM-002-internal-interface-control-register.csv)

- [SYS-DOM-002 SysML internal architecture](../../sysml/02-structure/17_Data_Integration_Evidence_Architecture.sysml)
- [SYS-DOM-002 interface-to-SysML trace](../../traceability/sys-dom-002-interface-to-sysml-trace.csv)
- [Shared SysML system interface contracts](../../sysml/05-interfaces/06_System_Interface_Contracts.sysml)
