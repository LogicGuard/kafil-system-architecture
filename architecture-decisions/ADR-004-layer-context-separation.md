# ADR-004 — Separate Functional Layers from DDD Bounded Contexts

- Status: Accepted modeling principle; canonical context grouping remains proposed
- Date: 2026-12-27

## Context

KAFIL source material uses seven functional layers L1–L7 and more than one six-context DDD model. These dimensions group the system for different reasons and cannot be treated as equivalent.

## Decision

1. Preserve L1–L7 as the approved functional decomposition.
2. Model DDD bounded contexts separately from functional layers.
3. Preserve DA1 and DM1 source context lists as distinct source representations.
4. Maintain the seven-context candidate model as a proposal only until domain ownership and source recovery are complete.
5. Every context candidate must have ubiquitous language, aggregate boundaries, authoritative write model, published interfaces, policy boundary and operational owner before acceptance.

## Consequences

- A functional layer may span multiple contexts.
- A context may consume capabilities from multiple layers.
- A module can be allocated to a context without becoming an independent service.
- A deployable service can contain one or more cohesive modules, subject to ownership and change-boundary review.

## Acceptance criteria

The final context map must resolve DA1/DM1 differences, define data ownership and be reflected consistently in requirements, SysML, interface contracts and service boundaries.
