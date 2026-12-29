# KAFIL-MOD-L4-008 — Decision Recording

- Canonical module ID: `KAFIL-MOD-L4-008`
- Original source ID: `M4-F`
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
| Name | Decision Recording |
| Mission | ثبت تصمیمات و تاریخچه ممیزی |
| Algorithm/stack | Immutable WORM Audit Log |
| Target | Sync Write (source label; unverified) |

Source conflicts remain in `traceability/module-source-discrepancies.csv`. Source target is not a verified SLO. Source algorithm is a candidate, not mandated technology.

## 2. Purpose and boundary

Maintain an immutable, versioned decision record and history bound to exact case, option set, criteria, human disposition, authority and evidence. Source I/O details are absent; proposed envelopes require owner validation.

No mutable admin path or silent deletion. Apply purpose, retention, legal hold and least-privilege access. Record only decision metadata and necessary evidence references; avoid duplicating sensitive payloads.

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
| `DREC-C01` — Decision Record Intake | Validate required fields, object digest, signer and policy/authority receipts. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `DREC-C02` — Canonical Record Serializer | Produce canonical, versioned representation with stable identifier and digest. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `DREC-C03` — Append-Only Persistence Adapter | Append signed decision record and prevent in-place mutation. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `DREC-C04` — Integrity Verification & Timestamp Adapter | Verify digest chains, signer, time source and checkpoint continuity. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |
| `DREC-C05` — Controlled Retrieval & Export | Provide authorized read/export with reason, scope and audit reference. | Component-owned versioned state only. | Invalid, stale or incomplete input => HOLD/INDETERMINATE. |

## 5. Inputs and outputs

**Source input labels**
- No input contract is present in the enriched source. Engineering-derived input envelope: authorized decision case, aggregate evidence references, option/metric records, criteria and policy/authority receipts.

**Source output labels**
- No output contract is present in the enriched source. Engineering-derived output envelope: versioned review product, calculation/explanation trace, uncertainty and human disposition reference where applicable.

All inputs/outputs must carry stable IDs, version/digest, owner, schema, source lineage, observation time, purpose, classification, quality and uncertainty. Derived envelopes are not source facts.

## 6. Processing design

Use append-only event/record semantics with WORM-capable storage as a candidate requirement, not a selected product. Corrections are new linked records; never overwrite history. Separate business decision record ownership from platform audit transport owned by SYS-PLT-006.

The source implementation stack remains a design reference only. Select concrete algorithms after reproducibility, applicability, fairness, robustness and performance evaluation against approved datasets. All criteria/weights are versioned and visible.

## 7. Data model and state

- Candidate records: `KAFIL-MOD-L4-008-Case`, `KAFIL-MOD-L4-008-Run`, `KAFIL-MOD-L4-008-Result`, `KAFIL-MOD-L4-008-EvidenceRef`, `KAFIL-MOD-L4-008-ReviewDisposition`.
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
- No mutable admin path or silent deletion. Apply purpose, retention, legal hold and least-privilege access. Record only decision metadata and necessary evidence references; avoid duplicating sensitive payloads.

## 10. Resource and deployment profile

On-premises logical service intent; CPU/RAM/storage/latency are TBD until representative workload measurements. Source target `Sync Write (source label; unverified)` is not accepted as a production objective. No database, WORM product, web framework, frontend toolkit, API gateway or deployment unit is selected here. UI and calculation workloads are separated where independent scaling/security boundaries justify it.

## 11. Verification

| Test | Objective | Acceptance evidence | Status |
|---|---|---|---|
| KAFIL-MOD-L4-008-VV-01 | Source/gate and purpose enforcement | Negative policy tests; no protected action on deny | NOT_RUN |
| KAFIL-MOD-L4-008-VV-02 | Input contract/data quality | Schema, provenance, units and version tests | NOT_RUN |
| KAFIL-MOD-L4-008-VV-03 | Calculation/interaction correctness | Golden cases and independent calculation review | NOT_RUN |
| KAFIL-MOD-L4-008-VV-04 | Sensitivity/explainability | Weight/model drift and missingness tests; limitations visible | NOT_RUN |
| KAFIL-MOD-L4-008-VV-05 | Human authority | Self-approval, replay, stale digest and invalid signer tests | NOT_RUN |
| KAFIL-MOD-L4-008-VV-06 | Failure/recovery | Outbox retry, timeout, restore and immutable-history checks | NOT_RUN |

## 12. Traceability and open decisions

- Parent system: `KAFIL-SYS-DOM-004`; candidate service mapping is recorded in `module-catalog/module-internal-design-register.csv`.
- Source I/O status: `NOT_PRESENT_IN_LEGACY_ARCHITECTURE_SOURCE`; source conflicts: none indexed.
- Candidate engineering requirement: `KAFIL-ENGREQ-L4-008-01`; reconcile with canonical requirements before acceptance.
- SysML trace: `KAFIL_KAFIL_MOD_L4_008` to be added to L4 behaviour/structure package.
- Open: criterion owner, weight policy, accepted source conflict, data classes, schema, RACI, UI accessibility, retention, performance workload, reviewer acceptance.
- Approval: none recorded; design is a draft only.
