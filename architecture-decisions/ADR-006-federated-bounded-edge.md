# ADR-006 — Federated Bounded Edge Architecture

- Status: Proposed
- Date: 2026-12-27
- Parent: KAFIL platform / on-premises deployment baseline
- Related: KAFIL-ARCH-EDGE-0001, KAFIL-TRADE-EDGE-0001

## Context

KAFIL requires the ability to process approved data and run selected analytical inference at organization-controlled sites where connectivity may be intermittent. Fully centralized processing may introduce avoidable transfer and latency dependencies. Fully autonomous local platforms would duplicate domain ownership and create policy/consistency risks.

## Decision proposal

Adopt a federated bounded Edge model:
1. Central on-prem KAFIL remains authoritative for identity trust, policy, model approval, domain write models, decision governance, fleet inventory and audit.
2. Edge nodes perform only selected local ingestion, minimization, feature processing, approved inference, local buffering and telemetry.
3. Edge operating scope is determined by a signed, centrally issued, node/site-bound policy bundle.
4. Edge outputs are advisory data products with provenance, model version, uncertainty and policy references.
5. Disconnected operation is bounded by the last valid policy/model lease.
6. Edge nodes cannot author policy, promote models, approve decisions or broaden authority.
7. Every site is separately enrolled, attested, monitored, quarantinable and retireable.

## Alternatives considered

- Central-only: valid for sites without local compute/outage requirements.
- Federated bounded Edge: recommended balance of continuity, data minimization and central governance.
- Fully distributed autonomous sites: deferred / not selected due data, authority, security and operations complexity.

## Consequences

Positive:
- reduces unnecessary raw-data transport;
- supports bounded local continuity;
- enables staged expansion by site profile;
- preserves central authority and domain write ownership.

Negative:
- increases fleet/device lifecycle and support requirements;
- requires policy leases, secure updates, local storage and synchronization controls;
- requires site-specific capacity and V&V evidence.

## Acceptance criteria

ADR may be accepted after:
- site profiles and stakeholders are confirmed;
- Edge data classes and egress policy are approved;
- node identity and attestation design is selected;
- offline lease and stale-policy behaviour is verified;
- capacity, recovery and operations are accepted;
- 16 Edge-derived requirements are allocated and testable.
