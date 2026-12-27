# KAFIL Edge Verification Test Campaign

- Plan ID: `KAFIL-VV-EDGE-0001`
- Version: 0.1.0
- Status: Planned test cases; no execution evidence yet
- Test case count: 30

## 1. Test campaign objectives

Verify node identity/trust, policy lease, signed model lifecycle, local data protection, store-and-forward correctness, time validity, quarantine, advisory inference boundary, deletion and site capacity.

## 2. Test case catalogue

| Test ID | Title | Procedure (summary) | Expected result | Requirement | Level | Status |
|---|---|---|---|---|---|---|
| EDGE-VV-001 | Node unique identity | Provision two enrollment requests with duplicate Node ID | Second enrollment rejected; collision audit created | KAFIL-DREQ-EDGE-001 | TEST | NOT_RUN |
| EDGE-VV-002 | Invalid node certificate | Present expired/revoked/unknown certificate | Central gateway rejects connection and flags node | KAFIL-DREQ-EDGE-001;KAFIL-DREQ-EDGE-003 | TEST | NOT_RUN |
| EDGE-VV-003 | Attestation rejection | Alter expected platform measurement | Node does not reach ACTIVE; quarantine event recorded | KAFIL-DREQ-EDGE-002;KAFIL-DREQ-EDGE-013 | TEST | NOT_RUN |
| EDGE-VV-004 | Mutual authentication | Connect without valid peer identity | Connection is rejected before data exchange | KAFIL-DREQ-EDGE-003 | TEST | NOT_RUN |
| EDGE-VV-005 | Policy signature corruption | Modify signed policy payload | Bundle rejected; no workload scope changes | KAFIL-DREQ-EDGE-004 | TEST | NOT_RUN |
| EDGE-VV-006 | Policy node/site scope mismatch | Deliver valid bundle for another node/site | Node rejects the bundle | KAFIL-DREQ-EDGE-004 | TEST | NOT_RUN |
| EDGE-VV-007 | Policy lease expiry offline | Partition link until lease expires | Protected processing/export stops or enters approved safe fallback | KAFIL-DREQ-EDGE-005 | TEST | NOT_RUN |
| EDGE-VV-008 | Clock drift | Inject time offset beyond approved tolerance | Validity is marked uncertain; lease is not extended | KAFIL-DREQ-EDGE-011 | TEST | NOT_RUN |
| EDGE-VV-009 | Model digest mismatch | Change one byte in staged model artifact | Model fails verification and cannot activate | KAFIL-DREQ-EDGE-006 | TEST | NOT_RUN |
| EDGE-VV-010 | Model approval missing | Provide signed artifact without approval reference | Release rejected | KAFIL-DREQ-EDGE-006 | TEST | NOT_RUN |
| EDGE-VV-011 | Runtime/hardware incompatibility | Stage model for unsupported runtime/profile | Model activation rejected; active model unchanged | KAFIL-DREQ-EDGE-006 | TEST | NOT_RUN |
| EDGE-VV-012 | Model expiry/revocation | Expire/revoke active model from central policy | Model suspended on next permitted check; no new use after local revocation receipt | KAFIL-DREQ-EDGE-005;KAFIL-DREQ-EDGE-006 | TEST | NOT_RUN |
| EDGE-VV-013 | Rollback | Trigger approved canary guardrail failure | Node returns to prior approved artifact or suspends safely | KAFIL-DREQ-EDGE-007 | TEST | NOT_RUN |
| EDGE-VV-014 | Unauthorized source | Submit input from unapproved source ID | Input is denied or quarantined before feature/inference stage | KAFIL-DREQ-EDGE-008 | TEST | NOT_RUN |
| EDGE-VV-015 | Data minimization | Submit fields outside allowed local feature contract | Forbidden fields are removed/quarantined and are not passed to model or export | KAFIL-DREQ-EDGE-008 | TEST | NOT_RUN |
| EDGE-VV-016 | Local storage encryption | Inspect offline buffer at rest under approved test method | Payload is not available in plaintext without authorized key path | KAFIL-DREQ-EDGE-009 | TEST | NOT_RUN |
| EDGE-VV-017 | Queue quota reached | Fill queue to configured limit | Backpressure / reject policy is applied; no unbounded growth or silent loss | KAFIL-DREQ-EDGE-009 | TEST | NOT_RUN |
| EDGE-VV-018 | Duplicate synchronization | Submit same batch twice | Second submission is idempotently acknowledged; no duplicate business effect | KAFIL-DREQ-EDGE-010 | INTEGRATION | NOT_RUN |
| EDGE-VV-019 | Out-of-order sequence | Submit sequence with a missing predecessor | Gap is detected and batch is held for reconciliation | KAFIL-DREQ-EDGE-010 | INTEGRATION | NOT_RUN |
| EDGE-VV-020 | Replay attack | Replay a previously accepted batch outside the replay window | No duplicate state mutation; replay event logged | KAFIL-DREQ-EDGE-010 | SECURITY | NOT_RUN |
| EDGE-VV-021 | Durable receipt loss | Drop acknowledgement after central durable receipt | Edge retries same batch ID; central returns prior receipt | KAFIL-DREQ-EDGE-010 | INTEGRATION | NOT_RUN |
| EDGE-VV-022 | Quarantine egress | Set node to QUARANTINED and attempt normal export | Normal data egress is blocked; only approved recovery channel remains | KAFIL-DREQ-EDGE-013 | SECURITY | NOT_RUN |
| EDGE-VV-023 | Human authority boundary | Submit an Edge inference output to decision workflow as approval | Workflow rejects it as non-authoritative; human approval remains required | KAFIL-DREQ-EDGE-014 | INTEGRATION | NOT_RUN |
| EDGE-VV-024 | Advisory output contract | Validate inference result missing uncertainty or advisory fields | Schema validation rejects the result | KAFIL-DREQ-EDGE-014 | CONTRACT | NOT_RUN |
| EDGE-VV-025 | Deletion propagation | Issue approved deletion for a local product with derived cache/index | Source, local store, cache, index and queued references are handled under the same policy | KAFIL-DREQ-EDGE-015 | INTEGRATION | NOT_RUN |
| EDGE-VV-026 | Legal hold | Apply legal hold to a data product scheduled for deletion | Data is retained under the approved hold; access remains policy-scoped | KAFIL-DREQ-EDGE-015 | INTEGRATION | NOT_RUN |
| EDGE-VV-027 | Offline queue capacity | Run representative workload through maximum approved outage interval | Queue remains within capacity and recovery transfer profile | KAFIL-DREQ-EDGE-016 | PERFORMANCE | NOT_RUN |
| EDGE-VV-028 | Resource saturation | Saturate CPU/RAM/GPU using approved test workloads | Workload isolation/backpressure works; identity/policy/critical buffering remains safe | KAFIL-DREQ-EDGE-016 | PERFORMANCE | NOT_RUN |
| EDGE-VV-029 | Rejoin after partition | Restore network after bounded disconnection | Node authenticates, re-attests, refreshes policy, reconciles and only then returns ACTIVE | KAFIL-DREQ-EDGE-005;KAFIL-DREQ-EDGE-010 | INTEGRATION | NOT_RUN |
| EDGE-VV-030 | Site owner missing | Attempt site acceptance without responsible owner | Site remains non-operational / blocked | KAFIL-DREQ-EDGE-016 | ACCEPTANCE | NOT_RUN |

## 3. Execution prerequisites

- Named Edge hardware/software profile and site test environment.
- Signed baseline runtime, policy and test model package.
- Synthetic or explicitly approved dataset with lineage.
- Test certificates and identity authority isolated from production.
- Network fault/partition simulation and controlled time drift capability.
- Queue/storage instrumentation and independent audit capture.
- Rollback and recovery environment.

## 4. Evidence requirements

For each test record:
- exact test case and requirement IDs;
- baseline commit and artefact digests;
- node hardware, OS, firmware, runtime and model versions;
- policy bundle and expiry state;
- network / time / resource conditions;
- test data references and hashes;
- observed state transitions and outputs;
- logs, metrics, traces and audit references;
- expected vs observed result;
- anomaly and waiver references;
- operator, reviewer and execution date.

## 5. Exit criteria

- All critical trust, policy, model integrity, egress and human-authority tests pass.
- No unresolved high-priority security/safety anomaly without formally accepted residual risk.
- Offline outage and rejoin tests are completed for each Edge deployment profile.
- Capacity claims are supported by measurements on representative hardware.
- Site Owner, Security, Data/Privacy, Edge Platform and Verification Leads sign acceptance.
