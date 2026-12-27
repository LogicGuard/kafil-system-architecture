# ADR-007 — Bounded Offline Operation and Signed Policy Lease

- Status: Proposed
- Date: 2026-12-27

## Decision proposal

An Edge node may continue only pre-approved local processing during disconnection while:
- node identity and local integrity remain valid;
- signed policy bundle is within its scope and validity interval;
- model version remains centrally approved, compatible and valid;
- local clock confidence is acceptable;
- local resource/queue quotas remain within the site profile.

An Edge node must not:
- extend the policy or model lease;
- change source, purpose, output or transfer scope;
- create a new authorization or consequential decision;
- promote or replace a model with an unapproved artifact;
- bypass expired/revoked trust state.

On lease expiry, model revocation, untrusted clock or integrity failure, the node suspends protected processing or enters an explicitly approved safe fallback and records the condition.

## Alternatives considered

- Unlimited local autonomy: rejected due policy drift and authority divergence.
- Stop all workloads on every short link interruption: overly restrictive for approved local analytics.
- Bounded signed policy/model lease: proposed balance.

## Required design details

- Maximum offline lease per site profile.
- Cache/revocation freshness policy.
- Trusted time and clock uncertainty handling.
- Safe fallback workload catalogue.
- Queue and storage limits.
- Reconnection/re-attestation acceptance criteria.

All numerical lease and timeout values remain TBD until risk and outage requirements are approved.
