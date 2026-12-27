# KAFIL Logical Architecture Baseline

- Document ID: KAFIL-ARCH-LOG-0001
- Version: 0.1.0
- Status: Proposed decomposition aligned to accepted baseline

## 1. Architectural views

The logical architecture separates:
1. Functional architecture — what capabilities the platform provides (L1–L7).
2. Data architecture — authoritative data, bounded contexts, contracts, and lineage.
3. Application architecture — deployable services and their interfaces.
4. Platform architecture — runtime, storage, messaging, observability, security, and operations.
5. Governance architecture — identity, policy, human authorization, audit, and assurance.

These views are related but are not interchangeable.

## 2. Functional layer responsibilities

| Layer | Responsibility | Primary inputs | Primary outputs |
|---|---|---|---|
| L1 Collection | Authorized acquisition and registration of source material | Approved external sources | Source records, observations, provenance |
| L2 Fusion | Normalize, resolve, correlate, and reconcile data | Source records and events | Linked records, evidence packages, temporal relationships |
| L3 Knowledge | Produce governed analytical knowledge | Evidence and contextual data | Hypotheses, explanations, causal/temporal analysis, uncertainty |
| L4 Decision | Support evaluation and recording of human-governed decisions | Analytical products, policy and constraints | Decision records, rationale, review packages |
| L5 Planning | Compare high-level plans and scenarios | Approved decision context and constraints | Scenario plans, resource and timeline assessments |
| L6 Simulation | Evaluate system-level outcomes and resilience | Scenario definitions and model parameters | Simulation results, sensitivity and uncertainty reports |
| L7 Command & Control | Coordinate authorized workflows, status, alerts, and accountable human oversight | Approved plans, status, alerts, human decisions | Governed workflow state, authorization records, feedback |

Layer descriptions are logical responsibilities, not a declaration of independent service boundaries.

## 3. Horizontal capabilities

F0 Common Data Fabric provides shared, governed data capabilities across L1–L7. Its canonical internal decomposition remains an open modeling task because source material describes multiple variants.

Other cross-cutting capabilities:
- Identity and access management
- Policy enforcement and compliance
- Security monitoring and audit
- Data governance and lineage
- AI/ML lifecycle and model governance
- Platform operations and observability
- Integration and API management
- User experience and collaboration

## 4. Data architecture alignment

Source data architecture identifies bounded contexts including Collection, Fusion, Knowledge, Decision, Planning, and Simulation. This six-context model is not a replacement for the seven functional layers.

Working principles:
- Each bounded context owns its authoritative write model.
- Cross-context reads use published contracts or governed projections.
- CQRS is applied where justified by distinct read/write workloads; it is not imposed mechanically on every component.
- Shared Entity-State Vector data is treated as a governed read-only shared product pending explicit ownership and schema decisions.
- Anti-corruption layers protect context boundaries from external schemas.
- Event and API schemas are versioned and compatibility-tested.

## 5. Candidate application decomposition

Candidate service families (not yet a final service inventory):
- Source Registration and Ingestion
- Data Normalization and Quality
- Entity and Relationship Resolution
- Evidence and Lineage
- Knowledge Graph and Temporal Data
- Analytical Workbench
- Decision Record and Explainability
- Scenario and Simulation Management
- Workflow and Human Authorization
- Alerting and Incident Coordination
- Identity, Policy, and Audit
- Data Fabric and Integration
- Model Registry and Model Serving
- Platform Observability and Administration

Service boundaries must be validated against domain ownership, transaction boundaries, data consistency, independent change cadence, scaling profile, security boundary, and team ownership.

## 6. Command and feedback constraints

L7-originated commands are modeled as governed workflow requests, not unrestricted imperative access to lower-layer components. Each command interface requires:
- authenticated initiator and accountable authority
- explicit authorization and policy decision
- typed command schema and version
- idempotency and expiry semantics where appropriate
- precondition and state validation
- human approval for consequential actions
- audit correlation identifier
- hold, cancel, and safe-failure behavior

## 7. Architecture risks and unresolved decisions

| ID | Issue | Current treatment |
|---|---|---|
| KAFIL-OPEN-001 | 69 modules vs 69 services | Do not equate; perform service decomposition |
| KAFIL-OPEN-002 | Six bounded contexts vs seven layers | Maintain separate views and create crosswalk |
| KAFIL-OPEN-003 | F0 variants in source material | Preserve variants; canonicalize through ADR |
| KAFIL-OPEN-004 | Entity-State Vector ownership | Shared read-only product pending ownership decision |
| KAFIL-OPEN-005 | Reused source module IDs | Preserve source IDs; assign canonical IDs separately |
| KAFIL-OPEN-006 | Incomplete interface contracts | Build API/event contract catalogue |
| KAFIL-OPEN-007 | Performance figures are not measured | Label targets/claims; require telemetry evidence |

## 8. Next modeling steps

1. Complete System Context diagram and actor/system catalogue.
2. Import all 69 module records with source IDs and provenance.
3. Create layer-to-bounded-context crosswalk.
4. Establish F0 canonical capability map.
5. Derive candidate microservices and ownership matrix.
6. Define API/event contracts and data schemas.
7. Validate SysML v2 model with selected toolchain.
