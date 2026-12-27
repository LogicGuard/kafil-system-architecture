# Behavioral Architecture — Governed Workflow State Models

- Document ID: `KAFIL-ARCH-BEH-0001`
- Version: 0.1.0
- Status: Source-aligned safe behavioral baseline; parser validation pending

## 1. Modeling scope

This package refines source behaviors BD1–BD10 into governed enterprise workflow semantics. State machines do not grant authority to carry out consequential actions. They represent controlled lifecycle, human review, policy checks, status publication, and safe stop behavior.

## 2. BD6 — Governed platform workflow state machine

Canonical states:
- IDLE
- ASSESSING
- DECIDING
- APPROVED
- IMPLEMENTING
- POST_IMPLEMENTATION_REVIEW
- HOLD
- STOPPED

Mandatory constraints:
1. Entry into DECIDING requires successful evidence-quality and policy checks.
2. Entry into APPROVED requires explicit human approval.
3. Entry into IMPLEMENTING requires authority, policy pass, and a recorded human approval.
4. Safety hold or system fault moves active work to HOLD.
5. HOLD cannot be exited by timeout, model output, retry loop, or autonomous process.
6. Only a separately authenticated human authorization can resume from HOLD, after the hold condition has cleared and policy is re-evaluated.
7. Human stop transitions to STOPPED and is terminal for that workflow instance.

The SysML model includes representative transitions for the core states. Additional transition coverage and liveness/deadlock analysis remain V&V work.

## 3. BD7 — Lawful option lifecycle

Source lifecycle terms are preserved in source snapshots. The safe canonical lifecycle is:
`DRAFT → EVALUATED → RECOMMENDED → APPROVED / REJECTED`
`APPROVED → IMPLEMENTATION_IN_PROGRESS → IMPLEMENTED → ARCHIVED`

- Evaluation requires policy validation.
- Approval/rejection requires an authorized human reviewer.
- The implementation state refers to lawful enterprise or resilience workflows, not coercive or harmful operations.
- HOLD can be resumed only by an authorized human after policy revalidation.

## 4. BD8 — Operational alert lifecycle

`RAISED → TRIAGED → ACTIVE / DISMISSED`
`ACTIVE → RESOLVED → CLOSED`
`RAISED → RESOLVED` is permitted for duplicate or auto-cleared service signals when an authorized responder records the resolution.

This lifecycle is limited to IT/service incidents, safety events, and lawful governance/compliance alerts. The source seven-level coercive escalation ladder is not carried into the operational state machine.

## 5. BD9 — Policy/doctrine evaluation

Only lawful policy, access-control, compliance and safety constraints are in scope. A failed policy gate blocks the protected workflow transition and records an auditable reason. The policy runtime cannot generate or authorize coercive, lethal, cyber-offensive, or targeting behavior.

## 6. BD10 — Human-machine teaming

The platform may observe, aggregate, analyze and recommend. The accountable human role supplies authority, contextual judgment, approval, rejection, override, hold or stop. Every consequential decision must capture the reviewed evidence, uncertainty, applicable policy result, actor/authority and audit reference.

## 7. Source behavior crosswalk

| Source ID | Source subject | Canonical treatment | Gate |
|---|---|---|---|
| BD1 | COA generation sequence | Recast as lawful option analysis and evaluation | RESTRICTED_REDESIGN |
| BD2 | Simulation run sequence | Reproducible, bounded simulation lifecycle | GUARDED_HIGH_LEVEL |
| BD3 | Decision recording sequence | Human approval and immutable decision record | ALLOWED_WITH_GUARDS |
| BD4 | Alert propagation | IT/service, safety and governance alerts | ALLOWED_WITH_GUARDS |
| BD5 | Seven-level escalation sequence | Source record retained; no operational coercive escalation model | EXCLUDE_OPERATIONAL_IMPLEMENTATION |
| BD6 | C2 state machine | Governed workflow lifecycle with HOLD/STOP and human-only resume | GUARDED_HUMAN_GOVERNED |
| BD7 | COA lifecycle | Lawful option lifecycle; implementation state is bounded to permitted use | RESTRICTED_REDESIGN |
| BD8 | Alert lifecycle | Operational alert lifecycle | ALLOWED_WITH_GUARDS |
| BD9 | Doctrine evaluation | Policy and compliance gate only | RESTRICTED_REDESIGN |
| BD10 | Human-machine teaming | Human authority, review, override, audit and stop | GUARDED_HUMAN_GOVERNED |

## 8. Verification obligations

- Every transition has a defined trigger and guard where required.
- Every state has a documented entry/exit condition and owner.
- No transition bypasses identity, authority, policy or human approval.
- HOLD cannot automatically resume.
- STOPPED is terminal.
- Illegal transitions are rejected and audited.
- Alert resolution requires an accountable owner/responder.
- State transitions are idempotent and correlated to event/audit identifiers.
