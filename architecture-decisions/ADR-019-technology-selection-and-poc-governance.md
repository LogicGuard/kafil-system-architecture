# ADR-019 — Technology Selection, Proof-of-Concept and Acceptance Governance

- Status: PROPOSED — pending System Owner and Platform Owner approval
- Date: 2026-12-29
- Decision owners: System Owner, Platform Architect, Security Lead, Operations/SRE Lead, affected System Owners
- Related artifacts:
  - `system-catalog/technology-selection-candidate-register.csv`
  - `docs/08-deployment-infrastructure/09-target-technology-stack-and-capability-allocation.md`
  - `docs/00-governance/04-system-engineering-management-plan.md`
  - `validation/architecture-issue-register.md`

## Context

KAFIL has a fixed deployment and software architecture baseline: the platform is the system boundary, deployment is on-premises, the software architecture is microservices, the functional model is L1–L7 and F0 remains a horizontal common data fabric. The current architecture register contains candidate technology options for 24 capability classes, but no production technology choice is implied or approved.

Prematurely freezing products before workload, trust, air-gap, failure-recovery, licensing, support, capacity and operator requirements are qualified would create avoidable lock-in and deployment risk. Conversely, leaving the stack unspecified indefinitely blocks implementation planning and interoperability testing.

## Decision

Adopt a controlled, evidence-led technology selection process. Every technology decision must pass these gates in order:

1. Capability need and system allocation are confirmed.
2. Non-functional and operational constraints are defined with measurable fit criteria.
3. At least two viable candidates are compared, unless a documented constraint makes only one viable.
4. Security, privacy, licensing, support lifecycle, supply-chain and offline/air-gap suitability are reviewed.
5. A reproducible PoC is executed against representative failure and load conditions.
6. The accountable System Owner and Platform Owner approve an ADR with selected option, alternatives, rationale, risks, residual risks, migration/exit plan and review date.
7. Interface contracts, deployment manifests, runbooks, SLOs and verification cases are updated together.

Until the ADR is approved, technology status remains `CANDIDATE_NOT_SELECTED`. No candidate may be represented as installed, provisioned, production-ready or formally selected.

## Mandatory evaluation dimensions

Each candidate comparison shall record:

- functional fit against allocated requirements;
- security controls and trust-boundary compatibility;
- data sovereignty, privacy, minimization and retention support;
- offline/air-gap installation, patching, dependency mirroring and vulnerability-data refresh;
- resilience, failover, backup/restore and disaster recovery;
- performance, capacity, scaling and resource consumption under measured workload;
- operability, observability, upgrade/rollback and skills availability;
- interoperability with OpenAPI, AsyncAPI, JSON Schema, SysML allocations and existing service boundaries;
- licensing, support model, maintenance horizon and total cost;
- portability, data export, migration and credible exit strategy.

The evaluation must not collapse security, legal admissibility or mandatory constraints into a weighted score that allows them to be traded away. Mandatory gates are pass/fail; weighted scoring is used only among candidates that pass all mandatory gates.

## Proof-of-concept governance

A PoC must have:
- owner, scope, threat model and approved test data/fixtures;
- exact candidate version, dependency lock, deployment manifest and source commit;
- measurable pass/fail criteria fixed before execution;
- representative positive, negative, degraded and recovery tests;
- collected metrics, logs, traces and failure observations;
- evidence digest and reproducible execution instructions;
- a written disposition: PASS, FAIL, INCONCLUSIVE or NOT_RUN;
- reviewer sign-off and resulting ADR reference.

A vendor demo, benchmark from another environment, successful installation or subjective preference is not PoC acceptance.

## Initial PoC order

1. On-prem cluster, node failure, upgrade/rollback, air-gap image promotion and network segmentation.
2. Human/workload identity, authorization, policy expiry/revocation, secrets and key custody.
3. PostgreSQL transactions, migration, backup/restore and outbox/event delivery.
4. Event backbone, schema compatibility, duplicate delivery, replay authorization and consumer recovery.
5. Evidence/object store, immutable digest, retention/legal hold, lakehouse snapshot and lineage.
6. Model serving, signed model release, isolation, evaluation, reproducibility and abstention.
7. Durable workflow, human approval, HOLD/STOP, versioned replay, Edge offline lease and rejoin.

## Consequences

Positive:
- Technology choice is evidence-based and linked to systems, interfaces and verification.
- Air-gap, trust, recovery and operational constraints are tested before implementation lock-in.
- Candidate tools remain replaceable until a documented acceptance decision is made.

Negative:
- Initial implementation has an explicit PoC phase and cannot claim production technology readiness based only on architecture documentation.
- Some implementation details remain TBD until the relevant PoC and ADR complete.

## Rejected alternatives

- Selecting the entire stack by popularity or vendor reference alone.
- Choosing technology based solely on a successful installation or isolated benchmark.
- Allowing a subsystem team to introduce a database, broker, identity provider or policy engine without a platform-level compatibility and ownership decision.
- Creating one universal platform database or message contract that overrides bounded-context ownership.

## Acceptance criteria

This ADR itself becomes ACCEPTED only after System Owner, Platform Architect and Security/Operations reviewers approve the process. Individual technology decisions require their own ADRs. Acceptance of ADR-019 does not select any of the 24 candidate technologies.
