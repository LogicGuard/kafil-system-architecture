# ADR-003 — Entity-State Vector Data Product Ownership

- Status: Proposed — pending domain-owner decision
- Date: 2026-12-27

## Context

The source data architecture describes an Entity-State Vector (ESV) as a shared read-only kernel or published language. That description does not fully specify authoritative ownership, write semantics, versioning, or consumer contracts.

## Proposed decision

1. No owner or producer is currently approved. The former reference to FUS-01 as candidate producer is withdrawn because M2-D/FUS-01 is RESTRICTED_REDESIGN and is now retained as a restricted source-trace placeholder only. FUS-06's GraphProjection product is not an ESV substitute and does not inherit ESV ownership.
2. ESV, if accepted, is a versioned immutable read-only data product, not a shared writable database. Its product owner, authoritative source model and publisher must be decided separately.
3. Consumers in Knowledge, Decision, Planning, Simulation and Operations access snapshots through governed APIs/events or materialized read projections.
4. Consumer contexts cannot mutate the published ESV record.
5. Every field must define semantics, type/domain, provenance, valid-time, confidence/quality, classification, purpose and access policy.
6. Schema changes require compatibility review, migration guidance and impact analysis.

## Consequences

- Avoids shared-kernel write contention and hidden cross-context coupling.
- Requires a data-product contract, ownership SLA, retention policy and versioning strategy.
- Schema stewardship and publication quality remain unassigned until ADR-003 is accepted; no bounded context or candidate service is currently granted this authority.
- The ESV owner and producer remain unassigned until explicit domain-owner and security/privacy acceptance.
- FUS-01 is not an eligible producer under the current restricted source-trace disposition.
- FUS-06 publishes a distinct aggregate GraphProjection candidate; no equivalence to Entity-State Snapshot/Vector is assumed.

## Alternatives considered

- Shared writable ESV database: rejected as it undermines bounded-context ownership.
- Each context maintains an unrelated ESV: rejected as it defeats interoperability.
- Governance-owned canonical ESV: possible alternative, but no source or owner decision supports it yet.
- Future eligible domain producer: possible only after a new service boundary, source authority, data model and purpose review are independently approved; no present service is nominated.

## Acceptance criteria

An accepted ESV design must define its owner, producer, canonical source authority, schema and field semantics, API/event contracts, version compatibility, quality rules, access policy, retention and consumer behavior during stale/unavailable snapshots. It must also prove that the producer is outside restricted source-trace-only scope and that ESV is not conflated with FUS-06 GraphProjection.
