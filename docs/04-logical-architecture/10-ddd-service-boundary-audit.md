# KAFIL DDD and Candidate Service Boundary Audit

- Document ID: KAFIL-ARCH-AUDIT-SVC-DDD-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: CONTROLLED AUDIT — PROPOSED SERVICE BOUNDARIES, NOT SERVICE APPROVAL
- Audit head: 0ff61c096dbe51278f4d5fadf18d508844922143

## 1. Scope and result

This audit reconciles 38 candidate service families with the 69-module source register, implementation gates, DDD aggregate candidates, operating profiles, dependency matrix and SLO register. It does not approve 38 deployable microservices.

| Measure | Current evidence |
|---|---:|
| Canonical source modules | 69 |
| Candidate service families | 38 |
| Source module mappings | 68 |
| Unique source module IDs mapped | 68 |
| Source-trace-only service candidates | 8 |
| Candidates blocked by restricted/excluded gates | 10 |
| Service gate weaker than a mapped module gate | 0 |
| Service and operational owners TBD | 38/38 |
| Candidate services with proposed aggregate root | 24/38 |
| Services intentionally without local aggregate | 14/38 (8 restricted; 6 read/projection/stateless/subordinate) |
| Distinct proposed aggregate roots referenced | 24 |
| Duplicate aggregate-root claims | 0 |
| SLO rows not measured/approved | 38/38 |

## 2. Gate-conformance rule

The effective service gate is the most restrictive of the service gate, every mapped module source gate and any additional legal, privacy, security or human-governance restriction. A service gate stricter than its modules is a valid narrowing. A service gate weaker than any mapped module is prohibited.
The crosswalk records 0 gate-weakening cases. A zero count does not make restricted services deployable. See module-catalog/service-boundary-ddd-audit.csv for row-level results.

## 3. Service dispositions

- 8 candidates are explicitly marked RESTRICTED_SOURCE_TRACE_ONLY. They must have no operational endpoint, live event feed, contract activation, deployment or Edge allocation.
- 10 candidates are blocked from operational realization by restricted or excluded service/module gates.
- 2 candidates remain defensive-only and require a written authorization charter, exact environment/scope, time window and stop conditions.
- Other candidates remain proposals. Matching a gate is not design acceptance or permission to implement.

## 4. DDD and data ownership

The DDD aggregate catalogue contains 7 proposed bounded-context candidates, all still PROPOSED. Cross-cutting governance roots remain proposed and must not be assigned to F0 by default.
- 38 of 38 business/service owners are TBD.
- 38 of 38 operational owners are TBD.
- 22 service profiles have no aggregate root candidate.
- 16 distinct aggregate-root references exist; 0 are claimed by more than one service profile.
- Every aggregate needs one accepted write owner, invariants, transaction boundary, lifecycle, retention owner and event publisher. A proposed root reference is not ownership approval.

Do not freeze a microservice boundary until aggregate roots, write ownership, transaction invariants, contracts, consistency, security boundary, scale profile and operational owner are approved. Avoid splitting an aggregate across independently writable services or duplicating domain write authority in gateway/F0.

## 5. SLO and operations

All 38 SLO rows remain unmeasured and unapproved. Source targets/cadences are not production SLOs. Derive SLI/SLO only after owner, workload, measurement window, exclusions, latency/queue objectives, retention and RTO/RPO are approved and tested.

## 6. Decisions before service-boundary freeze

1. Approve bounded-context boundaries and layer-to-context mapping; functional layers L1–L7 are not DDD contexts.
2. Assign one accountable business/data owner and one operational owner to each service candidate.
3. Assign exactly one write owner to each aggregate root; cross-context references remain immutable IDs/versions.
4. Reconcile 38 service candidates to 48 eligible modules and 20 restricted modules without gate bypass.
5. Review producer/consumer dependencies and avoid cyclic synchronous dependencies.
6. Approve API/event schema, owner, version, idempotency, ordering/replay, dead-letter/reconciliation and authorization.
7. Derive operational profiles/SLO from representative on-prem workload and site classes; do not assume Edge placement.
8. Accept/reject/split/merge each candidate through a recorded ADR.

## 7. Readiness

Service/module gate crosswalk is auditable, but boundaries are not accepted. Owner assignment, aggregate ownership, missing roots, interface activation, SLO approval, DDD decisions and operational qualification remain blockers. This is an audit baseline, not microservice implementation readiness.


## 8. Follow-on DDD write-model reconciliation

See [DDD Aggregate and Service-Write-Model Reconciliation](18-ddd-aggregate-write-model-reconciliation.md) and [ADR-018](../../architecture-decisions/ADR-018-ddd-write-model-vs-projection-boundaries.md). Proposed functional ownership roles are recorded in `module-catalog/service-accountability-register.csv`; all actual service, data, operations, security and contract-owner appointments remain `TBD` / `NOT_APPOINTED`. A role proposal does not satisfy the accountable-owner gate.
