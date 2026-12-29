# KAFIL-SYS-EDG-001 — Central Edge Fleet & Release Management

- System ID: `KAFIL-SYS-EDG-001`
- Document ID: `KAFIL-SYS-EDG-001-SDD-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: **PROPOSED SYSTEM DEFINITION DRAFT — OWNER / SECURITY / OPERATIONS REVIEW REQUIRED**
- Partition: `KAFIL-PART-EDGE-01`
- Alignment: `EDGE_CONTROL_PLANE`
- Component register: `system-catalog/KAFIL-SYS-EDG-001-component-register.csv`
- Interface register: `system-catalog/KAFIL-SYS-EDG-001-interface-register.csv`

## 1. Mission, inputs and outputs

Centrally enroll, qualify, configure and supervise Edge sites and authorize only signed, site-bound workloads, models and policy bundles under bounded trust and offline leases.

**Inputs**
- Site qualification, inventory and accountable owner evidence.
- Node identity, attestation and signed posture evidence.
- Approved model, workload and governance-policy release manifests.
- Signed synchronization batches, local health and incident telemetry.

**Outputs**
- Site/node enrollment and trust-state records.
- Signed site-scoped release and policy package references.
- Fleet health, quarantine, revocation and synchronization receipts.
- Central approvals and lifecycle audit evidence.

**Explicit exclusions**
- Delegating central authority to Edge nodes or allowing local lease extension.
- Unreviewed policy/model/workload promotion.
- Remote direct database access from Edge.
- Unbounded disconnected operation or silent conflict resolution.

The system definition is logical and technology-neutral. Components do not imply one microservice, process, VM or host each.

## 2. Internal logical decomposition

| Component | Name | Responsibility | Owned state | Dependencies |
|---|---|---|---|---|
| `FLE-C01` | Fleet & Site Inventory Registry | Maintain immutable site/node IDs, ownership, archetype, support profile and lifecycle state. | EdgeSiteRecord; EdgeNodeRecord | SYS-PLT-002/003 |
| `FLE-C02` | Node Enrollment & Attestation Verifier | Verify device identity, hardware-backed key evidence, boot measurements and challenge-response evidence. | AttestationRecord; DeviceTrustState | SYS-PLT-002 |
| `FLE-C03` | Site Qualification & Acceptance Manager | Assess hardware, OS, physical controls, network, power, recovery, operations and transfer authority. | SiteQualification; SiteAcceptance | SYS-PLT-003; SYS-PLT-006 |
| `FLE-C04` | Site Profile & Policy Distribution | Bind permitted scope, policy version, retention, network and offline lease in a signed site package. | SignedSiteProfile; PolicyDistributionReceipt | SYS-PLT-003; SYS-PLT-002 |
| `FLE-C05` | Workload Release Orchestrator | Stage and distribute signed workload manifests; coordinate canary, health and rollback gates. | WorkloadReleaseAssignment; StageReceipt | SYS-PLT-006; SYS-PLT-002/003 |
| `FLE-C06` | Model Release & Runtime Compatibility Coordinator | Check model card, intended use, runtime/accelerator compatibility, resource envelope and site binding. | ModelSiteAssignment; CompatibilityAssessment | SYS-PLT-004 |
| `FLE-C07` | Central Synchronization Gateway | Receive outbound signed batches, validate sequence/digest/schema and issue central receipts. | SyncBatchReceipt; SyncCursor | SYS-PLT-001; SYS-PLT-002/003 |
| `FLE-C08` | Fleet Telemetry & Health Aggregator | Aggregate minimized fleet health, capacity, drift, synchronization freshness and attestation posture. | FleetHealthAssessment; EdgeTelemetryAggregate | SYS-PLT-006 |
| `FLE-C09` | Quarantine, Revocation & Rejoin Controller | Issue centrally authorized quarantine/revocation, isolate nodes and control rejoin after remediation evidence. | QuarantineOrder; RejoinDecision | SYS-PLT-002/003; SYS-DOM-007 |
| `FLE-C10` | Fleet Lifecycle Audit & Evidence | Preserve enrollment, qualification, release, update, quarantine, lease and decommission history. | FleetAuditRecord; LifecycleEvidence | SYS-PLT-006; SYS-PLT-003 |

## 3. Authority, trust and data boundary

- SYS-PLT-002 is the identity, workload/device trust and authorization decision authority. Enforcement points validate identity, audience, purpose and obligations at each protected boundary.
- SYS-PLT-003 governs processing purpose, classification, privacy/minimization, retention, approval and signed policy lifecycle. This system cannot self-approve or create policy scope.
- SYS-PLT-004 is the model registry and release authority. Edge inference is advisory and only uses exact central signed release manifests.
- Domain owners remain authoritative for source/business facts. F0 transports versioned contracts, events, lineage and integrity references; it does not own domain write truth.
- No network location, local node or operator configuration independently grants trust. Missing/stale signature, policy, lease, clock evidence or authorization causes HOLD/DENY for protected actions.
- Raw/derived/telemetry/control data classes have separate retention and access policies. Export is deny-by-default and reviewed against destination and purpose.

## 4. Logical interfaces

| Interface | Producer → consumer | Contract | Payload | Authorization | Failure semantics |
|---|---|---|---|---|---|
| `FLE-IF-001` | Approved site owner / central administrator → FLE-C01 | `EdgeSiteEnrollmentRequest` | Site ID, accountable owner, archetype, physical/network profile, purpose and expected workload. | Strong identity, delegated authority and signed inventory; no self-trust. | Incomplete owner/identity => PENDING. |
| `FLE-IF-002` | Edge node trust agent → FLE-C02 | `NodeAttestationEvidence` | Device identity, nonce, boot measurements, firmware, key attestation and certificate chain. | Challenge-response against central trust anchors. | Replay/measurement mismatch => QUARANTINE. |
| `FLE-IF-003` | FLE-C01/C02 / site reviewers → FLE-C03 | `EdgeSiteQualificationPackage` | Hardware, OS, runtime, power, network, restore tests, operations and legal/privacy review. | Independent site/security/privacy acceptance. | Failed criterion => NOT_QUALIFIED. |
| `FLE-IF-004` | SYS-PLT-003 GOV-C10 / FLE-C03 → FLE-C04 | `SitePolicyDistributionInput` | Policy digest, site, permitted data/purpose, obligations, retention, lease and revocation pointer. | Exact signature, scope and validity; site cannot edit policy. | Expired/revoked/incompatible => no distribution. |
| `FLE-IF-005` | SYS-PLT-006 / release authority → FLE-C05 | `ApprovedWorkloadReleaseRef` | Image digest, signature, SBOM, provenance, gate, site scope, resource and rollback metadata. | Signed and approved release; module/service gate intersection rechecked. | Gate-ineligible/revoked => reject. |
| `FLE-IF-006` | SYS-PLT-004 MLG-C09 → FLE-C06 | `ApprovedModelReleaseRef` | Model version/digest/card, evaluation, intended use, runtime/accelerator, data policy and expiry. | Central model authority; exact site-bound manifest. | Unsupported hardware/purpose => INELIGIBLE. |
| `FLE-IF-007` | FLE-C04/C05/C06 → Edge site agent | `SignedEdgeReleaseEnvelope` | Site/node audience, policy/workload/model digests, validity lease, sequence, rollback rule and signer. | Signature/audience checks and anti-rollback; no local scope extension. | Transfer failure keeps prior release only until its own expiry. |
| `FLE-IF-008` | Edge sync agent → FLE-C07 | `EdgeSyncBatch` | Batch ID, node, sequence range, digest, schema, purpose and local signature. | Node identity, schema, sequence, purpose and egress verified. | Duplicate idempotent; gap/conflict held for review. |
| `FLE-IF-009` | FLE-C07/C08/C09 → SYS-PLT-006 / SYS-DOM-007 | `FleetHealthAndIncidentRef` | Health, attestation freshness, sync age, resource summary, quarantine and evidence refs. | Minimized telemetry; verified issuer. | Telemetry loss => health UNKNOWN. |
| `FLE-IF-010` | FLE-C09 → Edge node agent | `SignedNodeControlOrder` | Node/site, action, reason, incident, sequence, issue/expiry and approvals. | Central signer and policy; rejoin needs independent acceptance. | Invalid order => remain restrictive. |
| `FLE-IF-011` | SYS-PLT-002/003 → FLE-C01..C10 | `FleetPolicyDecision` | Principal, site, action, resource, purpose, posture, policy digest and obligations. | Central PDP; privileged action separation of duties. | PDP/attestation unavailable => deny release/rejoin. |
| `FLE-IF-012` | FLE-C10 → SYS-PLT-006 | `FleetAuditEnvelope` | Actor, site/node, change, prior/new state, manifest, authority, sequence and evidence. | Append-only audit and retention. | Integrity failure blocks trust promotion. |

Transport, endpoints, exact schemas, timeout, retry, ordering, sequence, idempotency and revocation freshness remain unselected and require site/provider/consumer acceptance. Logical event names do not represent active channels.

## 5. Lifecycle and operating modes

Lifecycle and trust states are separately modelled: `UNENROLLED → PENDING → ATTESTED → QUALIFIED → RELEASE_STAGED → ACTIVE`; exceptional states include `DEGRADED`, `DISCONNECTED_WITHIN_LEASE`, `LEASE_EXPIRED`, `QUARANTINED`, `REVOKED`, `RECOVERY` and `DECOMMISSIONED`. A state change requires signed evidence and central authorization where trust is changed.

| Mode | Required behaviour |
|---|---|
| Connected normal | Verify every release/policy and synchronize with central receipts. |
| Disconnected within lease | Execute only pre-approved scope, bounded by signed lease, cached revocation state and trusted time. |
| Lease expired / time uncertain | Stop protected processing; allow only safe status/maintenance functions. |
| Quarantine | Isolate protected workloads and export; preserve signed diagnostics. |
| Recovery/rejoin | Re-attest, reconcile sequence/receipts and obtain central rejoin authorization. |
| Maintenance/decommission | Signed change, key revocation, data disposition and inventory closure. |

## 6. Failure, recovery and safety

| Failure | Required response | Recovery evidence |
|---|---|---|
| Root-of-trust/attestation failure | Reject trust promotion; quarantine node. | Independent attestation and site acceptance. |
| Signature/digest/anti-rollback mismatch | Stop activation/update; preserve artifact evidence. | Re-verified central signed release. |
| Policy/lease expired or time uncertain | Deny protected work; no local lease extension. | Fresh centrally signed policy and trusted-time evidence. |
| WAN outage | Bounded queue and offline lease; never exceed data/operation envelope. | Signed sync receipts and sequence reconciliation. |
| Queue/storage pressure | Backpressure; stop intake before data loss; protect audit/security buffers. | Capacity and restore test evidence. |
| Node compromise or critical drift | Central quarantine/revocation and controlled rejoin. | Incident closure, remediation and independent requalification. |
| Missing telemetry | Mark health UNKNOWN; do not infer healthy status. | Fresh signed health and audit evidence. |

## 7. Qualification and verification obligations

Qualification must cover hardware/firmware inventory, secure/measured boot evidence, key custody/recovery, OS/runtime support, network segmentation, power/UPS, storage endurance, offline duration, trusted-time tolerance, throughput/queue sizing, authorized data-transfer matrix, local owner/on-call, patch/recovery and decommissioning. Edge technology/hardware remains unselected until representative site benchmarks and security tests exist.

Tests must include signature/anti-rollback, revocation, expired/offline lease, WAN loss/rejoin, duplicate/gapped sequence, queue-full/backpressure, corrupted disk, clock drift, power interruption, node quarantine and restore. No numerical capacity or offline duration is accepted without measured evidence and owner approval.

**Maturity remains `PROPOSED_SYSTEM_DEFINITION_DRAFT`; no site is qualified and no hardware/runtime product is selected by this definition.**
