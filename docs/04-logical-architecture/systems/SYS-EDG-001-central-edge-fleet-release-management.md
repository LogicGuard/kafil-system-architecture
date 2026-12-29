# KAFIL-SYS-EDG-001 — Central Edge Fleet & Release Management

- Status: `PROPOSED_SYSTEM_DEFINITION_DRAFT`; version 0.1.0
- Functional alignment: EDGE_CONTROL_PLANE; partition: FEDERATED_EDGE_SUBSYSTEM
- Component/interface registers: `system-catalog/SYS-EDG-001-component-register.csv`, `system-catalog/SYS-EDG-001-interface-register.csv`
- Proposed logical elements: 8 components / 9 interfaces
- Technology: `NOT_SELECTED`; verification: `NOT_VERIFIED`

## Mission and system boundary

Centrally enroll, qualify, configure, govern and supervise Edge sites and release only approved signed workloads, models and policy bundles.

### Included responsibilities

- Fleet/site inventory and node lifecycle
- Device trust and attestation policy integration
- Signed policy and configuration distribution
- Model/workload release staging and revocation
- Sync gateway, fleet telemetry and quarantine management

### Explicit exclusions

- Delegating central authority to Edge
- Unreviewed policy/model promotion
- Remote direct database access from Edge
- Unbounded disconnected operation

## Logical component decomposition

| ID | Name | Responsibility | Authority data | Inputs | Outputs | Dependencies | Trust boundary |
|---|---|---|---|---|---|---|---|
| ECF-C01 | Fleet & Site Inventory | Maintain inventory of Edge sites, nodes, hardware profiles, owners and approved deployment status. | FleetSiteRecord; NodeInventory; SiteProfileRef | Site owner registration, device identity and qualification evidence | Versioned fleet/site catalogue | SYS-PLT-002; SYS-PLT-003; SYS-EDG-002 | No node trust is inferred from inventory; unique identity and site scope required. |
| ECF-C02 | Node Enrollment & Lifecycle Coordinator | Coordinate node enrollment, renewal, suspension, revocation and retirement using central trust authority. | NodeLifecycleRecord; EnrollmentReceipt | Approved site profile, identity proof, owner and enrollment request | Enrollment/revocation lifecycle events | SYS-PLT-002; SYS-PLT-003 | Central identity is authoritative; no self-enrollment or identity self-grant. |
| ECF-C03 | Attestation Evidence Gateway | Collect and validate platform-attestation evidence against centrally governed site profiles. | AttestationEvidenceRef; AttestationDecisionRef | TPM/secure-boot evidence, device profile, signed measurements | Attestation status or HOLD/quarantine reference | SYS-PLT-002; SYS-PLT-003; SYS-EDG-002 | No attestation bypass; unknown posture => HOLD. |
| ECF-C04 | Policy & Configuration Distribution Adapter | Distribute signed policy/config bundles issued by SYS-PLT-003 without authoring or broadening their authority. | PolicyDistributionReceipt; ConfigDeliveryReceipt | Signed policy bundle/version/digest and node/site scope | Delivery receipts, version and expiry status | SYS-PLT-003; SYS-PLT-002; SYS-PLT-006 | Distribution is not policy authorship; no local lease extension or policy mutation. |
| ECF-C05 | Model & Workload Release Orchestrator | Stage and distribute only model/workload releases approved by SYS-PLT-004 and compatible with the target site. | ReleaseDeploymentReceipt; RolloutState | Signed release manifest, approval, site compatibility and health gates | Staged rollout/hold/rollback receipt | SYS-PLT-004; SYS-PLT-002; SYS-PLT-003; SYS-PLT-006 | No autonomous model promotion; rollback only to approved signed non-revoked release. |
| ECF-C06 | Edge Synchronization Gateway | Accept signed, sequence-bound Edge batches and return durable receipts for authorized synchronization. | SyncReceipt; ReconciliationState | Node identity, signed batch digest, sequence, purpose, classification and payload refs | Durable receipt, gap/replay disposition or quarantine | SYS-EDG-002; SYS-PLT-001; SYS-PLT-002; SYS-PLT-003 | Idempotent receipt; sequence gaps held; producer remains Edge domain owner. |
| ECF-C07 | Fleet Health & Telemetry Collector | Collect authenticated node health, policy age, model age, connectivity, queue and resource telemetry. | FleetHealthWindow; TelemetryReceipt | Signed/minimized node telemetry and attestation context | Fleet health view and alert references | SYS-PLT-006; SYS-PLT-003; SYS-PLT-002 | No secret/raw local payload collection by default; missing telemetry is UNKNOWN. |
| ECF-C08 | Quarantine & Recovery Coordinator | Coordinate quarantine, repair evidence, re-attestation and human-approved reinstatement/retirement. | QuarantineCase; RecoveryDisposition | Security incident, attestation result, policy expiry and human authority | Quarantine/restore/revoke disposition | SYS-PLT-002; SYS-PLT-003; SYS-PLT-006 | No self-release; quarantine release requires independent human authority and revalidation. |

All component rows remain `PROPOSED_LOGICAL_COMPONENT`; technology `NOT_SELECTED`; verification `NOT_VERIFIED`.

## Logical interface decomposition

| ID | Producer | Consumer | Direction | Contract | Schema | Transport | Authorization | Failure |
|---|---|---|---|---|---|---|---|---|
| ECF-IF-001 | Site owner / SYS-PLT-002 | ECF-C01 / ECF-C02 | INBOUND_SITE_ENROLLMENT | EdgeSiteAndNodeRegistration | TBD | NOT_SELECTED | Authenticated owner; approved site and device scope. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-002 | SYS-EDG-002 node attestor | ECF-C03 | INBOUND_ATTESTATION | EdgeAttestationEvidence | TBD | NOT_SELECTED | Fresh challenge, device-bound identity and approved trust profile. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-003 | SYS-PLT-003 / SYS-PLT-004 | ECF-C04 / ECF-C05 | CONTROL_SIGNED_RELEASE_INPUT | ApprovedPolicyAndModelRelease | TBD | NOT_SELECTED | Only authoritative signed release from central policy/model owner; ECF cannot alter content. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-004 | ECF-C04 / ECF-C05 | SYS-EDG-002 | OUTBOUND_SIGNED_SITE_BUNDLE | SignedEdgePolicyConfigAndRelease | TBD | NOT_SELECTED | mTLS workload identity; site-bound allow-list and TTL. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-005 | SYS-EDG-002 | ECF-C06 | INBOUND_EDGE_SYNC_BATCH | SignedEdgeSyncBatch | TBD | NOT_SELECTED | Authenticated node identity; export scope and valid policy lease. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-006 | ECF-C06 | SYS-EDG-002 | OUTBOUND_SYNC_RECEIPT | EdgeSyncAcknowledgement | TBD | NOT_SELECTED | Receipt bound to exact batch and node; replay-safe. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-007 | SYS-EDG-002 / SYS-PLT-006 | ECF-C07 | INBOUND_FLEET_TELEMETRY | EdgeFleetHealthTelemetry | TBD | NOT_SELECTED | Attested node/workload identity; minimized and scoped telemetry. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-008 | ECF-C07 / ECF-C08 | SYS-DOM-007 / SYS-PLT-006 | OUTBOUND_QUARANTINE_AND_HEALTH | FleetHealthAndQuarantineReference | TBD | NOT_SELECTED | Authorized operations/security roles; human-only release. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ECF-IF-009 | ECF-C01..C08 | SYS-PLT-003 / SYS-PLT-006 | OUTBOUND_FLEET_AUDIT | EdgeFleetAuditEvent | TBD | NOT_SELECTED | Immutable audit, secret redaction, retention. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |

All interface rows remain `LOGICAL_ONLY_NOT_DESIGNED`; no transport, endpoint or concrete API/event contract is approved.

## Authority and cross-system constraints

- SYS-PLT-002 is authoritative for verified human/workload/device identity and authorization context.
- SYS-PLT-003 is authoritative for purpose, classification, privacy, retention, legal hold and governance approvals.
- SYS-PLT-004 is authoritative for model intended-use and release approval.
- SYS-PLT-006 is authoritative for central runtime, release operations, telemetry and recovery.
- F0 transports/indexes governed references; it does not take ownership of domain facts.
- Missing, stale, contradictory or unverifiable context produces DENY/HOLD.
- Human approval and separation of duties remain mandatory for consequential transitions.

## System-specific design constraints

This is the central control plane for the federated Edge subsystem. It enrolls and qualifies nodes, integrates attestation evidence, distributes already-approved signed policy/model/workload releases, receives signed sync batches, and coordinates quarantine. It does not create policy (SYS-PLT-003 owns that), approve models (SYS-PLT-004 owns that), or mint/redefine device identity outside SYS-PLT-002. A local node cannot self-release from quarantine or broaden its offline lease.

## Requirements and V&V

Trace every included responsibility and component to system/derived requirements, interfaces and verification cases. Verify ownership, payload semantics, source authority, purpose/classification, provenance, idempotency, failure/recovery, privacy, safety and human authority. All verification remains `NOT_RUN / NOT_VERIFIED`; no requirement is marked PASS by this architecture draft.

## Open decisions and acceptance gates

1. Appoint named System Owner and component/interface owners.
2. Accept system boundary, responsibilities and exclusions.
3. Accept component data authority and interface producer/consumer ownership.
4. Type cross-system dependencies and establish an owner-approved contract reference.
5. Approve API/event/schema versions and producer/consumer responsibilities.
6. Complete security/privacy/safety and requirements allocation reviews.
7. Select technology only through ADR/trade study.
8. Execute independent verification and record objective evidence.

This document closes the initial logical decomposition artifact only, not semantic acceptance, service approval, production implementation or operational readiness.


## Internal control-plane orchestration — proposed realization

### Enrollment, release and recovery flow

1. **ECF-C01** records the site and node inventory plus owner and qualification references; inventory presence alone never implies node trust.
2. **ECF-C02** initiates enrollment/renewal/suspension/retirement by validating site-owner authority and delegating identity issuance to SYS-PLT-002.
3. **ECF-C03** receives fresh hardware attestation evidence from SYS-EDG-002 and evaluates it against centrally approved site profiles. Unknown posture becomes HOLD/quarantine.
4. **ECF-C04** distributes signed policy/configuration bundles already issued by SYS-PLT-003; it cannot author, edit or broaden a policy.
5. **ECF-C05** stages only signed model/workload releases approved by SYS-PLT-004. Compatibility and target-site scope are checked before staged rollout; rollout cannot autonomously promote itself.
6. **ECF-C06** accepts signed sequence-bound synchronization batches from the site and returns durable receipts. Duplicate batches are idempotent; gaps/conflicts are held for reconciliation.
7. **ECF-C07** collects minimized attested fleet health, policy age, model age, connectivity, queue and resource state. Missing telemetry means UNKNOWN.
8. **ECF-C08** coordinates quarantine, repair evidence, re-attestation and independent human-approved reinstatement/retirement.

### Proposed node lifecycle

`REGISTERED → ENROLLMENT_PENDING → ATTESTATION_PENDING → QUALIFIED → POLICY_BOUND → RELEASE_STAGED → ACTIVE`

Exception states: `SUSPENDED`, `LEASE_EXPIRED`, `QUARANTINED`, `RECOVERY_PENDING`, `REVOKED`, `RETIRED`. Rejoin requires fresh attestation, current policy, sequence reconciliation and independent release authorization. No local node may self-enroll, self-release or extend its own lease.

### Invariants and control boundaries

- SYS-PLT-002 owns identity and trust; SYS-PLT-003 owns policy; SYS-PLT-004 owns model release approval; SYS-PLT-006 owns runtime operations.
- ECF distributes and records authority; it does not create any of those authorities.
- Every bundle is site/node-bound, signed, versioned, expiry-bound and anti-rollback.
- Edge sync is at-least-once with durable receipt and deduplication; no receipt is not acceptance.
- A missing or expired policy/attestation state becomes HOLD or the previously approved safe degraded mode, never a new permission.
- Quarantine release requires an independent human and fresh evidence.

### Interface realization map

- `ECF-IF-001..003`: site/node registration, attestation and signed policy/model release input.
- `ECF-IF-004`: site-bound policy/configuration/release bundle.
- `ECF-IF-005..006`: signed Edge batch and durable synchronization receipt.
- `ECF-IF-007..009`: fleet telemetry, quarantine/health and immutable fleet audit.

All interfaces remain logical drafts; attestation technology, trust anchor, release transport, lease duration and site hardware remain NOT_SELECTED.

### Verification focus

Test unauthorized enrollment, replayed attestation, wrong site/node, tampered signed bundle, expired lease, anti-rollback, partial rollout, policy revocation while offline, duplicate sync batch, sequence gap, quarantine bypass and unauthorized recovery.
