# KAFIL System Decomposition Architecture

- Document ID: `KAFIL-ARCH-SYSDEC-0001`
- Version: `0.1.0`
- Date: `2026-12-27`
- Status: **PROPOSED LOGICAL SYSTEM DECOMPOSITION — REVIEW REQUIRED**
- System of Interest: KAFIL Platform
- Companion diagrams: `docs/diagrams/20-system-decomposition.mmd`, `docs/diagrams/21-module-to-system-allocation.mmd`
- Machine-readable register: `system-catalog/system-decomposition.json`

## 1. Purpose and design level

This package begins the internal system architecture by decomposing the KAFIL platform into logical system candidates. It sits below the accepted platform boundary and above the detailed component/module/service design.

This is not a final approved system count, a final bounded-context map, a microservice deployment plan or a technology selection. Detailed logical drafts now exist for SYS-DOM-001, SYS-DOM-002 and SYS-PLT-001/002/003; all still require owner acceptance, parser validation, verification and technology qualification. It is an engineering proposal intended to provide stable candidate boundaries for the next design iterations.

## 2. Decomposition hierarchy

| Level | Element | Current treatment |
|---|---|---|
| L0 | KAFIL Platform — system of interest | Accepted system boundary |
| L1 | Domain Capability, Platform Foundation, Federated Edge | Proposed architectural partitions |
| L2 | 15 logical system candidates | Proposed; system owner review required |
| L3 | Internal subsystems / components / software elements | Not yet designed |
| L4 | 69 source modules | Source catalogue only; internal design not completed |
| L5 | Candidate microservice families and runtime units | 38 candidate service families; not approved deployable units |
| L6 | Physical deployment, hardware and technology | On-prem direction accepted; products and physical realization not selected |

The hierarchy is a modeling guide, not a claim that every logical system contains the same number of subsystems or services.

## 3. Top-level partitions

### 3.1 Domain Capability Subsystem

Seven logical system candidates group primary domain responsibilities. Their primary functional alignment is shown for traceability. **This does not create a one-to-one rule between functional layers and systems.** Functions, data products and components may cross these logical groupings when detailed allocation and ownership are agreed.

| System ID | Candidate logical system | Primary functional alignment | Source module count* | Candidate service families |
|---|---|---:|---:|---:|
| KAFIL-SYS-DOM-001 | Source Acquisition & Registration | L1 | 12 | 2 |
| KAFIL-SYS-DOM-002 | Data Integration & Evidence | L2 | 10 | 5 |
| KAFIL-SYS-DOM-003 | Knowledge & Analytical Products | L3 | 10 | 3 |
| KAFIL-SYS-DOM-004 | Decision Support & Human Review | L4 | 9 | 4 |
| KAFIL-SYS-DOM-005 | Planning & Resilience Analysis | L5 | 8 | 2 |
| KAFIL-SYS-DOM-006 | Simulation & Digital Twin | L6 | 10 | 5 |
| KAFIL-SYS-DOM-007 | Workflow & Accountable Coordination | L7 | 10 | 5 |

*The counts are source catalogue membership by primary layer, not completed system allocations. The M7-D source entry is retained for traceability but is excluded from operational allocation.

#### KAFIL-SYS-DOM-001 — Source Acquisition & Registration

**Purpose:** controlled registration and acquisition of explicitly approved source feeds and records.

**Candidate responsibilities:** source metadata, connector configuration, source authorization references, ingestion job lifecycle, schema/integrity checks, provenance and intake status.

**Boundary:** this system does not establish authorization by itself, and does not permit arbitrary crawling, covert acquisition, person-level profiling or autonomous downstream action.

#### KAFIL-SYS-DOM-002 — Data Integration & Evidence

**Purpose:** transform authorized records into consistent and traceable institutional/system-level evidence products.

**Candidate responsibilities:** normalization, quality reconciliation, permitted corporate/system-record deduplication, temporal/aggregate relationships, evidence packaging, lineage and uncertainty preservation.

**Boundary:** no natural-person identity resolution, covert tracking or target discovery. It does not assert legal sufficiency of evidence and does not write into another domain's authoritative store.

#### KAFIL-SYS-DOM-003 — Knowledge & Analytical Products

**Purpose:** develop explainable and reproducible analysis from governed evidence.

**Candidate responsibilities:** hypothesis/claim lifecycle, causal analysis with disclosed assumptions, aggregate trend analysis, systemic and enterprise resilience analysis, explanation and uncertainty.

**Boundary:** no individual political/behavioral profiling, personal risk scoring, adversarial playbook operationalization, target selection or harmful optimization.

#### KAFIL-SYS-DOM-004 — Decision Support & Human Review

**Purpose:** support accountable human evaluation of lawful enterprise, economic, compliance and resilience options.

**Candidate responsibilities:** decision cases, transparent criteria comparison, risk/sensitivity review, evidence-linked explanation, human approval/rejection/deferral and auditable rationale.

**Boundary:** model output is advisory; no autonomous consequential decision or unreviewed external action.

#### KAFIL-SYS-DOM-005 — Planning & Resilience Analysis

**Purpose:** compare high-level continuity, capacity, resilience and recovery scenarios.

**Candidate responsibilities:** scenario assumptions, backcasting, robustness, sensitivity, resource envelopes and timelines.

**Boundary:** no coercive allocation, targeted operational action planning, or optimization intended to cause real-world harm. Plans are not automatically executed.

#### KAFIL-SYS-DOM-006 — Simulation & Digital Twin

**Purpose:** perform reproducible system-level simulation for economic, infrastructure, enterprise and service-continuity resilience.

**Candidate responsibilities:** model versioning, calibration evidence, aggregate/system dynamics, bounded counterfactual analysis, network/service-continuity simulation and run reproducibility.

**Boundary:** no operational targeting, tactical action simulation, harmful adversarial optimization or real-world actuation.

#### KAFIL-SYS-DOM-007 — Workflow & Accountable Coordination

**Purpose:** coordinate human-governed review, authorized defensive validation, service status, alerts and after-action learning.

**Candidate responsibilities:** workflow state, review tasks, hand-offs, non-operational defensive exercise coordination, service/safety/governance alerts and auditable review history.

**Boundary:** no autonomous command execution, external asset control, coercive escalation or offensive cyber action.

### 3.2 Platform Foundation Subsystem

These systems provide horizontal capabilities. SYS-PLT-001/002/003 now have proposed logical system-definition drafts, component registers, interface registers and SysML structures. No system definition is owner-accepted, deployed or technology-qualified. They are not additional functional layers and do not replace the domain systems' ownership of business facts.

| System ID | Candidate system | Main responsibility | Current source/candidate relationship |
|---|---|---|---|
| KAFIL-SYS-PLT-001 | Common Data Fabric (F0) | Event transport, schemas, catalog/lineage, governed data products, evidence integrity | F0 capability variants and eight candidate slices remain unresolved |
| KAFIL-SYS-PLT-002 | Identity, Access & Trust Services | Human federation, workload/device identity, authentication assurance, ABAC context, central PDP and revocation | 10 logical components + 12 interface classes; proposed, candidate patterns only; identity provider/PDP/PKI-HSM not selected |
| KAFIL-SYS-PLT-003 | Governance, Privacy & Assurance | Policy/control lifecycle, purpose/legal-basis references, classification, privacy/minimization, retention/legal hold, human approvals and control assurance | 10 logical components + 12 interface classes; authority remains with accountable humans; policy/workflow/registry products not selected |
| KAFIL-SYS-PLT-004 | AI/ML Enablement & Model Governance | Model inventory, evaluation, approval, signing, release, monitoring and rollback | Boundary with simulation/calibration remains open |
| KAFIL-SYS-PLT-005 | Integration & API Mediation | Approved external interfaces, gateways, adapters, schema validation and egress controls | F0-SVC-06 candidate |
| KAFIL-SYS-PLT-006 | Platform Runtime & Service Operations | On-prem runtime, delivery pipeline, observability, backup/restore, DR and capacity | F0-SVC-08 candidate; physical stack not selected |

**F0 separation rule:** F0 is the governed data/integration fabric. Identity, assurance, AI/ML governance, external API mediation and platform operations are separate platform capabilities that integrate with F0. They must not be hidden inside an ownerless all-purpose data platform.

### 3.3 Federated Edge Subsystem

The Edge subsystem has two logical system candidates with different trust and deployment positions:

| System ID | Candidate system | Position | Main responsibility |
|---|---|---|---|
| KAFIL-SYS-EDG-001 | Central Edge Fleet & Release Management | Central on-prem control plane | Enrollment, trust, policy/model/workload release, sync gateway, fleet telemetry and quarantine |
| KAFIL-SYS-EDG-002 | Federated Edge Site Execution | Separately trusted remote site/data plane | Approved local intake, minimization, bounded processing, advisory inference, encrypted buffer, sync and safe degraded mode |

The central management candidate belongs to the central KAFIL authority domain. Site execution does not gain authority to author policy, promote models, approve consequential decisions or expand its own data scope.

The logical component identifiers EDGE-C01…EDGE-C14 and central capability identifiers EDGE-M01…EDGE-M10 are candidate roles. They are not yet allocated to device types, processes, containers or products.

## 4. Module-to-system traceability

The 69 source records have been assigned a **proposed primary system candidate based on their source functional layer**. This is a conservative traceability bridge, not proof of final functional ownership.

- 69/69 source records are retained.
- 68/69 are linked to a candidate service family in the current service catalogue.
- L7/M7-D remains in the source register with `SOURCE_TRACEABILITY_ONLY`; it receives no operational allocation.
- Original source IDs are preserved and paired with unique canonical IDs to avoid collisions.
- Four guarded L1 modules (M1-E, M1-F, M1-G and M1-I) have proposed internal design drafts; 65 source modules remain `NOT_DESIGNED`. Restricted modules remain excluded from operational design.
- System-to-requirement, interface, data-model and verification allocations remain open.

See:
- `traceability/module-to-system-allocation.csv`
- `module-catalog/internal-designs/README.md`
- `module-catalog/module-internal-design-register.csv`

### 4.1 Source implementation gates

| Source implementation gate | Count | Decomposition treatment |
|---|---:|---|
| ALLOWED_WITH_GUARDS | 23 | Candidate system trace only; all stated guardrails and legal/purpose checks still apply |
| GUARDED_HIGH_LEVEL | 18 | High-level, non-operational analysis only |
| RESTRICTED_REDESIGN | 20 | Preserve source trace; no operational design before redesign and separate approval |
| GUARDED_HUMAN_GOVERNED | 5 | Human authorization, separation of duties and audit required |
| AUTHORIZED_DEFENSIVE_ONLY | 2 | Defensive scope only, with explicit authorization |
| EXCLUDE_OPERATIONAL_IMPLEMENTATION | 1 | Source trace only; no operational allocation |

These counts reproduce the imported source catalogue classifications. They are not legal determinations and do not authorize any implementation.

## 5. System boundary and principal logical interfaces

No physical API path, network port, message topic or protocol is selected in this package. The following are logical interface classes only:

| Interface class | Producer → Consumer | Information exchanged | Contract state |
|---|---|---|---|
| IF-01 Source ingress | Approved source/enterprise provider → Source Acquisition | Authorized source data and provenance | Detailed contract required |
| IF-02 Domain exchange | Domain system ↔ domain system via F0 | Versioned events, APIs and governed data products | Producer/consumer ownership required |
| IF-03 Human interaction | User role ↔ approved workspace/decision review | Review requests, evidence views, approvals and audit context | Role/permission matrix required |
| IF-04 Platform control | Identity/Governance/AI-ML/Runtime → domain systems | Identity context, policy decisions, model releases and runtime telemetry | System-to-system contracts required |
| IF-05 Edge control and sync | Central Edge Management ↔ Edge Site Execution | Signed site/policy/model/workload bundles, receipts, approved output batches and health telemetry | ICD exists as proposed logical draft; physical details TBD |

### 5.1 Cross-system communication rules

1. A system owns its authoritative write model; another system consumes versioned contracts or projections.
2. No direct cross-system database writes.
3. Event publication and local state change must have a defined consistency/recovery pattern.
4. Every interface must define schema/version, producer, consumer, identity, authorization, purpose, classification, idempotency, timeout/retry, ordering and failure semantics.
5. The control plane must remain separate from analytical data-plane access.
6. Edge-to-central synchronization is authenticated, encrypted, bounded and policy-checked; transport receipt and business acceptance are distinct states.

## 6. Cross-cutting ownership issues discovered

### OPEN-SYS-001 — F0 ownership and decomposition

F0 has multiple source variants and eight candidate capability slices. The grouping in this document is a proposal only. The canonical F0 design needs source reconciliation, ownership, persistence, failure and technology decisions.

### OPEN-SYS-002 — Policy runtime placement

The current service catalogue places `KAFIL-SVC-OPS-02` and source module M7-B in the L7/Operations candidate context. Its policy/guardrail responsibility is also cross-cutting and belongs conceptually with identity/trust and governance enforcement. The module remains traceable to L7; system/service ownership must be resolved rather than duplicated.

### OPEN-SYS-003 — DDD context mismatch

DA1 and DM1 describe different six-context models. The seven domain system candidates in this package are not a decision to approve seven bounded contexts.

### OPEN-SYS-004 — Requirement allocation

The repository has derived requirement sets, but original source requirement recovery remains partial. System allocation must be reconciled only against recovered, uniquely identified requirements.

### OPEN-SYS-005 — Edge technical architecture

Edge control/data-plane roles exist only at logical level. Hardware, OS, runtime, local storage, network, trust anchor, inference engine and site profiles remain not designed/selected.

## 7. Design exit criteria

This package can be promoted from proposal only after:

1. every source batch relevant to system boundaries has source identity, revision and authority status;
2. all 69 modules have an explicit disposition and primary/secondary allocation rationale;
3. cross-layer allocations and service ownership conflicts are resolved or recorded as accepted residuals;
4. every candidate system has a complete system definition, boundary, modes, interfaces and data authority;
5. system requirements are allocated with full provenance;
6. safety, privacy and security constraints are allocated to system elements;
7. Edge central/site responsibility and trust boundaries are reviewed;
8. the System Owner accepts the decomposition through a recorded decision.

## 8. Next design package

After review of the decomposition structure, proceed through the System Definition Sheets. The first draft for **Source Acquisition & Registration** is now recorded in `systems/SYS-DOM-001-source-acquisition-registration.md`. The next design packages should cover:

1. Data Integration & Evidence;
2. Common Data Fabric (F0);
3. Identity, Access & Trust Services;
4. Federated Edge Site Execution.

The SYS-DOM-001 sheet remains proposed until source reconciliation, interface validation, security review and System Owner acceptance are complete.

The first two provide the domain data path; F0 and Trust establish common system boundaries; Edge requires its own separate site/hardware/technology design branch. Each module design then follows the approved system allocations.

## 9. References

- `docs/00-governance/06-controlled-architecture-baseline.md`
- `docs/03-functional-architecture/01-seven-layer-functional-architecture.md`
- `docs/04-logical-architecture/02-ddd-context-map.md`
- `docs/04-logical-architecture/03-candidate-microservice-decomposition.md`
- `module-catalog/69-module-source-catalog.json`
- `module-catalog/candidate-service-catalog.json`
- `module-catalog/edge-service-allocation.json`
- `docs/06-ai-ml-architecture/05-federated-edge-intelligence-reference-architecture.md`
- `docs/08-deployment-infrastructure/11-central-edge-interface-control-document.md`
