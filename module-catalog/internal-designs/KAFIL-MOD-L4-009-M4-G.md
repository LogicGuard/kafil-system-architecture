# KAFIL-MOD-L4-009 — Human-Machine Interface

- Canonical module ID: `KAFIL-MOD-L4-009`
- Original source ID: `M4-G`
- Layer: L4
- Parent system: `KAFIL-SYS-DOM-004`
- Candidate service: as recorded in the module register (proposed, not approved)
- Implementation gate: `ALLOWED_WITH_GUARDS`
- Status: **PROPOSED_INTERNAL_DESIGN_DRAFT — REVIEW REQUIRED**
- Source: `module-catalog/69-module-source-catalog.json`; enriched I/O detail: `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`
- Source conflict fields: none indexed

## 1. Source provenance

| Field | Source-preserved value |
|---|---|
| Name | Human-Machine Interface |
| Mission | رابط انسان-ماشین و دروازه HITL |
| Algorithm/stack | React TS + Command Sign-off |
| Target | < 100ms (source target; unverified) |

Source conflicts remain in `traceability/module-source-discrepancies.csv`. Source target is not a verified SLO. Source algorithm is a candidate, not mandated technology.

## 2. Purpose and boundary

Provide a review-centred human interface for examining evidence, alternatives, uncertainty and governance obligations, then capture explicit human approve/reject/defer/hold decisions. No command executes an external action.

Human-in-the-loop is mandatory. No hidden default approval, bulk auto-sign, delegated self-approval or direct operational dispatch. Accessibility, session protection, timeout and anti-CSRF/replay controls are required.

The module cannot expand the parent service's gate. It is a decision-support component only; all consequential decisions remain human-authorized and version-bound.

## 3. Functional decomposition

| Function | Responsibility | Input | Output | Acceptance guard |
|---|---|---|---|---|
| F01 | Intake and validate authorized case/version. | Decision case + policy receipt | Validated immutable context | Unknown purpose, identity or source => HOLD. |
| F02 | Normalize options/criteria/metrics as applicable. | Explicit option/criterion version | Comparison-ready records | Missing units/weight or conflicting versions => INDETERMINATE. |
| F03 | Run analysis, review or interaction specified below. | Pinned method/version | Candidate result / human interaction | Reproducible and auditable. |
| F04 | Explain uncertainty and trace material claims. | Candidate result + evidence | Review package | No unsupported or hidden score. |
| F05 | Capture human disposition and publish immutable record. | Exact package digest | Signed human disposition or HOLD | No automatic approval or external actuation. |

## 4. Internal component architecture

| Component | Responsibility | State | Failure behaviour |
|---|---|---|---|
| `HMI-C01` — Role-Aware Workspace Shell | Render authorized cases and role-specific views with accessible navigation. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `HMI-C02` — Evidence & Model Explanation Viewer | Present provenance, assumptions, uncertainty, caveats and source freshness. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `HMI-C03` — Option Comparison Workspace | Expose trade-offs, filters, non-dominated options and sensitivity views. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `HMI-C04` — Human Sign-Off Capture | Require explicit action, rationale, confirmation and strong re-authentication for approvals. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `HMI-C05` — Workflow & Audit Client | Submit decision disposition to SYS-DOM-007 and SYS-PLT-001 with exact digest. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |

## 5. Inputs and outputs

**Source input labels**
- No input contract is present in the enriched source. Engineering-derived input envelope: authorized decision case, aggregate evidence references, option/metric records, criteria and policy/authority receipts.

**Source output labels**
- No output contract is present in the enriched source. Engineering-derived output envelope: versioned review product, calculation/explanation trace, uncertainty and human disposition reference where applicable.

All inputs/outputs must carry stable IDs, version/digest, owner, schema, source lineage, observation time, purpose, classification, quality and uncertainty. Derived envelopes are not source facts.

## 6. Processing design

Client rendering is not trusted enforcement. The backend rechecks identity, authority, purpose, policy and version. Approval uses challenge/confirmation and exact content digest. UI latency target must be split into client render, API response and end-to-end interaction SLI.

The source implementation stack remains a design reference only. Select concrete algorithms after reproducibility, applicability, fairness, robustness and performance evaluation against approved datasets. All criteria/weights are versioned and visible.

## 7. Data model and state

- Candidate records: `KAFIL-MOD-L4-009-Case`, `KAFIL-MOD-L4-009-Run`, `KAFIL-MOD-L4-009-Result`, `KAFIL-MOD-L4-009-EvidenceRef`, `KAFIL-MOD-L4-009-ReviewDisposition`.
- States: `DRAFT → VALIDATED → AUTHORIZED → PROCESSING / IN_REVIEW → COMPLETED`, with `HELD`, `REJECTED`, `INDETERMINATE`, `CANCELLED` and `FAILED` as explicit outcomes.
- Invariants: exact option/criteria/model digest bound to every result; no silent normalization; no hidden default weights; reviewer and requester are separated; every change is append-only.
- Idempotency: stable case and disposition idempotency keys.
- Consistency: local aggregate transaction; durable outbox for external publication; no cross-service DB writes.
- Retention: governed by SYS-PLT-003 and accountable owner; record only evidence references unless payload retention is approved.

## 8. Interfaces and dependencies

| Interface | Producer | Consumer | Contract | Transport | Authorization | Error / recovery |
|---|---|---|---|---|---|---|
| IF-01 | SYS-DOM-003/005 or parent case | Module | DecisionCase/OptionSet refs | NOT_SELECTED | Identity + purpose + product read grant | Stale digest => HOLD. |
| IF-02 | Criteria/Method registry | Module | Versioned criteria/method | NOT_SELECTED | Owner-approved version only | Missing definition => INDETERMINATE. |
| IF-03 | Module | SYS-DOM-004 reviewer workspace | ReviewPackageRef | NOT_SELECTED | Exact case scope and reviewer role | Durable retry; no state change on publish failure. |
| IF-04 | Human reviewer | SYS-DOM-007 / SYS-PLT-001 | HumanDecisionDisposition | NOT_SELECTED | Re-authentication, separation of duties, signed digest | Invalid signer/digest => reject. |

Dependencies: `KAFIL-SYS-DOM-004`; SYS-PLT-001 F0; SYS-PLT-002 identity/authorization; SYS-PLT-003 policy/privacy; SYS-PLT-006 audit transport and runtime. SYS-PLT-004 applies when a governed model is used. Protocols and schema versions remain unselected.

## 9. Security, privacy and human oversight

- Purpose and classification checked on every read, evaluation, display and publication boundary.
- Explicit role and decision authority; requester cannot approve own case where policy requires independence.
- No user-interface control bypasses backend policy or writes external actions.
- Audit contains actor, authority, exact digest, decision, rationale and correlation; sensitive payloads are minimized.
- Fail closed to HOLD when identity, version, criteria, evidence or policy is missing/stale.
- Human-in-the-loop is mandatory. No hidden default approval, bulk auto-sign, delegated self-approval or direct operational dispatch. Accessibility, session protection, timeout and anti-CSRF/replay controls are required.

## 10. Resource and deployment profile

On-premises logical service intent; CPU/RAM/storage/latency are TBD until representative workload measurements. Source target `< 100ms (source target; unverified)` is not accepted as a production objective. No database, WORM product, web framework, frontend toolkit, API gateway or deployment unit is selected here. UI and calculation workloads are separated where independent scaling/security boundaries justify it.

## 11. Verification

| Test | Objective | Acceptance evidence | Status |
|---|---|---|---|
| KAFIL-MOD-L4-009-VV-01 | Source/gate and purpose enforcement | Negative policy tests; no protected action on deny | NOT_RUN |
| KAFIL-MOD-L4-009-VV-02 | Input contract/data quality | Schema, provenance, units and version tests | NOT_RUN |
| KAFIL-MOD-L4-009-VV-03 | Calculation/interaction correctness | Golden cases and independent calculation review | NOT_RUN |
| KAFIL-MOD-L4-009-VV-04 | Sensitivity/explainability | Weight/model drift and missingness tests; limitations visible | NOT_RUN |
| KAFIL-MOD-L4-009-VV-05 | Human authority | Self-approval, replay, stale digest and invalid signer tests | NOT_RUN |
| KAFIL-MOD-L4-009-VV-06 | Failure/recovery | Outbox retry, timeout, restore and immutable-history checks | NOT_RUN |

## 12. Traceability and open decisions

- Parent system: `KAFIL-SYS-DOM-004`; candidate service mapping is recorded in `module-catalog/module-internal-design-register.csv`.
- Source I/O status: `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`; source conflicts: none indexed.
- Candidate engineering requirement: `KAFIL-ENGREQ-L4-009-01`; reconcile with canonical requirements before acceptance.
- SysML trace: `KAFIL_KAFIL_MOD_L4_009` to be added to L4 behaviour/structure package.
- Open: criterion owner, weight policy, accepted source conflict, data classes, schema, RACI, UI accessibility, retention, performance workload, reviewer acceptance.
- Approval: none recorded; design is a draft only.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L4_009_Internal_Architecture`
- Component type references: `HMI_C01`, `HMI_C02`, `HMI_C03`, `HMI_C04`, `HMI_C05`
- Explicit typed internal connectors: 4
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `c01` / `HMI_C01` | `c02` / `HMI_C02` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `c02` / `HMI_C02` | `c03` / `HMI_C03` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `c03` / `HMI_C03` | `c04` / `HMI_C04` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `c04` / `HMI_C04` | `c05` / `HMI_C05` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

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

