# Candidate Service Dependency Graph Audit

- Document ID: KAFIL-ARCH-SVC-DEP-0001
- Date: 2026-12-29
- Version: 0.1.0
- Status: PROPOSED DEPENDENCY GRAPH — ARCHITECTURE REVIEW REQUIRED
- Baseline: 286d70efc85c5f38a744a7fe17d8d41a988c7ce5

## 1. Method

The graph is derived from candidate `candidateDependencies` in `candidate-service-operating-profiles.json`. An edge A → B means candidate service A declares dependency on B. These are candidate declarations, not approved runtime call paths. The graph does not infer protocol, synchronous/asynchronous semantics or direction of data ownership.

## 2. Graph checks

| Measure | Result |
|---|---:|
| Candidate service nodes | 38 |
| Declared service dependency edges | 49 |
| Unknown/unmatched dependency references | 10 |
| Strongly connected components containing cycles | 3 |
| Self-dependencies | 0 |
| Services with no declared dependencies | 15 |

Unknown dependency references:
- KAFIL-SVC-SIM-01 → KAFIL-F0-SVC-02
- KAFIL-SVC-SIM-02 → KAFIL-F0-SVC-01
- KAFIL-SVC-SIM-03 → KAFIL-F0-SVC-01
- KAFIL-SVC-SIM-04 → KAFIL-F0-SVC-01
- KAFIL-SVC-SIM-05 → KAFIL-F0-SVC-01
- KAFIL-SVC-OPS-02 → KAFIL-F0-SVC-07
- KAFIL-SVC-OPS-02 → KAFIL-F0-SVC-02
- KAFIL-SVC-OPS-02 → KAFIL-F0-SVC-08
- KAFIL-SVC-OPS-04 → KAFIL-F0-SVC-08
- KAFIL-SVC-OPS-05 → KAFIL-F0-SVC-08

Candidate cycle groups:
- KAFIL-SVC-FUS-04 ↔ KAFIL-SVC-FUS-05 ↔ KAFIL-SVC-FUS-03
- KAFIL-SVC-OPS-06 ↔ KAFIL-SVC-OPS-05 ↔ KAFIL-SVC-OPS-04 ↔ KAFIL-SVC-DEC-04
- KAFIL-SVC-SIM-04 ↔ KAFIL-SVC-SIM-03 ↔ KAFIL-SVC-SIM-02 ↔ KAFIL-SVC-SIM-01 ↔ KAFIL-SVC-PLN-01

## 3. Design constraints

- Validate direction and ownership for every edge. A dependency does not imply permission to write to the dependency's data store.
- A dependency cycle is not automatically a deployment defect if it represents asynchronous event subscriptions, but a synchronous request cycle is a risk and must be eliminated or redesigned.
- Prefer events for accepted facts and asynchronous projections; synchronous calls are reserved for immediate authoritative validation or user interaction.
- Avoid runtime call chains through more than a small, explicitly measured number of services; use bounded orchestration and durable workflow for long-running business processes.
- Break cyclic synchronous dependencies by clarifying aggregate ownership, moving shared policy/metadata to its actual platform owner, or publishing stable domain events.
- Each edge requires interface ID, contract, producer/consumer owner, auth policy, timeout, retry, idempotency, failure semantics and observability.
- No edge crosses a restricted/excluded module gate to activate blocked capability.

## 4. Detailed machine-readable audit

See `traceability/service-dependency-topology-audit.csv`. The graph is proposed and must be reconciled with the 171 system-level interface candidates and the 38 service dependency matrix rows.

## 5. Readiness

Candidate dependency declarations are not sufficient to freeze the service topology. Protocol, interaction mode, authoritative data owner, synchronous call chains, cycle resolution and operational failure handling remain pending.
