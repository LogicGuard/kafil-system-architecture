# ADR-014 — Decision Service Boundary Split and Governed Multi-Criteria Evaluation

- Status: Proposed — pending BC-DEC domain-owner, security/privacy and System Owner acceptance
- Date: 2026-12-27
- Decision class: Domain / application / decision-support

## Context

The former DEC-02 candidate grouped two restricted modules (M5 and M4-A) with guarded analytical modules (M4-B, M4-C and M4-E). The complete mixed-gate service could not be treated as deployable, and guarded module drafts could not authorize option/course-of-action generation within that restricted boundary.

The source catalogue records M5 as an S-Counter / constraint-satisfaction and LLM module with a restricted redesign gate, and M4-A as a COA Generator with a restricted redesign gate. M4-B (MCDM Engine), M4-C (DSI Calculator) and M4-E (Risk Assessment) are marked ALLOWED_WITH_GUARDS.

## Proposed decision

1. Retain DEC-02 as a restricted source-trace placeholder for M5 and M4-A only. It has no aggregate, operational data product, endpoint, event producer, consumer, runtime or Edge allocation.
2. Create DEC-05 — Governed Multi-Criteria Option Evaluation — for M4-B, M4-C and M4-E only.
3. DEC-05 accepts a separately supplied lawful enterprise/compliance/infrastructure-resilience option set. It may evaluate options against declared criteria, weights, constraints, evidence, uncertainty and method version.
4. DEC-05 output is an advisory OptionEvaluationScorecard data product with traceable criteria/weight provenance, sensitivity analysis, uncertainty and review status. It is not an authoritative decision and cannot approve, select, execute or actuate an option.
5. The existing logical event OptionsEvaluated is assigned as a candidate output of DEC-05 and a candidate input to DEC-03. It is not yet a live event contract, AsyncAPI channel or deployed publisher.
6. DEC-03's candidate dependency moves from DEC-02 to DEC-05. No consumer may infer that DEC-02 is an operational producer or that DEC-05 can create operational courses of action.
7. Do not assign new event names. Input schemas, option-set authority, criteria ontology, API contracts, product classification, retention and failure semantics remain TBD.

## Safety and authorization constraints

- Only options supplied through an independently authorized, purpose-bound source contract may be evaluated.
- Exclude coercive, lethal, kinetic, cyber-offensive, person-targeting, sanctions-evasion, concealment and other unlawful or harmful option classes.
- Evaluation results are advisory, carry uncertainty/limitations and require authorized human review.
- No model confidence, rank, timeout or workflow state can substitute for human approval.
- The service has no external action execution or actuation capability.

## Consequences

- Candidate service catalogue grows from 35 to 38 services; 68 source modules remain mapped and M7-D remains excluded from operational service decomposition.
- DEC-02 is no longer an operational candidate and remains restricted source trace only.
- DEC-05 is a guarded read-model/data-product candidate with no approved owner, deployed runtime, SLO, persistence selection or live contract.
- The module gates are preserved without relaxation.
- The legacy source claim for M5/M4-A is retained for traceability; it does not define an accepted service boundary.

## Acceptance criteria

Acceptance requires:
- BC-DEC and security/privacy review of source and option-set authority;
- approved option-set schema and provenance;
- criteria/weight ontology, sensitivity and uncertainty requirements;
- prohibited-option class and purpose policy enforcement;
- human review and approval binding to exact option-set/result versions;
- retention, audit, failure, replay and compatibility behavior;
- owner, SLO/recovery, tests and agreement across DDD, OpenAPI/AsyncAPI, SysML, Edge and traceability.
