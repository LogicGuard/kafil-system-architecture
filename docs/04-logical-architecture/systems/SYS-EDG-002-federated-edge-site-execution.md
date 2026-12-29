# KAFIL-SYS-EDG-002 — Federated Edge Site Execution

- Status: `PROPOSED_SYSTEM_DEFINITION_DRAFT`; version 0.1.0
- Functional alignment: EDGE_DATA_PLANE; partition: FEDERATED_EDGE_SUBSYSTEM
- Component/interface registers: `system-catalog/SYS-EDG-002-component-register.csv`, `system-catalog/SYS-EDG-002-interface-register.csv`
- Proposed logical elements: 10 components / 10 interfaces
- Technology: `NOT_SELECTED`; verification: `NOT_VERIFIED`

## Mission and system boundary

Provide a separately trusted local execution environment for approved source validation, minimization, bounded aggregate processing, advisory inference, encrypted buffering and controlled synchronization.

### Included responsibilities

- Local approved-source gateway
- Schema/integrity validation and minimization
- Allow-listed aggregate preprocessing and approved inference
- Encrypted bounded local storage and event buffer
- Store-and-forward synchronization and local observability
- Signed update verification, safe degraded mode and quarantine

### Explicit exclusions

- Local policy authoring or scope expansion
- Consequential decision approval
- Autonomous external action
- Person-level surveillance, targeting or personal risk scoring
- Unbounded raw-data export

## Logical component decomposition

| ID | Name | Responsibility | Authority data | Inputs | Outputs | Dependencies | Trust boundary |
|---|---|---|---|---|---|---|---|
| ESE-C01 | Hardware Root of Trust & Secure Boot | Establish device-bound boot integrity evidence and secure key custody boundary. | DeviceKeyReference; BootMeasurementSet | Hardware root-of-trust, signed firmware and boot measurements | Attestation evidence and integrity state | SYS-PLT-002; SYS-EDG-001; site owner | Private key material remains hardware-bound; failed/unknown boot => quarantine. |
| ESE-C02 | Host Runtime & Workload Isolation | Run only centrally approved, isolated workloads within site-qualified compute and resource boundaries. | LocalWorkloadState; RuntimeAttestation | Signed runtime artifact, policy bundle, resource profile | Isolated workload state and health | SYS-PLT-004; SYS-PLT-006; SYS-EDG-001 | No privileged unapproved workloads; network and storage least privilege. |
| ESE-C03 | Approved Local Source Gateway | Accept only allow-listed, purpose-bound source records or references from approved site connectors. | LocalSourceReceipt; InputScopeDecision | Approved source connector, schema, legal/purpose and site scope | Validated source references and reject/quarantine receipt | SYS-DOM-001; SYS-PLT-002; SYS-PLT-003 | No unapproved collection; no covert observation; source ownership remains external. |
| ESE-C04 | Data Minimization & Quality Gate | Validate schema, integrity, quality, minimization and classification before local processing. | MinimizationReceipt; QualityAssessment | Approved source records, data contract, retention and policy refs | Minimized aggregate input or HOLD/quarantine | SYS-PLT-003; SYS-PLT-001 | Unknown class/purpose/retention => HOLD; do not retain prohibited raw data. |
| ESE-C05 | Bounded Aggregate Preprocessing | Produce allow-listed aggregate indicators for approved system/economic/infrastructure use cases. | AggregateFeatureSet; ProcessingReceipt | Minimized source records; approved transformation/model and aggregate scope | Versioned aggregate product references | SYS-DOM-002; SYS-DOM-003; SYS-PLT-004 | Aggregation thresholds and re-identification controls; no person-level output. |
| ESE-C06 | Advisory Local Model Runtime | Execute only signed, approved local inference models and mark results advisory with uncertainty/provenance. | EdgeInferenceResult; AbstentionReceipt | Approved model release; aggregate inputs; current signed policy lease | Advisory result, abstention or HOLD | SYS-PLT-004; SYS-EDG-001; SYS-PLT-003 | No consequential decision authority, no tool/action interface, human review required. |
| ESE-C07 | Encrypted Bounded Store & Event Buffer | Persist only approved local outputs and synchronization batches in encrypted, quota/TTL-bounded storage. | LocalBufferManifest; RetentionReceipt | Aggregate outputs, retention and legal-hold policy, quota state | Encrypted local object refs and queue state | SYS-PLT-003; SYS-PLT-006 | Legal hold is respected; expiry/deletion verified; no unbounded offline queue. |
| ESE-C08 | Replay-Safe Synchronization Agent | Transfer signed, sequence-bound aggregate products to the central gateway and process durable receipts. | SyncBatch; SyncReceipt | Approved exports, node identity, sequence and destination decision | Durable receipt and reconciliation state | SYS-EDG-001; SYS-PLT-001; SYS-PLT-002 | At-least-once delivery; eventId/sequence idempotency; expiry does not broaden rights. |
| ESE-C09 | Local Policy Enforcement Point | Enforce current signed policy and lease locally without authoring, broadening or extending permissions. | LocalPolicyDecision; EnforcementReceipt | Signed policy bundle, identity, resource/action, purpose and classification | Permit/deny/hold with obligation receipt | SYS-PLT-002; SYS-PLT-003; SYS-EDG-001 | PDP unavailable/lease expired/clock uncertainty => HOLD or approved safe degraded mode. |
| ESE-C10 | Local Observability & Update Recovery | Collect minimized health and verify signed atomic updates, recovery and local quarantine state. | LocalHealthRecord; UpdateRecoveryReceipt | Runtime metrics, signed update manifest, recovery policy | Health telemetry, update state and rollback receipt | SYS-PLT-006; SYS-EDG-001; SYS-PLT-004 | No update bypass; rollback only to approved signed release; telemetry excludes secret/raw payload. |

All component rows remain `PROPOSED_LOGICAL_COMPONENT`; technology `NOT_SELECTED`; verification `NOT_VERIFIED`.

## Logical interface decomposition

| ID | Producer | Consumer | Direction | Contract | Schema | Transport | Authorization | Failure |
|---|---|---|---|---|---|---|---|---|
| ESE-IF-001 | ECF-C04 / ECF-C05 | ESE-C02 / ESE-C09 | INBOUND_SIGNED_SITE_POLICY | SignedPolicyAndWorkloadBundle | TBD | NOT_SELECTED | mTLS node identity; signature, scope, expiry and compatibility verified. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-002 | Hardware TPM / secure boot | ESE-C01 / ECF-C03 | OUTBOUND_ATTESTATION | DeviceAttestationEvidence | TBD | NOT_SELECTED | Device-bound key; signed challenge response; no reusable static proof. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-003 | Approved site source adapter | ESE-C03 | INBOUND_APPROVED_SOURCE | ApprovedLocalSourceEnvelope | TBD | NOT_SELECTED | Explicit allow-list and legal/purpose/scope validation. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-004 | ESE-C03 / ESE-C04 | ESE-C05 | INTERNAL_MINIMIZED_AGGREGATE | MinimizedAggregateInput | TBD | NOT_SELECTED | Aggregate threshold and re-identification gate; no person-level data. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-005 | ESE-C05 / SYS-PLT-004 | ESE-C06 | CONTROL_APPROVED_MODEL_INPUT | ApprovedModelAndFeatureManifest | TBD | NOT_SELECTED | Exact central approval and current site lease required. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-006 | ESE-C06 / ESE-C05 | ESE-C07 | OUTBOUND_LOCAL_PRODUCT | AdvisoryAggregateProduct | TBD | NOT_SELECTED | Approved purpose/export destination; no consequential action. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-007 | ESE-C07 / SYS-EDG-001 | ESE-C08 | INTERNAL_SYNC_BATCH | SignedBoundedSyncBatch | TBD | NOT_SELECTED | Node/workload identity and explicit export grant. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-008 | ESE-C08 | ECF-C06 | OUTBOUND_CENTRAL_SYNC | EdgeSyncBatch | TBD | NOT_SELECTED | mTLS; valid lease; schema and anti-replay check. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-009 | ECF-C06 | ESE-C08 | INBOUND_DURABLE_RECEIPT | EdgeSyncReceipt | TBD | NOT_SELECTED | Receipt bound to exact batch ID/digest and node. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| ESE-IF-010 | ESE-C09 / ESE-C10 | ECF-C07 / SYS-PLT-006 | OUTBOUND_HEALTH_SECURITY | EdgeSiteHealthTelemetry | TBD | NOT_SELECTED | Attested workload identity and minimized telemetry scope. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |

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

This is the site execution/data plane. It verifies central signatures and lease bounds, validates/minimizes approved local input, performs allow-listed aggregate preprocessing and advisory inference, buffers encrypted outputs, and synchronizes signed batches. It must not author policy, extend leases, promote models, grant authority, or make consequential decisions. Expired policy/model or uncertain time causes HOLD or approved safe degraded mode.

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


## Internal site-plane orchestration — proposed realization

### Site processing and synchronization flow

1. **ESE-C01** establishes boot-integrity and hardware-bound key evidence. Failed or unknown boot posture blocks further trust and yields quarantine/HOLD.
2. **ESE-C02** runs only centrally approved, isolated workload releases within a site-qualified resource/network/storage envelope.
3. **ESE-C09** evaluates the signed policy bundle locally for each protected operation. It is an enforcement point only; it cannot author policy or extend the lease.
4. **ESE-C03** accepts only allow-listed, purpose-bound source references and records local source receipts.
5. **ESE-C04** validates schema, integrity, classification, minimization, quality and retention before any local processing. Unknown purpose/class/retention means HOLD.
6. **ESE-C05** produces aggregate features/indicators from approved, minimized data, enforcing aggregation and re-identification controls.
7. **ESE-C06** runs only signed approved models, returning advisory output, uncertainty/provenance or abstention. It has no tool/action interface or consequential authority.
8. **ESE-C07** stores only approved aggregate products and sync batches in encrypted, quota/TTL-bounded local storage, respecting legal hold and deletion.
9. **ESE-C08** sends signed monotonic sequence-bound batches to ECF-C06 and processes a durable receipt. Duplicate/reordered messages are reconciled without duplicate side effects.
10. **ESE-C10** records minimized local health/update state and verifies signed atomic updates; rollback is permitted only to an approved non-revoked release.

### Proposed site lifecycle

`BOOT_VERIFY → NODE_ATTESTED → POLICY_VALIDATED → WORKLOAD_VALIDATED → SOURCE_SCOPE_APPROVED → DATA_MINIMIZED → LOCAL_PROCESSING → PRODUCT_SEALED → SYNC_PENDING → RECEIPT_RECONCILED`

Exception states: `HOLD`, `QUARANTINED`, `LEASE_EXPIRED`, `OFFLINE_BOUNDED`, `REJOIN_PENDING`, `UPDATE_ROLLBACK`, `RETIRED`. An offline site may continue only within a pre-approved signed lease and bounded workload scope; after expiry it enters HOLD/safe degraded mode.

### Invariants and site restrictions

- Hardware trust and workload identity are separate checks; neither alone authorizes data processing.
- All inputs carry source/purpose/classification/retention and lineage references.
- Aggregation must satisfy approved thresholds and re-identification controls; person-level output is prohibited.
- Model outputs are advisory and include abstention/uncertainty status; no autonomous decision or external action.
- Local persistence is encrypted, quota-bound, retention-bound and subject to legal hold/deletion.
- Sync is at-least-once, idempotent and replay-safe; sequence gaps and policy expiry are visible.
- No network, policy, model or storage fallback may broaden offline rights.

### Interface realization map

- `ESE-IF-001..002`: signed policy/workload bundles and device attestation.
- `ESE-IF-003..006`: approved local source, minimized aggregate inputs, approved model and advisory product.
- `ESE-IF-007..009`: internal signed sync batch, central transfer and durable receipt.
- `ESE-IF-010`: minimized local health/security telemetry.

All 10 interfaces remain logical drafts; hardware, operating system, runtime, local storage, accelerator, network and offline lease are not selected or qualified.

### Verification focus

Test secure boot failure, identity mismatch, expired policy lease, unapproved source, minimization bypass, re-identification suppression, model signature/revocation, resource quota, retention/legal hold, offline limit, batch replay, sequence gap, signed update rollback and rejoin attestation.
