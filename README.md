# KAFIL — System Architecture & Engineering

Authoritative engineering workspace for the KAFIL platform: system engineering, system context, requirements, architecture, SysML v2 models, interfaces, data products, AI/ML, federated Edge, verification, deployment, governance and traceability.

## Architecture baseline and decision status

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
| Edge architecture | Proposed bounded federated reference only; ADR-006–009 remain proposed and Edge technology is not selected |

## Engineering baseline status — 2026-12-29

### Source preservation and functional architecture
- 69/69 source modules imported with unique canonical IDs and original source identifiers.
- Layer counts: L1=12, L2=10, L3=10, L4=9, L5=8, L6=10, L7=10.
- 133/133 diagram specifications imported across 15 source categories.
- Partial interface details available for 42 modules; 27 modules have no detailed input/output record in the legacy architecture source.
- The two source module catalogues disagree in at least one field for all 42 matched records; both versions are preserved with a discrepancy register.
- 13 ontology entities and 13 legacy SysML engineering records imported; source statuses remain unverified claims.
- DA1/DM1 bounded-context conflicts and competing F0 decompositions are machine-registered and preserved.

### Requirements and traceability
- 17 top-level system requirements modelled and allocated to six SysML verification cases.
- 52 general engineering-derived architecture requirements modelled separately from source requirements.
- 16 engineering-derived Edge requirements modelled and allocated to eight SysML verification cases.
- A separate KNW-01 increment adds 16 proposed engineering-derived requirements and 28 verification cases (all NOT_RUN). The Decision Support increment adds 12 proposed requirements and 18 verification cases (all NOT_RUN). Neither increment inflates the existing 85-row digital thread.
- The existing unified requirement digital thread contains 85 rows: 17 system + 52 general derived + 16 Edge derived. KNW-01 (16) and Decision Support (12) remain in separate controlled registers. A consolidated review matrix crosswalks 113 known requirements across all five families to candidate systems/components and verification references; all 113 verification items remain NOT_RUN.
- The legacy source code claims 90 requirements (50 IR + 40 OR), but all 90 fully expanded source statements have not been recovered. Eight explicit legacy requirement examples are recorded separately.
- Source requirement totals are not inflated by engineering-derived requirements.

### System decomposition and module design
- The first detailed logical system definition, SYS-DOM-001 Source Acquisition & Registration, is drafted with 11 logical components, 12 interface records, connector/job state models and failure handling.
- This definition remains PROPOSED; module-internal designs, technology choices and service deployment boundaries remain open.
- A proposed 3-partition decomposition has been recorded: Domain Capability, Platform Foundation and Federated Edge.
- 15 proposed logical system candidates are catalogued; they are not accepted boundaries or deployable units. All 15 now have component and interface register drafts, covering 139 logical components and 157 logical interface classes. SYS-DOM-004 now uses the detailed 12-component / 14-interface Decision Support register; all remain proposed pending owner review, and technology is unselected. A machine-checked system realization matrix links each system to its definition document and component/interface registers.
- All 69 source modules have a provisional primary system traceability link. **48 gate-eligible modules across L1–L7 have proposed internal-design drafts**; 20 restricted modules have boundary-only dispositions and M7-D has an explicit operational exclusion. None of these 21 boundary/exclusion records is an operational design.
- Module design sheets preserve source provenance; missing source I/O stays UNKNOWN/NOT_RECOVERED, source algorithms/targets remain unverified claims, technology remains NOT_SELECTED and every design dimension is review-required. The L3 additions comprise M3-C/M3-I plus authorized defensive-only M3-H; restricted M3-D/E/F/G remain source-trace only.
- SYS-DOM-003 has 12 logical components and 12 logical interface classes; KNW-01 has a proposed service realization, 16 derived requirements and 28 NOT_RUN verification cases.
- All 15 systems now have component and interface register drafts: 139 proposed logical components and 157 logical interface records. System-level interface control design and approval remain open; technology is NOT_SELECTED and verification NOT_VERIFIED.

### Application, domain and data architecture
- 38 candidate service families map 68 source modules; L7/M7-D remains in the source register and is excluded from operational service decomposition.
- Eight F0 cross-cutting service candidates are tracked separately. F0 now has a proposed six-component internal architecture, 12 logical interface classes and a source-to-canonical crosswalk preserving the 2 / 7 / 8 source variants; no F0 technology or service deployment boundary is selected.
- 15 legacy context-level aggregate roots are preserved, with four separate cross-cutting governance candidates and one read-only ESV data product.
- A separate 38-service ownership reconciliation classifies 16 aggregate-root candidates, 14 read-model/data-product reviews, eight restricted source-trace placeholders and zero service-level ownership conflicts; PolicyBundle is a SYS-PLT-003 governance product; none is approved merely by appearing in a candidate profile.
- Candidate operating profiles define service-level ownership, logical events and dependencies; organizational owner, persistence, criticality and SLO remain TBD.
- Data persistence, data quality, data product governance, source-to-decision lineage, classification and retention architecture documented.

### Interfaces and integration
- 58 draft JSON Schemas.
- Platform OpenAPI 3.1 logical API contract: 49 paths; a separate KNW-01 OpenAPI 3.1 logical contract defines ten service paths.
- AsyncAPI 3.0 logical event contract: 22 channels (15 domain messages + 7 Edge messages). KNW-01 event input/output contracts remain separately drafted and are not yet provisioned as AsyncAPI channels. No channel is created solely to close an event-name gap.
- Event coverage gap register: 30 distinct service-produced event names across 38 candidate services; 8 mapped to AsyncAPI and 22 unmapped. Seven domain messages have producer-assignment gaps (five service-profile gaps and two separate system-level producer candidates). A 35-entry recommendation register records owner-review dispositions; no new channel is authorized.
- Central–Edge interface control and seven Edge event families are included.
- All API paths and event addresses are logical drafts; no endpoint or broker topic is provisioned.
- A dedicated `system-catalog/system-interface-control-drafts.md` defines draft ICDs for all 15 system interfaces, including trust/purpose, payload semantics, error/recovery, verification and explicit TBDs. Source interface-register status remains LOGICAL_ONLY_NOT_DESIGNED; no schema, protocol, transport or endpoint is approved.
- Dedicated OpenAPI/AsyncAPI conformance validators and provider/consumer contract test fixtures remain pending.

### AI/ML and federated Edge
- Central AI/ML lifecycle, model cards, RAG and model governance documented.
- Edge reference architecture describes candidate logical roles and constraints only; hardware, OS, runtime, storage, network, trust-anchor, inference engine and site profiles remain not designed / not selected.
- 38 candidate services have explicit Edge allocation modes; central-only and limited Edge capabilities are distinguished.
- Seven Edge-specific schemas cover node status, inference result, model release, sync batch, policy bundle, site profile and workload deployment manifest.
- Edge node lifecycle, connectivity state machine, model release lifecycle, quarantine, offline lease and rejoin behaviour are modelled.
- 18 Edge failure modes are registered.
- 30 Edge verification test cases are defined; all remain NOT_RUN.
- Hardware, OS, runtime, local store/broker, accelerator/inference engine, network devices, node counts, offline duration, bandwidth, retention and capacity values remain TBD pending site qualification and measurement.

### Deployment, security and operations
- On-prem runtime topology, service placement, technology trade study, capacity-sizing method and DevSecOps supply-chain architecture documented.
- STRIDE threat model, Zero Trust, Edge hardware trust, quarantine and compromise containment documented.
- Service operations, NIST-aligned incident response, alert routing, on-call and RACI frameworks documented.
- Per-service SLI/SLO placeholders exist for all 38 candidate services; all objectives remain unmeasured and unapproved.
- Edge site qualification, hardware reference, network segmentation and acceptance checklist documented.

### Model-based systems engineering
- 51 SysML packages are registered in manifest v0.6.2; the pinned 2026-10 pilot parser passed 51/51 packages with zero failures on branch head `5bedcfc3b06c8a75236369dc923c2fd044e67e4d` (run `52416166752`, artifact `18100142372`, SHA-256 `d7877e1c74de56878b7284018b8be8f5d5a7f0e8c738bf06ecc85403fae532cb`). This is parser/load evidence, not engineering acceptance.
- 57 curated Mermaid architecture views are indexed in `docs/diagrams/README.md`, separate from 133 imported source-atlas specifications.
- Static CI checks repository consistency, requirements traceability, JSON Schema validity and YAML structure.
- **Current parser state:** manifest v0.6.2 passed 51/51 packages with zero parser failures on baseline `af9ba44d` (run `52426531982`; artifact `18105071524`); semantic engineering review and model-baseline acceptance remain open.

### Architecture governance
- Architecture issue register currently tracks 64 open issues, including OPEN-060 through OPEN-064 for dependency typing, L2 contract readiness, KNW-01 analytical validity, method governance and broker delivery guarantees.
- ADR-006 through ADR-009 define proposed Edge decisions; they are not yet approved by the System Owner.
- No production service, Edge site, hardware platform or numerical performance target is claimed as implemented or verified.

## Architecture conformance gate

- The current architecture baseline is frozen against silent change. Detailed system, module, F0, platform-technology and Edge-technology design is authorized as controlled, versioned architecture work; feature implementation must not outrun approved design and interface control.
- The preliminary evidence-based audit is recorded in `docs/00-governance/05-architecture-conformance-audit.md`.
- The controlled working baseline and design-readiness sequence are recorded in `docs/00-governance/06-controlled-architecture-baseline.md`.
- Candidate services, bounded contexts, aggregates, API/event contracts, SysML packages and the Source Intake prototype must not be described as fully approved or production-verified.

## Executable implementation status

- `implementation/` now contains two controlled runnable vertical-slice prototypes: Source Intake and KNW-01 Analysis.
- KNW-01 includes a FastAPI API, SQLAlchemy persistence, PostgreSQL target, SQLite tests, idempotency, Alembic migrations, deny-by-default trust/governance adapter ports and a leased at-least-once outbox dispatcher with retry and dead-letter states. It records method requests but does not execute analytical workers.
- The prototype rejects gateway header claims unless an explicit trusted authorization adapter is injected. The local-only header adapter requires two development-only environment flags. FUS-05, method-profile, SYS-PLT-004 and dataset-readiness verifiers default to DENY.
- The outbox relay is provider-neutral and tested; no concrete broker publisher/channel is configured. Delivery is at-least-once and consumers must deduplicate by eventId.
- Production OIDC/JWT and policy adapters, live FUS-05 and SYS-PLT-004 integrations, dataset-readiness authority and broker provider remain open. A PostgreSQL 17 two-worker `SKIP LOCKED` integration test passed; broader concurrency, failover, retention, telemetry and recovery qualification remain open.

## Repository map

- `architecture-decisions/` — ADR-001 onward, including proposed ADR-018; decisions retain their individual acceptance status
- `docs/00-governance/` — SEMP, modelling rules and SysML toolchain plan
- `docs/01-system-context/` — system boundary and CONOPS
- `docs/02-stakeholder-needs/` — stakeholder needs and concerns
- `docs/03-functional-architecture/` — L1–L7 functional architecture and source atlas index
- `docs/04-logical-architecture/` — logical architecture, DDD context map, domain realization and service decomposition
- `docs/05-data-architecture/` — ownership, data products, integration, classification, retention, glossary, aggregates, persistence, quality and lineage
- `docs/06-ai-ml-architecture/` — central AI/ML, model governance and federated Edge intelligence
- `docs/07-security-governance/` — security, privacy, safety, STRIDE, Edge trust and FMEA
- `docs/08-deployment-infrastructure/` — on-prem topology, Edge site qualification, hardware, network, sync and DevSecOps
- `docs/09-operational-architecture/` — governed workflows, service operations, incident, on-call and Edge runbooks
- `docs/10-verification-validation/` — system V&V, quality attributes, SLOs and Edge test campaign
- `docs/diagrams/` — 43 curated Mermaid architecture views
- `interfaces/` — 64 JSON Schema drafts, platform and KNW-01 OpenAPI drafts, AsyncAPI and logical event contracts
- `module-catalog/` — source-preserving 69-module catalogue, enriched catalogue and service/Edge crosswalks
- `requirements/` — system, derived architecture and source requirement inventories
- `source-register/` — source lineage, diagram atlas and archived legacy snapshots
- `sysml/` — 38 textual SysML v2 packages
- `traceability/` — requirement digital thread, service, Edge and SLO mappings
- `tooling/` — static consistency and contract checks
- `validation/` — architecture issue register, FMEA and test evidence registers

## Primary engineering artefacts

| 15 system interface control drafts | [system-interface-control-drafts.md](system-catalog/system-interface-control-drafts.md) |
| 15-system component/interface realization matrix | [system-design-realization-matrix.csv](system-catalog/system-design-realization-matrix.csv) |
| 48-module internal-design realization matrix | [module-design-realization-matrix.csv](module-catalog/module-design-realization-matrix.csv) |
| Module internal-design standard | [14-module-internal-design-standard.md](docs/04-logical-architecture/14-module-internal-design-standard.md) |
| Six-system internal design expansion | [15-core-system-internal-design-expansion.md](docs/04-logical-architecture/15-core-system-internal-design-expansion.md) |
| 15-system internal design coverage | [13-system-internal-design-coverage.md](docs/04-logical-architecture/13-system-internal-design-coverage.md) |
| Proposed typing of 49 service dependencies | [service-dependency-recommendations.json](validation/service-dependency-recommendations.json) |
| Event contract gap dispositions | [event-contract-recommendations.json](validation/event-contract-recommendations.json) |
| Event contract ownership and coverage | [12-event-contract-coverage-and-ownership.md](docs/04-logical-architecture/12-event-contract-coverage-and-ownership.md) |
| 113-requirement system allocation review matrix | [requirement-system-allocation-review.csv](traceability/requirement-system-allocation-review.csv) |
| Requirement allocation review method and gates | [04-requirement-system-allocation-review.md](docs/10-verification-validation/04-requirement-system-allocation-review.md) |
| Current SysML v2 parser evidence | [sysml-parser-validation-2026-12-29.md](validation/sysml-parser-validation-2026-12-29.md) |
| 24-capability technology selection candidate register | [technology-selection-candidate-register.csv](system-catalog/technology-selection-candidate-register.csv) |
| Proposed on-prem target technology architecture | [09-target-technology-stack-and-capability-allocation.md](docs/08-deployment-infrastructure/09-target-technology-stack-and-capability-allocation.md) |
| Seven-wave service implementation plan | [01-service-implementation-wave-plan.md](docs/11-implementation/01-service-implementation-wave-plan.md) |
| Visualization model package manifest | [model-package-manifest.json](visualization/model-package-manifest.json) |
| Visualization and simulation adapter contract | [adapter-contract.md](visualization/adapter-contract.md) |
| Machine-readable adapter contract | [adapter-contract.json](visualization/adapter-contract.json) |
| Phase-2 visual modeling readiness assessment | [03-phase-2-visualization-and-simulation-readiness.md](docs/12-simulation-modeling/03-phase-2-visualization-and-simulation-readiness.md) |
| Visualization import instructions | [README.md](visualization/README.md) |
| Viewpoint catalogue | [viewpoint-catalog.json](visualization/viewpoint-catalog.json) |
| Visualization package schema | [model-package-manifest.schema.json](visualization/model-package-manifest.schema.json) |
| Simulation scenario, parameter and experiment templates | [scenario-template-catalog.json](simulation-modeling/scenario-template-catalog.json) |
| Simulation structured contracts | [JSON Schema contracts](interfaces/json-schema) |
| Visualization viewpoint catalogue | [viewpoint-catalog.json](visualization/viewpoint-catalog.json) |
| Canonical 15-system / 139-component model | [01-system-component-model.json](visualization/01-system-component-model.json) |
| Canonical 157-interface model | [02-system-interface-model.json](visualization/02-system-interface-model.json) |
| Cross-domain trace model | [03-cross-domain-trace-model.json](visualization/03-cross-domain-trace-model.json) |
| Simulation architecture and modeling readiness | [01-simulation-architecture-and-readiness.md](docs/12-simulation-modeling/01-simulation-architecture-and-readiness.md) |
| 15-system behavior state-machine model | [04-system-behavior-model.json](visualization/04-system-behavior-model.json) |
| Six-family symbolic model-structure catalog | [model-structure-catalog.json](simulation-modeling/model-structure-catalog.json) |
| Symbolic model structures and variable semantics | [02-model-structure-and-variable-semantics.md](docs/12-simulation-modeling/02-model-structure-and-variable-semantics.md) |
| Simulation model-family catalogue | [model-family-catalog.json](simulation-modeling/model-family-catalog.json) |
| Scenario portfolio templates | [scenario-portfolio.csv](simulation-modeling/scenario-portfolio.csv) |
| Simulation experiment campaigns | [experiment-campaign-register.csv](simulation-modeling/experiment-campaign-register.csv) |

| Purpose | Artifact |
|---|---|
| Full 69-module source catalogue | [69-module-source-catalog.json](module-catalog/69-module-source-catalog.json) |
| 69-module enriched catalogue | [69-module-enriched-catalog.json](module-catalog/69-module-enriched-catalog.json) |
| Candidate microservice catalogue | [candidate-service-catalog.json](module-catalog/candidate-service-catalog.json) |
| Candidate service operating profiles | [candidate-service-operating-profiles.json](module-catalog/candidate-service-operating-profiles.json) |
| DDD aggregate/service ownership reconciliation | [ddd-ownership-reconciliation.json](module-catalog/ddd-ownership-reconciliation.json) |
| Domain event and cross-context process model | [10-domain-events-and-process-model.md](docs/05-data-architecture/10-domain-events-and-process-model.md) |
| Edge allocation of 38 services | [edge-service-allocation.json](module-catalog/edge-service-allocation.json) |
| 133 source diagram specifications | [diagram-atlas-133.json](source-register/diagram-atlas-133.json) |
| System requirements SysML | [01_System_Requirements.sysml](sysml/03-requirements/01_System_Requirements.sysml) |
| General derived requirements SysML | [02_Derived_Architecture_Requirements.sysml](sysml/03-requirements/02_Derived_Architecture_Requirements.sysml) |
| Edge requirements SysML | [03_Edge_Requirements.sysml](sysml/03-requirements/03_Edge_Requirements.sysml) |
| Federated Edge SysML | [01_Edge_Intelligence_Architecture.sysml](sysml/09-edge/01_Edge_Intelligence_Architecture.sysml) |
| Edge site qualification SysML | [02_Edge_Site_Qualification_And_Hardware.sysml](sysml/09-edge/02_Edge_Site_Qualification_And_Hardware.sysml) |
| Edge V&V test campaign | [06-edge-verification-test-campaign.md](docs/10-verification-validation/06-edge-verification-test-campaign.md) |
| Edge FMEA | [04-edge-failure-modes-and-effects.md](docs/07-security-governance/04-edge-failure-modes-and-effects.md) |
| Requirement digital thread | [requirement-digital-thread.csv](traceability/requirement-digital-thread.csv) |
| JSON Schema drafts (64) | [interfaces/json-schema](interfaces/json-schema) |
| OpenAPI 3.1 logical API | [kafil-platform.openapi.yaml](interfaces/openapi/kafil-platform.openapi.yaml) |
| AsyncAPI 3.0 event catalogue | [kafil-events.asyncapi.yaml](interfaces/asyncapi/kafil-events.asyncapi.yaml) |
| Event coverage gap register | [event-contract-gap-register.json](interfaces/event-contract-gap-register.json) |
| Diagram index | [docs/diagrams/README.md](docs/diagrams/README.md) |
| Architecture issue register | [architecture-issue-register.md](validation/architecture-issue-register.md) |

## Engineering principles

1. Preserve source statements, identifiers and diagram specifications; do not silently delete or normalize disagreements.
2. Keep source facts distinct from engineering interpretations and accepted decisions.
3. Distinguish functional layers, DDD bounded contexts, modules, services and deployment units.
4. F0 is horizontal and does not own all domain data.
5. Every requirement and model element should have stable identity and source/verification traceability.
6. Treat performance figures as stated targets, unverified claims or validated measurements.
7. Validate SysML with a version-pinned conformant parser before model baseline release.
8. Apply privacy, legal, safety, security and human-oversight gates to all implementation work.
9. Edge execution is bounded by central trust, signed policy, approved models and site acceptance.

## Change control

Use focused commits. Accepted decisions change only through an explicit ADR revision. Source-derived statements remain separately traceable. Verification status must be backed by committed evidence.


## Current service-boundary review

- [ADR-011 — proposed FUS boundary and module-gate reconciliation](architecture-decisions/ADR-011-service-module-gate-conformance.md)
- [Service/module gate conformance audit](docs/04-logical-architecture/09-service-module-gate-conformance.md)
- [Machine-readable conformance register](module-catalog/service-module-gate-conformance.csv)


- [ADR-012 — Collection Service Boundary and Guarded L1 Product Separation](architecture-decisions/ADR-012-collection-service-boundaries.md)

- [ADR-014 — DEC service boundary split and advisory evaluation](architecture-decisions/ADR-014-dec-option-evaluation.md)

- [ADR-015 — Human-governed and defensive exercise service boundaries](architecture-decisions/ADR-015-ops-exercise-services.md)


### New platform foundation definitions
- [SYS-PLT-002 — Identity, Access & Trust](docs/04-logical-architecture/systems/SYS-PLT-002-identity-access-trust.md): 10 logical components and 12 interface classes; OIDC federation, workload identity, ABAC/PDP and revocation are candidate patterns, not selected products.
- [SYS-PLT-003 — Governance, Privacy & Assurance](docs/04-logical-architecture/systems/SYS-PLT-003-governance-privacy-assurance.md): 10 logical components and 12 interface classes; policy authority, purpose/classification, privacy, retention/legal hold and assurance lifecycle.
- [Implementation Gate Semantics](docs/00-governance/06-implementation-gate-semantics.md): typed module/service gate combination and no-weakening rule.


### Bounded-context ownership and dependency integrity — 2026-12-29
- [ADR-016 — Bounded-Context Ownership and Dependency-Direction Integrity](architecture-decisions/ADR-018-context-ownership-and-dependency-direction.md): proposed typed service relationships, no weakening of module gates, and event/workflow direction rules.
- [Bounded-Context Ownership and Dependency Integrity](docs/04-logical-architecture/10-context-ownership-and-dependency-integrity.md): proposed BC-COL/FUS/KNW/DEC/PLN/SIM/OPS and F0 responsibility boundaries, aggregate ownership interpretation, event semantics and next design gates.
- [Machine-readable context/dependency audit](validation/context-dependency-audit.json): 38 candidate services, 49 source relationships, eight reciprocal pairs and 49 proposed typed-edge dispositions (all pending owner review).
- OPEN-060 remains open. The separate recommendation register types all 49 references for owner review but does not approve any edge, contract, service or deployment.

- [Typed source relationship register](module-catalog/service-relationship-register.json): preserves the original 49 unclassified/review-required edges; [proposed typing register](validation/service-dependency-recommendations.json) records 49 recommendations with zero owner acceptances.
- [Event contract recommendations](validation/event-contract-recommendations.json): all 35 producer/consumer/command-semantic gaps are recorded; no channel/schema is approved or activated.
- [Event contract coverage and ownership](docs/04-logical-architecture/12-event-contract-coverage-and-ownership.md): fact-vs-command semantics, 35 dispositions, held restricted paths and event acceptance gates.
- [15 system interface control drafts](system-catalog/system-interface-control-drafts.md): draft ICDs for all system interfaces; schema/protocol/owner acceptance remains open.
- [Service relationship JSON Schema](interfaces/json-schema/service-relationship.schema.json): controlled vocabulary for synchronous runtime, asynchronous event, data-product read, workflow participation and governance-control relationships.

- [ADR-018 — Bounded-Context Ownership and Dependency-Direction Integrity](architecture-decisions/ADR-018-context-ownership-and-dependency-direction.md): renumbered to avoid collision with the existing ADR-016 identity/policy separation decision.
- [L2 Service Realization](docs/04-logical-architecture/11-l2-service-realization.md): detailed internal decomposition, aggregate invariants, lifecycle, failure modes, security, observability and verification for FUS-03..FUS-07.
- [L2 Event Contract Candidates](interfaces/l2-event-contract-candidates.json): logical event contract set for TradeFlowReconciled, FusionResultPublished, GraphProjectionPublished and EvidencePackagePublished; no broker channels are provisioned.

- [SysML v2 L2 Service Realization](sysml/04-application/02_L2_Service_Realization.sysml): candidate service composition for FUS-03..FUS-07 using existing module designs; three asynchronous evidence exchanges into FUS-05.
- [L2 Domain Event JSON Schema](interfaces/json-schema/l2-domain-event.schema.json): common governed event envelope and four event-specific payload contracts.

### L3 Knowledge & Analytical Products — 2026-12-29
- [SYS-DOM-003 system definition](docs/04-logical-architecture/systems/SYS-DOM-003-knowledge-analysis.md): proposed 12-component / 12-interface logical architecture.
- [M3-A Hypothesis Generator](module-catalog/internal-designs/KAFIL-MOD-L3-001-M3-A.md), [M3-B Causal Engine](module-catalog/internal-designs/KAFIL-MOD-L3-002-M3-B.md) and [M3-J Counterfactual Reasoner](module-catalog/internal-designs/KAFIL-MOD-L3-010-M3-J.md): guarded module design drafts. M3-J detailed source I/O was not recovered.
- [L3 module design index](module-catalog/internal-designs/l3-README.md): source provenance, scope and restrictions.
- [KNW-01 API draft](interfaces/openapi/knw-01-analysis.openapi.yaml) and [KNW-01 event contracts](interfaces/knw-01-event-contracts.json): logical contracts; not provisioned.
- [KNW-01 derived requirements](requirements/knw-01-derived-requirements.csv) and [verification matrix](traceability/knw-01-requirements-verification.csv): proposed traceability, all tests NOT_RUN.
- [SysML v2 Knowledge architecture](sysml/02-structure/10_Knowledge_Analysis_Architecture.sysml), [contracts](sysml/05-interfaces/06_KNW_Analysis_Contracts.sysml), [service realization](sysml/04-application/03_KNW_01_Service_Realization.sysml) and [lifecycle state machine](sysml/06-behavior/04_KNW_Analysis_State_Machines.sysml): included in the 39/39 pilot parser pass; the design remains proposed and semantic engineering acceptance is pending.

- [KNW method catalogue](module-catalog/knw-method-catalog.json): six proposed method profiles across M3-A/M3-B/M3-J, with assumptions, preconditions, validation controls, stop conditions and approval lifecycle.

- KNW method governance adds six proposed analytical method profiles, four method-validity schemas and two SysML method lifecycle packages; no method or model is approved for execution.


## Current engineering increment — 2026-12-29

- **Knowledge subsystem:** SYS-DOM-003 with 12 proposed logical components and 12 logical interfaces; KNW-01 guarded service design and executable vertical-slice prototype.
- **Module architecture coverage:** 48 proposed module internal-design drafts across L1–L7 plus 21 restricted/excluded boundary dispositions. These are drafts, not owner-approved designs or implementation authorization.
- **KNW analytical governance:** 16 engineering-derived requirements and 28 verification cases, all proposed / NOT_RUN; six versioned method profiles remain PROPOSED_NOT_APPROVED.
- **Data and models:** 58 JSON Schemas; 22 platform AsyncAPI channels; 10 logical KNW-01 OpenAPI paths; 51 SysML v2 packages in manifest v0.6.2 (parser 51/51, 0 failures; semantic review open).
- **Traceability:** the core requirement digital thread remains 85 rows (17 system + 52 general derived + 16 Edge), with KNW-01 (16) and Decision Support (12) in separate controlled registers. The consolidated 113-row review matrix covers all five families, preserves unresolved system-allocation decisions, and records planned verification references; all verification is NOT_RUN.
- **Architecture issues:** 64 open issues, including OPEN-060–OPEN-064.
- **Execution status:** KNW-01 supports immutable evidence binding, analyst-authored hypotheses, independent exact-version human review and immutable AnalysisPackage publication intent. Authorization and external governance adapters default to DENY; local header identity is explicit development-only. Six method profiles are version checked; no analytical worker executes. The provider-neutral outbox relay supports leases, bounded retries and dead-letter handling with at-least-once delivery semantics; no concrete broker publisher is connected.
- **Verification:** CI on branch head `2068720` passed 28 tests (one dependency deprecation warning), including the PostgreSQL 17 two-worker `SKIP LOCKED` concurrency test; Alembic migrations passed on SQLite and PostgreSQL; repository-wide architecture baseline checks passed (KNW run `52408939562`, baseline run `52408939565`). The separate 28-case analytical/system verification matrix remains NOT_RUN.
- **SysML validation:** manifest v0.6.2 passed all 51 packages with zero failures on baseline `af9ba44d` (run `52426531982`; artifact `18105071524`; SHA-256 `c3f9290198c6d34e57fdc174ee88a56fe22a7db6e8f18313b22c6878b9f75e93`). Status remains PARSER_PASSED_NOT_ENGINEERING_ACCEPTED.
- No production readiness is claimed.
