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
| DGM-021 | Module-to-System Allocation | `21-module-to-system-allocation.mmd` | Provisional source-layer traceability allocation; 48 gate-eligible modules have internal-design drafts; 20 restricted modules remain boundary-only and one module is excluded |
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
| DGM-037 | System Responsibility & Authority | `37-system-responsibility-authority.mmd` | 15-system partition, functional alignment and authority view; all logical boundaries remain proposed |
| DGM-038 | Complete Component Ownership | `38-component-ownership-map.mmd` | All 139 component records grouped by owning logical system; does not infer runtime dependencies |
| DGM-039 | Complete System Interface Map | `39-system-interface-map.mmd` | All 157 interface classes with producer/consumer/direction; contracts and transports remain unapproved |
| DGM-040 | Cross-System Data & Governance Flow | `40-cross-system-data-flow.mmd` | Aggregated view of 49 proposed relation recommendations; not a runtime topology |
| DGM-041 | Requirement Allocation & Verification Trace | `41-requirement-traceability.mmd` | 113 requirement rows, 131 planned verification links; all execution states remain NOT_RUN |
| DGM-042 | Planning & Simulation Architecture | `42-planning-simulation-architecture.mmd` | PLN/SIM component collaborations, model governance and human validation |
| DGM-043 | KNW-01 Component Architecture | `43_knw01-component-architecture.mmd` | KNW-01 services and shared platform authority relationships |
| DGM-044 | KNW Method Lifecycle | `44_knw-method-lifecycle.mmd` | Method-profile lifecycle and governance gates |
| DGM-045 | KNW Data Lineage | `45_knw-data-lineage.mmd` | Evidence-to-analysis provenance |
| DGM-046 | KNW Causal Validity Gates | `46_knw-causal-validity-gates.mmd` | Dataset readiness and causal identification gates |
| DGM-047 | KNW Trust Boundaries | `47_knw-trust-boundaries.mmd` | Untrusted content, identity, policy, evidence and reviewer boundaries |
| DGM-048 | KNW Outbox Dispatch Lifecycle | `48_knw-outbox-dispatch-lifecycle.mmd` | Durable dispatch, retry and acknowledgement behavior |
| DGM-049 | Decision Support Internal Architecture | `49_sys-dom-004-decision-support.mmd` | 12-component decision support structure and human approval boundary |
| DGM-050 | Scenario Definition Lifecycle | `50-scenario-lifecycle.mmd` | Scenario scope, data readiness, assumptions, model match and human baseline approval |
| DGM-051 | Simulation Run Lifecycle | `51-simulation-run-lifecycle.mmd` | Authority, data, parameter, quota, execution and validation states |
| DGM-052 | Model & Result Validation Gates | `52-model-validation-gates.mmd` | Structural, calibration, uncertainty, identification and human acceptance gates |
| DGM-053 | Simulation Experiment Portfolio | `53-simulation-experiment-matrix.mmd` | Six scenario templates mapped to candidate model families and common validation |
| DGM-054 | 15-System Lifecycle Overview | `54-system-lifecycle-overview.mmd` | Proposed lifecycle states for all 15 systems; not executable workflows |
| DGM-055 | Simulation Model Structure Catalog | `55-simulation-model-structure-catalog.mmd` | Six symbolic model structures; no numeric parameters or calibration |
| DGM-056 | Simulation Experiment and Evidence Flow | `56-simulation-experiment-and-evidence-flow.mmd` | Pre-registration, reproducible run manifest, validation and human result acceptance |

## Source atlas versus controlled architecture views

The repository separately preserves **133 source diagram specifications across 15 source categories** in `source-register/diagram-atlas-133.json`. These are source specifications, not 133 validated engineering drawings. The 57 curated Mermaid views (DGM-000 through DGM-056) are controlled working views for architecture, internal structure, behavior, requirements and simulation-modeling reviews. DGM-037 through DGM-042 add the complete system/component/interface and traceability layers; DGM-050 through DGM-053 add scenario and simulation lifecycle/validation views. The counts describe different artefacts and must not be conflated.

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

## KNW-01 engineering views

| ID | View | Purpose |
|---|---|---|
| 43 | [KNW-01 component architecture](43_knw01-component-architecture.mmd) | L7 review, KNW-01 services and F0 authorities |
| 44 | [KNW method lifecycle](44_knw-method-lifecycle.mmd) | Method profile approval, suspension, revocation and retirement |
| 45 | [KNW data lineage](45_knw-data-lineage.mmd) | Evidence-to-analysis lineage and human publication |
| 46 | [KNW causal validity gates](46_knw-causal-validity-gates.mmd) | Dataset readiness, model/method approval and identification gates |
| 47 | [KNW trust boundaries](47_knw-trust-boundaries.mmd) | Untrusted content, identity, policy, evidence and reviewer boundaries |
| 48 | [KNW outbox dispatch lifecycle](48_knw-outbox-dispatch-lifecycle.mmd) | At-least-once delivery, leases, retry/backoff, broker acknowledgement and dead-letter states |

These views describe proposed logical architecture. They are not proof of deployed services, approved methods or verified model performance.

## Planning and simulation views

| ID | View | Purpose |
|---|---|---|
| 42 | [Planning and Simulation Architecture](42-planning-simulation-architecture.mmd) | Planning/simulation component collaboration and governance |
| 49 | [Decision Support Internal Architecture](49_sys-dom-004-decision-support.mmd) | Decision case, evidence, evaluation, human approval and publication boundaries |
| 50 | [Scenario Definition Lifecycle](50-scenario-lifecycle.mmd) | Scenario scope, assumptions, data readiness and human baseline |
| 51 | [Simulation Run Lifecycle](51-simulation-run-lifecycle.mmd) | Reproducible run orchestration and safe dispositions |
| 52 | [Model and Result Validation Gates](52-model-validation-gates.mmd) | Calibration, uncertainty, identification and acceptance gates |
| 53 | [Simulation Experiment Portfolio](53-simulation-experiment-matrix.mmd) | Scenario/model-family coverage and shared validation path |
