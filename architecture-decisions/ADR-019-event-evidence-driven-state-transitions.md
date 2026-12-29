# ADR-019 — Evidence-Driven State Transitions and Explicit Edge Trust States

- Status: PROPOSED — SYSTEM OWNER / SECURITY OWNER REVIEW REQUIRED
- Date: 2026-12-29

## Context

The earlier SysML state-machine draft represented authentication, policy, evidence, human approval and offline trust as independent Boolean inputs. This obscured the authority and evidence behind a state transition and caused the pinned MontiCore implementation to reject expressions whose result was not a primitive boolean.

More importantly, a raw Boolean value is not a sufficient trust artifact. A state transition that changes a security or governance state must be driven by a verifiable decision/evidence record.

## Proposed decision

1. State machines consume typed, validated decision events rather than raw Boolean flags.
2. Event payloads carry principal/authority references, policy decision references, evidence digests, validity windows and audit correlation.
3. Event producers are the authoritative policy, identity, attestation, evidence-quality or human-approval authorities.
4. Consumers must verify event integrity, authority, scope, validity and replay protection before applying a transition.
5. The event names communicate validated outcomes, not merely receipt of an untrusted request.
6. State-machine transitions remain fail-closed when decision evidence is missing, invalid, expired or out of scope.

## Edge lifecycle refinement

The Edge node lifecycle distinguishes:
- Registered / Provisioning / Enrolled / Attested / Qualified;
- ReleaseStaged / Active / Rollback;
- Degraded / Disconnected / OfflineSafeMode / Rejoining;
- Quarantined / Maintenance / Revoked / Retired.

OfflineSafeMode permits only previously authorized cached workloads. It does not permit policy expansion, lease extension, new source scope or model activation. Lease expiry or untrusted time causes quarantine. Rejoining requires a validated central channel, fresh attestation and integrity evidence, followed by an accepted synchronization receipt and renewed lease.

## Governed workflow refinement

Assessment, approval, implementation, review, resume, stop, option lifecycle and alert lifecycle transitions consume typed authorization or evidence disposition events. This keeps human approval, separation of duties and policy decisions explicit and auditable.

## Consequences

- Boolean guard inputs are removed from the relevant state machines.
- New event payloads require authoritative producer and schema definitions before activation.
- Logical state-machine models do not themselves issue authorizations or bypass runtime identity/policy enforcement.
- This ADR is proposed only. Security owner and System Owner approval are required before baseline acceptance.
