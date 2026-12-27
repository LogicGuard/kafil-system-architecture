# KAFIL Edge Federation, Connectivity and Offline Synchronization

- Document ID: `KAFIL-ARCH-EDGE-0003`
- Version: 0.1.0
- Status: Proposed data-plane and synchronization architecture

## 1. Federation model

The central on-premises platform remains the control/governance authority. Each Edge site is a separately identified execution and data-processing domain.

Federation does not mean shared trust, shared writable storage or global database replication. It means explicitly governed exchange of signed configuration, approved model packages, health/attestation evidence and policy-permitted data products.

## 2. Separate planes

### Management / control plane
- node inventory and desired state;
- identity, attestation and credential lifecycle;
- policy and model release;
- workload rollout and rollback;
- incident, quarantine and maintenance;
- fleet telemetry and compliance.

### Data plane
- approved local source ingestion;
- local validation and transformation;
- local inference and output generation;
- encrypted local event buffer;
- authenticated transfer and central receipt.

The data plane does not grant management authority. Management-plane failure cannot cause the Edge data plane to broaden its policy.

## 3. Connectivity states

| State | Detection / condition | Permitted operation | Control |
|---|---|---|---|
| CONNECTED | Authenticated link and central service health | Normal approved sync and operation | Continuous policy and posture refresh |
| DEGRADED | Loss, latency or error rate outside approved profile | Local approved processing and bounded queueing | Reduce transfer; preserve sequence and audit |
| DISCONNECTED | No authenticated central channel | Approved local processing within policy/model lease | No policy/model promotion; bounded store-and-forward |
| REJOINING | Link restored but node not yet reconciled | Identity, attestation, policy refresh and queue validation | No unrestricted sync or normal operation before checks |
| QUARANTINED | Identity, integrity, security or policy failure | Recovery/health/forensics only | Block normal data plane and export |

Exact timeouts and thresholds are deployment parameters and must be established through workload/network requirements and tests.

## 4. Store-and-forward protocol

A synchronized batch contains:
- batch ID and node/site ID;
- monotonic sequence start/end;
- event time and capture/processing timestamps;
- schema and policy versions;
- classification and purpose;
- payload references and digest manifest;
- encryption key/certificate reference;
- signature / attestation reference;
- expiry and retention policy;
- correlation/causation references.

Processing:
1. Edge constructs a batch manifest.
2. Local policy verifies payload classes and permitted destination.
3. Payload is encrypted and signed.
4. Sync Agent submits the batch using mutual authentication.
5. Central gateway verifies node identity, signature, sequence and policy scope.
6. Central acknowledges a durable receipt and records the batch digest.
7. Domain owner validates data schema, authorization, duplicate state and lineage.
8. Valid items are idempotently applied; invalid/conflicting items are quarantined.
9. Edge marks acknowledged sequence and removes local payload only when retention policy permits.

At-least-once delivery is the default. Exactly-once claims are avoided; idempotency, durable receipts and reconciliation provide the business-level guarantee.

## 5. Sequence, replay and conflict control

- Each node maintains a durable monotonic sequence per stream.
- Each event has globally unique event ID plus node namespace.
- Central maintains receipt/deduplication state.
- Replay requires an authorized resynchronization process.
- Expired batches are quarantined or disposed according to policy; they are not silently reclassified.
- Out-of-order records are retained with original timestamps and sequence metadata.
- Concurrent corrections use authoritative context versioning.
- No last-write-wins behavior for decision, approval, evidence or governance records.

## 6. Data transfer governance

Each permitted flow declares:
- source and destination node/site/context;
- data product / schema;
- data class;
- purpose and legal/contract basis;
- minimization/transformation requirement;
- permitted direction;
- maximum batch size/rate and retention;
- encryption/signature requirements;
- owner, review date and expiry.

Raw data transfer is denied by default. Only explicitly approved fields, aggregates and products are synchronized.

## 7. Offline policy and model lease

A node may use its cached policy/model only while:
- signature is valid;
- bundle scope matches the node/site;
- validity window has not expired;
- local clock confidence is acceptable;
- model/runtime compatibility remains valid;
- no locally known revocation/quarantine condition exists.

The policy lease cannot be extended by the Edge node. If the lease expires while disconnected, protected processing stops or transitions to an explicitly approved safe fallback. The node records stale-state evidence and waits for central revalidation.

## 8. Central reconciliation

Reconciliation separates:
- transport receipt;
- schema validity;
- source/purpose authorization;
- data quality;
- domain consistency;
- business acceptance;
- retention/disposition.

A received batch is not automatically accepted as trusted domain data. Its receipt, validation and acceptance states are separately auditable.

## 9. Bandwidth and congestion management

- Prioritize control-plane safety/identity and critical health metadata.
- Use bounded batch size and configurable backpressure.
- Compress only when compatible with integrity and data classification.
- Schedule bulk transfer within approved windows if necessary.
- Do not starve revocation or security/quarantine communications behind bulk data.
- Maintain local queue and disk-pressure alarms.
- Define explicit behavior for queue saturation: pause, reject or quarantine based on data class; never silently discard required audit/evidence records.

## 10. Time and clock resilience

- Use an approved trusted time source.
- Track clock offset and confidence.
- Preserve event time, local capture time and central receipt time.
- If clock uncertainty exceeds policy tolerance, mark data as time-untrusted.
- Do not use an untrusted clock to extend certificate, policy or model validity.
