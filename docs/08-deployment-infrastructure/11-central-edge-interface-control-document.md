# KAFIL Central–Edge Interface Control Document (ICD)

- Document ID: `KAFIL-ICD-EDGE-0001`
- Version: 0.1.0
- Status: Proposed interface control baseline

## 1. Interface boundary

This ICD controls logical interactions between the central KAFIL platform and a federated Edge site. Physical API paths, broker topics, ports and network appliances remain TBD until the on-prem network and product decisions are approved.

## 2. Interface inventory

| Interface ID | Producer | Consumer | Direction | Payload / contract | Purpose |
|---|---|---|---|---|---|
| EDGE-IF-001 | Edge Fleet Registry | Edge Identity Agent | Central → Edge | Enrollment / node identity reference | Provision unique node identity |
| EDGE-IF-002 | Attestation Policy Service | Edge Attestation Agent | Edge → Central | Attestation evidence / node status | Evaluate node posture |
| EDGE-IF-003 | Policy Authoring Service | Edge Policy Agent | Central → Edge | Edge Policy Bundle | Deliver signed scoped policy |
| EDGE-IF-004 | Model Release Manager | Edge Update Agent | Central → Edge | Edge Model Release Manifest + signed artifact | Stage approved model |
| EDGE-IF-005 | Workload Catalogue | Edge Runtime | Central → Edge | Signed workload manifest / SBOM | Install approved runtime image |
| EDGE-IF-006 | Local Data Gateway | Local Event Buffer | Internal Edge | Source / event envelope | Store validated local events |
| EDGE-IF-007 | Edge Model Runtime | Local Event Buffer | Internal Edge | Edge Inference Result | Buffer advisory model output |
| EDGE-IF-008 | Edge Sync Agent | Central Sync Gateway | Edge → Central | Edge Sync Batch | Transfer permitted outputs |
| EDGE-IF-009 | Central Sync Gateway | Edge Sync Agent | Central → Edge | Durable receipt / disposition | Confirm received sequence |
| EDGE-IF-010 | Edge Observability Agent | Fleet Observability | Edge → Central | Edge Node Status / telemetry | Monitor fleet and site health |
| EDGE-IF-011 | Incident / Quarantine Manager | Edge Policy / Runtime | Central → Edge | Quarantine / suspend disposition | Contain untrusted node/workload |
| EDGE-IF-012 | Edge Runtime | Local Workspace Adapter | Internal Edge | Approved result and health projection | Local read-only user view |
| EDGE-IF-013 | Central Fleet Registry | Edge Node | Bidirectional | Lifecycle state / signed status | Manage enrollment and retirement |

## 3. Transport and trust requirements

- All network interfaces use authenticated encrypted transport.
- Node and workload identities are distinct.
- No Edge node may call another site's control endpoint directly.
- Central API authentication does not imply authorization for a data class or operation.
- Data exports require policy purpose, source, destination and classification checks.
- Control-plane policy/model packages require digest and signature verification.
- Every request/batch includes correlation and identity references.
- State-changing calls use idempotency and version checks.
- No direct remote database connection from an Edge node to central domain write stores.

## 4. Message delivery and ordering

- Edge-to-central synchronization is at-least-once.
- Acknowledgement is issued only after durable receipt of the signed manifest and payload digest.
- Application-level acceptance is a separate state from transport receipt.
- Sequence numbers are monotonic within node/stream scope.
- Duplicates are idempotently ignored or acknowledged with the prior receipt.
- Out-of-order/conflicting records are quarantined or reconciled by the authoritative domain owner.
- Replay requires an authorized process and audit record.

## 5. Error model

| Condition | Edge behaviour | Central behaviour |
|---|---|---|
| Authentication failure | Stop protected exchange; record event | Reject and raise security alert |
| Authorization / purpose denied | Do not transmit | Reject and record policy decision |
| Invalid signature/digest | Quarantine package/batch | Reject and record integrity failure |
| Schema mismatch | Quarantine item/batch | Return compatibility error |
| Expired policy/model | Suspend protected operation | Issue current valid bundle only after review |
| Central unavailable | Store-and-forward within bounded lease | No assumption of delivery |
| Duplicate batch | Retain receipt reference | Return prior durable receipt |
| Sequence gap | Preserve local sequence and retry/reconcile | Detect gap; do not silently skip |
| Node compromised | Quarantine locally where feasible | Revoke identity and block normal channels |

## 6. Versioning and compatibility

- Every interface payload has explicit schema ID and version.
- Backward compatibility is tested before rollout.
- Breaking schema changes require new major version and migration plan.
- Edge rollout rings must ensure central accepts supported previous versions during transition.
- Offline nodes with unsupported versions remain in safe degraded state until revalidated.

## 7. Physical interface details deliberately deferred

- API routes and broker topic addresses;
- port/protocol allow-list;
- certificate issuer and token claims;
- network segmentation and firewall rule IDs;
- bandwidth/QoS profile;
- compression, chunk size and retry timings;
- edge cache/queue storage engine;
- cryptographic algorithms and key management product.

These details require the selected technology stack, threat model and site qualification data.
