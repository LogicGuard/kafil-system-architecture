# KAFIL System Engineering Management Plan (SEMP)

- Document ID: `KAFIL-SEMP-0001`
- Version: 0.1.0
- Status: Proposed engineering-management baseline
- System of Interest: KAFIL platform, including centrally operated and governed federated Edge subsystems
- Candidate architecture-closure baseline: `work/arch-016-context-dependency-integrity`; merge/release baseline remains subject to Architecture Review Board acceptance

## 1. Purpose and engineering approach

This plan defines how KAFIL will be specified, architected, modelled, implemented, integrated, verified, validated, operated and retired. It establishes a model-based systems engineering (MBSE) workflow with a controlled digital thread from stakeholder needs to requirements, architecture elements, interfaces, implementation artefacts, verification evidence and operational feedback.

The process is tailored to the platform; it is not a claim of certification or formal compliance with any standard.

## 2. System engineering principles

1. **System-of-interest first:** requirements and boundaries precede technology selection.
2. **Evidence-based decisions:** every material architecture choice is linked to an ADR, trade study or verified constraint.
3. **Model as a controlled engineering artefact:** SysML source, generated views and traceability data are configuration-managed.
4. **Separate architecture dimensions:** functional layer, bounded context, module, service, deployment unit, data product and team are different concepts.
5. **Explicit ownership:** every authoritative data aggregate and every production service has an accountable owner.
6. **Requirements are verifiable:** each requirement has a unique ID, source, rationale, fit criterion, verification method and status.
7. **Safety, security and privacy are architecture properties:** they are designed into interfaces, data flows and lifecycle gates, not added at the end.
8. **Human authority remains explicit:** model outputs are advisory; protected transitions require policy validation and authorised human approval.
9. **Edge is subordinate and bounded:** Edge nodes perform pre-approved local processing and buffering; central governance retains policy, model approval and platform-wide authority.
10. **No invented completeness:** missing source content is recorded as recovery-needed and is not inferred from titles or diagrams.

## 3. Tailored lifecycle

| Lifecycle stage | Main engineering work | Required information items | Review gate |
|---|---|---|---|
| Concept and mission analysis | Problem framing, outcomes, constraints, system boundary, operational environments | Mission statement, CONOPS, stakeholder register, assumptions | Mission / concept review |
| Stakeholder needs | Identify actors, concerns, outcomes, constraints and acceptance expectations | Stakeholder needs register, use-case catalogue | Stakeholder needs review |
| Requirements definition | Derive, analyse, allocate and baseline requirements | System requirements, derived architecture requirements, verification methods | SRR — Systems Requirements Review |
| Architecture definition | Functional, logical, data, application, security, deployment, Edge and operational architecture | Architecture description, viewpoints, models, ADRs, interface catalogue | SFR / Architecture Review |
| Preliminary design | Resolve major component boundaries, data ownership, interfaces, trust boundaries and technology options | Component specs, interface control documents, trade studies | PDR — Preliminary Design Review |
| Detailed design | Define service contracts, schemas, state models, physical deployment and resource parameters | Detailed design, schemas, threat model, deployment descriptors | CDR — Critical Design Review |
| Implementation | Build services, Edge agents, data products, models and platform infrastructure | Source code, SBOM, build provenance, model cards, unit-test evidence | Implementation readiness |
| Integration | Integrate services, data stores, event flows, identity, models and Edge nodes | Integration procedures, contract tests, integration reports | TRR — Test Readiness Review |
| Verification | Demonstrate conformance to specified requirements | Test cases, procedures, results, objective evidence, anomaly reports | SVR — System Verification Review |
| Validation | Demonstrate fitness for intended stakeholder use in representative environments | Validation scenarios, user evaluation, operational suitability report | VALR — Validation Review |
| Transition and release | Prepare production, training, data migration, support and recovery | Release package, runbooks, service acceptance, training | ORR — Operational Readiness Review |
| Operation and maintenance | Monitor, support, patch, revalidate, evolve and manage incidents | Telemetry, incident reports, service reviews, change requests | Periodic service review |
| Retirement | Decommission services/data/models, revoke credentials, preserve required records | Retirement plan, data disposition evidence, revocation record | Retirement review |

Gate names above are the project's tailored review points. They do not imply that a specific standards body mandates these names or a sequential waterfall lifecycle. Activities may iterate and proceed concurrently where dependencies permit.

## 4. Architecture description framework

The architecture description is organised around stakeholder concerns and viewpoints, following the principles of ISO/IEC/IEEE 42010:2022.

| Viewpoint | Primary concern | Model kinds / artefacts |
|---|---|---|
| Context and stakeholder | Boundary, actors, external systems, mission | Context diagrams, stakeholder matrix, CONOPS |
| Requirements | What must be achieved and how verified | Requirement model, allocation matrix, verification links |
| Functional | What the system does | L1–L7 functions, activity flows, functional interfaces |
| Logical / domain | Responsibility, behaviour and data ownership | Bounded contexts, aggregates, state machines, domain glossary |
| Application | Software components and service interaction | Microservice map, API/event contracts, sequence diagrams |
| Information / data | Semantics, lineage, quality, persistence | Conceptual/logical/physical data models, data products |
| AI/ML and Edge intelligence | Model lifecycle, inference, edge autonomy and sync | Model cards, Edge node model, inference/data flow, model release state |
| Security / privacy / safety | Trust, controls, misuse, failure containment | STRIDE, privacy assessment, policy model, abuse cases |
| Deployment / infrastructure | Runtime, network, hardware, resilience | Deployment model, zone maps, capacity and recovery design |
| Operations / service management | Support, incidents, SLI/SLO, human operations | Service catalogue, RACI, runbooks, dashboards |
| Verification / validation | Proof of conformance and fitness for use | Verification cases, test procedures, evidence and validation scenarios |

Every view records its viewpoint, intended audience, concerns addressed, model source, assumptions, status and known limitations.

## 5. Requirements engineering method

Each requirement record must include:
- Stable ID and title.
- Requirement statement using one obligation per statement.
- Requirement type and level.
- Origin: source-verbatim, source-normalized or engineering-derived.
- Rationale and parent requirement / stakeholder need.
- Applicability and implementation gate.
- Fit criterion / acceptance threshold.
- Verification method and verification level.
- Allocated system element / interface.
- Owner, status, priority and change history.

Requirement quality checks:
- necessary and non-duplicative;
- singular and unambiguous;
- feasible and technically achievable;
- consistent with parent requirements and constraints;
- measurable / objectively verifiable;
- traceable in both directions;
- implementation-neutral at the appropriate requirement level.

Source requirement totals are never silently combined with engineering-derived additions. The legacy 90-item IR/OR total remains a source claim until all source requirement statements are recovered and reconciled.

## 6. Architecture decision management

An ADR is required for:
- changes to system boundary or deployment baseline;
- bounded-context ownership and service boundary acceptance;
- technology and product selection;
- data store authority and migration;
- trust-zone / identity / key-management design;
- Edge operating autonomy and data-transfer policy;
- AI/ML model approval and operational use;
- SLO, recovery or availability commitments;
- source conflict resolution that changes canonical semantics.

Each ADR contains context, decision, alternatives, evaluation criteria, consequences, security/privacy/safety impact, traceability and acceptance authority.

## 7. Model-based engineering and digital thread

The authoritative digital thread is:

`StakeholderNeed → SystemRequirement → DerivedRequirement → ArchitectureElement → Interface / DataContract → ImplementationArtifact → VerificationCase → VerificationEvidence → OperationalMeasure / ChangeRequest`

Rules:
- Model IDs are stable and globally unique in the KAFIL namespace.
- Source IDs remain preserved as provenance.
- Generated diagrams are derived from controlled model/source data where possible.
- A manually authored diagram must identify its source model and review date.
- Model parse validity, semantic correctness, requirement verification and stakeholder validation are distinct states.
- Every release records the model commit and toolchain version.

## 8. Configuration and change management

Configuration items include:
- requirements and architecture documents;
- SysML packages and libraries;
- source catalogues and traceability registers;
- API, event and JSON Schema contracts;
- service and deployment definitions;
- model cards, datasets and inference artefacts;
- security policies and certificates configuration;
- test procedures, test data references and reports;
- operational runbooks and recovery records.

Change process:
1. Raise a change request with rationale and affected IDs.
2. Run impact analysis across requirements, models, interfaces, data, security, privacy, safety, deployment and tests.
3. Obtain review from affected owners.
4. Update models and documents in a focused change set.
5. Run static checks, parser checks and applicable tests.
6. Approve, merge and record the baseline release.

## 9. Risk and assurance management

Maintain linked registers for:
- architecture and technology risk;
- security and privacy risk;
- safety and human-control risk;
- model and data risk;
- supply-chain risk;
- operational and continuity risk;
- cost, capacity and staffing risk.

Risk treatment must have an accountable owner, due date, control, verification evidence and residual-risk acceptance authority.

## 10. Roles and governance

| Role | Accountability |
|---|---|
| System Owner | Mission outcomes, scope and system-level acceptance |
| Chief/System Architect | Architecture coherence, decisions, viewpoints and cross-domain consistency |
| Requirements Lead | Requirement quality, baseline and traceability |
| Domain/Data Owners | Domain semantics, aggregate invariants and data-product quality |
| Software/Platform Architect | Service design, integration and platform runtime |
| Edge Platform Owner | Edge fleet, node lifecycle, local runtime and synchronization |
| AI/ML Governance Owner | Intended use, model approval, evaluation and retirement |
| Security Lead | Trust architecture, threat model, security verification and incident oversight |
| Privacy / Legal Owner | Lawful purpose, minimization, retention, transfer and rights |
| Verification Lead | Independent verification planning, procedures and evidence |
| Operations / SRE Lead | Service readiness, SLI/SLO, incident and recovery readiness |
| Configuration Manager | Baselines, change traceability and release integrity |

The repository currently records several of these roles as responsibilities, not assigned real persons or approved organizational appointments.

## 11. Engineering metrics

Track:
- requirement completeness and bidirectional traceability;
- number of unverified / ambiguous / conflicting requirements;
- architecture decision age and open-decision count;
- model parse diagnostics and unresolved references;
- interface contract coverage and breaking-change count;
- service ownership and runbook completeness;
- verification coverage and open anomaly severity;
- model/data provenance coverage;
- Edge fleet compliance, stale policy/model ratio and sync backlog;
- service reliability, data quality and recovery evidence.

Metrics must identify denominator, measurement window, source and status. A dashboard target without telemetry is not a measured result.

## 12. Standards baseline and tailoring

| Reference | Use in KAFIL | Status / tailoring |
|---|---|---|
| ISO/IEC/IEEE 15288:2023 | System life-cycle process framework | Tailored; no certification claim |
| ISO/IEC/IEEE 42010:2022 | Architecture description, viewpoints and concerns | Adopted as architecture-description method |
| ISO/IEC/IEEE 29148:2018 | Requirements engineering information and process guidance | Current published edition observed; DIS 29148 third edition is under development and is not treated as published |
| OMG SysML v2.0 / KerML 1.0 | Formal system model language | Language baseline; 39/39 packages parsed in v0.5.10; expanded v0.6.0/48-package model requires a fresh parser run; no conformance claim |
| ISO/IEC 25010:2023 | Product quality characteristics for quality requirements | Used as quality taxonomy, tailored to KAFIL |
| ISO/IEC 42001:2023 | AI management system governance | Guidance for AI governance design; certification not claimed |
| ISO/IEC 23894:2023 | AI risk management | Used for AI risk process design |
| NIST SP 800-207 / SP 1800-35 | Zero Trust architecture and implementation practice | Security architecture reference |
| NIST IR 8320 | Hardware-enabled platform security | Edge root-of-trust design reference |

## 13. Current limitations

- Full source requirement recovery is incomplete.
- Bounded-context decisions and several service boundaries remain proposed.
- Edge autonomy policy requires stakeholder, safety and legal approval.
- SysML v2 parser validation passed 39/39 packages on manifest v0.5.10; nine cross-layer packages were then added in manifest v0.6.0. The current 48-package manifest is pending a fresh parser run. Semantic model review and stakeholder acceptance remain open.
- No production hardware BOM, node count, numerical capacity or service SLO is approved.


## 14. Architecture closure status — 2026-12-29

The architecture-closure program is governed by [KAFIL-ACP-0001](05-architecture-completion-program.md) and its itemized execution backlog at `validation/architecture-completion-backlog.csv`.

- Fifteen system candidates now have component/interface register pairs and draft system definitions: 134 logical components and 152 logical interfaces.
- Forty-eight gate-eligible modules have internal-design drafts; 20 restricted modules and one operational exclusion have boundary-only dispositions and remain NOT_DESIGNED operationally.
- All system components remain proposed logical elements; interfaces remain LOGICAL_ONLY_NOT_DESIGNED; technology and deployment product selections are not approved.
- Service dependency classification, system interface-control documents, event/schema crosswalk, semantic SysML review, threat/privacy/safety review and requirement V&V remain open.
- The 48-package SysML manifest v0.6.0 is pending parser validation. The historical v0.5.10 result of 39/39 packages does not validate the expanded model.
- The KNW-01 software CI baseline passed 28 tests including PostgreSQL 17 migration and outbox concurrency tests; its separate 28-case analytical/system verification matrix remains NOT_RUN.
- This proposed architecture baseline is not yet a released next-phase baseline. Exit requires WP-10 through WP-80 evidence and an Architecture Review Board decision at WP-90.
