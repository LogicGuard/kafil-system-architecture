# KAFIL Architecture Diagrams — Controlled Views

These diagrams are controlled engineering views. Each view is explicitly classified by maturity; a rendered diagram is not, by itself, an approved architecture decision, a validated SysML model, an implementation or verification evidence. SysML source models, controlled requirements, interface contracts and architecture documents remain authoritative for their respective concerns.

## Controlled views

| ID | View | File | Maturity / interpretation |
|---|---|---|---|
| DGM-000 | Controlled Architecture Baseline | `00-controlled-architecture-baseline.mmd` | Owner decisions plus source-aligned L1–L7/F0 functional baseline; explicit design gaps |
| DGM-001 | System Context | `01-system-context.mmd` | Preliminary conceptual context; actor and external-system catalogue incomplete |
| DGM-002 | Functional Layers | `02-functional-layers.mmd` | Source-aligned functional baseline; does not allocate internal systems or deployable services |
| DGM-003 | DDD Context Map | `03-ddd-context-map.mmd` | Proposed seven-context candidate model; DA1/DM1 source conflict unresolved |
| DGM-004 | Event/Data Flow | `04-event-data-flow.mmd` | Representative logical integration flow; not a complete interface contract |
| DGM-005 | Governed Workflow | `05-governed-workflow-state.mmd` | Proposed behavior/state reference; requires domain and V&V review |
| DGM-006 | AI/ML Lifecycle | `06-ai-ml-lifecycle.mmd` | Proposed lifecycle view; technology and deployment implementation not approved |
| DGM-007 | Incident Management | `07-incident-management-lifecycle.mmd` | Reference process view; operational ownership and runbooks govern realization |
| DGM-008 | Candidate Service Dependencies | `08-candidate-service-dependencies.mmd` | Candidate service map only; no service boundary accepted |
| DGM-009 | On-Prem Network Zones | `09-onprem-network-zones.mmd` | Logical trust-zone proposal; physical network and product selection TBD |
| DGM-010 | On-Prem Runtime Topology | `10-onprem-runtime-topology.mmd` | Logical runtime proposal; hardware, orchestration, storage and sizing TBD |
| DGM-011 | DevSecOps Pipeline | `11-devsecops-pipeline.mmd` | Reference pipeline; implementation and control evidence must be verified |
| DGM-012 | Data Lineage | `12-data-lineage-flow.mmd` | Conceptual lineage view; complete product-level coverage remains work |
| DGM-013 | Data Fabric Topology | `13-data-fabric-topology.mmd` | Proposed F0 capability view; variants, ownership and implementation unresolved |
| DGM-014 | Edge Federation Topology | `14-edge-federated-topology.mmd` | Proposed bounded Edge logical reference; not accepted as a final architecture |
| DGM-015 | Edge Node Components | `15-edge-node-component-architecture.mmd` | Candidate logical component roles only; no hardware/software mapping or technology selection |
| DGM-016 | Edge Node Lifecycle | `16-edge-node-lifecycle.mmd` | Proposed lifecycle; identity, attestation and recovery technologies TBD |
| DGM-017 | Edge Model Release | `17-edge-model-release-lifecycle.mmd` | Proposed governance lifecycle; release toolchain and runtime TBD |
| DGM-018 | Edge Synchronization | `18-edge-synchronization-sequence.mmd` | Proposed logical sequence; protocol, transport, queue and timing TBD |
| DGM-019 | Edge Model Deployment | `19-edge-model-deployment.mmd` | Proposed deployment-control view; Edge technology architecture remains undesigned |
| DGM-020 | System Decomposition | `20-system-decomposition.mmd` | Proposed 3-partition / 15-logical-system candidate architecture; not accepted boundaries |
| DGM-021 | Module-to-System Allocation | `21-module-to-system-allocation.mmd` | Provisional source-layer traceability allocation; 65 module records remain NOT_DESIGNED; four guarded L1 modules have proposed internal-design drafts |
| DGM-022 | SYS-DOM-001 Internal Architecture | `22-source-acquisition-internal-architecture.mmd` | Proposed 11-component logical structure; physical technology and service boundaries not selected |
| DGM-023 | Edge Technology Stack | `23-edge-technology-stack.mmd` | Proposed technology reference and profile allocation; no hardware, OS, runtime or product selected |
| DGM-024 | M1-E Sales Channel Aggregate Monitor | `24-module-m1-e-sales-channel-aggregate.mmd` | Guarded internal-design draft; aggregate sales-channel metrics only |
| DGM-025 | M1-F Technology Market & Patent Trends | `25-module-m1-f-technology-market-trends.mmd` | Guarded internal-design draft; public/authorized sector trends only |
| DGM-026 | M1-G Economic Infrastructure Resilience | `26-module-m1-g-economic-resilience.mmd` | Guarded internal-design draft; coarse aggregate resilience indicators only |
| DGM-027 | M1-I Standards Watch | `27-module-m1-i-standards-watch.mmd` | Guarded internal-design draft; official document change tracking with human review |
| DGM-028 | SYS-DOM-002 Internal Architecture | `28-data-integration-evidence-internal-architecture.mmd` | Proposed 12-component L2 system structure; seven guarded module scopes and three restricted modules remain distinct |
| DGM-029 | F0 Common Data Fabric | `29-common-data-fabric-internal-architecture.mmd` | Proposed six-component horizontal fabric; ESV, event and integrity ownership gaps remain open |
| DGM-030 | M2 Economic Domain Graph | `30-module-m2-economic-domain-graph.mmd` | Guarded module design draft; aggregate institutional/economic graph only |
| DGM-031 | M4 Governed Multimodal Fusion | `31-module-m4-governed-multimodal-fusion.mmd` | Guarded module design draft; non-personal evidence only |
| DGM-032 | M2-B Trade Flow Balance | `32-module-m2-b-trade-flow-balance.mmd` | Guarded module design draft; aggregate trade reconciliation only |
| DGM-033 | M2-C Rail Resilience | `33-module-m2-c-rail-capacity-resilience.mmd` | Guarded module design draft; public/authorized aggregate resilience only |
| DGM-034 | M2-E Temporal Graph | `34-module-m2-e-temporal-knowledge-graph.mmd` | Guarded module design draft; institutional/economic/system facts only |
| DGM-035 | M2-G Multimodal Evidence Features | `35-module-m2-g-multimodal-evidence-features.mmd` | Guarded module design draft; no biometric or person identification |
| DGM-036 | M2-H Evidence Integrity | `36-module-m2-h-evidence-integrity-ledger.mmd` | Guarded module design draft; integrity primitives and domain receipt ownership separated |

## Source atlas versus controlled architecture views

The repository separately preserves **133 source diagram specifications across 15 source categories** in `source-register/diagram-atlas-133.json`. These are source specifications, not 133 validated engineering drawings. The 37 Mermaid views above (DGM-000 through DGM-036) are curated views for the current working baseline and design reviews. The counts describe different artefacts and must not be conflated.

## Mandatory interpretation rules

- L1–L7 are functional layers. They are not, by definition, seven systems, seven databases, seven bounded contexts or seven services.
- F0 is horizontal and must never be shown as L8.
- DDD contexts and microservice candidates remain proposed until source reconciliation and owner acceptance.
- A source module is not automatically a software module or independently deployable service.
- Edge diagrams represent logical roles and constraints only. They do not select CPU/GPU/NPU, hardware, OS, hypervisor, container runtime, local database, event broker, network products, PKI, TPM/HSM or model inference engine.
- Central KAFIL remains authoritative in the proposed Edge model for platform-wide identity trust, policy, model approval and domain ownership. This proposal is not an implemented control plane.
- L7 feedback is governed workflow/status, not unrestricted execution.
- Diagram rendering or CI syntax validation is not architecture acceptance or system verification.
- Every change to a diagram must retain its source/canonical traceability and maturity status.

## Related controlled baseline

See `docs/00-governance/06-controlled-architecture-baseline.md` for the frozen decisions, current design maturity, explicit design gaps and next system/module/Edge technology design sequence.


## Integrated system-level views added — 2026-12-29

| Diagram | Scope | Maturity |
|---|---|---|
| `48-kafil-system-of-systems-logical-view.mmd` | 15 logical system candidates across domain, platform and federated Edge partitions | PROPOSED |
| `49-system-dom-003-knowledge-analytics.mmd` | Internal component view | PROPOSED |
| `50-system-dom-004-decision-review.mmd` | Internal component view | PROPOSED |
| `51-system-dom-005-planning-resilience.mmd` | Internal component view | PROPOSED |
| `52-system-dom-006-simulation-twin.mmd` | Internal component view | PROPOSED |
| `53-system-dom-007-workflow-coordination.mmd` | Internal component view | PROPOSED |
| `54-system-plt-005-integration-mediation.mmd` | Internal component view | PROPOSED |
| `55-system-plt-006-runtime-operations.mmd` | Internal component view | PROPOSED |
| `56-system-edg-001-central-fleet.mmd` | Internal component view | PROPOSED |
| `57-system-edg-002-edge-site-execution.mmd` | Internal component view | PROPOSED |

These views are logical render sources. Their syntax/rendering and consistency against parsed SysML remain to be checked; they do not prove implementation or system verification.
