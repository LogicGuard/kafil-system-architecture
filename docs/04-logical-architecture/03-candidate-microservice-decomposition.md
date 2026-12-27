# Candidate Microservice Decomposition

- Document ID: `KAFIL-ARCH-SVC-0001`
- Version: 0.1.0
- Status: Candidate decomposition; no service boundary accepted yet

## 1. Decomposition basis

The 69 source modules are functional catalogue units. They are not 69 deployable services. Candidate services are grouped by domain ownership, authoritative data, cohesive business capability, scaling profile, security boundary, independent change cadence and on-call responsibility.

## 2. Candidate service families

| Candidate service | Context | Layer | Source modules | Gate |
|---|---|---|---|---|
| `KAFIL-SVC-COL-01` Restricted Policy & Designation Monitoring — Source Trace Only | BC-COL | L1 | M1, M1-A, M1-B, M1-C, M1-J, M1-K | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-COL-02` Restricted Maritime & Crypto Observation — Source Trace Only | BC-COL | L1 | M1-D, M1-H | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-COL-03` Global Standards & Regulatory Change Monitor | BC-COL | L1 | M1-I | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-COL-04` Sales Channel Aggregate Analytics | BC-COL | L1 | M1-E | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-COL-05` Technology Market & Patent Trend Monitor | BC-COL | L1 | M1-F | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-COL-06` Economic Infrastructure Resilience Indicators | BC-COL | L1 | M1-G | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-FUS-01` Entity & Record Resolution — Restricted Source Trace | BC-FUS | L2 | M2-D | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-FUS-02` Restricted Graph/Risk Scope — Source Trace Only | BC-FUS | L2 | M2-A, M2-F | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-FUS-03` Trade Flow Analysis | BC-FUS | L2 | M2-B | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-FUS-04` Multimodal Fusion | BC-FUS | L2 | M4, M2-G | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-FUS-05` Evidence & Lineage | BC-FUS | L2 | M2-H | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-FUS-06` Aggregate Network & Temporal Projection | BC-FUS | L2 | M2, M2-E | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-FUS-07` Payment Rail Capacity & Resilience Analytics | BC-FUS | L2 | M2-C | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-KNW-01` Hypothesis & Causal Analysis | BC-KNW | L3 | M3-A, M3-B, M3-J | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-KNW-02` Restricted Pattern Library — Source Trace Only | BC-KNW | L3 | M3-D | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-KNW-03` Restricted Adversarial & Threat Analysis — Source Trace Only | BC-KNW | L3 | M3-E, M3-F, M3-G | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-KNW-04` Governed Theory & Invariant Extraction | BC-KNW | L3 | M3-C | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-KNW-05` Long-Horizon Trend Analysis | BC-KNW | L3 | M3-I | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-KNW-06` Authorized Defensive Vulnerability Assessment | BC-KNW | L3 | M3-H | `AUTHORIZED_DEFENSIVE_ONLY` |
| `KAFIL-SVC-DEC-01` Decision Case & Workbench | BC-DEC | L4 | M7, M4-G | `GUARDED_HUMAN_GOVERNED` |
| `KAFIL-SVC-DEC-02` Restricted Option Design & Course-of-Action Scope — Source Trace Only | BC-DEC | L4 | M5, M4-A | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-DEC-03` Decision Explainability | BC-DEC | L4 | M4-D | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-DEC-04` Decision Record & Audit | BC-DEC | L4 | M4-F | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-DEC-05` Governed Multi-Criteria Option Evaluation | BC-DEC | L4 | M4-B, M4-C, M4-E | `ALLOWED_WITH_GUARDS` |
| `KAFIL-SVC-PLN-01` Scenario & Robust Planning | BC-PLN | L5 | M3, M5-A, M5-B, M5-C, M5-D, M5-E | `GUARDED_HIGH_LEVEL` |
| `KAFIL-SVC-PLN-02` Resource & Timeline Planning | BC-PLN | L5 | M5-F, M5-G | `GUARDED_HIGH_LEVEL` |
| `KAFIL-SVC-SIM-01` Digital Twin & Calibration | BC-SIM | L6 | M6-A, M6-J | `GUARDED_HIGH_LEVEL` |
| `KAFIL-SVC-SIM-02` Impact & Counterfactual Simulation | BC-SIM | L6 | M6-B, M6-C | `GUARDED_HIGH_LEVEL` |
| `KAFIL-SVC-SIM-03` Economic System Simulation | BC-SIM | L6 | M6-D, M6-F, M6-G | `GUARDED_HIGH_LEVEL` |
| `KAFIL-SVC-SIM-04` Network & Strategic Scenario Analysis | BC-SIM | L6 | M6-H, M6-I | `GUARDED_HIGH_LEVEL` |
| `KAFIL-SVC-SIM-05` Multi-Agent Simulation Sandbox | BC-SIM | L6 | M6-E | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-OPS-01` Restricted Mosaic & Second-Order Coordination — Source Trace Only | BC-OPS | L7 | M7-A, M7-C | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-OPS-02` Policy & Guardrail Runtime | BC-OPS | L7 | M7-B | `GUARDED_HUMAN_GOVERNED` |
| `KAFIL-SVC-OPS-03` Operator Workspace | BC-OPS | L7 | M7-E | `GUARDED_HUMAN_GOVERNED` |
| `KAFIL-SVC-OPS-04` Operational Audit & Review | BC-OPS | L7 | M7-G, M7-I | `GUARDED_HUMAN_GOVERNED` |
| `KAFIL-SVC-OPS-05` Alert & Incident Management | BC-OPS | L7 | M7-H | `RESTRICTED_REDESIGN` |
| `KAFIL-SVC-OPS-06` Human-Governed Team Exercise Coordination | BC-OPS | L7 | M7-F | `GUARDED_HUMAN_GOVERNED` |
| `KAFIL-SVC-OPS-07` Authorized Defensive Exercise Validation | BC-OPS | L7 | M9 | `AUTHORIZED_DEFENSIVE_ONLY` |

**Coverage:** 68 of 69 source modules are mapped to 38 candidate services. `L7::M7-D` is retained in the source catalogue and explicitly excluded from operational service decomposition. F0 cross-cutting capabilities are listed separately and do not increase the 69-module count.

## 3. Collection boundary decision

COL-01 and COL-02 are retained as restricted source-trace placeholders with no operational endpoints, event publishers, data stores, or Edge placement. M1-I, M1-E, M1-F and M1-G are moved to COL-03 through COL-06 as independent aggregate/read-model candidates. These four candidates have no approved source, schema, consumer, event or runtime contracts. The existing Source Intake prototype is not evidence that the restricted COL-01/COL-02 source modules have an operational service boundary.

## 4. Knowledge boundary decision

KNW-02 is a restricted source-trace placeholder for M3-D; KNW-03 is a restricted source-trace placeholder for M3-E/M3-F/M3-G. Neither exposes an operational pattern library, adversary model, doctrine inference, risk score, event producer or runtime. M3-C, M3-I and M3-H are separated into KNW-04, KNW-05 and KNW-06 respectively. KNW-04/05 are guarded aggregate analytical products; KNW-06 is strictly authorized defensive assessment for owned or explicitly authorized scope. All three are candidate-only, with product, source, schema and consumer contracts TBD.

## 5. Decision and operations boundary decision

DEC-02 is now a restricted source-trace placeholder for M5/M4-A; it has no operational option generation, course-of-action design, scoring, endpoint, data store or runtime. M4-B/M4-C/M4-E are separated into DEC-05, a guarded deterministic multi-criteria scorecard service. DEC-05 evaluates a separately supplied lawful enterprise/compliance/resilience option set and produces advisory evidence-linked scorecards for authorized human review only; it does not author options, approve choices or execute actions.

OPS-01 is now a restricted source-trace placeholder for M7-A/M7-C; it has no workflow engine, generic state event, command authority or runtime. M7-F moves to OPS-06 for human-governed tabletop/team exercise coordination with human authorization, separation of duties, HOLD/STOP and audit. M9 moves to OPS-07 for authorized defensive tabletop/validation reporting in owned or explicitly authorized scope only. No exploit execution, stealth, persistence, weaponization or third-party reconnaissance is in scope. `WorkflowStateChanged` is held; `ExerciseCompleted` is a candidate OPS-06 event, not a live contract.

## 6. Cross-cutting F0 service candidates

| Candidate capability | Responsibility | Status |
|---|---|---|
| `KAFIL-F0-SVC-01` — Event Backbone | Durable event transport, partitioning and replay; no domain ownership. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |
| `KAFIL-F0-SVC-02` — Schema Registry | Versioned event and data-contract schemas with compatibility policy. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |
| `KAFIL-F0-SVC-03` — Data Catalog & Lineage | Data-product metadata, provenance, discovery, quality and lineage. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |
| `KAFIL-F0-SVC-04` — ESV Data Product | Publish immutable, versioned Entity-State Vector projections; ownership proposal remains pending. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |
| `KAFIL-F0-SVC-05` — Evidence Integrity Ledger | Integrity receipts, hash references and append-only evidence metadata. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |
| `KAFIL-F0-SVC-06` — API & Integration Gateway | North-south API mediation, authentication integration, quotas and schema enforcement. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |
| `KAFIL-F0-SVC-07` — Identity & Policy Integration | Identity federation, authorization decision integration and policy distribution. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |
| `KAFIL-F0-SVC-08` — Observability & Audit Pipeline | Logs, metrics, traces, security events and audit export controls. | CROSS_CUTTING_CANDIDATE_NOT_APPROVED |

F0 provides horizontal platform capabilities. It must not become an ownerless shared database or a single service that owns every domain's business data.

## 7. Service boundary rules

A candidate may be split or merged only after evaluating:
- bounded context and domain language;
- authoritative data ownership and aggregate consistency;
- independent deployment and release cadence;
- latency, throughput, compute and storage profile;
- security classification and trust boundary;
- failure isolation and graceful degradation;
- operational ownership, observability and on-call;
- cost of distributed transactions and cross-service chatter.

Do not create a service solely because a module has a unique source ID. Do not merge unrelated domains solely because they share infrastructure.

## 5. Runtime contract rules

- Synchronous APIs are for bounded request/response queries and state transitions requiring immediate validation.
- Asynchronous events are for publication of completed facts and long-running computation status.
- Use an outbox/inbox or equivalent reliable publication pattern where database commit and event publication must remain consistent.
- Consumers are idempotent and replay-safe.
- No cross-service direct database writes.
- Version every API and event schema; contract tests run in CI.
- A distributed workflow is modeled as an explicit saga/process manager only where a business process spans multiple contexts.
- Policy-denied or unauthenticated operations fail closed; failures are observable and auditable.

## 6. State ownership pattern

Each service owns its write model. Read models may be materialized from published events or APIs. A physical database cluster may be shared for operational efficiency only if logical ownership, credentials, schemas, backup/restore and migration boundaries remain isolated. Shared-table writes are prohibited.

## 7. Unapproved items

All services remain `CANDIDATE_NOT_APPROVED`. Persistence technologies, topic names, API paths, deployment replicas, QoS values, and team ownership are intentionally not invented in this baseline.
