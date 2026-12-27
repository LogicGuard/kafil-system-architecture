# KAFIL Architecture Diagrams — Controlled Views

These diagrams are views of the engineering baseline, not independent sources of truth. The SysML textual model and controlled architecture documents remain authoritative. Mermaid rendering is intended for review and discussion.

| View | File | Purpose |
|---|---|---|
| System Context | `01-system-context.mmd` | Actors, external systems and platform boundary |
| Functional Layers | `02-functional-layers.mmd` | L1–L7 flow, F0 horizontal role and feedback |
| DDD Context Map | `03-ddd-context-map.mmd` | Seven proposed contexts and context interactions |
| Event/Data Flow | `04-event-data-flow.mmd` | Representative context-to-context integration sequence |
| Governed Workflow | `05-governed-workflow-state.mmd` | Human-governed BD6 state lifecycle |

All diagrams are `ENGINEERING_DERIVED` views. They do not replace the 133 source-atlas specifications in `source-register/diagram-atlas-133.json`.

## Control note

The DDD map is still proposed because two different six-context models occur in the source material. L7 feedback is shown as governed workflow/status, not unrestricted execution. Restricted source capabilities are not converted into operational workflows.

| Edge Federation Topology | `14-edge-federated-topology.mmd` | Central platform and separately trusted Edge sites |
| Edge Node Components | `15-edge-node-component-architecture.mmd` | Local gateway, policy, inference, buffer, sync and security agents |
| Edge Node Lifecycle | `16-edge-node-lifecycle.mmd` | Enrollment, attestation, operation, disconnection, quarantine and retirement |
| Edge Model Release | `17-edge-model-release-lifecycle.mmd` | Approved, signed, staged, shadow, canary and rollback lifecycle |
| Edge Synchronization | `18-edge-synchronization-sequence.mmd` | Signed store-and-forward batch and central reconciliation |
| Edge Model Deployment | `19-edge-model-deployment.mmd` | Model approval and node activation guardrails |