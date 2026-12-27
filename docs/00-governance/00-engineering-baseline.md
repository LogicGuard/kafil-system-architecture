# KAFIL Engineering Baseline

- Document ID: KAFIL-DOC-GOV-0001
- Version: 0.1.0
- Status: Baseline / controlled draft
- System: KAFIL
- Repository: kafil-system-architecture

## 1. Purpose

Establish the controlled engineering baseline for the KAFIL platform. This document consolidates decisions explicitly established by the project owner and separates them from items requiring further engineering.

## 2. Approved architecture decisions

| ID | Decision | Value | Status |
|---|---|---|---|
| KAFIL-ADR-001 | System boundary | Platform | Accepted |
| KAFIL-ADR-002 | Deployment topology | On-premises | Accepted |
| KAFIL-ADR-003 | Software architecture style | Microservices | Accepted |
| KAFIL-ADR-004 | Functional decomposition | Seven layers L1–L7 | Accepted |
| KAFIL-ADR-005 | Common Data Fabric | F0, horizontal shared fabric | Accepted |
| KAFIL-ADR-006 | Information flow | L1 → L7 | Accepted |
| KAFIL-ADR-007 | Command and feedback flow | L7 → lower layers | Accepted, subject to controls |
| KAFIL-ADR-008 | Design system | High-density, hybrid, teal accent | Accepted |

## 3. Functional layers

| Layer | Canonical name | Source module count |
|---|---|---:|
| L1 | Collection | 12 |
| L2 | Fusion | 10 |
| L3 | Knowledge | 10 |
| L4 | Decision | 9 |
| L5 | Planning | 8 |
| L6 | Simulation | 10 |
| L7 | Command & Control | 10 |
| | **Total** | **69** |

These counts describe source-catalogue modules. They do not establish the number of independently deployable microservices.

## 4. F0 — Common Data Fabric

F0 is a horizontal platform capability consumed by L1–L7. It is not a sequential functional layer and must not be numbered as L8. Its canonical decomposition, source variants, ownership, and interfaces will be reconciled in a dedicated architecture package.

## 5. Flow semantics

- Information and evidence progression: L1 → L2 → L3 → L4 → L5 → L6 → L7.
- Command, authorization, status, and feedback paths may flow from L7 toward lower layers.
- A command path is not equivalent to unrestricted execution authority.
- Human authorization, policy enforcement, auditability, and stop/hold behavior are mandatory design concerns.

## 6. Modeling rules

- Preserve original source identifiers as source identifiers.
- Add canonical identifiers separately where collisions or ambiguity exist.
- Do not infer that a module equals a microservice.
- Separate functional layers from DDD bounded contexts.
- Maintain explicit ownership for data and write models.
- Mark unresolved, missing, or conflicting source material rather than fabricating it.
- Treat stated performance values as targets or unverified claims unless supported by measurements.

## 7. Implementation boundary

The architecture may support lawful enterprise analysis, risk and compliance, privacy-preserving analytics, defensive cybersecurity, incident response, authorized exercises, resilience analysis, high-level simulation, and explainable human-governed decision support.

Source capabilities that raise privacy, legal, safety, or misuse concerns remain recorded in the source register with implementation gates. This repository does not specify operational workflows for individual surveillance, targeting, coercive action, cyber intrusion, or harmful adversarial optimization.

## 8. Open engineering questions

1. Canonical F0 decomposition and ownership.
2. Mapping of seven functional layers to DDD bounded contexts.
3. Entity-State Vector ownership and read-only shared contract.
4. Microservice boundaries based on data ownership, independent change, and operational responsibility.
5. API and event contracts, schema evolution, and compatibility policy.
6. Data classification and retention matrix.
7. Reconciliation of SLA/SLO values and downtime arithmetic.
8. Recovery of missing source batches: 03, 05, 09, 10, and Batch 17 BR5 / DM1–DM4.
9. SysML v2 parser/toolchain selection and continuous validation.

## 9. Change history

- 0.1.0 — Initial controlled baseline created.
