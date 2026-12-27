# KAFIL Top-Level Requirements Baseline

- Document ID: KAFIL-REQ-BASE-0001
- Version: 0.1.0
- Status: Initial engineering baseline
- Verification status: Not yet verified

## Requirement conventions

Each requirement has a stable ID, statement, rationale, source/provenance, verification method, and status. Requirement statements in this file are top-level derived requirements; source-level requirements will be imported without losing their original IDs.

Status vocabulary:
- `proposed`
- `accepted`
- `implemented`
- `verified`
- `deferred`
- `restricted`
- `conflict`
- `source-recovery-needed`

## System requirements

### Boundary and deployment

- **KAFIL-SYS-001** — The system shall be engineered as a platform with an explicitly documented system boundary, external actors, external systems, and trust boundaries.  
  Provenance: ENGINEERING_DERIVED from accepted platform boundary. Verification: architecture review.

- **KAFIL-SYS-002** — The production deployment architecture shall support on-premises operation.  
  Provenance: ACCEPTED_DECISION. Verification: deployment architecture review and environment acceptance test.

- **KAFIL-SYS-003** — The software architecture shall use independently deployable services with explicit ownership and versioned interfaces.  
  Provenance: ACCEPTED_DECISION (microservices); detailed service boundaries remain proposed. Verification: architecture and deployment review.

### Functional architecture

- **KAFIL-SYS-010** — The functional architecture shall preserve the seven source layers L1 through L7 and their source module membership.  
  Provenance: ACCEPTED_DECISION and source catalogue. Verification: module-to-layer completeness check.

- **KAFIL-SYS-011** — The architecture shall represent F0 as a horizontal common data fabric, not as an eighth sequential functional layer.  
  Provenance: ACCEPTED_DECISION. Verification: model consistency check.

- **KAFIL-SYS-012** — The architecture shall represent information progression from L1 toward L7 and command/status/feedback paths from L7 toward lower layers, with explicit authorization constraints.  
  Provenance: ACCEPTED_DECISION. Verification: interface and behavior review.

### Data and interoperability

- **KAFIL-SYS-020** — Each bounded context shall own its authoritative write model and expose governed interfaces to other contexts.  
  Provenance: ENGINEERING_DERIVED from source DDD/CQRS principles. Verification: data ownership review.

- **KAFIL-SYS-021** — Shared cross-context data products shall have explicit schemas, versioning, lineage, quality metadata, and access policy.  
  Provenance: ENGINEERING_DERIVED. Verification: schema and lineage tests.

- **KAFIL-SYS-022** — The platform shall maintain traceability from source records through evidence, analytical claims, derived state, recommendations, decisions, and audit records where applicable.  
  Provenance: ENGINEERING_DERIVED from source data-lineage model. Verification: lineage integration test.

### Security, governance, and human control

- **KAFIL-SYS-030** — The platform shall enforce authenticated identity, least privilege, separation of duties, and auditable authorization for protected operations.  
  Provenance: SOURCE_NORMALIZED. Verification: security test and access-control review.

- **KAFIL-SYS-031** — The platform shall provide tamper-evident audit records for security-relevant and decision-relevant events.  
  Provenance: SOURCE_NORMALIZED. Verification: audit integrity test.

- **KAFIL-SYS-032** — Decision-support outputs shall expose provenance, uncertainty, rationale, and applicable policy constraints to authorized human reviewers.  
  Provenance: ENGINEERING_DERIVED from explainability and HMT source material. Verification: human-factors and acceptance review.

- **KAFIL-SYS-033** — Authorized human operators shall retain the ability to hold, stop, override, approve, or reject governed workflows.  
  Provenance: SOURCE_NORMALIZED from HMT and C2 state-machine material. Verification: behavioral test.

- **KAFIL-SYS-034** — Data processing and model use shall be subject to privacy, legal, safety, retention, and purpose-limitation controls.  
  Provenance: ENGINEERING_DERIVED. Verification: compliance assessment.

### Reliability and operations

- **KAFIL-SYS-040** — The platform shall define measurable SLI/SLO/SLA values for each critical service and end-to-end user journey.  
  Provenance: ENGINEERING_DERIVED. Verification: observability and service review.

- **KAFIL-SYS-041** — The platform shall support backup, restoration, disaster recovery, and tested recovery procedures for designated critical data and services.  
  Provenance: SOURCE_NORMALIZED. Verification: restore and failover exercises.

- **KAFIL-SYS-042** — Performance, throughput, latency, availability, and capacity figures shall be labeled as targets, unverified claims, or validated measurements.  
  Provenance: ENGINEERING_DERIVED. Verification: evidence review.

## Initial verification methods

- Inspection: document, model, configuration, and traceability review.
- Analysis: consistency, capacity, reliability, and quantitative analysis.
- Demonstration: operator workflows and governance controls.
- Test: automated contract, integration, security, performance, and recovery tests.

## Notes

This baseline is not a complete requirements specification. Source requirements and detailed subsystem requirements will be imported and traced in subsequent revisions. Numeric targets from legacy material are not accepted as measured facts.
