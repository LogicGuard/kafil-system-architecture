# KAFIL Federated Edge — Technology Architecture and Deployment Reference

- Document ID: `KAFIL-ARCH-EDGE-TECH-0001`
- Version: `0.1.0`
- Date: `2026-12-27`
- Status: **PROPOSED TECHNOLOGY REFERENCE — NO PRODUCT OR HARDWARE SELECTED**
- Parent system: `KAFIL-SYS-EDG-002` Federated Edge Site Execution
- Central counterpart: `KAFIL-SYS-EDG-001` Central Edge Fleet & Release Management
- Parent logical architecture: `KAFIL-ARCH-EDGE-0001`
- Companion diagram: `docs/diagrams/23-edge-technology-stack.mmd`

## 1. Purpose and design authority

This document converts the existing Edge logical reference into a technology-oriented architecture that can be evaluated against real site workloads and constraints. It does **not** select a hardware vendor, OS image, container distribution, broker, database, model runtime or cryptographic product.

The Edge subsystem remains a bounded execution environment of the KAFIL platform. Central KAFIL remains authoritative for:
- platform and device trust;
- source/purpose/data-class authorization;
- policy authoring, signing, revision and revocation;
- model evaluation, approval, signing and revocation;
- workload catalogue, SBOM and release authorization;
- cross-site records and authoritative domain data;
- human decision approval, audit and fleet-wide quarantine.

An Edge site can execute only a pre-approved, signed, node/site-bound workload and data envelope. Inference is advisory. It cannot grant permissions, create policy, promote a model, approve a consequential decision or initiate an external action.

## 2. System boundary and design partitions

The logical Edge technology design is decomposed into eight engineering partitions:

| Partition | Scope | Trust authority |
|---|---|---|
| ET-01 Hardware & Root of Trust | CPU/accelerator, firmware, secure/measured boot, TPM/fTPM/secure element, power, storage and physical protection | Hardware evidence is evaluated centrally; local root cannot appoint other nodes |
| ET-02 Host OS & Platform Runtime | Immutable or hardened host OS, kernel, container runtime, service supervision and orchestration | Central signed baseline; local runtime executes only allow-listed artifacts |
| ET-03 Workload & Isolation | Local gateway, minimization, aggregate processing, inference and local read-only workspace | Workload identity and explicit per-workload permissions |
| ET-04 Local Data Plane | Local data classes, encrypted stores, durable buffer, metadata, lineage and retention | Domain/purpose policy; no local authority over central business truth |
| ET-05 Model & AI Runtime | Model format, inference provider, accelerator plugins, quantization and model cache | Central model registry and signed release |
| ET-06 Network & Federation | Site segmentation, management, local ingress, outbound synchronization, WAN failure and rejoin | Central sync gateway and scoped node identity |
| ET-07 Supply Chain & Lifecycle | Build, SBOM, signatures, offline import, staging, update, rollback, recovery and retirement | Central release authority and pinned trust roots |
| ET-08 Observability & Site Operations | Local logs/metrics/traces, audit buffer, health, capacity, incident and support | Central fleet observability; local read-only status only |

These are architecture partitions, not a required count of hosts, containers, services or Kubernetes namespaces.

## 3. Workload/site archetypes

No site profile has been qualified. The following archetypes organize trade studies and test plans.

| Profile | Primary workload | Compute class | Accelerator | Availability posture | Candidate runtime pattern |
|---|---|---|---|---|---|
| EDGE-GW | Source gateway, validation, minimization, sync, local status | General CPU gateway | None assumed | Single node with bounded recovery | Native service supervision or minimal container runtime |
| EDGE-CPU | Gateway plus aggregate feature processing and approved CPU inference | General CPU server | None required | Single node or site-defined standby | Native runtime or K3s only if workload orchestration justifies it |
| EDGE-AI | Approved inference and bounded batch analytics | CPU plus approved accelerator | Optional GPU/NPU | Single node with thermal/resource qualification | Runtime selected for model/hardware compatibility |
| EDGE-HA | Site-local continuity for approved local services | Multiple nodes and redundant storage/network | Optional | Named failure-domain availability | Multi-server K3s/etcd is a candidate, not an automatic choice |
| EDGE-DISCONNECTED | Bounded local operation while central link is absent | Any separately qualified site class | As approved by profile | Offline operation bounded by signed lease and queue capacity | Pre-staged signed artifacts, local trust roots and local recovery process |

A disconnected node is not a new privilege class. It operates only within the last valid signed scope and lease; expiry or uncertain time moves protected work to HOLD/safe degraded mode.

## 4. Hardware and root-of-trust architecture

### 4.1 Hardware blocks

Every qualified device requires an evidence-based inventory for:
- CPU architecture and supported kernel/driver lifecycle;
- memory capacity, bandwidth and ECC support where available;
- optional GPU/NPU and its device memory, driver/runtime support and thermal envelope;
- hardware-backed device identity and key protection;
- secure boot and firmware update controls;
- measured boot/attestation capability required by the site threat model;
- encrypted NVMe/SSD with endurance and power-loss characteristics;
- segmented and sufficiently isolated network interfaces;
- trusted time / holdover behaviour;
- power, UPS, thermal, enclosure and physical access constraints;
- recovery and replacement process.

### 4.2 Trust chain

The intended trust chain is:

`Hardware Root of Trust → Secure Boot → Measured Boot Evidence → Device Identity → Central Attestation Decision → Signed Site Policy → Workload/Model Verification → Runtime Activation`

Secure Boot and measured boot are distinct controls. Secure Boot validates the boot chain; measured boot records measurements for later evaluation. An installed TPM/fTPM alone does not prove that the entire chain is correctly configured.

**Technology candidates:**
- general-purpose x86 devices: TPM 2.0 plus platform Secure Boot and measured-boot evidence where supported;
- embedded/accelerator systems: SoC root-of-trust and vendor fTPM/TEE only when the exact product BSP, firmware version and attestation flow are qualified;
- storage-key binding: LUKS2 with TPM2 enrolment is a candidate on supported Linux systems; recovery keys and key-rotation/recovery procedures remain mandatory.

NVIDIA Jetson documentation provides a concrete vendor-specific example of Secure Boot and fTPM/measured-boot mechanisms on supported Jetson families. This is a feasibility reference, not a KAFIL hardware selection.

## 5. Host OS and runtime architecture

### 5.1 Host OS candidates

| Candidate | Suitable profile | Advantages | Engineering risks / checks | Status |
|---|---|---|---|---|
| Ubuntu Server LTS | General-purpose x86_64/ARM64 gateway or Edge server | Broad Linux ecosystem; candidate for systemd, containerd and K3s | Kernel/driver support, hardening baseline, upgrade and rollback process, hardware certification | CANDIDATE_NOT_SELECTED |
| Ubuntu Core 26 | Appliance-style embedded Edge device | Immutable/strictly confined design, managed OTA and air-gapped deployment support | Snap-based packaging model, driver and accelerator compatibility, exact hardware support, integration with KAFIL workload packaging | CANDIDATE_NOT_SELECTED |
| Vendor-supported embedded Linux | Accelerator appliance or OEM device | Potentially stronger driver/BSP support for selected hardware | Vendor support window, security patch cadence, reproducible image, attestation and recovery hooks | CANDIDATE_NOT_SELECTED |

OS choice must be driven by the exact device, driver stack, hardware-root evidence, long-term support, offline update method and recovery test. Ubuntu Core’s advertised security/OTA properties do not remove the need for KAFIL policy, signing, fleet and verification controls.

### 5.2 Runtime patterns

Three patterns are retained; they are not interchangeable:

1. **Native services (systemd) plus containerd where needed** — candidate for a gateway with a small stable workload, limited local orchestration requirements and constrained resources.
2. **Single-node K3s** — candidate when multiple containerized workloads need declarative deployment, health reconciliation, resource isolation and a consistent fleet lifecycle. It is not justified merely because KAFIL central uses microservices.
3. **K3s multi-server HA** — candidate only for a site that requires local control-plane continuity and has at least three qualified server nodes for embedded-etcd quorum, or an explicitly designed external datastore topology.

K3s is a lightweight, Kubernetes-conformant distribution with packaged containerd and related components, and its documentation describes air-gapped installation paths. Its published minimum server/agent requirements exclude the resources needed by application workloads; SSD performance matters, especially for etcd. Its CIS guidance also makes clear that host hardening, NetworkPolicy and API audit configuration require explicit work rather than being assumed enabled by default.

### 5.3 Container and workload isolation baseline

For any container-based profile:
- non-root process by default;
- read-only root filesystem where possible;
- drop all Linux capabilities then add only narrowly justified capabilities;
- no privileged containers in the ordinary Edge baseline;
- no host PID/IPC/network namespaces by default;
- read-only and narrowly scoped host mounts;
- resource requests/limits and workload-specific CPU/memory/device quotas;
- default-deny ingress/egress with explicit per-workload network policy;
- device-plugin access only for qualified accelerator workloads;
- secrets injected by a protected provider, never baked into images or logs;
- signed immutable image digests, pinned versions and SBOMs;
- runtime security and audit configuration tested per selected orchestration pattern.

K3s/Kubernetes hardening is a configuration and evidence activity. Merely deploying K3s does not establish a hardened site.

## 6. Local data plane and persistence architecture

### 6.1 Data domains

Separate local persistence by purpose and retention class:

| Local data domain | Content | Default treatment |
|---|---|---|
| D-01 Configuration & policy cache | Signed site profile, policy version, lease metadata and trusted roots | Integrity verified; limited writable state; no local policy authoring |
| D-02 Workload/model cache | Signed images, model artifacts, SBOM, digest and rollback references | Immutable after verification; activation is staged |
| D-03 Local source cache | Approved local source references and permitted source payloads | Minimized; encrypted; retention is policy-derived |
| D-04 Derived/feature products | Approved aggregate features and advisory inference products | Versioned with lineage, uncertainty and model/policy references |
| D-05 Durable event buffer | Export-approved records, sequence state, sync cursor and receipt references | Encrypted, bounded by quota/TTL/lease; backpressure before exhaustion |
| D-06 Operational telemetry | Minimized logs, metrics, traces and audit references | Separate quota and retention; redact payloads and secrets |
| D-07 Recovery metadata | Last-known-good config, update state and signed release manifests | Protected from ordinary workload write access |

Raw, derived, exportable, control and telemetry classes must not share an undifferentiated retention rule.

### 6.2 Candidate storage and queue technology

| Concern | Candidate | Fit | Caveat |
|---|---|---|---|
| Single-node metadata / small transactional state | SQLite with explicit journal, backup and concurrency design | Low operational footprint | Must prove crash recovery, concurrency behaviour, volume integrity and write/load envelope |
| Relational state with concurrent writers | PostgreSQL | Strong transactional model and mature WAL/backup mechanisms | Higher RAM/storage/operations cost; qualify for local hardware and offline recovery |
| Durable local event stream | NATS JetStream with file-backed streams | Persistence, replay and at-least-once delivery semantics | Does not provide exactly-once business effects; consumers need idempotency and deduplication |
| Minimal queue/outbox | Database outbox plus bounded encrypted spool | Simpler for a small connector/gateway profile | Replay, backpressure, corruption recovery and sequence semantics must be engineered |

The event buffer is not a domain database. The queue is not an authoritative decision ledger. Outbox commit, durable enqueue, central receipt and business acceptance are separate states.

### 6.3 Encryption and local key handling

The qualified design must define:
- full-disk or data-volume encryption;
- hardware-backed key protection where supported;
- TPM PCR binding and consequences of firmware/boot-chain change;
- recovery-key custody and tested break-glass procedure;
- key rotation/revocation;
- secure erase/cryptographic erase on device retirement;
- backup encryption and legal-hold interactions.

LUKS2/TPM2 integration through systemd tooling is a candidate mechanism on supported Linux systems. Device-key recovery must not depend solely on an unrecoverable local TPM state.

## 7. AI/ML and model-runtime architecture

### 7.1 Runtime selection model

| Runtime candidate | Hardware fit | Role | Selection gate |
|---|---|---|---|
| ONNX Runtime | Portable CPU/GPU/accelerator abstraction through Execution Providers | Preferred evaluation baseline for model portability | Verify model operator coverage, provider availability, packaging and actual hardware benchmark |
| NVIDIA TensorRT | NVIDIA GPUs/accelerators | Optimized inference engine for qualified NVIDIA deployments | Model conversion, precision validation, driver/CUDA compatibility, memory/thermal and accuracy regression |
| Intel OpenVINO | Supported Intel CPU/GPU/NPU product families | Optimized inference for qualified Intel edge platforms | Exact device support, driver/kernel compatibility, model coverage and measured performance |
| Vendor-specific NPU runtime | Specific SoC/NPU only | Optional acceleration | Vendor lifecycle, SBOM, security patch support and fallback/rollback qualification |

ONNX Runtime exposes hardware-specific Execution Providers; this can reduce application coupling to one accelerator family but does not make all models portable without operator and performance validation. TensorRT is NVIDIA-specific. OpenVINO support is hardware and OS-version specific.

### 7.2 Model activation gate

A model can become active only when all checks pass:
1. central approval reference is valid;
2. artifact signature and digest verify offline against the approved trust root;
3. model card, evaluation, limitations and safety classification are present;
4. model version matches the signed policy and site profile;
5. runtime/driver/hardware compatibility is recorded;
6. memory/latency/thermal benchmark meets site acceptance;
7. input schema, minimization contract and output schema are validated;
8. advisory fields, uncertainty and provenance are enforced;
9. rollback artifact and activation sequence are staged.

Edge model output is explicitly `advisoryOnly=true`, `consequentialDecisionAllowed=false`, and `humanReviewRequired=true`.

## 8. Software supply chain and offline update architecture

### 8.1 Central-to-edge release path

`Source Commit → Reproducible Build → Tests/Security Scans → SBOM/Provenance → Artifact Signing → Central Approval → Site-bound Release Manifest → Offline/Online Transfer → Edge Signature/Digest Verification → Staging → Health Check → Activation → Monitor → Rollback or Accept`

The release manifest must bind:
- site and node scope;
- workload/image digest and architecture;
- SBOM and provenance reference;
- model artifact digest and model card version;
- policy bundle version and validity lease;
- schema compatibility range;
- minimum host OS, kernel, runtime and accelerator driver;
- rollout ring, activation deadline and rollback reference;
- monotonically increasing release sequence.

### 8.2 Offline verification

Do not make an offline Edge node depend on a public transparency-log or identity provider being reachable at activation time. The release channel must deliver the signed artifact, verification bundle/trusted-root material and explicit signer identity policy. The site validates them locally against pinned, centrally provisioned trust roots.

Cosign/Sigstore is a candidate artifact-signing/verification toolchain. The exact signing mode, trust root, key custody, bundle format and offline verification test must be selected by the central supply-chain owner. An image is never activated on digest alone.

### 8.3 Air-gapped image distribution

Candidate delivery modes:
- central/site private OCI registry mirror for connected or periodically connected sites;
- signed architecture-specific image archives imported through controlled removable media for fully isolated sites;
- signed manifest and digest inventory imported before activation;
- no direct pull from public registries at the Edge site.

K3s documentation supports private-registry and manually loaded image paths for air-gapped installation. Each release must pin the K3s/runtime version and matching image set.

## 9. Network and federation architecture

Separate logical zones, even if the physical site uses fewer NICs:

| Zone | Role | Allowed flows |
|---|---|---|
| Z-LOCAL-SOURCE | Approved source/provider ingress | Allow-listed source-to-gateway paths only |
| Z-EDGE-WORKLOAD | Approved application and inference workloads | Explicit service-to-service paths; default deny |
| Z-EDGE-DATA | Local encrypted stores and queue | Only owner workload and security/backup agents |
| Z-EDGE-MGMT | Device management, attestation, update and local administration | Privileged, strongly authenticated and audited access |
| Z-EDGE-EGRESS | Central sync and telemetry egress | Initiated outbound from Edge to named central endpoints |
| Z-WAN-UNTRUSTED | Site/WAN transport | Never considered trusted by physical location |
| Z-CENTRAL-CONTROL | Fleet, policy, model, sync and audit services | Central authority; no direct remote DB path |

Transport design requirements:
- authenticated encrypted transport and distinct device/workload identities;
- default-deny firewall and network policies;
- explicit allow-list for source ingress, central sync and update distribution;
- no Edge-to-Edge site peering by default;
- no direct Edge connection to central domain write databases;
- outbound-initiated control/sync channel preferred where the site network permits;
- separate transport receipt from business acceptance;
- idempotent batch IDs, signed manifests, digest, monotonic sequence and durable receipt;
- link outage leads to bounded local buffering and policy-based backpressure.

Physical ports, addresses, protocols, VPN overlay, routing, bandwidth and QoS remain site-specific and not selected.

## 10. Device and workload lifecycle

`FACTORY_PROVISIONED → ENROLLMENT_PENDING → ATTESTATION_PENDING → BASELINE_APPLIED → READY → ACTIVE`

Controlled states:
- `DEGRADED`: local dependency or link degraded; only pre-approved functions continue.
- `DISCONNECTED`: central link unavailable; lease and local capacity govern permitted operations.
- `HOLD`: lease expired, clock uncertain, trust invalid, disk threshold reached or critical dependency failed.
- `QUARANTINED`: identity/posture/signature/integrity or security violation.
- `REJOIN_PENDING`: link restored; identity, attestation, policy refresh, sequence reconciliation and model checks required.
- `RETIRING`: centrally approved decommission and data/key disposition.

A disconnected node cannot extend its own lease. A local clock fault cannot be interpreted as a longer lease. Rejoining does not immediately restore ACTIVE status; it requires fresh trust and reconciliation.

## 11. Failure, degraded operation and recovery

| Failure | Detection | Edge response | Central response / recovery |
|---|---|---|---|
| Secure/measured boot mismatch | Attestation result does not match allowed baseline | Do not activate protected workloads; quarantine | Reject attestation, revoke/hold node, investigate and re-provision |
| Invalid policy/model/workload signature | Local verification failure | Reject package; preserve evidence | Revoke release or signer; issue corrected signed bundle |
| Policy lease expiry or clock uncertainty | Validity check fails | HOLD protected processing/export | Re-enroll/re-attest or issue new scoped lease after review |
| WAN disconnect | Sync heartbeat/timeout | Bounded store-and-forward; no permission expansion | Track stale nodes and accept only valid signed batches on rejoin |
| Local event queue full | Queue high-water mark / quota | Backpressure, pause ingestion, alert; no silent drop | Resolve link/capacity issue; replay from durable cursor |
| Local disk failure/corruption | SMART/FS integrity/storage errors | HOLD affected data path; preserve remaining metadata | Quarantine/rebuild and restore from approved recovery source |
| Runtime/orchestration failure | Liveness/readiness/host watchdog | Stop failed workload; keep policy/identity recovery path isolated | Roll back signed artifact or re-provision |
| Accelerator/driver failure | Runtime health/benchmark drift | Suspend inference; do not silently switch to unqualified provider | Reinstall approved runtime or use only a separately qualified CPU fallback |
| Model mismatch/drift | Input contract, output validation or monitored drift threshold | Stop model activation/use according to policy; advisory result withheld | Central evaluation, new release or revocation |
| Node compromise | Attestation/EDR/telemetry incident | Local quarantine where possible; block normal egress | Revoke node/workload identity and preserve evidence |

## 12. Technology trade-study and current candidate register

The machine-readable register is `system-catalog/edge-technology-decision-register.csv`. The current candidates are:

- Host OS: Ubuntu Server LTS vs Ubuntu Core 26 vs vendor-supported embedded Linux.
- Workload runtime: systemd/containerd for minimal profiles vs K3s where orchestration complexity justifies it.
- Local messaging: database outbox/spool vs NATS JetStream where durable stream/replay semantics justify a broker.
- Model runtime: ONNX Runtime as portability baseline; TensorRT and OpenVINO for compatible selected hardware.
- Device/storage trust: TPM2/fTPM/secure element with Secure Boot, measured boot and encrypted volumes.
- Artifact signing: organization-controlled Cosign/Sigstore or equivalent signing/verification chain with offline trust roots.
- Observability: OpenTelemetry Collector with bounded persistent queue/WAL; telemetry is not a substitute for application data buffering.

No option is selected in this release. The trade study must compare total lifecycle cost, security properties, update/rollback, local offline operation, driver support, workload resource envelope, operational burden, licensing, supplier lifecycle and recovery.

## 13. Capacity, benchmark and site qualification

Do not derive CPU/RAM/GPU/NPU or storage from model parameter count alone. Use the existing sizing method in `10-edge-capacity-and-site-qualification.md` and measure:
- approved workloads at realistic peak concurrency;
- p50/p95/p99 latency, throughput and resource pressure;
- CPU, memory, accelerator memory, thermals and power;
- storage IOPS, endurance, queue backlog and recovery rate;
- maximum approved offline duration and required queue capacity;
- update transfer and model staging time;
- crash, disk-full, power-loss, clock-drift and link-restoration behaviour.

Each site has its own profile, owner, data policy, workload set, support model, qualification record and acceptance signature.

## 14. Implementation and verification state

Current state:
- logical Edge architecture and component responsibilities: proposed;
- technology decision register: candidates only, all not selected;
- profile-to-technology allocation: design hypothesis only;
- system/hardware/site profile: TBD;
- accelerator and model runtime: not selected;
- interface routes, ports, network devices and trust-anchor products: not selected;
- Edge verification campaign: 30 existing test cases, all `NOT_RUN`;
- SysML model: registered only; parser validation remains `NOT_PARSER_VALIDATED`.

Technology acceptance requires a pilot site, representative workload, supplier lifecycle review, security/privacy review, full-stack benchmark, offline update/recovery test, FMEA review and accountable System Owner approval.

## 15. Authoritative technical references

The following current official documents were used to build the candidate trade study. They establish vendor/tool capabilities, not KAFIL product selection:

- K3s overview and air-gap installation: https://docs.k3s.io/ and https://docs.k3s.io/installation/airgap
- K3s hardware/network requirements and hardening: https://docs.k3s.io/installation/requirements and https://docs.k3s.io/security/hardening-guide
- Ubuntu Core 26 and security features: https://ubuntu.com/download/core and https://ubuntu.com/core/features
- NIST Zero Trust Architecture: https://www.nist.gov/publications/zero-trust-architecture
- NATS JetStream persistence and replay: https://docs.nats.io/concepts/jetstream
- OpenTelemetry Collector resiliency/WAL: https://opentelemetry.io/docs/collector/resiliency/
- PostgreSQL WAL and backup/recovery: https://www.postgresql.org/docs/current/wal-intro.html and https://www.postgresql.org/docs/current/backup.html
- systemd TPM2 / LUKS2 enrolment: https://www.freedesktop.org/software/systemd/man/latest/systemd-cryptenroll.html
- NVIDIA Jetson Secure Boot/fTPM references: https://docs.nvidia.com/jetson/archives/r39.2/DeveloperGuide/SD/Security/SecureBoot.html and https://docs.nvidia.com/jetson/archives/r39.2/DeveloperGuide/SD/Security/FirmwareTPM/BootFlow.html
- ONNX Runtime Execution Providers: https://onnxruntime.ai/docs/execution-providers/
- NVIDIA TensorRT: https://docs.nvidia.com/deeplearning/tensorrt/latest/
- Intel OpenVINO 2026 system requirements: https://docs.openvino.ai/2026/about-openvino/release-notes-openvino/system-requirements.html
- Sigstore Cosign verification: https://docs.sigstore.dev/cosign/verifying/verify/


## 15A. Source references

- [K3s upstream overview](https://docs.k3s.io/)
- [K3s air-gap installation](https://docs.k3s.io/installation/airgap)
- [K3s requirements and baseline sizing](https://docs.k3s.io/installation/requirements)
- [K3s hardening and manual security controls](https://docs.k3s.io/security/hardening-guide)
- [Ubuntu Core 26](https://ubuntu.com/download/core)
- [NIST Zero Trust Architecture](https://www.nist.gov/publications/zero-trust-architecture)
- [NATS JetStream persistence and replay](https://docs.nats.io/concepts/jetstream)
- [OpenTelemetry Collector resiliency](https://opentelemetry.io/docs/collector/resiliency/)
- [PostgreSQL WAL](https://www.postgresql.org/docs/current/wal-intro.html)
- [PostgreSQL backup and recovery](https://www.postgresql.org/docs/current/backup.html)
- [systemd TPM2 / LUKS2 enrolment](https://www.freedesktop.org/software/systemd/man/latest/systemd-cryptenroll.html)
- [NVIDIA Jetson Secure Boot](https://docs.nvidia.com/jetson/archives/r39.2/DeveloperGuide/SD/Security/SecureBoot.html)
- [NVIDIA Jetson fTPM / measured boot](https://docs.nvidia.com/jetson/archives/r39.2/DeveloperGuide/SD/Security/FirmwareTPM/BootFlow.html)
- [ONNX Runtime Execution Providers](https://onnxruntime.ai/docs/execution-providers/)
- [NVIDIA TensorRT](https://docs.nvidia.com/deeplearning/tensorrt/latest/)
- [Intel OpenVINO 2026 supported systems](https://docs.openvino.ai/2026/about-openvino/release-notes-openvino/system-requirements.html)
- [Sigstore Cosign verification](https://docs.sigstore.dev/cosign/verifying/verify/)
