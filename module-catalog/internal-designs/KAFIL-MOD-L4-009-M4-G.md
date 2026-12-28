# KAFIL-MOD-L4-009 — Human-Machine Interface

- Canonical module ID: `KAFIL-MOD-L4-009`
- Source module ID: `M4-G`
- Layer: L4
- Parent system candidate: `KAFIL-SYS-DOM-004`
- Candidate service: `KAFIL-SVC-DEC-01`
- Source implementation gate: `ALLOWED_WITH_GUARDS`
- Source provenance: `LogicGuard/kafil.arch` / `main`; path `src/engine/deliveryDocumentData.ts`; blob `a75c1095aa0749667ed08dca7eec02b35791686a`
- Design version: 0.1.0
- Design status: `PROPOSED_INTERNAL_DESIGN_DRAFT`
- Owner/reviewer: TBD
- Technology status: `NOT_SELECTED`
- Verification status: `NOT_RUN`

## 1. Source record and provenance

**Source name:** Human-Machine Interface

**Source mission (verbatim catalogue field):** رابط انسان-ماشین و دروازه HITL

**Source algorithm/stack statement (unverified source claim):** React TS + Command Sign-off

**Source target/SLO (unverified; not a measured SLO):** < 100ms

**Source interface detail status:** `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`

**Source conflicts preserved:** No conflict fields listed in the enriched catalogue; this is not evidence that the source has been reconciled.

No source statement above is treated as an approved functional requirement, algorithm choice, performance target or implementation permission.

## 2. Purpose, approved scope and exclusions

**Engineering-derived design purpose:** Evidence-linked decision support for lawful enterprise, economic, compliance and resilience options; outputs are advisory and require accountable human approval.

**Implementation-gate interpretation:** Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit.

**Mandatory controls:** No direct actuation or automatic selection; present criteria, weights, trade-offs, uncertainty and provenance; approval bound to exact case/version and accountable reviewer.

Explicitly out of scope: undocumented source feeds; personal profiling or person/target ranking; restricted source-trace paths; unapproved collection; covert operation; sanctions-evasion or control-bypass guidance; autonomous consequential decisions; direct actuation; and any use outside an approved lawful purpose.

## 3. Functional design

The following function decomposition is an engineering proposal derived from the source mission and gate. It is not a recovered source specification.

| Function ID | Proposed function | Trigger | Inputs | Outputs | Preconditions / postconditions |
|---|---|---|---|---|---|
| KAFIL-MOD-L4-009-F01 | Validate case/workload identity, authorization, purpose, classification and source scope | Authorized request or scheduled approved evaluation | Principal, purpose, policy version, scope and request idempotency key | Scope decision and audit receipt | Missing, stale or conflicting authority => DENY/HOLD |
| KAFIL-MOD-L4-009-F02 | Validate input schema, lineage, temporal semantics, units and data quality | Scope decision = PERMIT | Approved source/evidence/model references | Validated input manifest, quality flags and unresolved gaps | No source I/O is inferred; absent contracts remain UNKNOWN |
| KAFIL-MOD-L4-009-F03 | Execute the bounded module processing function | Validated input plus approved method/model profile where required | UNKNOWN — source input interface not recovered | UNKNOWN — source output interface not recovered | Algorithm candidate is not executable until independently selected and approved |
| KAFIL-MOD-L4-009-F04 | Assess quality, sensitivity, uncertainty and limitations | Processing result available | Result, assumptions, validation fixture and provenance | Validation report; PASS/HOLD/REJECT | Unknown uncertainty or failed validity gate prevents publication |
| KAFIL-MOD-L4-009-F05 | Build traceable result package and submit for appropriate review | Validation report complete | Result refs, source lineage, method/model version and reviewer policy | Immutable result reference or HOLD/REJECT | Human review is mandatory before consequential use or publication. |

## 4. Internal component structure

| Component ID | Proposed component | Responsibility | Main input | Main output | Authority / failure boundary |
|---|---|---|---|---|---|
| KAFIL-MOD-L4-009-C01 | Role-Aware Workspace Shell | Bind approved input references and verify scope/provenance | Versioned request/reference | Component result or explicit HOLD | No component may create identity, policy, source authority or deployment approval |
| KAFIL-MOD-L4-009-C02 | Case/Option Visualization | Normalize module-specific semantics without altering source facts | Versioned request/reference | Component result or explicit HOLD | No component may create identity, policy, source authority or deployment approval |
| KAFIL-MOD-L4-009-C03 | Evidence & Explanation Viewer | Run the bounded analytical/evaluation function; no live action | Versioned request/reference | Component result or explicit HOLD | No component may create identity, policy, source authority or deployment approval |
| KAFIL-MOD-L4-009-C04 | Review Interaction Controller | Check quality, uncertainty, sensitivity, safety and policy constraints | Versioned request/reference | Component result or explicit HOLD | No component may create identity, policy, source authority or deployment approval |
| KAFIL-MOD-L4-009-C05 | Approval Receipt Renderer | Publish a versioned result reference and evidence trail | Versioned request/reference | Component result or explicit HOLD | No component may create identity, policy, source authority or deployment approval |

Components are logical allocations. They do not imply microservice boundaries, threads, containers or separately deployable units.

## 5. Input/output contract status

**Recovered source inputs:** UNKNOWN — no legacy source input detail recovered.

**Recovered source outputs:** UNKNOWN — no legacy source output detail recovered.

**Proposed internal contract envelope (engineering-derived):**
- `moduleRequestId`, `moduleId`, `moduleVersion`, `caseOrScenarioReference`
- `authorizationReceiptReference`, `purposeId`, `classification`, `retentionPolicyReference`
- exact `inputReferences[]`, `schemaReferences[]`, `lineageReferences[]`
- `assumptionReferences[]`, `methodOrModelVersionReferences[]` where applicable
- `resultReference`, `qualityStatus`, `uncertaintySummary`, `limitations[]`, `reviewState`

No transport, serialization schema, endpoint, topic, frequency or quantitative limit is selected in this draft.

## 6. Processing and algorithm governance

- Source algorithm/stack statement is preserved in Section 1 as a catalogue claim, not selected technology.
- Proposed execution is deterministic where feasible and records exact input, parameter, code, model, method and environment versions.
- Any statistical/ML calculation must expose assumptions, validation population, calibration, uncertainty and limitations.
- Outputs are advisory and must not be interpreted as source facts or authorization.
- Missing inputs, unsupported schemas, stale policies, model approval failure or invalid data readiness produce HOLD/DENY rather than permissive fallback.

## 7. Data model, lifecycle and invariants

**Proposed logical records:** `ModuleRequest`, `InputReference`, `ProcessingRun`, `ResultArtifact`, `ValidationReport`, `ReviewReceipt`, `AuditReference`.

**Proposed lifecycle:** `DRAFT → READY_FOR_VALIDATION → AUTHORIZED → RUNNING → VALIDATING → REVIEW_REQUIRED → RELEASED`; alternative terminal/intermediate states: `HOLD`, `REJECTED`, `FAILED`, `CANCELLED`. Gate-specific transitions remain subject to SYS-PLT-002/003 and human authority.

**Invariants:**
1. Every run binds immutable input references and exact source/schema/model/method versions.
2. Idempotency key and aggregate/run version prevent duplicate business effects.
3. No missing or conflicting provenance is silently repaired.
4. Retention, legal hold and deletion obligations propagate to outputs and derived projections.
5. Result publication does not grant authorization to downstream consumers.
6. Consequential transition is human-authorized and author/reviewer separation is enforced.

## 8. Interfaces and dependencies

| Interface ID | Producer | Consumer | Contract intent | Status |
|---|---|---|---|---|
| KAFIL-MOD-L4-009-IF-01 | Parent system / authorized upstream | This module | Scope-bound input reference and request | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L4-009-IF-02 | This module | Parent bounded context | Versioned result and validation report | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L4-009-IF-03 | SYS-PLT-002 / SYS-PLT-003 | This module | Identity, purpose, policy and classification decisions | LOGICAL_ONLY_NOT_DESIGNED |
| KAFIL-MOD-L4-009-IF-04 | This module | SYS-PLT-006 / F0 | Minimized audit/telemetry references | LOGICAL_ONLY_NOT_DESIGNED |

Candidate dependency `KAFIL-SVC-DEC-01` is a traceability allocation only. The 49-edge service relationship register remains unclassified; do not infer synchronous/event semantics from it. API, event schemas, protocol, transport, rate, timeout and retry budgets remain NOT_SELECTED/TBD.

## 9. Security, privacy and safety

- Authenticate the human/workload principal through SYS-PLT-002; authorization and purpose are separate checks through SYS-PLT-003.
- Apply least privilege, purpose limitation, classification/handling marks, source licensing, minimization and retention.
- Treat retrieved/source content as untrusted data; do not execute embedded instructions or allow it to change tool permissions/policy/workflow.
- Enforce immutable provenance and tamper-evident audit references.
- Use bounded resource quotas, timeouts, retry limits and explicit HOLD/STOP.
- No direct actuation or automatic selection; present criteria, weights, trade-offs, uncertainty and provenance; approval bound to exact case/version and accountable reviewer.

## 10. Resource and deployment profile

- Deployment boundary: on-premises platform baseline; module placement not yet allocated to a qualified deployment zone.
- CPU, memory, GPU, storage, network, concurrency, scaling and capacity: NOT_MEASURED / NOT_SELECTED.
- Runtime, framework, database and message transport: NOT_SELECTED pending ADR and trade study.
- SLI/SLO/SLA: NOT_APPROVED; source target is not a measured operational objective.
- Observability, backup and recovery: use SYS-PLT-006 logical services; detailed runbook and RTO/RPO evidence pending.

## 11. Verification plan — all NOT_RUN

| Test ID | Objective | Method | Expected outcome |
|---|---|---|---|
| KAFIL-MOD-L4-009-V01 | Authorization and purpose enforcement | Negative policy/identity tests | Missing, stale or out-of-scope context DENY/HOLD |
| KAFIL-MOD-L4-009-V02 | Schema, lineage and temporal semantics | Contract/fixture validation | Invalid or unknown data does not enter processing |
| KAFIL-MOD-L4-009-V03 | Domain validity and reproducibility | Approved synthetic/aggregate fixture | Output reproducible or variance explained |
| KAFIL-MOD-L4-009-V04 | Uncertainty and limitations | Sensitivity/robustness review | Uncertainty and limitations are explicit |
| KAFIL-MOD-L4-009-V05 | Failure recovery and idempotency | Fault injection and replay test | No duplicate business effect; fail closed |
| KAFIL-MOD-L4-009-V06 | Gate and human-control conformance | Security/SoD test | Prohibited scope blocked; required human review enforced |

## 12. Traceability, assumptions and unresolved decisions

- Parent system: `KAFIL-SYS-DOM-004`
- Candidate service: `KAFIL-SVC-DEC-01`
- Source module: `M4-G`; canonical module: `KAFIL-MOD-L4-009`
- Source conflict fields: None listed; source reconciliation still required.
- Requirements allocation: TBD — WP-80 must bind exact system/derived requirement IDs; do not fabricate requirement links.
- SysML: canonical module part type exists in the functional architecture; system-specific structural realization is added in the parent system package.
- API/event schemas and implementation code: TBD; no runtime is claimed.
- Open decisions: domain owner; exact source I/O when absent; method/model approval; retention/classification values; quality thresholds; deployment fit; SLO and verification fixtures.

**Review gate:** domain/system owner, requirements lead, data owner and security/privacy reviewer must review the source mapping and derived design before status can advance beyond `PROPOSED_INTERNAL_DESIGN_DRAFT`.
