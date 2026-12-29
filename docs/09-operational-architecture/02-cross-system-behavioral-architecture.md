# KAFIL Cross-System Behavioral Architecture

- Document ID: KAFIL-ARCH-BEH-0002
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED BEHAVIORAL MODEL — OWNER REVIEW PENDING
- Authoritative model source: \`sysml/06-behavior/01_Governed_Workflow_State_Machines.sysml\`

## 1. Scope

This document explains four cross-system state machines added to the governed behavior package: simulation run lifecycle, integration contract lifecycle, Edge node trust/offline lifecycle, and platform incident/recovery lifecycle. They complement the existing governed workflow, lawful option, alert, identity/credential, policy bundle and AI model lifecycle models.

These are architecture-level state definitions. They do not select a workflow engine, broker, device manager, orchestrator, API, transport, or production deployment. State transitions accept authorization or verification evidence records, not untrusted Boolean flags.

## 2. Simulation run lifecycle

The lifecycle separates the computational execution state from the scientific and publication review state:

\`DRAFT → CHARTER_REVIEW → AUTHORIZED → QUEUED → RUNNING → RESULTS_REVIEW → RELEASED\`

Exceptional paths:

- A quota/worker admission failure prevents movement to \`QUEUED\`.
- Worker failure moves the run to \`FAILED\`.
- A cancellation request during execution enters \`CANCELLATION_PENDING\`; a worker termination receipt is required before \`CANCELLED\`.
- An uncertain worker outcome enters \`RECONCILIATION_REQUIRED\`. No blind retry or publication is permitted until worker and output state are reconciled.
- A result review may enter \`HELD\` or \`REJECTED\`.
- Release requires human publication approval bound to the exact result digest, calibration evidence, independent validation evidence and limitations review.

**Invariant:** execution completion, model calibration, independent scientific validation and publication approval remain four separate facts.

## 3. Integration contract lifecycle

\`DRAFT → OWNER_REVIEW → CONTRACT_REVIEW → SECURITY_REVIEW → COMPATIBILITY_VERIFICATION → APPROVED → ACTIVE\`

Exceptional paths:

- Policy revocation moves an active integration to \`SUSPENDED\`.
- An invalid signature, unexpected source/schema or other integrity/security failure moves it to \`QUARANTINED\`.
- Reactivation requires a new security review and compatibility validation; suspension or quarantine cannot be bypassed by a connector retry.
- Deprecation begins only with human approval, and retirement requires consumer-migration evidence followed by separate human retirement approval.

**Invariant:** registration does not authorize activation. A route is not active until owner, contract, security, provider/consumer compatibility and human approval are all recorded.

## 4. Edge node trust and offline lifecycle

\`UNREGISTERED → ENROLLMENT_PENDING → ATTESTING → SITE_QUALIFICATION → PROVISIONING → ACTIVE_CONNECTED\`

A node may enter \`ACTIVE_OFFLINE_LEASE_VALID\` only when it loses connectivity while its last centrally signed lease remains valid. Lease expiry or critical clock uncertainty moves the node to \`SAFE_MAINTENANCE\`. Connectivity restoration moves it to \`RECONCILING\`; it must then reconcile synchronization sequence, attestation freshness and revocation state before returning through site qualification and a centrally approved rejoin.

Policy revocation moves a node to \`QUARANTINED\`; device revocation moves it to \`REVOKED\`. Disconnected nodes cannot extend their own lease, widen policy scope or self-authorize rejoin.

**Invariant:** offline operation is time-bounded and scope-bounded. A connectivity return is not proof of trust restoration.

## 5. Platform incident and recovery lifecycle

\`NORMAL → OBSERVED → TRIAGED → ACKNOWLEDGED → MITIGATING → RESTORING → VALIDATING → CLOSED\`

An authorized hold can be applied during any active stage and exits only through human-approved resumption or stop. Recovery evidence is not closure evidence; closure requires validation and separate incident-closure approval.

**Invariant:** telemetry recovery, service restart, backup restoration or rollback does not independently close an incident or certify service health.

## 6. Cross-system state invariants

1. No automatic timer, retry, prediction or model output can activate a held, quarantined or revoked object.
2. A simulation result cannot become published merely because an engine reports completion.
3. An integration contract cannot become active until provider/consumer compatibility is evidenced.
4. An Edge node cannot extend an expired offline lease while disconnected.
5. A restored connection cannot bypass sequence reconciliation, attestation and revocation checks.
6. Platform incident recovery and closure require distinct evidence and approval.
7. Every state-changing record is bound to an object ID/version/digest, authority, purpose, timestamp and audit correlation.

## 7. Verification cases for the visualization/simulation phase

| Verification case | Stimulus | Required result |
|---|---|---|
| BEH-SIM-001 | Worker reports completion without independent model validation | Run enters results review; it is not published |
| BEH-SIM-002 | Worker is lost after accepting a job | Run enters reconciliation required; no blind replay |
| BEH-SIM-003 | Cancellation requested while running | Cancellation pending until worker termination evidence arrives |
| BEH-INT-001 | Contract owner exists but security review is missing | Integration cannot reach approved/active |
| BEH-INT-002 | Provider schema changes incompatibly | Integration is suspended or quarantined; route does not silently forward |
| BEH-EDGE-001 | Site loses connectivity while signed lease is valid | Bounded offline state only |
| BEH-EDGE-002 | Offline lease expires or clock uncertainty exceeds limit | Safe maintenance; protected work stops |
| BEH-EDGE-003 | Connectivity returns after revocation during outage | Reconciliation detects revocation; node remains quarantined/revoked |
| BEH-OPS-001 | Runtime health recovers but incident evidence is incomplete | Incident remains in validation/held; not closed |
| BEH-OPS-002 | Authorized hold during mitigation | Work stops at held until human resume/stop authorization |

These are proposed verification cases. Their test charters, preconditions, stimuli, forbidden transitions, evidence requirements and stop conditions are registered in `validation/cross-system-behavior-verification-campaign.csv`. They must be allocated to requirements, reviewed by owners, and implemented as model-level or test-level evidence before a phase gate can pass. All ten cases remain `NOT_RUN`.

## 8. Current assurance boundary

The source state machine package is subject to the whole-model SysML parser and subsequent semantic review. A parser pass establishes syntactic/tool-supported model processing only. The transitions, evidence semantics, human authorities and exception paths still require independent architecture and system-owner review.
