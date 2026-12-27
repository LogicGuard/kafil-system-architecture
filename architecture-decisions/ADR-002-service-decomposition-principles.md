# ADR-002 — Microservice Decomposition Principles

- Status: Accepted principles / candidate boundaries remain proposed
- Decision date: 2026-12-27
- Supersedes: None

## Context

The source catalogue contains 69 functional modules across L1–L7. Treating every module as a deployable service would create unnecessary distributed-system overhead and would confuse functional decomposition with application architecture.

## Decision

1. Preserve all 69 module records as functional capabilities.
2. Decompose runtime services by bounded context, data ownership, transaction boundary, independent change cadence, scaling profile, security boundary and operations.
3. Maintain candidate service families separately from approved deployable services.
4. Keep F0 as horizontal platform capabilities; do not make it the owner of all domain records.
5. The module-to-service crosswalk is a proposal and must be reviewed before implementation.

## Consequences

- 25 candidate service families cover 68 source modules.
- L7/M7-D remains in the source catalogue but is excluded from operational service decomposition.
- Eight F0 cross-cutting service candidates are tracked separately.
- No candidate service has an approved technology, API path, topic name, replica count or owning team yet.

## Acceptance criteria

A service boundary can be accepted only when its domain owner, authoritative write model, APIs/events, security policy, SLO, deployment profile, data lifecycle and operational owner are documented.
