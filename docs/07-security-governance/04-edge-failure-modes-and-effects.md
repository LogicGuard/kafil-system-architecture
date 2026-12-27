# KAFIL Edge Failure Modes and Effects Analysis (FMEA)

- Register ID: `KAFIL-FMEA-EDGE-0001`
- Version: 0.1.0
- Status: Initial architecture FMEA; quantitative risk assessment pending

## 1. Method

This is an architecture-level failure-mode analysis. Severity/likelihood/detectability scores have not been fabricated. The qualitative risk labels are initial review priorities and require validation by Security, Operations, Data/Privacy and the System Owner.

## 2. Failure-mode register

| ID | Failure mode | Effect | Prevention / detection | Mitigation | Initial review priority |
|---|---|---|---|---|---|
| EDGE-FMEA-001 | Node credential stolen or cloned | Unauthorized node impersonation / data access | Duplicate identity detection, TPM-backed key where supported, attestation, revocation | Quarantine node, revoke identity, preserve audit, re-enroll | HIGH |
| EDGE-FMEA-002 | Policy bundle expired while disconnected | Node may process outside current authorization if expiry is ignored | Signed policy lease, trusted time, hard expiry, fail-closed protected operation | Suspend protected workload; record stale-state; reconnect for revalidation | HIGH |
| EDGE-FMEA-003 | Model artifact tampered or incompatible | Invalid or unsafe inference output | Digest/signature, model card, compatibility check, signed SBOM, staged activation | Reject artifact; retain last approved version if still valid; alert model owner | HIGH |
| EDGE-FMEA-004 | Central link partition | Loss of synchronization and central policy refresh | Bounded disconnected mode, local queue, signed policy lease | Continue only pre-approved local functions; no authority or policy expansion | HIGH |
| EDGE-FMEA-005 | Local queue saturation | Data loss or service outage if queue continues unbounded | Queue quota, backpressure, class-specific retention, oldest-item alarm | Pause/reject lower-priority data; preserve required audit/evidence; alert owner | HIGH |
| EDGE-FMEA-006 | Duplicate or replayed sync batch | Duplicate records or repeated effects | Unique batch/event IDs, monotonic sequence, durable receipt, idempotent consumer | Return prior receipt; quarantine sequence conflict | MEDIUM |
| EDGE-FMEA-007 | Clock drift or time source failure | Incorrect expiry/ordering and invalid validity decisions | Clock confidence state, separate time dimensions, expiry guard | Mark time untrusted; suspend time-dependent protected operations | HIGH |
| EDGE-FMEA-008 | Unauthorized data export | Privacy, legal or contract breach | Data-class allow-list, purpose/destination policy, egress deny-by-default, audit | Block transfer, quarantine batch, notify data/privacy owner | HIGH |
| EDGE-FMEA-009 | Local store corruption or disk failure | Loss of queued evidence or metadata | Integrity digest, journaled writes, storage health monitoring, recovery copy where justified | Quarantine corrupted segment; recover only verified data; report loss | HIGH |
| EDGE-FMEA-010 | Attestation or boot measurement fails | Untrusted workload execution | Secure boot, measured posture, attestation acceptance policy | Prevent ACTIVE state; quarantine and investigate | HIGH |
| EDGE-FMEA-011 | Model input out of validated scope | Misleading analytical output | Input contract, scope checks, drift monitoring, abstention and uncertainty | Return ABSTAINED / INCONCLUSIVE; require review | MEDIUM |
| EDGE-FMEA-012 | Policy agent unavailable or corrupted | Protected operations may bypass control | Fail-closed dependency, signed bundle cache, health check, watchdog | Suspend protected workload; recover signed policy agent | HIGH |
| EDGE-FMEA-013 | Update/rollback package unavailable | Node cannot recover from failed release | Retain prior approved version and verify rollback artifact before activation | Stay on current approved version or suspend; no partial activation | MEDIUM |
| EDGE-FMEA-014 | Local resource exhaustion | Inference latency, missed processing or node instability | Resource quotas, workload isolation, admission control and telemetry | Degrade / pause batch work; preserve core identity, policy and buffer functions | MEDIUM |
| EDGE-FMEA-015 | Quarantine does not block egress | Compromised node continues data transfer | Default deny, central gateway enforcement, local egress guard and tests | Revoke network identity and isolate site path | HIGH |
| EDGE-FMEA-016 | Deletion does not reach local derived stores | Retention breach / stale data remains available | Deletion manifest, data lineage, tombstone propagation, expiry and reconciliation | Block affected projection; report pending deletion until confirmed | HIGH |
| EDGE-FMEA-017 | Central sync receipt lost | Edge retransmits batch or incorrectly deletes local copy | Durable receipt lookup and idempotent retry; delete local payload only after receipt/policy condition | Retry same batch ID; retain data until verified acknowledgement | MEDIUM |
| EDGE-FMEA-018 | Site owner / support contact absent | Incident persists without accountability | Enrollment gate requires site/service owner and escalation route | Block site activation or suspend pending owner assignment | MEDIUM |

## 3. Highest-priority control themes

- Identity and attestation failure must prevent normal activation.
- Expired or uncertain policy/model validity must not become permissive.
- Data export and synchronization must fail closed on invalid scope or signature.
- Queue and storage limits must preserve required evidence and prevent unbounded growth.
- Quarantine must block normal workload and export channels.
- Model outputs must abstain when inputs are stale, out-of-scope or untrusted.
- Recovery must prove integrity, not merely restart a process.

## 4. FMEA maintenance

For each site/profile, add:
- severity, occurrence and detectability scores using the approved organizational scale;
- risk priority / action priority;
- control owner and due date;
- verification evidence;
- residual risk and acceptance authority.

A node or model cannot be accepted with an unmitigated high-priority failure mode unless the accountable risk authority formally accepts the residual risk with scope and expiry.
