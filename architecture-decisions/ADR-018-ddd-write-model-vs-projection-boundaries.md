# ADR-018 — Distinguish DDD Aggregate Owners from Read Models and Stateless Services

- Status: PROPOSED — SYSTEM OWNER / DOMAIN OWNER REVIEW REQUIRED
- Date: 2026-12-29

## Context

The candidate service register contained 22 profiles without an aggregate-root reference. They did not represent one type of omission: restricted source-only capabilities, projections/stateless processors, and legitimate domain write models had been grouped together.

## Proposed decision

Every service candidate must declare one DDD disposition:
1. Proposed aggregate root(s), with one future accountable write owner per root.
2. Restricted/source-trace-only with no operational aggregate, endpoint, event or deployment.
3. Read-model/projection/stateless/subordinate processor with no independent write aggregate and an explicit upstream/parent owner.

The revised model classifies 24 proposed aggregate roots, 8 restricted source-trace-only services with no operational root, and 6 no-local-root services whose function is read-only, stateless or subordinate. This is a design classification, not an approval.

## New proposed roots requiring owner validation

- BC-COL: RegulatoryChangeRecord, SalesChannelObservationSet, TechnologyMarketObservationSet, InfrastructureResilienceIndicatorSet.
- BC-FUS: PaymentRailResilienceAssessment.
- BC-KNW: TheoryExtractionCase, ForecastRun, DefensiveAssessmentCase.

## Explicit no-local-root candidates

- FUS-06: rebuildable analytical projection.
- OPS-02: stateless evaluator; SYS-PLT-003 retains policy authoring and policy-bundle ownership.
- OPS-03: UI/read model only.
- DEC-03: explanation artifact subordinate to DecisionCase.
- DEC-05: option-evaluation run subordinate to DecisionCase.
- OPS-07: defensive-validation work package subordinate to TeamExerciseSession owned by OPS-06.

Restricted candidates remain source-trace only. Actual service/data/operations/security owners remain TBD; role proposals are not appointments.
