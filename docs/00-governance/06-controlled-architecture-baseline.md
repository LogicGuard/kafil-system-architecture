# KAFIL Controlled Architecture Baseline and System Design Readiness

- Document ID: `KAFIL-GOV-BASELINE-0001`
- Version: `0.1.0`
- Baseline date: `2026-12-27`
- Status: **CONTROLLED WORKING BASELINE — FROZEN FOR CHANGE CONTROL; NOT FINAL SYSTEM DESIGN**
- Authority: Explicit project-owner decisions, source-aligned functional architecture, and repository evidence
- Companion view: `docs/diagrams/00-controlled-architecture-baseline.mmd`

## 1. Purpose

This document freezes the architecture content that has actually been established so far, so detailed system, module and Edge technology design can continue without silently changing the system's foundations.

It is a **design baseline**, not a claim that KAFIL is fully designed, implemented, integrated or operationally qualified. It distinguishes:

1. accepted owner decisions;
2. source-aligned architectural facts;
3. engineering-derived proposals;
4. registered design artefacts that have not been validated;
5. implementation and verification evidence;
6. areas that remain undesigned.

Detailed architecture design is permitted to proceed as controlled new work. This baseline does not authorize implementation of new domain capabilities.

## 2. Authority and interpretation rules

The following precedence applies when describing the current baseline:

1. **Explicit project-owner decisions** are authoritative for the decisions they cover.
2. **Controlled source material** remains authoritative for its own verbatim content and identifiers. The A3 atlas anchors the seven-layer/F0 functional model, but it does not automatically supersede earlier detailed architecture batches.
3. **Repository canonical models** are engineering imports or interpretations. They do not override conflicting source material unless a decision record explicitly resolves the conflict.
4. **Proposed architecture** is a design option, not an accepted decision.
5. **Implementation evidence** is limited to code, reproducible tests, integration and operational evidence that actually exist. A specification, diagram or SysML package is not implementation evidence.

Source conflicts, missing batches, reused identifiers and incomplete source statements must remain visible. No source entry may be deleted, merged or re-labelled as accepted merely to make the architecture appear consistent.

## 3. Frozen baseline

### 3.1 Accepted owner decisions

| ID | Decision | Frozen value | What this decision does not establish |
|---|---|---|---|
| ADR-001 | System boundary | KAFIL is the system-of-interest at platform boundary | It does not complete the external-system, actor or trust-boundary catalogue |
| ADR-001 | Deployment direction | On-premises | It does not select server hardware, hypervisor, Kubernetes distribution, network fabric or storage products |
| ADR-001 | Software architecture style | Microservices | It does not approve any of the 26 candidate service boundaries or their runtime topology |
| ADR-001 | Functional architecture | Seven functional layers, L1–L7 | It does not mean seven deployable systems or seven microservices |
| ADR-001 | Common Data Fabric | F0 is horizontal and cross-cutting, not L8 | It does not finalize F0 internals, ownership, technology or interfaces |
| ADR-001 | Information progression | L1 → L2 → L3 → L4 → L5 → L6 → L7 | It does not prohibit governed cross-layer reads or alternative data-product paths |
| ADR-001 | Command / feedback | L7 → lower layers, controlled by authorization and governance | It does not grant unrestricted execution authority to L7 |
| Project design decision | Design system | High-density, hybrid, teal accent | It does not define the technical architecture |

### 3.2 Source-aligned functional model

| Element | Frozen meaning | Boundary |
|---|---|---|
| L1 — Collection | Approved-source registration, acquisition and intake | Functional responsibility only |
| L2 — Fusion | Normalization, resolution, correlation and evidence assembly | Functional responsibility only |
| L3 — Knowledge | Explainable analytical knowledge, hypotheses and uncertainty | Functional responsibility only |
| L4 — Decision | Human-governed evaluation, rationale and decision records | Functional responsibility only |
| L5 — Planning | High-level scenarios, plans, resource envelopes and timelines | Functional responsibility only |
| L6 — Simulation | System-level models, simulation, sensitivity and resilience analysis | Functional responsibility only |
| L7 — Command & Control | Governed workflow, status, alerts, human approval and feedback | Functional responsibility only |
| F0 — Common Data Fabric | Shared data/integration capabilities spanning L1–L7 | Horizontal foundation; not an eighth layer |

Information progression is L1→L7. Reverse command and feedback paths represent governed requests, approvals, status and feedback—not unrestricted control. Authentication, authorization, policy checks, state validation, audit correlation and human approval for consequential decisions remain mandatory design constraints.

### 3.3 Baseline architecture diagram

`DGM-000` is the authoritative visual summary of this working baseline. It deliberately shows only the architecture that can currently be stated without implying that internal systems, services or Edge technologies have been finalized.

## 4. Current design maturity and evidence

| Architecture area | What exists now | Correct status | What is not yet proven |
|---|---|---|---|
| System context | A conceptual platform-boundary view and initial actor/external-system set | Preliminary context view | Complete actor catalogue, external-system agreements, trust zones and interface ownership |
| Functional architecture | L1–L7 and F0 definitions, flow semantics and source alignment | Source-aligned functional baseline | Complete function decomposition and allocation to internal systems/modules |
| Source module catalogue | 69/69 source module records imported with source IDs and canonical repository IDs | Source inventory | A complete internal design for all 69 modules |
| Module detail | Legacy source has I/O detail for 42 matched modules; four guarded L1 and seven guarded L2 modules now have proposed internal-design drafts; 58 modules remain NOT_DESIGNED | Partial source and design detail | Complete module contracts, subcomponents, state, algorithms, technology and verification |
| Diagram atlas | 133 source diagram specifications across 15 categories | Source specification inventory | 133 rendered, reconciled, validated engineering diagrams |
| Curated diagrams | 37 Mermaid architecture views (DGM-000–DGM-036) | Controlled review views | Formal SysML equivalence and validation of every view |
| Domain model | DA1 and DM1 source variants; seven proposed context candidates | Conflict-preserving proposal | Canonical context count, final boundaries, ownership and domain language |
| Service decomposition | 26 candidate service families cover 68 source modules; M7-D remains recorded but outside operational decomposition | Candidate only | Accepted service boundaries, owners, runtime, persistence and operational model |
| F0 | Three preserved source variants (2 legacy components, 6 unnamed engines + ledger, 8 engineering capabilities); six-component logical design; 12 interface classes and 17-row source crosswalk | Proposed internal design; engine recovery, ESV ownership, evidence-ledger split, event mapping and technologies remain unresolved | Accepted F0 component ownership, ESV/ADR-003, full event/contract coverage, selected products and verification evidence |
| Data/API/event contracts | 30 JSON Schema drafts; logical OpenAPI 3.1 and AsyncAPI 3.0 contracts | Draft contracts | Provisioned endpoints/topics, conformance tooling, provider/consumer tests and production security |
| SysML | 22 packages registered in the model manifest | Registered model inventory | Parser validation, semantic validation and verified traceability |
| On-prem deployment | Logical network and runtime views, technology trade studies and capacity methods | Reference design | Approved bill of materials, platform distribution, network configuration, capacity results and site acceptance |
| Executable software | Source Intake vertical-slice prototype | Prototype only | Production authentication, complete interface conformance, reliable event delivery, integration and operational qualification |
| Federated Edge | Proposed logical topology, candidate component responsibilities, Edge requirements, FMEA and interface control draft | Conceptual reference architecture | Accepted Edge architecture and every technical selection listed in Section 6 |

### 4.1 Domain and service proposal boundary

The following are deliberately **not frozen as accepted architecture**:

- the seven proposed bounded-context candidates;
- the 26 candidate service families and eight F0 service candidates;
- aggregate-root and data-product ownership;
- the ESV ownership proposal;
- the current API paths, event addresses and persistence choices;
- the central/Edge service allocation.

DA1 and DM1 contain different six-context descriptions. The seven-context model is an engineering proposal created to preserve the seven functional responsibilities; it is not a source-approved resolution. F0 variants and aggregate ownership conflicts remain open.

### 4.2 Diagram status rule

The 19 curated diagrams are engineering views for discussion. Their status varies by view:

- functional-layer view: source-aligned baseline;
- system-context view: preliminary conceptual model;
- DDD and service dependency views: proposed;
- platform network/runtime views: logical reference views, not an approved physical deployment;
- AI/ML, workflow, security and Edge views: design references whose stated components and interactions require domain, technology and verification decisions.

A diagram being present, rendered or listed in the atlas does not make it approved or validated.

## 5. System and module architecture: explicitly not yet designed

The core internal engineering work remains ahead. The current 69-module catalogue is an inventory and traceability seed, not a complete system decomposition.

The following design products are still required:

1. **System decomposition:** identify each KAFIL system and subsystem, its mission, boundary, external dependencies, operating modes and allocated functions.
2. **Module internal design:** for each source module, define internal components, responsibilities, algorithms, data structures, state, ports, interfaces, failure behaviour and resource needs.
3. **Allocation crosswalk:** trace source module → canonical module → system/subsystem → component → candidate service (where applicable) → API/event/data contract → requirement → SysML element → implementation and verification evidence.
4. **Interface architecture:** define producer/consumer, schema, version, protocol, trust, authorization, QoS, timeout, retry, idempotency, ordering, error and recovery semantics.
5. **Data architecture realization:** define authoritative stores, aggregate boundaries, read models, data products, retention, classification, lineage and consistency.
6. **Behaviour architecture:** define state machines, command/event semantics, workflows, concurrency and failure/recovery paths.
7. **Quality and resource architecture:** define measurable latency, throughput, availability, capacity, resilience, security and maintainability scenarios.
8. **Technology architecture:** select and justify technologies only after requirements, constraints, threat model and workload profiles are known.

No system count, subsystem count, component count, service boundary or technology stack should be treated as final until these products are reviewed and accepted.

## 6. Edge architecture and technology: current state and required design

The existing Edge material is a **logical reference proposal**, not a completed Edge technology architecture. The proposed EDGE-C01…EDGE-C14 node responsibilities and EDGE-M01…EDGE-M10 central capabilities describe candidate roles; they do not prove that the components have been allocated to a specific device, process, container, product or hardware platform.

### 6.1 Not selected / not engineered yet

| Edge design domain | Required engineering decision | Current state |
|---|---|---|
| Site archetypes | Site classes, operating context, criticality, connectivity and environmental assumptions | TBD |
| Hardware architecture | Gateway/compute/node roles, CPU/GPU/NPU, RAM, storage, redundancy, power and environmental rating | TBD |
| Root of trust | TPM/HSM/secure element, measured boot, firmware controls and attestation chain | TBD |
| OS and platform | Host OS, hardening baseline, hypervisor or bare metal, patch strategy | TBD |
| Workload runtime | Container/runtime choice, orchestration model, isolation and resource quotas | TBD |
| Local data plane | Local database, encrypted object store, event queue, cache and retention implementation | TBD |
| Network architecture | WAN/site topology, segmentation, firewall policy, link quality, QoS and remote access | TBD |
| Identity and cryptography | Device/workload identity, PKI, certificate lifecycle, key custody, rotation and revocation | TBD |
| AI/ML runtime | Model format, inference engine, accelerator support, quantization and benchmark profile | TBD |
| Model/software delivery | Artifact signing, SBOM, staged rollout, rollback and offline update process | TBD |
| Observability | Local telemetry pipeline, buffering, redaction, central collection and alerting | TBD |
| Resilience | Power loss, disk failure, network loss, corruption, compromise, recovery and replacement | TBD |
| Capacity and qualification | Per-site sizing, workload envelope, benchmark, acceptance thresholds and support model | TBD |

### 6.2 Retained Edge design constraints

The logical proposal preserves these constraints for subsequent engineering: central KAFIL retains policy/model approval and authoritative domain ownership; Edge executes only explicitly approved scoped workloads; synchronization is policy-controlled and traceable; disconnected operation is bounded by signed validity/lease state; inference is advisory; consequential decisions remain under human authority; compromised or non-conformant nodes can be quarantined.

These are architectural constraints to carry into the design. They are not evidence that a secure hardware root, PKI, offline lease implementation, local event store or production sync pipeline already exists.

## 7. Technology and implementation evidence rules

Every future architecture statement must carry one of these states:

- `SOURCE_VERBATIM`
- `SOURCE_NORMALIZED`
- `ACCEPTED_DECISION`
- `ENGINEERING_DERIVED`
- `PROPOSED`
- `IMPLEMENTED_UNVERIFIED`
- `TESTED`
- `INTEGRATION_VERIFIED`
- `OPERATIONALLY_QUALIFIED`
- `CONFLICT`
- `MISSING_SOURCE`
- `NOT_DESIGNED`
- `PROPOSED_INTERNAL_DESIGN_DRAFT`
- `RESTRICTED_IMPLEMENTATION`

A technology is not “selected” until the decision, version, deployment role, operational owner, alternatives and rationale are recorded. A component is not “implemented” until a code path exists. It is not “tested” until reproducible test evidence exists. It is not “integrated” until an end-to-end interface test exists. It is not “operationally qualified” until site/runtime acceptance evidence exists.

## 8. Controlled next design sequence

### L2 detailed module design draft added

Seven L2 module sheets are indexed in `module-catalog/internal-designs/l2-README.md`. These define guarded, aggregate, non-personal, public/authorized or integrity-focused scopes. They remain proposed. The FUS-02 mixed-gate conflict is tracked as OPEN-049 and must be resolved before service implementation.

### F0 internal design draft added

The proposed F0 system definition is recorded in `docs/04-logical-architecture/systems/SYS-PLT-001-common-data-fabric.md`. It defines six logical components, 12 interface classes and a 17-row crosswalk over the three preserved source variants. The design keeps API Gateway, identity/policy authority and observability/protected audit in adjacent platform systems, treats ESV as a conditional read-only product, and separates F0 integrity primitives from FUS-05 domain evidence records. The package is not accepted and no technology is selected.

### 8.0.1 Edge technology design package created

The proposed Edge technology reference is recorded in `docs/08-deployment-infrastructure/16-edge-technology-architecture.md`, with the system definition in `17-edge-site-execution-system-definition.md`. It creates five site archetypes, 22 technology decision candidates, 14 logical component-to-technology mappings and DGM-023. All options remain `NOT_SELECTED`; no site is qualified and no hardware bill of materials is approved.

### 8.0.2 Guarded L1 module design drafts created

Four L1 modules with source gate `ALLOWED_WITH_GUARDS` have proposed internal-design documents and diagrams: M1-E, M1-F, M1-G and M1-I (DGM-024–DGM-027). Seven L2 modules with the same gate now also have proposed internal-design documents and diagrams: M2, M4, M2-B, M2-C, M2-E, M2-G and M2-H (DGM-030–DGM-036). The other 58 module designs remain `NOT_DESIGNED`; all modules gated `RESTRICTED_REDESIGN` remain without operational internal designs. FUS-02 continues to have a restricted service-level gate because its current candidate boundary includes restricted M2-A/M2-F; M2/M2-C/M2-E module drafts do not authorize that service for deployment.

### 8.0 Current package created

The first system-decomposition proposal is now recorded in `docs/04-logical-architecture/07-system-decomposition-architecture.md`. It defines three proposed partitions and 15 logical system candidates, and links all 69 source modules to a primary candidate system for traceability. The first detailed system sheet for SYS-DOM-001 is recorded in `docs/04-logical-architecture/systems/SYS-DOM-001-source-acquisition-registration.md` with 11 proposed logical components and 12 logical interfaces. This is not a System Owner acceptance. The module design register contains four `PROPOSED_INTERNAL_DESIGN_DRAFT` records (M1-E, M1-F, M1-G, M1-I) and 65 `NOT_DESIGNED` records; no module design has been accepted or implemented.

The next work is architecture design, not additional domain feature coding.

| Sequence | Design package | Main outputs | Exit condition |
|---:|---|---|---|
| 1 | System Decomposition Architecture | Initial proposal created in LA-SYSDEC; source-to-system allocation and interface register drafted | System Owner accepts the system boundaries, allocation and unresolved ownership issues |
| 2 | Source Module Internal Design | 69-module disposition, internal component diagrams, module specs and source-to-system allocation | Every source module is allocated, explicitly excluded, restricted or unresolved |
| 3 | Functional / Logical Allocation | Function-to-system and module-to-component allocations; DDD reconciliation | No hidden one-to-one assumptions between layer, context, module and service |
| 4 | F0 Internal Architecture | Canonical capability map, data/event flow, stores, service ownership and failure model | F0 ownership and interfaces are coherent and approved |
| 5 | Platform Technology Architecture | On-prem compute, orchestration, network, storage, security, observability and resilience options | Selected stack justified against requirements and trade study |
| 6 | Edge Site and Node Architecture | Site profiles, node archetypes, hardware/software stack, trust, data plane, AI runtime and lifecycle | Hardware/software bill of materials and site qualification criteria are reviewable |
| 7 | Interface and Behaviour Control | API/event/physical interfaces, state machines, timing, errors and recovery | Interface control documents are complete and traceable |
| 8 | Model and Verification Closure | SysML v2 validation, architecture consistency checks, test cases and evidence matrix | Model, documents, contracts and verification plan describe the same baseline |

### 8.1 Required system/module design record

Every system, subsystem and module design record must contain, at minimum:

- unique canonical identifier and source identifiers;
- purpose, scope, exclusions and accountable owner;
- allocated stakeholder and system requirements;
- functions, inputs, outputs and operating modes;
- internal components and responsibility boundaries;
- data ownership, schemas, retention and lineage;
- interfaces and dependencies;
- technology candidates, constraints and decision status;
- security/privacy/safety constraints and trust assumptions;
- performance, capacity and availability requirements;
- failure modes, degraded operation, recovery and safe-stop behaviour;
- verification method, acceptance criteria and evidence links.

## 9. Change control

This baseline is frozen against silent semantic change. New detail must be added by versioned design artefact and linked back to this baseline. Any change to platform boundary, on-prem direction, microservices style, L1–L7 semantics, F0 horizontal role or information/feedback flow requires an explicit owner decision and impact analysis.

The freeze does **not** prevent detailed system, module, platform technology or Edge technology design. It prevents treating proposals as accepted facts and prevents feature implementation from outrunning architecture and interface control.

## 10. References

- `architecture-decisions/ADR-001-platform-boundary-onprem-microservices.md`
- `docs/03-functional-architecture/01-seven-layer-functional-architecture.md`
- `docs/04-logical-architecture/01-logical-architecture-baseline.md`
- `docs/04-logical-architecture/02-ddd-context-map.md`
- `docs/04-logical-architecture/03-candidate-microservice-decomposition.md`
- `docs/04-logical-architecture/07-system-decomposition-architecture.md`
- `docs/04-logical-architecture/08-system-definition-sheet-template.md`
- `system-catalog/system-decomposition.json`
- `traceability/module-to-system-allocation.csv`
- `module-catalog/module-internal-design-register.csv`
- `module-catalog/internal-designs/README.md`
- `sysml/02-structure/04_L1_Guarded_Module_Designs.sysml`
- `docs/04-logical-architecture/systems/SYS-DOM-001-source-acquisition-registration.md`
- `docs/04-logical-architecture/systems/SYS-PLT-001-common-data-fabric.md`
- `system-catalog/f0-architecture-reconciliation.json`
- `traceability/f0-source-to-canonical-crosswalk.csv`
- `system-catalog/SYS-DOM-001-component-register.csv`
- `system-catalog/SYS-DOM-001-interface-register.csv`
- `docs/08-deployment-infrastructure/16-edge-technology-architecture.md`
- `docs/08-deployment-infrastructure/17-edge-site-execution-system-definition.md`
- `system-catalog/edge-technology-decision-register.csv`
- `system-catalog/edge-profile-technology-allocation.csv`
- `system-catalog/edge-component-technology-mapping.csv`
- `docs/00-governance/05-architecture-conformance-audit.md`
- `docs/06-ai-ml-architecture/05-federated-edge-intelligence-reference-architecture.md`
- `docs/08-deployment-infrastructure/11-central-edge-interface-control-document.md`
- `source-register/README.md`
- `module-catalog/README.md`
