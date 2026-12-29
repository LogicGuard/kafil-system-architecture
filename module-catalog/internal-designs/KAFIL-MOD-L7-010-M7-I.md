# KAFIL-MOD-L7-010 — After-Action Review

- Canonical module ID: `KAFIL-MOD-L7-010`
- Original source ID: `M7-I`
- Layer: L7
- Parent system: `KAFIL-SYS-DOM-007`
- Candidate service: `KAFIL-SVC-OPS-04` (proposed; implementation-gate conformance pending)
- Implementation gate: `GUARDED_HUMAN_GOVERNED`
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source I/O detail: `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`
- Source conflict fields: none indexed

## 1. Source provenance

| Field | Source-preserved value |
|---|---|
| Source name | After-Action Review |
| Source mission | بازبینی پس از رویداد و یادگیری |
| Source algorithm/stack | Outcome Delta Analyzer |
| Source target/cadence | Daily 18:00 (source cadence; unverified) |

Source conflict fields and original provenance remain in the enriched/source catalogues. Source target is not a verified SLO. For missing I/O, the envelopes below are engineering-derived and require owner approval.

## 2. Purpose, scope and governance boundary

Conduct structured, evidence-based review of authorized incidents, service disruptions, decisions and defensive exercises. Capture differences between expected and observed outcomes, lessons, contributing factors and accountable remediation.

GUARDED_HUMAN_GOVERNED. Review is limited to authorized and lawfully held incident/exercise records. No automated punitive assessment, personal ranking or autonomous strategy generation. Any remediation or process change needs accountable owner approval and change control.

## 3. Functional specification

| Function | Responsibility | Trigger | Result | Preconditions / postconditions |
|---|---|---|---|---|
| F01 Intake and authority | Bind actor, purpose, scope, exact subject version and approval references. | Authorized case/event/request | Validated input manifest or HOLD | No processing without identity, policy and source authority. |
| F02 Core function | Perform the bounded workflow/analysis/UI/recording responsibility described below. | Validated input | Candidate output or controlled interaction | Exact inputs and versioned configuration retained. |
| F03 Quality and integrity | Validate schema, evidence, completeness, freshness and invariants. | Candidate result | Quality/integrity record | UNKNOWN or incomplete never becomes PASS. |
| F04 Human review | Route to accountable role with conflict/dissent support. | Reviewable package | Human disposition | Separation of duties and explicit decision rights. |
| F05 Record and hand-off | Publish versioned result/fact and evidence references. | Accepted transition/review | Receipt or HOLD | Durable, idempotent publication; no external actuation. |

## 4. Internal component architecture

| Component ID | Component | Responsibility | Owned state | Failure boundary |
|---|---|---|---|---|
| `AAR-C01` | Review Case & Authority Binder | Bind incident/exercise/decision ID, scope, sponsor, reviewer authority and permitted evidence. | Versioned state in this module/context only. | Invalid authority, contract or integrity => HOLD/quarantine. |
| `AAR-C02` | Expected-vs-Observed Evidence Binder | Compare approved objectives/baselines with observed, timestamped and source-linked results. | Versioned state in this module/context only. | Invalid authority, contract or integrity => HOLD/quarantine. |
| `AAR-C03` | Contributing-Factor & Uncertainty Analyzer | Record contributing conditions, evidence strength, alternative explanations and unknowns without unsupported blame. | Versioned state in this module/context only. | Invalid authority, contract or integrity => HOLD/quarantine. |
| `AAR-C04` | Lesson & Remediation Registry | Create lessons, owner, due date, measurable acceptance evidence and dependencies. | Versioned state in this module/context only. | Invalid authority, contract or integrity => HOLD/quarantine. |
| `AAR-C05` | Independent Review & Closure Gate | Capture dissent, review disposition and closure evidence; reopen when acceptance conditions fail. | Versioned state in this module/context only. | Invalid authority, contract or integrity => HOLD/quarantine. |

## 5. Input/output contracts

**Source input labels**
- Source I/O contract absent. Engineering-derived inputs: authorized case/workflow/event references, actor/workload identity, purpose and policy receipt, exact object digest, provenance, classification and review context.

**Source output labels**
- Source I/O contract absent. Engineering-derived outputs: versioned review package, state/event record, signed disposition, remediation reference or sanitized status view as applicable.

All derived contract candidates carry stable ID/version/digest, producer and owner, schema version, event/valid time, classification, purpose, correlation/causation reference, retention, quality and authority metadata. They are not recovered source facts.

## 6. Processing and algorithm architecture

- **Review Case & Authority Binder:** Bind incident/exercise/decision ID, scope, sponsor, reviewer authority and permitted evidence.
- **Expected-vs-Observed Evidence Binder:** Compare approved objectives/baselines with observed, timestamped and source-linked results.
- **Contributing-Factor & Uncertainty Analyzer:** Record contributing conditions, evidence strength, alternative explanations and unknowns without unsupported blame.
- **Lesson & Remediation Registry:** Create lessons, owner, due date, measurable acceptance evidence and dependencies.
- **Independent Review & Closure Gate:** Capture dissent, review disposition and closure evidence; reopen when acceptance conditions fail.

Use immutable input references, explicit lifecycle transitions and bounded processing. Source technology/algorithm terms are candidate references only; concrete frameworks and deployment choices require ADRs and verification.

## 7. Data model, lifecycle and invariants

- Candidate records: `KAFIL-MOD-L7-010-Case`, `KAFIL-MOD-L7-010-InputManifest`, `KAFIL-MOD-L7-010-Result`, `KAFIL-MOD-L7-010-ReviewDisposition`, `KAFIL-MOD-L7-010-AuditRef`.
- Lifecycle: `DRAFT → AUTHORITY_CHECKED → IN_SCOPE → PROCESSING / IN_REVIEW → ACCEPTED / REJECTED / HELD / STOPPED / EXPIRED` as applicable.
- Invariants: no operation outside exact scope; all state changes identify actor and authority; version/digest binding is mandatory; no silent override; human decisions remain explicit; UNKNOWN is never PASS.
- Idempotency: stable case/event/request ID and producer sequence; duplicate delivery returns prior receipt.
- Consistency: local aggregate transaction plus durable outbox/inbox; no cross-context database writes.
- Retention: approved SYS-PLT-003 policy and accountable owner; legal hold and data minimization apply.

## 8. Interfaces and dependencies

| Interface | Producer | Consumer | Logical contract | Transport | Authorization / failure |
|---|---|---|---|---|---|
| IF-01 | Authorized requester / domain system | Module | Case or event reference | NOT_SELECTED | Verified identity, purpose and scope; otherwise HOLD. |
| IF-02 | SYS-PLT-002 / SYS-PLT-003 | Module | Identity and policy receipt | NOT_SELECTED | Central authority; stale or unavailable => deny/hold. |
| IF-03 | Module | SYS-DOM-007 workflow | Review/work item or disposition | NOT_SELECTED | Exact digest, role and separation-of-duties; timeout does not auto-approve. |
| IF-04 | Module | SYS-PLT-001 F0 | Versioned product/event candidate | NOT_SELECTED | Schema/lineage/class/purpose validated; durable retry. |
| IF-05 | Module | SYS-PLT-006 | Minimized operational/audit telemetry | NOT_SELECTED | Authenticated producer; no raw payload/secrets by default. |

Dependencies: `KAFIL-SYS-DOM-007`; candidate service `KAFIL-SVC-OPS-04`; SYS-PLT-001 contract/product registration; SYS-PLT-002 identity/trust; SYS-PLT-003 policy/privacy/retention; SYS-PLT-006 runtime/audit; SYS-DOM-004 human decision workflow where needed. No direct action or external asset interface.

## 9. Security, privacy and safety

- Recheck identity, purpose, classification and policy at each protected boundary.
- Preserve exact authority and approval reference; module-local state cannot grant roles or permissions.
- Enforce least privilege, explicit human approval, separation of duties, challenge, defer, reject, HOLD and STOP.
- Minimize event and display payloads; log references/digests instead of duplicated sensitive data.
- Keep domain decision records separate from technical platform audit infrastructure.
- Reject stale, untrusted, malformed or out-of-scope inputs; preserve evidence for authorized review.
- GUARDED_HUMAN_GOVERNED. Review is limited to authorized and lawfully held incident/exercise records. No automated punitive assessment, personal ranking or autonomous strategy generation. Any remediation or process change needs accountable owner approval and change control.

## 10. Resource and deployment profile

- Deployment intent: on-premises KAFIL platform; this document is logical and does not define a deployable microservice or host.
- CPU/RAM/storage/network, concurrency and availability: TBD pending representative workload and owner approval.
- Source target/cadence `Daily 18:00 (source cadence; unverified)` is not a proposed or measured SLO.
- UI rendering, solver execution, durable event writes and review workflows may require different scaling/security profiles; do not co-locate by default without workload and threat analysis.
- No frontend framework, policy engine, solver, WORM store, messaging protocol or visualization product is selected here.

## 11. Verification plan

| Test ID | Objective | Method | Expected result | Status |
|---|---|---|---|---|
| KAFIL-MOD-L7-010-VV-01 | Gate, purpose and authorization | Negative/expired/cross-scope tests | No protected processing on deny/HOLD. | NOT_RUN |
| KAFIL-MOD-L7-010-VV-02 | Identity and role separation | Self-approval, role escalation, replay tests | Unauthorized transition rejected. | NOT_RUN |
| KAFIL-MOD-L7-010-VV-03 | Data/integrity correctness | Schema, digest, sequence and version tests | Invalid/incomplete input held or quarantined. | NOT_RUN |
| KAFIL-MOD-L7-010-VV-04 | Human-control invariant | Defer/reject/hold/stop and timeout tests | No automatic approval or external action. | NOT_RUN |
| KAFIL-MOD-L7-010-VV-05 | Durability and recovery | Duplicate event, restart, outbox/inbox replay and restore | No silent loss or duplicate business effect. | NOT_RUN |
| KAFIL-MOD-L7-010-VV-06 | Privacy and audit | Access/export and retention tests | Least privilege and policy-bound evidence trail. | NOT_RUN |


## 12. Traceability and open decisions

- Parent system: `KAFIL-SYS-DOM-007`; candidate service: `KAFIL-SVC-OPS-04`.
- Source I/O status: `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`; source conflict: none indexed.
- Candidate engineering requirement: `KAFIL-ENGREQ-L7-010-01`; must be reconciled with canonical requirements register.
- SysML trace: `KAFIL_KAFIL_MOD_L7_010`; add to L7 behavior and interaction packages.
- Open decisions: process/system owner; RACI; exact schemas; role catalogue; retention/legal hold; incident and exercise taxonomy; UI accessibility; audit trust anchor/key custody; operational support; service boundary and resource profile.
- Approval: none recorded; draft only.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L7_010_Internal_Architecture`
- Component type references: `AAR_C01`, `AAR_C02`, `AAR_C03`, `AAR_C04`, `AAR_C05`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `c01` / `AAR_C01` | `c02` / `AAR_C02` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `c02` / `AAR_C02` | `c03` / `AAR_C03` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `c03` / `AAR_C03` | `c04` / `AAR_C04` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `c04` / `AAR_C04` | `c05` / `AAR_C05` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

Each connector binds the component responsibilities described in this module's functional decomposition to explicit SysML producer and consumer ports.

### 14.2 Canonical artifact contract

- Producer: `KAFIL_DataProductOutputPort`; consumer: `KAFIL_DataProductInputPort`.
- Envelope: `KAFILDataEnvelope` with `envelopeId`, `schemaVersion`, `payloadReference`, `classification`, `purpose`, `correlationId` and `provenanceReference`.
- Domain payload schema is owned by the parent system and must be bound to the canonical schema catalogue before implementation.
- The envelope is not an authorization token; identity, operation authorization and purpose checks remain governed dependencies.

### 14.3 Transaction, state and recovery semantics

Each hand-off is a versioned artifact boundary, not shared mutable state. The producer commits its owned artifact and publication intent atomically where an outbox is used; consumers deduplicate by stable envelope/correlation identity and record the consumed version. Failed validation is quarantined or rejected with a reason reference. Transient failure permits bounded retry; replay must be idempotent. Unknown authority, stale policy, integrity mismatch or missing provenance transitions to `HOLD`, never `PUBLISHED`.

### 14.4 Security and quality controls

- Least-privilege identity and purpose-bound authorization at ingress and privileged operations.
- Classification and minimization before downstream propagation.
- Immutable provenance references and reproducible component/method versions.
- Correlated audit/telemetry with payload redaction and bounded retention.
- Schema compatibility, temporal validity, data quality and uncertainty checks.
- Human approval where required by the parent system or module gate.

### 14.5 Verification obligations

| Test family | Expected evidence | Status |
|---|---|---|
| Connector integrity | All 4 connectors resolve to typed producer/consumer ports | NOT_RUN |
| Contract compatibility | Envelope/schema version and payload semantics validated | NOT_RUN |
| Authorization and purpose | Deny, expiry and cross-scope tests block processing | NOT_RUN |
| Data quality and lineage | Missing, stale, conflicting or unprovenanced input held/quarantined | NOT_RUN |
| Recovery | Duplicate delivery, retry, restart and replay produce no duplicate effect | NOT_RUN |
| Audit and human control | Correlated evidence, reviewer and approval reference retained | NOT_RUN |

Technology remains `NOT_SELECTED`; no runtime, broker, database, framework, API route or deployment unit is approved by this logical design.

