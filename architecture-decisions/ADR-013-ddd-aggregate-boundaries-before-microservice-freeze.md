# ADR-013 — Approve Aggregate Ownership Before Freezing Microservice Boundaries

- Status: PROPOSED — SYSTEM OWNER / DOMAIN OWNER REVIEW REQUIRED
- Date: 2026-12-29
- Context: KAFIL has 38 candidate service families and seven proposed DDD bounded-context candidates. Candidate operating profiles show service owners and operational owners are TBD, and multiple service profiles still lack aggregate-root candidates.
- Decision proposal: Treat the 38 entries as candidate service families, not approved deployable microservices. Freeze a service boundary only after one accountable service owner, one operational owner, aggregate roots, authoritative write ownership, invariants, transaction boundary, event publisher, security boundary and operational profile are approved.
- Rule: A functional module is not automatically a microservice. A bounded context may contain multiple modules and can deploy as one or more runtime units only where ownership, scaling, failure isolation and transaction semantics justify it.
- Consequences: Do not create a one-module/one-service topology by default. Do not split an aggregate across independently writable services. Service decomposition decisions are recorded as ACCEPT, REJECT, SPLIT, MERGE or DEFER with evidence.
- Alternatives considered: (A) one service per module; rejected as premature and likely to over-fragment. (B) large layer monoliths; rejected as a default because domain ownership and independent release needs differ. Actual deployment unit count remains unselected.
- Verification: DDD consistency lint, aggregate writer uniqueness, dependency graph, provider/consumer contracts and service SLO/operations ownership.
- Approval: TBD. Candidate boundary only.