# ADR-015 — Human-Governed and Authorized Defensive Exercise Service Boundaries

- Status: Proposed — pending BC-OPS domain-owner, security/privacy and System Owner acceptance
- Date: 2026-12-27
- Decision class: Domain / workflow / defensive assurance

## Context

The former OPS-01 candidate grouped restricted M7-A/M7-C with guarded human-governed M7-F and authorized defensive-only M9. A workflow or service gate cannot make the restricted source modules operationally permissible, and it cannot expand defensive authorization beyond the exact owned or written-authorized scope.

The source catalogue classifies:
- M7-A (Mosaic C2 Engine) as RESTRICTED_REDESIGN, with a boundary limited to governed workflow/status/approval and no autonomous operational command execution.
- M7-C (Second-Order Engine) as RESTRICTED_REDESIGN, with a boundary limited to high-level non-operational stakeholder-perspective scenario analysis.
- M7-F (Team Coordination) as GUARDED_HUMAN_GOVERNED, requiring human authorization, bounded state transitions, audit, HOLD/STOP and separation of duties.
- M9 (S-Red) as AUTHORIZED_DEFENSIVE_ONLY, limited to authorized tabletop exercises and defensive validation in controlled environments.

## Proposed decision

1. Retain OPS-01 as a restricted source-trace placeholder for M7-A and M7-C only. It has no operational workflow engine, endpoint, data model, event producer, consumer, runtime or Edge allocation.
2. Create OPS-06 — Human-Governed Team Exercise Coordination — for M7-F. Its candidate aggregate root is TeamExerciseSession.
3. OPS-06 coordinates explicitly authorized tabletop and resilience exercises across designated human teams. Membership, roles, approvals, state transitions and exercise completion are human-authorized and audited.
4. HOLD requires authenticated human revalidation before resume; STOP is terminal. Separation of duties, immutable audit and approval binding to the exact exercise charter/version are mandatory. OPS-06 has no autonomous external command-execution or actuation capability.
5. Create OPS-07 — Authorized Defensive Exercise Validation — for M9. Its candidate read-only data product is ExerciseValidationReport.
6. OPS-07 is limited to tabletop/defensive assurance in controlled environments, for systems owned by the operator or explicitly authorized in writing. Its output is remediation-oriented and carries scope evidence, source evidence, limitations and review status.
7. OPS-07 excludes exploit execution, stealth, persistence, weaponization, third-party reconnaissance, autonomous response and unauthorized testing.
8. The existing logical event ExerciseCompleted is assigned as a candidate output of OPS-06 and a candidate input to OPS-07/OPS-03/OPS-04. It is not a live contract, AsyncAPI channel or deployed publisher.
9. Generic WorkflowStateChanged remains held as a candidate event associated with restricted OPS-01. OPS-06 does not inherit generic workflow authority merely because it owns a bounded exercise-session lifecycle.
10. No new event names are added. Participant, role, authorization, charter, evidence, report and audit schemas remain TBD.

## Consequences

- Candidate service catalogue grows from 35 to 38 service families; 68 source modules remain mapped and M7-D remains excluded from operational service decomposition.
- OPS-01 is restricted source trace only; OPS-06 and OPS-07 are separate candidates with distinct gates and responsibilities.
- The generic WorkflowStateChanged producer/consumer path has no authorized producer in this baseline.
- ExerciseCompleted is only a candidate OPS-06 event; there is no broker, contract or deployed workflow.
- No source module gate is relaxed and no event path creates operational command authority.

## Acceptance criteria

Acceptance requires:
- precise exercise charter and asset-scope authority, including written authorization evidence for OPS-07;
- identity/role and separation-of-duties model;
- human approval, HOLD, STOP, resume and terminal-state tests;
- immutable session record, audit/evidence chain and retention policy;
- defensive-only test methods, controlled environment and remediation report schema;
- provider/consumer contract and event compatibility review;
- owner, SLO/recovery, tests and agreement across DDD, SysML, Edge, policy and traceability.
