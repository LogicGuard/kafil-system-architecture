# Component and Internal-Flow Coverage Baseline

- Document ID: KAFIL-GOV-ARCH-COVERAGE-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: MEASURED SOURCE INVENTORY — NOT ARCHITECTURE ACCEPTANCE
- Machine-readable register: `traceability/system-internal-architecture-coverage.csv`

## 1. Purpose

This baseline distinguishes three different levels of architecture evidence:

1. **Component decomposition:** the logical system declares its component parts.
2. **Typed ports:** components or system boundaries declare typed input/output ports.
3. **Internal flows:** the logical system explicitly connects producer and consumer ports through typed interfaces.

A component list or boundary port does not prove the internal collaboration architecture is complete. The inventory is measured from the current SysML source files and revalidated by CI.

## 2. Measured 15-system baseline

| System | Component parts | Typed port declarations | Internal connections | Current engineering coverage |
|---|---:|---:|---:|---|
| SYS-DOM-001 Source Acquisition | 11 | 6 | 0 | Boundary ports only |
| SYS-DOM-002 Data Integration & Evidence | 12 | 87 | 54 | Internal-flow model present |
| SYS-DOM-003 Knowledge & Analytics | 9 | 51 | 33 | Internal-flow model present |
| SYS-DOM-004 Decision & Human Review | 8 | 9 | 0 | Boundary ports only |
| SYS-DOM-005 Planning & Resilience | 8 | 7 | 0 | Boundary ports only |
| SYS-DOM-006 Simulation & Digital Twin | 10 | 49 | 11 | Internal-flow model present |
| SYS-DOM-007 Workflow Coordination | 8 | 8 | 0 | Boundary ports only |
| SYS-PLT-001 Common Data Fabric (F0) | 6 | 25 | 12 | Internal-flow model present |
| SYS-PLT-002 Identity & Trust | 10 | 6 | 0 | Boundary ports only |
| SYS-PLT-003 Governance & Privacy Assurance | 10 | 7 | 0 | Boundary ports only |
| SYS-PLT-004 AI/ML Model Governance | 10 | 7 | 0 | Boundary ports only |
| SYS-PLT-005 Integration API Mediation | 9 | 10 | 0 | Boundary ports only |
| SYS-PLT-006 Platform Runtime Operations | 10 | 62 | 10 | Internal-flow model present |
| SYS-EDG-001 Central Edge Fleet | 10 | 13 | 0 | Boundary ports only |
| SYS-EDG-002 Edge Site Execution | 12 | 17 | 0 | Boundary ports only |
| **Total** | **143** | **346** | **108** | **4 systems have explicit internal connections** |

The counts are source counts for component part usages, typed port declarations and explicit `connect` statements. They do not measure semantic correctness, completeness of allocations, protocol compatibility, operational deployment, or owner acceptance.

## 3. Architecture implications

Eleven of the fifteen logical system models currently have no explicit internal `connect` statements. They have component decomposition and system-level interfaces, but the source-level evidence needed to claim that all component collaborations, data/event directions, failure paths and recovery interactions are architecturally closed is still missing.

The four systems with internal connection models are:
- **SYS-DOM-002:** 54 explicit internal connections.
- **SYS-PLT-001 (F0):** 12 boundary/internal connections.
- **SYS-DOM-003:** 33 explicit internal connections.
- **SYS-DOM-006:** 11 explicit internal connections.
- **SYS-PLT-006:** 10 explicit internal connections.

Even these three remain subject to review of port semantics, producer/consumer ownership, payload schemas, error handling, idempotency, security and verification coverage.

## 4. Recommended closure sequence

1. **SYS-DOM-001 Source Acquisition:** model the authorized source-to-connector-to-ingestion pipeline, validation, quarantine, durable record commit and outbox publication. Enforce authorization before connector execution and ensure invalid records cannot enter the publication path.
2. **SYS-PLT-001 Common Data Fabric:** model product registration, ownership, lineage, event publication, retention, quality and trust-policy enforcement.
3. **SYS-PLT-002 Identity & SYS-PLT-003 Governance:** model principal resolution, purpose/authority checks, credential lifecycle, policy evaluation, revocation and appeal. Keep identity proof, authorization decision and policy ownership distinct.
4. **SYS-PLT-004 AI/ML Governance:** model registration, evaluation, model-card evidence, approval, staged release, canary, promotion, rollback, expiry and revocation exchanges.
5. **SYS-PLT-005 Integration API Mediation:** model route registration, authenticated context, connector execution, schema validation, quota enforcement and egress authorization.
6. **SYS-EDG-001 / SYS-EDG-002:** model fleet enrollment and qualification, signed release distribution, bounded offline leases, store-and-forward synchronization, anti-rollback, revocation, quarantine and central rejoin.
7. **SYS-DOM-003 / 004 / 005 / 007:** model analytical production, decision and human review, planning/simulation exchange and workflow/state coordination with explicit approval and exception semantics.

This sequence follows the end-to-end dependency chain rather than an arbitrary system ID order.

## 5. Completion record per system

A system may move from `BOUNDARY_PORTS_ONLY` to `INTERNAL_FLOW_MODEL_PRESENT` only when:

- each component has a defined responsibility and owned input/output port set;
- each internal connection links a typed producer to a compatible typed consumer;
- every interface has a contract/version and producer/consumer authority;
- command, event, evidence and data-product semantics are not conflated;
- failure, retry, idempotency, ordering, cancellation, replay and recovery are modeled;
- security, identity, purpose, privacy and audit checks are allocated to explicit components;
- each important flow traces to requirements and verification cases;
- a parser/global-model run passes on the exact model baseline;
- a named system owner and independent architecture reviewer accept the model and residual risks.

The CSV states are inventory states only. No system is marked owner-accepted by this baseline.


## 6. Module-level internal design coverage

The 69-module catalogue is now dispositioned as follows:

| Layer | Eligible modules | Logical component usages | Explicit internal flows | Restricted/excluded |
|---|---:|---:|---:|---:|
| L1 | 4 | 24 | 20 | 8 |
| L2 | 7 | 35 | 28 | 3 |
| L3 | 6 | 30 | 24 | 4 |
| L4 | 7 | 35 | 28 | 2 |
| L5 | 8 | 40 | 32 | 0 |
| L6 | 10 | 50 | 40 | 0 |
| L7 | 6 | 30 | 24 | 4 |
| **Total** | **48** | **244** | **196** | **21** |

The 48 eligible module specifications each include an internal interaction design section and are bound to the 196-row component-flow register. The 21 restricted/excluded modules each have a non-operational redesign and assurance envelope; they are not counted as operational internal designs. See `module-catalog/restricted-design-dispositions/restricted-design-envelope-register.csv`.

These are source-level logical declarations. They are not 244 running components, 196 deployed connections, approved service boundaries, or executed verification evidence. All 48 module drafts remain subject to parser validation, domain/security review and owner acceptance.
