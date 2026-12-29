# KAFIL Service Implementation Wave Plan

- Document ID: `KAFIL-IMPL-WAVE-PLAN-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `PLANNED_PENDING_ARCHITECTURE_AND_TECHNOLOGY_ACCEPTANCE_GATES`
- Scope: 38 candidate service families; 15 proposed systems; on-prem microservices; L1–L7 with horizontal F0.
- Current implementation evidence: Source Intake prototype and KNW-01 vertical slice exist. Neither establishes production readiness for the remaining services.

## 1. Execution principle

Build in dependency waves, not by parallelizing all candidate services. Each service starts from an accepted system/module definition and an approved interface contract. The first release is a vertical slice that proves a complete business/analytical flow, then expands by domain family.

A candidate service family is not automatically a deployable service. The System Owner and Platform Architect must accept the boundary, owner, API/event/data-product contracts, data persistence ownership, operational criticality and SLO before it becomes an implementation unit.

## 2. Global service implementation gate

Every service must pass all of these gates before merge to the production release branch:

1. **Boundary and owner:** bounded context, aggregate/data ownership, system/module allocation and accountable owner are accepted.
2. **Requirements:** requirement IDs, fit criteria, assumptions and verification cases are linked.
3. **Contract-first:** OpenAPI/AsyncAPI/JSON Schema and provider/consumer ownership are approved; event-vs-command semantics are explicit.
4. **Trust and governance:** identity, action, resource, purpose, classification, retention and policy enforcement are tested fail-closed.
5. **Persistence and consistency:** schema, migration, transaction boundary, idempotency, outbox/inbox, concurrency and recovery are specified.
6. **Behavior:** primary, alternate, degraded, HOLD, retry, cancellation, terminal and recovery states are modeled.
7. **Implementation:** service code, configuration, migration, API and worker packages are built against the accepted contracts.
8. **Verification:** unit, component, contract, integration, security/privacy and fault-injection tests pass; evidence is linked to an exact commit and environment.
9. **Operations:** health signals, logs/traces/metrics, runbook, backup/restore, capacity, SLI/SLO and ownership are accepted.
10. **Release:** signed artifact, SBOM, provenance and approval are recorded. Deployment technology must have passed its own PoC and ADR.

## 3. Implementation waves

| Wave | Systems and service families | Entry dependency | First vertical slice | Exit criteria |
|---|---|---|---|---|
| W0 — Trust and runtime foundation | SYS-PLT-002 Identity/Access/Trust; SYS-PLT-003 Governance/Privacy/Assurance; SYS-PLT-006 Runtime/Operations | ADR-019 and relevant technology PoCs; accepted trust-zone and governance design | Human/workload identity → policy decision → PEP enforcement → auditable request → runtime telemetry | Identity lifecycle, policy lifecycle, fail-closed PEP, secret lease, signed artifact and audit evidence tested |
| W1 — Shared data and integration fabric | SYS-PLT-001 F0; SYS-PLT-005 Integration/API Mediation; SYS-PLT-004 Model Registry/Release controls | W0 identity/policy and runtime foundations | Contract catalogue → schema validation → authorized event/data-product delivery → lineage and durable receipt | Contract compatibility, outbox/inbox, replay authorization, freshness, lineage and model-release authority verified |
| W2 — Source and evidence pipeline | SYS-DOM-001 Source Acquisition; SYS-DOM-002 Data Integration & Evidence | W1 contracts, storage, policy and event path | Approved source registration → immutable source snapshot → normalized evidence → quality/quarantine → evidence package | Source permissions, versioning, provenance, quality, tamper detection, quarantine, idempotency and recovery verified |
| W3 — Knowledge and analytical products | SYS-DOM-003 Knowledge & Analytical Products | W2 evidence products and approved ontology/catalogue | Evidence product → temporal/ontology mapping → aggregate graph/search projection → quality/uncertainty → versioned knowledge product | Evidence-linked graph/retrieval, aggregate scope, semantic quality, access-before-ranking and snapshot reproducibility verified |
| W4 — Decision and accountable workflow | SYS-DOM-004 Decision Support; SYS-DOM-007 Workflow & Accountable Coordination | W3 knowledge/evidence products; W0 policy and identity | Analysis/evidence package → options/criteria → reproducible comparison → independent human review → immutable decision record | Human-only approval, version-bound evidence, separation of duties, HOLD/STOP, audit and policy revalidation verified |
| W5 — Planning and simulation | SYS-DOM-005 Planning & Resilience Analysis; SYS-DOM-006 Simulation & Digital Twin | W3 knowledge and W4 governed decision evidence; approved model lifecycle | Scenario definition → assumptions/constraints → bounded simulation → uncertainty/identification checks → resilience product | Reproducible runs, aggregate scope, calibration, counterfactual identification gates, no-actuation boundary and safe abstention verified |
| W6 — Federated Edge | SYS-EDG-001 Central Edge Fleet & Release; SYS-EDG-002 Site Execution | W0–W5 approved products and policy/model release authority; site hardware qualification | Node enrollment/attestation → signed policy/model lease → bounded local processing → durable sync receipt → rejoin | Offline expiry, anti-rollback, attestation, minimization, quota, replay, sequence reconciliation, quarantine and recovery verified |

## 4. Existing vertical slices and their current role

### Source Intake

The existing Source Intake implementation is the first source-ingress experiment. Keep it as a bounded prototype until its bearer-auth contract, source natural-key invariant, authoritative authorization reference, production outbox publisher, broker conformance, PostgreSQL migration qualification, observability and recovery are accepted. Do not copy its development-only trusted-gateway headers into production.

### KNW-01

The KNW-01 slice is the first analytical case lifecycle experiment. It currently demonstrates a governed case, immutable evidence reference binding, analyst-authored hypothesis, bounded method request receipt, HOLD/revalidation, independent human review and outbox publication intent. Its method requests do not execute LLM/causal/counterfactual workers. Production identity, policy, evidence verifier, model-release adapter and broker publisher remain integration gates.

Neither vertical slice is a substitute for W0/W1 foundational trust, contracts or operational qualification.

## 5. Service-level implementation skeleton

Every service should follow the same logical implementation boundaries, even if language/runtime choices differ after technology selection:

```text
service/
  api/                 # HTTP/event ingress adapters; contract-bound
  application/         # use cases, commands, query handlers, orchestration
  domain/              # aggregate, invariants, value objects, domain facts
  ports/               # required/provided interfaces
  adapters/
    persistence/       # owner-only writes, migrations, outbox/inbox
    messaging/         # approved event contracts and idempotent handlers
    identity/          # authenticated principal/workload context
    policy/            # purpose/action/resource decision PEP
    evidence/          # lineage and integrity references
  workers/             # bounded asynchronous jobs, if needed
  observability/       # structured logs, metrics, traces, audit events
  tests/
    unit/
    component/
    contract/
    integration/
    security/
    resilience/
  deployment/          # only after runtime technology ADR approval
  docs/                # service definition, threat, runbook, SLO, V&V
```

This is a logical package standard, not a selection of programming language or infrastructure technology.

## 6. Cross-service engineering controls

- No shared database writes across bounded contexts.
- No service-to-service dependency is implemented from an untyped candidate edge. The 49-edge recommendation register must be owner-adjudicated and tied to API/event/data-product/workflow/policy contract.
- No event channel is added solely to close a coverage metric. The 35 event gaps must be semantically resolved; commands and facts remain separate.
- Outbox fact publication happens after the owner aggregate commits. Consumers are idempotent and replay-safe.
- Model/agent workers cannot grant identity, approve policy, publish consequential decisions or issue external actions.
- All source, knowledge, decision and simulation products retain purpose, classification, provenance, freshness and uncertainty.
- Runtime health and operational telemetry do not confer domain, policy or model authority.
- Restricted source-trace and excluded modules remain outside operational build scope unless a separate scope decision is approved.

## 7. Release sequence and acceptance

A service release is eligible only when its system design and interfaces are accepted, CI and required verification pass, threat/privacy review is complete, operational runbook is owned, SBOM/provenance are valid and production runtime technology is approved.

A wave is complete only when all services in that wave have owner-accepted boundaries, approved contracts, verified implementation and operational evidence. A partially implemented vertical slice does not mark its wave complete.

## 8. Current readiness

- 38 candidate service families are registered.
- 49 candidate service dependency relationships have proposed typings; 0 are owner-accepted.
- 35 event gaps/candidates have dispositions; 0 new channels are authorized.
- 113 requirements have a consolidated allocation/verification-reference view; 0 verification executions are represented as passed.
- 24 technology capability candidates exist; 0 are selected by the candidate register.
- Seven technology PoC campaigns are planned; all are NOT_RUN.
- Source Intake and KNW-01 are prototypes/vertical slices, not production-qualified services.

The next implementation gate is W0 PoC/ADR acceptance, followed by W1 F0/integration contract finalization. Do not implement downstream domain services against placeholder identity, policy, event or persistence contracts.
