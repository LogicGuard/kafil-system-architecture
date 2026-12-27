# KAFIL Edge Fleet, Node Lifecycle and Trust Management

- Document ID: `KAFIL-ARCH-EDGE-0002`
- Version: 0.1.0
- Status: Proposed lifecycle and control model

## 1. Edge node lifecycle

Canonical states:
`REGISTERED → PROVISIONING → ENROLLED → ATTESTED → ACTIVE`

Operational branches:
- `ACTIVE → DEGRADED` when link, resource, storage or service health falls outside approved limits.
- `DEGRADED → DISCONNECTED` after the declared connectivity timeout.
- `ACTIVE / DEGRADED / DISCONNECTED → QUARANTINED` on identity, integrity, policy, security or model-trust failure.
- `QUARANTINED → MAINTENANCE` only after authorised security/operations review.
- `MAINTENANCE → PROVISIONING / ENROLLED` after controlled remediation and re-enrollment.
- `DISCONNECTED → REJOINING` after authenticated connectivity returns.
- `REJOINING → ATTESTED → ACTIVE` only after identity, posture, policy, model and queue checks.
- Any state may transition to `RETIRED` through an authorized decommission procedure.

## 2. Enrollment workflow

1. Allocate globally unique Node ID and Site ID.
2. Record hardware identity, owner, location/site scope and support owner.
3. Provision a unique device identity using the approved PKI/enrollment method.
4. Verify platform posture and expected firmware/OS/runtime inventory.
5. Bind node to an Edge deployment profile and approved workload class.
6. Issue minimum policy and workload permissions.
7. Install signed runtime and baseline configuration.
8. Verify local encryption, time source, secure storage and audit pipeline.
9. Run site acceptance checks and record evidence.
10. Mark node active only after central approval.

No enrollment step copies a general administrator credential or shared device key to the Edge node.

## 3. Attestation and posture

Posture evidence may include, where supported and selected:
- secure boot status;
- measured boot / TPM quote;
- firmware and OS version;
- bootloader and kernel integrity;
- container runtime version;
- signed image digest;
- vulnerability / patch compliance state;
- disk encryption and key-storage state;
- clock synchronization health;
- local policy/model version and signature status.

Attestation evidence is time-bound. The central policy decides whether the evidence is sufficient for the node's intended workload class.

## 4. Identity and credential lifecycle

- One unique identity per node; no shared fleet credentials.
- Short-lived workload certificates where feasible.
- Defined renewal and revocation workflow.
- Private keys are non-exportable where hardware permits.
- Credential renewal is distinct from authority renewal.
- Offline certificate / policy cache has an explicit maximum age.
- Expired/revoked identity cannot be refreshed by a local agent without central validation.
- Break-glass recovery is separately authorized, time-limited and audited.

## 5. Configuration and policy bundle

A policy bundle must contain:
- bundle ID, version, digest and signing metadata;
- target node/site/group selectors;
- issue time, not-before and expiry;
- allowed data source IDs and purpose tags;
- allowed input schemas and feature domains;
- allowed model IDs and compatible versions;
- allowed output data classes and destinations;
- local retention TTL / storage quotas;
- connectivity/offline lease parameters;
- resource and workload profile;
- revoked/blocked component list;
- rollback reference and policy owner.

The bundle is signed centrally. Edge enforcement verifies signature, scope, validity and local compatibility. The bundle cannot expand its own permissions.

## 6. Model release and activation

Model lifecycle:
`DRAFT → EVALUATED → REVIEW_PENDING → APPROVED → SIGNED → PUBLISHED → STAGED → VERIFIED → SHADOW → ACTIVE → SUSPENDED / REVOKED → RETIRED`

Release conditions:
- model card and intended/prohibited use present;
- data lineage and authorization evidence complete;
- evaluation and robustness results reviewed;
- privacy/security/safety assessment approved;
- target architecture/runtime/hardware compatibility established;
- artifact digest and signature verified;
- central approval bound to the exact model/version;
- rollback artifact and activation procedure available.

The Edge runtime cannot change an approved model into an approved release. It can only activate a centrally approved package after local compatibility and signature checks.

## 7. Fleet rollout strategy

Use rollout rings:
- **RING-0:** laboratory / simulated Edge nodes.
- **RING-1:** representative pilot site with controlled data.
- **RING-2:** small approved production cohort.
- **RING-3:** remaining eligible fleet nodes.

Each ring has:
- exact target inventory;
- compatibility matrix;
- pre-check and post-check;
- monitoring guardrails;
- stop/rollback conditions;
- approval owner;
- signed deployment manifest;
- recovery and support plan.

Do not deploy the same model or workload blindly to heterogeneous Edge hardware.

## 8. Quarantine policy

A node is quarantined for:
- invalid identity or signature;
- attestation failure;
- unauthorized configuration drift;
- unapproved workload/model;
- expired policy lease where a protected operation is requested;
- security incident or suspected compromise;
- repeated integrity/sync failure;
- prohibited data export attempt;
- clock state that makes validity checks unreliable.

Quarantine blocks normal data export and workload activation. Only approved health, recovery and forensics channels remain available.

## 9. Recovery and re-enrollment

Recovery sequence:
1. Declare incident / maintenance record.
2. Preserve relevant logs, integrity metadata and asset state.
3. Revoke compromised credentials and isolate affected node.
4. Re-image or re-provision from trusted signed baseline as required.
5. Re-enroll and re-attest.
6. Re-apply policy and approved workload package.
7. Reconcile retained local data under owner and privacy review.
8. Validate model/runtime compatibility and data lineage.
9. Obtain site acceptance before returning to active.
10. Close incident with post-incident review and corrective actions.

## 10. Fleet health dashboard

Minimum attributes:
- Node ID / Site ID / owner / deployment profile.
- Lifecycle and connectivity state.
- Last heartbeat and last central synchronization receipt.
- Hardware/software posture and attestation status.
- Policy bundle ID, signature and age.
- Model IDs/versions/digests and validity.
- Queue depth, oldest queued item and local storage use.
- Clock drift and time synchronization health.
- Security, audit and data quality alert status.
- Last update, rollback and recovery record.

Credentials, private keys, raw restricted data and unnecessary personal data must not be surfaced in fleet dashboards.

## 11. Decommission

- revoke device and workload identities;
- disable update/sync endpoints;
- preserve or disposition data according to approved retention/legal-hold policy;
- cryptographically erase local storage where required;
- return, destroy or reassign hardware under asset policy;
- remove inventory and update site topology;
- retain decommission evidence and audit record.
