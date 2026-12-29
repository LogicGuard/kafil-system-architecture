# Changelog

All notable architecture-baseline changes are recorded here. Entries describe repository artifacts, not deployed production capabilities.

## 2026-12-27 — Initial architecture engineering baseline

### System / architecture
- Established approved platform boundary, on-premises deployment and microservices decision records.
- Formalized L1–L7 functional architecture and horizontal F0 Common Data Fabric.
- Imported 69 source modules, preserving source IDs and unique canonical IDs.
- Imported 133 source diagram specifications across 15 categories.
- Recorded source catalogue discrepancies and partial module input/output detail.
- Created system context, logical architecture, DDD source-variant and F0 reconciliation views.

### Application / data
- Created 26 candidate service families mapping 68 modules; preserved one restricted source capability outside operational service decomposition.
- Created candidate service operating profiles, aggregate ownership proposals and dependency crosswalk.
- Created 15 proposed aggregate roots plus a separate read-only ESV data product.
- Added domain glossary, persistence model, data quality, data product governance, classification, retention and data lineage architecture.
- Added 23 JSON Schema drafts, an OpenAPI 3.1 logical API and an AsyncAPI 3.0 event catalogue.

### AI/ML, security and operations
- Added AI/ML and RAG architecture with model governance and human approval.
- Added STRIDE threat model and privacy / safety implementation boundaries.
- Added service operations, incident management, on-call, RACI and NIST-aligned lifecycle.
- Created per-service SLI/SLO placeholders for all 26 candidate services; none are measured or approved.

### Deployment / DevSecOps
- Added on-prem runtime zones, worker pools, service placement, capacity sizing and technology selection methodology.
- Added DevSecOps pipeline and software-supply-chain controls.
- Added SysML deployment and data persistence packages.

### Requirements / verification / validation
- Defined 17 top-level system requirements and 16 proposed derived architecture requirements.
- Allocated requirements to architecture and verification records.
- Added static repository validation, JSON Schema checks, YAML structure checks and GitHub Actions workflow.
- Static CI success recorded for the earlier baseline; latest post-deployment / data / derived-requirement update is subject to the current CI run.

### Not yet validated or approved
- SysML v2 parser execution and semantic validation.
- OpenAPI/AsyncAPI conformance validation with dedicated specification validators.
- Provider/consumer integration tests and live infrastructure deployment.
- Production service boundaries, owners, physical products, service SLOs and capacity numbers.
- Source recovery for missing batches and full expansion of the 90-claim source requirement inventory.

## 2026-12-27 — Federated Edge and systems-engineering expansion

### Systems engineering / mission / assurance
- Added tailored SEMP and lifecycle review gates.
- Added CONOPS with connected, degraded, disconnected, rejoining and quarantined modes.
- Added stakeholder needs and concern register.
- Added system V&V strategy, with verification separated from validation and parser checks.
- Added a standards and assurance register with applicability and compliance limitations.

### Federated Edge architecture
- Established a proposed bounded federated Edge architecture under the central on-prem KAFIL platform.
- Defined local node components, central fleet-management services, site profiles, trust zones and runtime classes.
- Defined node enrollment, unique identity, attestation, signed policy leases, model rollout, rollback, quarantine and retirement.
- Defined store-and-forward synchronization with at-least-once delivery, monotonic sequence, durable receipts, idempotency and owner-led conflict reconciliation.
- Added a per-service Edge allocation for all 26 candidate services and all 8 F0 candidates.
- Explicitly retained central ownership of policy, model approval/signing/revocation, domain write models, decision governance and audit authority.
- Added Edge service, site, hardware, network, model and operations artefacts.

### Edge requirements / interfaces / V&V
- Added 16 Edge-derived engineering requirements and 8 SysML Edge verification cases.
- Consolidated 49 system/general-derived/Edge-derived requirements into a digital-thread register.
- Added Edge node status, inference result, model release, synchronization batch, policy bundle, site profile and workload deployment schemas.
- Expanded OpenAPI to 31 logical paths and AsyncAPI to 20 logical event channels.
- Added 18 Edge failure modes and effects and 30 Edge verification test cases; no test execution is implied.
- Added 6 curated Edge diagrams; total curated architecture diagrams: 19.
- Expanded architecture issue register to 31 open items.

### SysML / CI
- Added Edge intelligence, site qualification/hardware and Edge verification packages to the 16-package SysML manifest.
- Extended static CI to validate Edge requirement traces, service allocation, FMEA, test-campaign registers, Edge SysML structure and the 30 JSON Schemas.
- Latest observed successful run before this changelog: commit `32bbf542e31fd57fdc12deae535d9c1d720074fd`; subsequent index and baseline updates require a fresh CI run.

### Not yet completed / not claimed
- SysML v2 parser and semantic validation.
- Dedicated OpenAPI/AsyncAPI conformance lint and provider/consumer test execution.
- Physical Edge site qualification, hardware selection, benchmark and deployment.
- Numerical offline lease, queue quota, RTO/RPO, SLO and hardware sizing.
- Formal approval of ADR-006 through ADR-009 and site-specific policies.


## 2026-12-27 — DDD ownership and domain-event reconciliation

### Domain model / ownership
- Added a machine-readable reconciliation of all 26 candidate service-level write-boundary objects against the preserved 15 legacy context-level aggregate roots.
- Classified 22 service objects as aggregate-root candidates, three as read-model/data-product reviews, and one PolicyBundle authority conflict; all remain proposed.
- Preserved the three cross-cutting governance candidates (AccessPolicy, ClassificationPolicy, AuditRecord) separately from the legacy 15-root count.
- Kept ESV as a separate immutable, governed read-only data product.
- Recorded the central policy-authority boundary: authoring, signing, approval and revocation remain central; OPS-02 is runtime evaluation/enforcement only.
- Added domain-model realization and aggregate ownership reconciliation, ADR-010 (proposed), and domain event / cross-context process model.
- Extended static CI to check all 26 ownership mappings, the 15 legacy roots, governance concepts, ESV read-only semantics and the PolicyBundle conflict.
- No aggregate owner, final bounded-context map, physical store, service deployment or policy-authority implementation is claimed as approved or deployed.

### Event contract coverage
- Compared the 37 distinct logical events produced by the 26 candidate service profiles with the 20 current AsyncAPI channels (13 domain + 7 Edge).
- Identified 11 mapped service-produced events, 26 not-yet-contracted names, and two existing AsyncAPI domain messages without a candidate service producer mapping.
- Added a machine-readable event-contract gap register and static CI checks; no new topics or payload schemas were invented.


## 2026-12-27 — Executable implementation begins

- Added the first vertical-slice service under implementation/services/source-intake.
- Implemented authorized-purpose-bound SourceRecord registration/retrieval, idempotency and transactional outbox persistence.
- Added PostgreSQL runtime configuration, SQLite API tests, Dockerfile, local Compose profile and initial Alembic migration.
- Added a dedicated GitHub Actions workflow for service tests.
- Status remains prototype; cryptographic identity verification, policy integration, broker publisher, telemetry, retention and recovery qualification are not complete.


## 2026-12-27 — Service/module gate conformance and FUS boundary proposal

### Service decomposition reconciliation
- Audited every candidate service against all mapped source-module implementation gates.
- Recorded the governing intersection rule: service-level status cannot widen any source-module gate; mixed-gate candidate services remain non-deployable pending boundary review.
- Proposed FUS split: FUS-01/M2-D and FUS-02/M2-A/M2-F retained as restricted source-trace placeholders; new FUS-06 maps M2/M2-E to an aggregate network/temporal read-model candidate; new FUS-07 maps M2-C to aggregate payment-rail resilience analytics.
- Updated module-to-service and module-to-system mappings, candidate service profiles, data-ownership reconciliation, service dependency and SLO registers, Edge allocation, event gap status and SysML candidate model.
- Removed FUS-01 / EntitySnapshotPublished as an approved consumer dependency from FUS-05 and KNW-01. The AsyncAPI name remains for traceability only; no ESV producer is approved.
- Added a machine-readable 28-service conformance register and architecture report. Current result: 6 mixed-gate service boundaries, 5 service/module gate-label mismatches, 2 restricted source-trace placeholders and 15 homogeneous gate matches.
- Added proposed ADR-011 and OPEN-050/051 to track outstanding global boundary and producer dependency work.

### Validation limits
- These are candidate architecture artifacts only; no new service is approved, implemented, deployed or integrated by this update.
- SysML parser validation remains NOT_PARSER_VALIDATED. OpenAPI/AsyncAPI contract validation, provider/consumer tests, deployment and performance evidence remain separate gates.


## 2026-12-27 — Collection service-boundary reconciliation
- Split mixed COL-01/COL-02 boundaries: restricted source modules are retained as non-deployable trace placeholders; M1-I, M1-E, M1-F and M1-G are mapped to four separate guarded aggregate/read-model candidates COL-03..COL-06.
- Held SourceRecordRegistered, IngestionCompleted and ObservationBatchPublished as restricted-producer events; removed active consumer/dependency paths from FUS-03/FUS-04.
- Updated module/service/system crosswalks, module design headers, DDD ownership, SLO placeholders, Edge, SysML, dependency matrix, event gap register and static CI expectations.
- Candidate services now total 32. New guarded products have no approved source/event/runtime contracts and are not deployed.


## 2026-12-27 — Knowledge service-boundary reconciliation
- Split KNW-02 (M3-D) and KNW-03 (M3-E/M3-F/M3-G) into restricted source-trace-only placeholders. Their candidate output events KnowledgeProductPublished and RiskAssessmentPublished are held.
- Moved M3-C, M3-I and M3-H into KNW-04, KNW-05 and KNW-06 respectively; KNW-06 is explicitly authorized defensive-only for owned or explicitly authorized scope.
- Removed KNW-03 risk event/dependency paths from Decision consumers; the new Knowledge candidates remain read-model products with no live output contract.
- Updated source crosswalks, DDD ownership, SLO/Edge/ SysML, event gap and static CI expectations. Candidate service count is now 35.


## 2026-12-27 — Decision and Operations service-boundary reconciliation
- DEC-02 now retains M5/M4-A as restricted source trace only; DEC-05 maps M4-B/M4-C/M4-E to guarded, human-reviewed multi-criteria evaluation scorecards.
- OPS-01 now retains M7-A/M7-C as restricted source trace only; OPS-06 maps M7-F to human-governed team exercise coordination and OPS-07 maps M9 to authorized defensive tabletop/validation reporting.
- Held generic WorkflowStateChanged from restricted OPS-01; ExerciseCompleted is a candidate OPS-06 event with no live contract. DEC-03 now depends on DEC-05 for the candidate OptionsEvaluated result.
- Updated module/system/service crosswalks, DDD ownership, dependencies, Edge, SLO, SysML, CI and documentation. Candidate service count is 38; no new candidate is approved or deployed.

## 2026-12-29 — SysML v0.6.2, requirement identity and allocation reconciliation

- Resolved duplicate legacy Governance requirement identifiers by retaining the newer GOV-001/002 policy requirements and renumbering the two distinct workflow requirements as GOV-013/014.
- Updated source requirement CSV/Markdown, verification trace, digital thread, SysML requirement package and verification allocations; added CI uniqueness checks across all 113 known requirements.
- Registered the consolidated 113-row requirement-to-system allocation review matrix across SYSTEM (17), DERIVED_GENERAL (52), EDGE (16), KNW-01 (16) and DECISION_SUPPORT (12). Candidate allocations remain pending owner review; planned verification references are present, but all 113 execution statuses are NOT_RUN.
- SysML manifest v0.6.2 passed 51/51 packages with zero parser failures using the pinned 2026-10 pilot implementation, Jupyter kernel 0.64.0 and Java 21 (workflow run 52416166752; artifact 18100142372). This is parser/load evidence, not semantic engineering acceptance.
- The architecture baseline workflow on commit 5bedcfc3 failed one static check because the validator queried a missing verification_id column instead of verification_case; the validator was corrected. A fresh current-head baseline run is required before claiming that checkset is green.
## 2026-12-29 — Core system design and implementation wave baseline

- Added the proposed internal design expansion for SYS-DOM-001, SYS-DOM-003, SYS-PLT-001/F0, SYS-PLT-002, SYS-PLT-003 and SYS-PLT-004, including responsibility groups, data-flow sequences, state models, invariants and verification focus. Component ID reassignment remains prohibited without owner review.
- Added a seven-wave service implementation plan from identity/policy/runtime foundations through F0/integration, source/evidence, knowledge, decision/workflow, planning/simulation and federated Edge.
- Added CI assertions for the six-system design expansion and seven-wave implementation plan. Neither artifact approves unreviewed system boundaries, service relationships, technologies or deployment.
