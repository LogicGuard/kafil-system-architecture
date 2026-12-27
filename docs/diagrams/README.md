# KAFIL Architecture Diagrams — Controlled Views

These diagrams are controlled engineering views derived from the KAFIL architecture baseline. SysML source models, requirement registers, interface contracts and architecture documents remain authoritative. Mermaid files are review/rendering artefacts and are not formal SysML model exports.

| ID | View | File | Purpose |
|---|---|---|---|
| DGM-001 | System Context | `01-system-context.mmd` | Actors, external systems and platform boundary |
| DGM-002 | Functional Layers | `02-functional-layers.mmd` | L1–L7 flows, horizontal F0 and governed feedback |
| DGM-003 | DDD Context Map | `03-ddd-context-map.mmd` | Seven proposed bounded contexts and context interactions |
| DGM-004 | Event/Data Flow | `04-event-data-flow.mmd` | Representative context-to-context integration sequence |
| DGM-005 | Governed Workflow | `05-governed-workflow-state.mmd` | Human-governed workflow and HOLD/STOP lifecycle |
| DGM-006 | AI/ML Lifecycle | `06-ai-ml-lifecycle.mmd` | Feature, training, registry, serving and RAG |
| DGM-007 | Incident Management | `07-incident-management-lifecycle.mmd` | Service and defensive incident lifecycle |
| DGM-008 | Candidate Service Dependencies | `08-candidate-service-dependencies.mmd` | Proposed microservice and bounded-context dependency map |
| DGM-009 | On-Prem Network Zones | `09-onprem-network-zones.mmd` | Trust zones, network planes and approved traffic paths |
| DGM-010 | On-Prem Runtime Topology | `10-onprem-runtime-topology.mmd` | Control plane, worker pools, data plane and operations |
| DGM-011 | DevSecOps Pipeline | `11-devsecops-pipeline.mmd` | Signed artifact, approval-gated delivery and rollback lifecycle |
| DGM-012 | Data Lineage | `12-data-lineage-flow.mmd` | Evidence lineage from authorized source to reviewed decision and simulation |
| DGM-013 | Data Fabric Topology | `13-data-fabric-topology.mmd` | Domain-owned data products connected through horizontal F0 capabilities |
| DGM-014 | Edge Federation Topology | `14-edge-federated-topology.mmd` | Central platform and separately trusted Edge sites |
| DGM-015 | Edge Node Components | `15-edge-node-component-architecture.mmd` | Local gateway, policy, inference, buffer, sync and security agents |
| DGM-016 | Edge Node Lifecycle | `16-edge-node-lifecycle.mmd` | Enrollment, attestation, operation, disconnection, quarantine and retirement |
| DGM-017 | Edge Model Release | `17-edge-model-release-lifecycle.mmd` | Approved, signed, staged, shadow, canary and rollback lifecycle |
| DGM-018 | Edge Synchronization | `18-edge-synchronization-sequence.mmd` | Signed store-and-forward batch and central reconciliation |
| DGM-019 | Edge Model Deployment | `19-edge-model-deployment.mmd` | Model approval and node activation guardrails |

## Source atlas versus controlled architecture views

The repository separately preserves the **133 source diagram specifications across 15 source categories** in `source-register/diagram-atlas-133.json`. The 19 diagrams listed above are the current curated architecture views for the engineering baseline. These two counts describe different artefacts and must not be conflated.

## Model and review rules

- Every view must retain its source model/document relationship and status.
- The DDD context map remains proposed while DA1/DM1 source differences are unresolved.
- L7 feedback is governed workflow/status, not unrestricted execution.
- F0 is horizontal and is never represented as L8.
- Edge nodes do not own central policy, model approval, consequential decisions or platform-wide domain records.
- Restricted source capabilities are preserved in source registers but are not converted into unrestricted operational workflows.
- A diagram is not considered verified merely because it renders.
