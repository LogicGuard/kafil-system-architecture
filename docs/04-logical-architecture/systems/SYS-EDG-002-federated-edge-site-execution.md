# KAFIL-SYS-EDG-002 — Federated Edge Site Execution

- System ID: `KAFIL-SYS-EDG-002`
- Document ID: `KAFIL-SYS-EDG-002-SDD-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: **PROPOSED SYSTEM DEFINITION DRAFT — OWNER / SECURITY / OPERATIONS REVIEW REQUIRED**
- Partition: `KAFIL-PART-EDGE-01`
- Alignment: `EDGE_DATA_PLANE`
- Component register: `system-catalog/KAFIL-SYS-EDG-002-component-register.csv`
- Interface register: `system-catalog/KAFIL-SYS-EDG-002-interface-register.csv`

## 1. Mission, inputs and outputs

Provide a separately trusted local execution environment for approved source validation, minimization, bounded aggregate processing, advisory inference, encrypted buffering and controlled synchronization.

**Inputs**
- Signed site/node configuration and current policy lease.
- Explicitly approved local source scope and versioned schemas.
- Signed model/workload release manifests bound to site and hardware.
- Central acknowledgements, revocation notices and sync receipts.

**Outputs**
- Validated/minimized local records and authorized aggregate products.
- Advisory inference and model-health references.
- Encrypted bounded synchronization batches with signatures and sequence.
- Node health, attestation, audit and recovery telemetry.

**Explicit exclusions**
- Local policy authoring, approval or expansion of scope.
- Consequential decision approval or external action execution.
- Person-level surveillance, targeting or personal risk scoring.
- Unbounded raw-data export, direct central database access or self-issued trust.

The system definition is logical and technology-neutral. Components do not imply one microservice, process, VM or host each.

## 2. Internal logical decomposition

| Component | Name | Responsibility | Owned state | Dependencies |
|---|---|---|---|---|
| `SITE-C01` | Hardware Root-of-Trust & Boot Evidence Adapter | Expose device identity, secure/measured boot evidence and protected key handles from qualified hardware. | DeviceIdentityRef; BootMeasurementSet | SYS-PLT-002; qualified hardware |
| `SITE-C02` | Hardened Host & Workload Supervisor | Maintain qualified host baseline, process/container lifecycle, resource controls and allow-listed startup. | HostBaselineState; WorkloadRuntimeState | SYS-EDG-001; SYS-PLT-006 |
| `SITE-C03` | Approved Local Source Gateway | Receive only allow-listed feeds within site/purpose/scope; validate connector identity and bounded profiles. | LocalSourceJob; SourceEnvelope | SYS-DOM-001; SYS-PLT-005 |
| `SITE-C04` | Schema, Integrity & Provenance Validator | Validate schemas, checksums, timestamps, provenance and duplicate/idempotency metadata. | LocalValidationResult; ProvenanceRef | SYS-DOM-002; SYS-PLT-001 |
| `SITE-C05` | Minimization & Aggregate Processing | Apply field minimization, masking, aggregation thresholds and permitted feature extraction before persistence/export. | MinimizationDecision; AggregateProduct | SYS-PLT-003; SYS-PLT-002 |
| `SITE-C06` | Encrypted Local Data Store | Persist approved caches and derived products with encryption, retention and separation of data classes. | LocalDataRecord; RetentionCursor | SYS-PLT-003 |
| `SITE-C07` | Durable Store-and-Forward Queue | Persist export-approved batches, sequence cursors, retries and central receipt state under quota/lease. | SyncOutboxRecord; SyncCursor; ReceiptState | SYS-PLT-001; SYS-EDG-001 |
| `SITE-C08` | Approved Model Inference Runtime | Execute only centrally approved model versions with bounded inputs/resources and advisory output contracts. | EdgeInferenceRun; InferenceResultRef | SYS-PLT-004; SYS-EDG-001 |
| `SITE-C09` | Local Policy & Release Verifier | Verify signed policy, lease, manifest digest, signer chain, sequence, trusted time and revocation freshness. | PolicyLeaseState; ReleaseVerificationReceipt | SYS-PLT-002/003; SYS-EDG-001 |
| `SITE-C10` | Secure Synchronization Client | Transmit approved signed batches and receive scoped release/revocation/acknowledgement through central gateway. | SyncSession; SyncReceipt | SYS-EDG-001; SYS-PLT-005 |
| `SITE-C11` | Local Observability & Audit Buffer | Capture minimized health/metrics/audit references with integrity and quota; avoid raw payload logging. | LocalTelemetryBuffer; AuditDigest | SYS-PLT-006; SYS-PLT-003 |
| `SITE-C12` | Update, Recovery & Safe-Degraded Controller | Stage signed updates, verify rollback protection and enter safe degraded/quarantine state on faults. | UpdateState; RecoveryCheckpoint; SafeModeState | SYS-EDG-001; SYS-PLT-006 |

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
| `SITE-IF-001` | Qualified hardware → SITE-C01 | `DeviceBootAttestation` | Device identity, boot measurements, firmware, protected key ref and nonce response. | Hardware-root evidence checked centrally. | Mismatch/key loss => QUARANTINE. |
| `SITE-IF-002` | SYS-EDG-001 → SITE-C02 | `SignedHostProfile` | OS/runtime digest, hardening profile, allowed workloads, patch baseline and expiry. | Central signature, node/site binding and anti-rollback. | Expired profile => safe maintenance mode. |
| `SITE-IF-003` | SYS-PLT-005 / approved source → SITE-C03 | `ApprovedLocalSourceFeed` | Source ID, connector, endpoint, schema, purpose, fields, transfer scope and expiry. | Per-source authorization; allow-list and protected credentials. | Unexpected host/schema => stop and quarantine. |
| `SITE-IF-004` | SITE-C03 → SITE-C04 | `SourceValidationRequest` | Envelope, schema/version, checksum, source timestamp, provenance and idempotency key. | Signed schema/source identity; payload untrusted until valid. | Invalid signature/schema/time => quarantine. |
| `SITE-IF-005` | SITE-C04 → SITE-C05 | `ValidatedLocalRecordRef` | Digest, permitted fields, class, purpose, retention and lineage. | Policy obligations before transformation. | Unknown class/purpose => reject. |
| `SITE-IF-006` | SITE-C05 → SITE-C06 | `MinimizedLocalProduct` | Aggregate/version, cohort threshold, transform version, source digests, lineage and retention. | No raw export; encryption and class-specific retention. | Threshold not met => suppress/HOLD. |
| `SITE-IF-007` | SITE-C05/C06 → SITE-C08 | `ApprovedInferenceInput` | Feature schema/version, model input contract, purpose, digest and minimization proof. | Scope matches model card/release. | Contract mismatch => reject inference. |
| `SITE-IF-008` | SITE-C09 → SITE-C02/C08/C10/C12 | `LocalPolicyReleaseVerdict` | Bundle/model/workload digest, signer, audience, sequence, validity, revocation freshness and lease. | Signature, clock uncertainty and anti-rollback; no local extension. | Expiry/time uncertainty => stop protected work. |
| `SITE-IF-009` | SITE-C07 → SITE-C10 | `SignedSyncBatch` | Batch ID, sequence, schema, purpose, class, digest, expiry and signer. | Only export-authorized products; replay-safe sequence. | Queue full => backpressure and stop intake before loss. |
| `SITE-IF-010` | SITE-C10 → SYS-EDG-001 FLE-C07 | `EdgeSyncBatch` | Signed data batch, node, sequence, schema, product refs, purpose and retry key. | mTLS/device identity; central recheck of acceptance and egress. | Network failure retains bounded queue; no silent drop. |
| `SITE-IF-011` | SYS-EDG-001 → SITE-C09/C12 | `SignedSiteControlPackage` | Site profile, policy, model/workload release, revocation/lease and monotonic sequence. | Central signature and node/site audience. | Invalid or rolled-back package rejected. |
| `SITE-IF-012` | SITE-C02/C08/C11/C12 → SYS-EDG-001 / SYS-PLT-006 | `EdgeNodeStatusEnvelope` | Health, version, resources, attestation, queue depth, drift flags and audit digest. | Minimized signed purpose-limited telemetry. | Missing telemetry => node health UNKNOWN. |
| `SITE-IF-013` | SITE-C12 → SYS-EDG-001 | `NodeSafeStateReceipt` | Node/site, safe mode, reason, last valid lease, workloads, checkpoint and evidence digest. | Signed identity; receipt does not clear quarantine. | Central authorization required for rejoin. |
| `SITE-IF-014` | SYS-PLT-002/003 → SITE-C03..C12 | `LocalPolicyObligationSet` | Purpose, field mask, aggregation, retention, no-export, inference scope, audit and expiry. | Signed bundle; fail closed on missing obligations. | No current policy => maintenance/status only. |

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
