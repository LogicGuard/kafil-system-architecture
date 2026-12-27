# Candidate Runtime Placement and Isolation Matrix

- Document ID: `KAFIL-ARCH-DEP-0003`
- Version: 0.1.0
- Status: Proposed placement classes; hardware and replica counts TBD

## 1. Placement principles

- Runtime placement is determined by workload profile and data ownership, not source module numbering.
- Stateless APIs, long-running workers, stateful aggregates and GPU workloads have distinct scheduling needs.
- Data persistence is not automatically colocated with its API service.
- Critical services require anti-affinity and tested graceful degradation.
- A candidate service is not assigned a production namespace, pod count or hardware node until its boundary is approved.

## 2. Runtime classes

| Class | Meaning | Pool |
|---|---|---|
| API-STATELESS | Stateless request/response service | General application |
| API-STATEFUL | Domain API with durable write model | General application + separate data plane |
| EVENT-WORKER | Event consumer / publisher | General application or CPU compute |
| BATCH-CPU | Batch / ETL / analytical worker | CPU compute |
| GRAPH-MEMORY | Graph processing or memory-heavy analysis | Memory optimized + graph data plane |
| GPU-ASYNC | Isolated training/inference/compute job | GPU compute |
| SANDBOX | Strongly isolated bounded experiment | Dedicated compute namespace/pool with quotas |
| PLATFORM-STATEFUL | Shared infrastructure stateful service | Stateful data pool |
| PLATFORM-STATELESS | Shared integration/control-plane service | Platform application pool |

## 3. Candidate service placement

| Candidate service | Runtime class | Pool proposal | Persistence boundary | Isolation note |
|---|---|---|---|---|
| KAFIL-SVC-COL-01 | API-STATELESS + EVENT-WORKER | General application | Collection-owned records separate | Authorized connectors only |
| KAFIL-SVC-COL-02 | BATCH-CPU / EVENT-WORKER | CPU compute | Collection observation store | Aggregate approved datasets |
| KAFIL-SVC-FUS-01 | API-STATEFUL | General application + data plane | Fusion EntityRecord store | Legal entities / systems only |
| KAFIL-SVC-FUS-02 | GRAPH-MEMORY | Memory optimized + graph data | Fusion graph/temporal store | Aggregate topology, no target discovery |
| KAFIL-SVC-FUS-03 | BATCH-CPU | CPU compute | Fusion reconciliation outputs | Aggregate trade data |
| KAFIL-SVC-FUS-04 | GPU-ASYNC or CPU-ASYNC | GPU / CPU compute | Fusion-owned result objects | Privacy/rights filtering before processing |
| KAFIL-SVC-FUS-05 | API-STATEFUL + EVENT-WORKER | General application + data plane | Evidence/lineage store | Append-only integrity metadata |
| KAFIL-SVC-KNW-01 | BATCH-CPU / GPU-ASYNC | CPU / GPU compute | Knowledge analysis store | Evidence-grounded, uncertainty-aware |
| KAFIL-SVC-KNW-02 | BATCH-CPU / EVENT-WORKER | CPU compute | Knowledge pattern/trend store | Aggregate patterns only |
| KAFIL-SVC-KNW-03 | BATCH-CPU | CPU compute | Knowledge risk/resilience store | Authorized scope and human review |
| KAFIL-SVC-DEC-01 | API-STATEFUL | General application + data plane | DecisionCase/ReviewTask store | Human review authority |
| KAFIL-SVC-DEC-02 | BATCH-CPU | CPU compute | Evaluation result store | Lawful enterprise/resilience alternatives |
| KAFIL-SVC-DEC-03 | API-STATELESS | General application | No authoritative business write model | Read-only evidence references |
| KAFIL-SVC-DEC-04 | API-STATEFUL | General application + audit data plane | DecisionRecord / audit store | Append-oriented records |
| KAFIL-SVC-PLN-01 | API-STATEFUL + BATCH-CPU | General + CPU compute | Planning context store | Nonviolent resilience planning |
| KAFIL-SVC-PLN-02 | API-STATEFUL + BATCH-CPU | General + CPU compute | Planning resource/schedule store | Authorized program planning |
| KAFIL-SVC-SIM-01 | API-STATEFUL + BATCH-CPU | General + CPU compute | Model registry and metadata store | Human-approved model release |
| KAFIL-SVC-SIM-02 | GPU-ASYNC / BATCH-CPU | CPU / GPU compute | Simulation run/result store | Isolated bounded jobs |
| KAFIL-SVC-SIM-03 | BATCH-CPU / GRAPH-MEMORY | CPU / memory pool | Simulation result store | Aggregate economic system models |
| KAFIL-SVC-SIM-04 | GRAPH-MEMORY / BATCH-CPU | Memory optimized + CPU | Simulation result store | Aggregate network resilience |
| KAFIL-SVC-SIM-05 | SANDBOX | Dedicated isolated compute | Ephemeral experiment data | No cross-boundary control or external action |
| KAFIL-SVC-OPS-01 | API-STATEFUL + EVENT-WORKER | General application | Workflow state store | HOLD/STOP and human-only resume |
| KAFIL-SVC-OPS-02 | PLATFORM-STATELESS | Platform application pool | Policy bundle store, read-mostly | Fail closed for protected transitions |
| KAFIL-SVC-OPS-03 | API-STATELESS | General application | Read-model/cache only | No direct domain writes |
| KAFIL-SVC-OPS-04 | API-STATEFUL + EVENT-WORKER | General + audit data plane | Operational/audit store | Append-only, retention controlled |
| KAFIL-SVC-OPS-05 | API-STATEFUL + EVENT-WORKER | General application | Alert/incident store | IT/service/safety/compliance only |

## 4. F0 capability placement

| F0 capability | Runtime class | Placement |
|---|---|---|
| Event Backbone | PLATFORM-STATEFUL | Stateful data / broker pool |
| Schema Registry | PLATFORM-STATEFUL / API-STATELESS | Platform application + metadata store |
| Data Catalog & Lineage | API-STATEFUL | Platform/data plane |
| ESV Data Product | API-STATEFUL / EVENT-WORKER | Fusion-owned data product plus read-only distribution |
| Evidence Integrity Ledger | PLATFORM-STATEFUL | Audit/evidence data plane |
| API & Integration Gateway | PLATFORM-STATELESS | Edge / DMZ |
| Identity & Policy Integration | PLATFORM-STATEFUL / PLATFORM-STATELESS | Management and platform security plane |
| Observability & Audit Pipeline | PLATFORM-STATEFUL / EVENT-WORKER | Observability plane and protected audit storage |

## 5. Resource policy

Every workload must define:
- CPU/memory/GPU requests and limits;
- minimum and maximum replica count;
- disruption budget and topology spread;
- startup/readiness/liveness probes;
- autoscaling signal and maximum scale;
- priority class and preemption policy;
- namespace quota and network policy;
- persistent volume class and backup policy;
- secret and identity references;
- alert thresholds, SLI and owner.

All values remain TBD until service owners and workload profiles are approved.
