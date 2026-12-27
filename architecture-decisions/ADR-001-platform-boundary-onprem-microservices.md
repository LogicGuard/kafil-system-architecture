# ADR-001 — Platform Boundary, On-Premises Deployment, Microservices

- Status: Accepted
- Decision date: 2026-12-27
- Decision owner: KAFIL project owner
- Supersedes: None

## Context

KAFIL is being engineered as an integrated platform rather than as a single application or an isolated subsystem. The platform must have a defined system boundary, independently managed software components, and a deployment model under the project owner's control.

## Decision

1. System boundary is the KAFIL platform.
2. Deployment baseline is on-premises.
3. Software architecture style is microservices.
4. Functional decomposition remains L1–L7.
5. F0 is a horizontal common data fabric, not an eighth functional layer.

## Consequences

- External actors, external systems, trust boundaries, and platform interfaces must be explicitly modeled.
- Microservice boundaries are not assumed to be identical to functional modules or functional layers.
- Data ownership, bounded contexts, independent deployability, and operational responsibility determine service decomposition.
- Cloud-specific technologies appearing in source material remain recorded as alternatives or source references; they do not override the on-premises baseline.
- On-premises infrastructure options remain subject to a later decision record.

## Verification

Architecture review confirms that context, logical, deployment, and SysML models consistently implement these decisions.
