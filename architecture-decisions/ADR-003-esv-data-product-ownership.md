# ADR-003 — Entity-State Vector Data Product Ownership

- Status: Proposed — pending domain-owner decision
- Date: 2026-12-27

## Context

The source data architecture describes an Entity-State Vector (ESV) as a shared read-only kernel or published language. That description does not fully specify authoritative ownership, write semantics, versioning, or consumer contracts.

## Proposed decision

1. Fusion is the proposed owner of ESV snapshot construction and publication because it owns entity resolution and temporal fusion outputs.
2. ESV is a versioned immutable data product, not a shared writable database.
3. Consumers in Knowledge, Decision, Planning, Simulation and Operations access snapshots through governed APIs/events or materialized read projections.
4. Consumer contexts cannot mutate the published ESV record.
5. Every field must define semantics, type/domain, provenance, valid-time, confidence/quality, classification, purpose and access policy.
6. Schema changes require compatibility review, migration guidance and impact analysis.

## Consequences

- Avoids shared-kernel write contention and hidden cross-context coupling.
- Requires a data-product contract, ownership SLA, retention policy and versioning strategy.
- Fusion becomes accountable for schema stewardship and publication quality.
- The ESV owner decision remains open until explicit domain-owner acceptance.

## Alternatives considered

- Shared writable ESV database: rejected as it undermines bounded-context ownership.
- Each context maintains an unrelated ESV: rejected as it defeats interoperability.
- Governance-owned canonical ESV: possible alternative, but no source or owner decision supports it yet.

## Acceptance criteria

An accepted ESV design must define schema, field semantics, owner, API/event contracts, version compatibility, quality rules, access policy, retention and consumer behavior during stale/unavailable snapshots.
