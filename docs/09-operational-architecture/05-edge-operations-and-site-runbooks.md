# KAFIL Edge Operations, Site Runbooks and Service Assurance

- Document ID: `KAFIL-ARCH-EDGE-0007`
- Version: 0.1.0
- Status: Proposed operating model

## 1. Edge operational ownership

Every Edge node is linked to:
- a central service/fleet owner;
- an accountable site owner;
- a platform/security support group;
- a data owner for locally processed data;
- a model owner for every active model;
- an incident and recovery contact.

No node is operationally accepted with an unassigned owner.

## 2. Daily operational review

Review:
- node lifecycle/connectivity state;
- last heartbeat and last successful sync;
- queue depth and oldest backlog age;
- policy and model age/validity;
- attestation and software posture;
- storage / CPU / memory / accelerator saturation;
- data quality and quarantine records;
- time drift;
- security alerts and certificate status;
- unresolved maintenance and recovery actions.

## 3. Runbook — Node unavailable

1. Confirm last heartbeat and outage scope.
2. Determine whether site link, node, power or platform dependency failed.
3. Do not attempt to bypass identity or policy checks.
4. Confirm local queue and retention posture through authorized site diagnostics.
5. Escalate to site owner and platform operations.
6. If compromise suspected, quarantine/revoke before reconnect.
7. Restore from signed baseline where required.
8. Re-attest and validate before active status.

## 4. Runbook — Policy/model expired while disconnected

1. Node detects policy/model lease expiry or uncertain clock.
2. Protected inference and export stop or enter an approved safe fallback.
3. Node persists the expiry condition and local evidence.
4. Node does not extend its own lease or activate another unapproved model.
5. On reconnection, central policy and model services provide current signed state.
6. Revalidate node, model, data and queue before reactivation.

## 5. Runbook — Sync backlog / conflict

1. Identify affected site, stream and sequence range.
2. Check local storage quota, event lag and network throughput.
3. Prioritize security/health metadata; preserve governed evidence.
4. Verify batch signatures, digests and durable receipts.
5. Deduplicate using event IDs and sequence metadata.
6. Route schema/authorization/conflict failures to quarantine.
7. Do not use manual database edits or last-write-wins to resolve domain conflicts.
8. Close only after owner reconciliation and backlog verification.

## 6. Runbook — Invalid model release

1. Stop model activation.
2. Quarantine the package and preserve digest/signature evidence.
3. Confirm model ID, release manifest and trust root.
4. Notify model/security owners.
5. Restore the last approved model only if its policy and validity remain valid.
6. Record affected nodes and inference outputs for impact assessment.
7. Require a new approved release or explicit central disposition.

## 7. Runbook — Node compromise or data loss

- isolate node and disable normal egress;
- revoke credentials and release authorizations;
- preserve approved evidence;
- identify local and central data products that may be affected;
- assess privacy, contractual and security notification obligations;
- re-image or replace node;
- re-enroll / re-attest;
- reconcile queues and lineage;
- obtain site acceptance before return to service.

## 8. Edge service indicators

Measure without setting universal numerical SLOs:
- fleet eligible-node availability;
- node heartbeat age;
- attestation acceptance rate;
- policy/model freshness;
- local inference success and abstention rates;
- p50/p95/p99 inference latency by model/hardware class;
- input data quality and freshness;
- synchronization success, oldest backlog age and replay count;
- data export policy denial and quarantine count;
- rollback and failed update rate;
- local storage and resource saturation;
- recovery and re-enrollment duration.

Each SLI has its own population, measurement point, window and exclusion policy. A connected-node metric must not hide a disconnected node that is still expected to provide a local function.

## 9. Site service objectives

Per site profile specify:
- operating hours / support coverage;
- max offline window;
- data freshness and local processing objective;
- queue capacity and recovery objective;
- policy/model freshness;
- local service availability and degraded behaviour;
- security/audit completeness;
- owner, escalation and acceptance authority.

All numerical objectives remain TBD until the site is qualified and workload measurements exist.
