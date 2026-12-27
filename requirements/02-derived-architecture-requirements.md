# Derived Architecture Requirements

- Document ID: `KAFIL-REQ-DERIVED-ARCH-0001`
- Version: 0.1.0
- Status: Proposed engineering-derived requirement set
- Count: 16

## 1. Purpose

Decompose selected top-level system requirements into verifiable architecture requirements for deployment, data ownership, event contracts, governance, AI/ML and service operations.

These requirements are **ENGINEERING_DERIVED**, not source-verbatim. They do not replace or alter the source claim of 90 IR/OR requirements. They are separate requirements proposed to close architecture-level gaps identified during system design.

## 2. Source and traceability rules

- Every derived requirement has a unique `KAFIL-DREQ-*` identifier.
- Parent system requirements are explicitly linked.
- Architecture allocation refers to logical model packages.
- Verification status remains `NOT_RUN` until evidence is executed and reviewed.
- A proposal becomes accepted only through the project's requirements approval process.
- These derived requirements must not be added to source requirement totals.

## 3. Requirement inventory

| ID | Domain | Requirement (summary) | Parent SYS IDs | Status |
|---|---|---|---|---|
| KAFIL-DREQ-DEP-001 | Deployment | Production and non-production environments shall use separate identity clients, secrets, network boundaries and data stores or independently enforced isolation controls. | KAFIL-SYS-002;KAFIL-SYS-003 | PROPOSED |
| KAFIL-DREQ-DEP-002 | Deployment | External ingress and egress shall traverse approved gateways or relays; data-plane endpoints shall not be directly exposed to untrusted external networks. | KAFIL-SYS-001;KAFIL-SYS-030;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-DEP-003 | Deployment | Every production workload shall declare an owner, runtime class, CPU/memory/accelerator requests and limits, isolation policy and scaling boundary. | KAFIL-SYS-003;KAFIL-SYS-040 | PROPOSED |
| KAFIL-DREQ-DEP-004 | Deployment | A production release shall promote the same immutable, signed artifact digest that passed build, security, integration and staging gates. | KAFIL-SYS-030;KAFIL-SYS-031;KAFIL-SYS-041 | PROPOSED |
| KAFIL-DREQ-DEP-005 | Deployment | Each critical data store and service shall have an approved backup, restore and recovery procedure with recorded restore-test evidence. | KAFIL-SYS-040;KAFIL-SYS-041 | PROPOSED |
| KAFIL-DREQ-DEP-006 | Deployment | Critical workload pools shall demonstrate surviving capacity for the declared failure unit and approved degraded-service workload. | KAFIL-SYS-040;KAFIL-SYS-041 | PROPOSED |
| KAFIL-DREQ-DATA-001 | Data | Each bounded context shall be the sole authoritative writer for its aggregate roots; cross-context mutation shall occur only through owner-controlled commands. | KAFIL-SYS-020 | PROPOSED |
| KAFIL-DREQ-DATA-002 | Data | Every published data product shall declare owner, producing context, schema version, classification, purpose, lineage, quality status, freshness and retention policy reference. | KAFIL-SYS-021;KAFIL-SYS-022;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-DATA-003 | Data | Every domain event shall include event identity, type, schema version, producer context, correlation, occurrence/publication times, classification and purpose. | KAFIL-SYS-021;KAFIL-SYS-022 | PROPOSED |
| KAFIL-DREQ-DATA-004 | Data | At-least-once event consumers shall be idempotent and use correlation/causation references to support replay and reconciliation. | KAFIL-SYS-021;KAFIL-SYS-022 | PROPOSED |
| KAFIL-DREQ-DATA-005 | Data | Derived graph, vector, search and cache projections shall retain source version and lineage, and support governed rebuild and deletion propagation. | KAFIL-SYS-021;KAFIL-SYS-022;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-DATA-006 | Data | Time-dependent domain records shall distinguish valid time, transaction time, source observation time and platform processing/publication time. | KAFIL-SYS-021;KAFIL-SYS-022 | PROPOSED |
| KAFIL-DREQ-GOV-001 | Governance | Protected workflow transitions shall fail closed when identity, authorization or policy validation is unavailable or inconclusive. | KAFIL-SYS-030;KAFIL-SYS-033 | PROPOSED |
| KAFIL-DREQ-GOV-002 | Governance | A workflow in HOLD shall resume only after separate human authentication, valid delegated authority, cleared hold condition and fresh policy evaluation; STOPPED shall be terminal. | KAFIL-SYS-032;KAFIL-SYS-033 | PROPOSED |
| KAFIL-DREQ-AI-001 | AI/ML Governance | A model version shall not be promoted to production without a model card, dataset lineage, evaluation evidence, privacy/security review and human approval. | KAFIL-SYS-032;KAFIL-SYS-034;KAFIL-SYS-042 | PROPOSED |
| KAFIL-DREQ-OPS-001 | Operations | A service shall not enter production status until service ownership, on-call route, runbook, SLI/SLO profile, recovery profile and audit requirements are approved. | KAFIL-SYS-040;KAFIL-SYS-041;KAFIL-SYS-042 | PROPOSED |

## 4. Verification

The full verification allocation is in `traceability/derived-requirements-verification.csv`. The current allocation contains one verification objective per derived requirement; detailed procedures, test datasets and evidence are still required.

## 5. Acceptance criteria

A derived requirement may be baselined only when:
1. the parent requirement is stable;
2. the requirement is necessary and non-duplicative;
3. acceptance criteria are measurable;
4. the responsible system/architecture owner is identified;
5. the requirement is allocated to model elements and interfaces;
6. an appropriate verification method and evidence plan exist;
7. privacy, safety, legal and security constraints are included where applicable.
