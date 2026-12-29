# DDD Aggregate and Service-Write-Model Reconciliation

- Document ID: KAFIL-ARCH-DDD-RECON-0002
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED DOMAIN MODEL — OWNER ACCEPTANCE PENDING

## Reconciliation result

All 38 candidate service profiles now have an explicit write-model disposition:

| Disposition | Count | Meaning |
|---|---:|---|
| Existing or proposed aggregate root candidate | 24 | Candidate write model; still needs owner, invariant and transaction approval |
| Restricted/source-trace-only | 8 | No operational aggregate, endpoint, event or deployment |
| Read model/stateless/subordinate processor | 6 | No independent aggregate; uses upstream or parent ownership |

No aggregate has an accepted authoritative writer yet. The 24 roots remain candidates, not approvals. Actual accountable people remain TBD; the accountability register now includes proposed functional owner roles to support designation.

## Eight new candidate roots

| Bounded context | Service | Candidate root | Rationale |
|---|---|---|---|
| BC-COL | COL-03 | RegulatoryChangeRecord | Versioned source observation and review lifecycle |
| BC-COL | COL-04 | SalesChannelObservationSet | Governed aggregate observation product |
| BC-COL | COL-05 | TechnologyMarketObservationSet | Versioned technology/patent observation set |
| BC-COL | COL-06 | InfrastructureResilienceIndicatorSet | Versioned aggregate resilience indicator set |
| BC-FUS | FUS-07 | PaymentRailResilienceAssessment | Aggregate resilience assessment with evidence/assumptions |
| BC-KNW | KNW-04 | TheoryExtractionCase | Reproducible extraction case and reviewed result |
| BC-KNW | KNW-05 | ForecastRun | Versioned run with model/data/input and result lineage |
| BC-KNW | KNW-06 | DefensiveAssessmentCase | Authorized, owner-bounded defensive assessment lifecycle |

These are engineering-derived root candidates and must be challenged by domain owners; if lifecycle is stateless or product-only, collapse or reclassify before implementation.

## Six services with no independent write aggregate

- FUS-06 — rebuildable read projection.
- OPS-02 — stateless constraint evaluator; policy bundle authority remains SYS-PLT-003.
- OPS-03 — operator workspace/read model.
- DEC-03 — explanation artefact subordinate to DecisionCase.
- DEC-05 — evaluation run subordinate to DecisionCase.
- OPS-07 — defensive validation task subordinate to TeamExerciseSession.

## Restricted services

The eight source-trace-only services keep their gates and no operational aggregate. This classification does not create permission to implement any restricted capability.

## Ownership and acceptance checklist

For each of the 24 root candidates, the owning domain must approve:
1. one authoritative write owner;
2. aggregate invariants and consistency boundary;
3. transaction and lifecycle semantics;
4. event publication responsibility;
5. data classification, lineage, retention and legal-hold behavior;
6. owner/operations RACI, SLO workload and recovery objectives.

The 38-service accountability register names role proposals only; actual appointments remain NOT_APPOINTED.
