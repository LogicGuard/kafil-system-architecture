# KAFIL Federated Edge Intelligence Reference Architecture

- Document ID: `KAFIL-ARCH-EDGE-0001`
- Version: 0.1.0
- Status: Proposed reference architecture; site profiles and hardware not approved
- Parent System: KAFIL platform / on-premises deployment
- System Element: Federated Edge subsystem

## 1. Architectural intent

The Edge subsystem extends selected, pre-approved KAFIL data-processing and AI inference capabilities to organization-controlled remote sites. Its purpose is to reduce unnecessary data movement, support local service continuity under constrained connectivity, and produce traceable aggregate analytical outputs.

Edge is a federated subsystem of the KAFIL platform, not a second independent command authority or a standalone decision platform.

## 2. Non-negotiable architecture constraints

1. Central on-premises KAFIL remains authoritative for platform policy, model approval, trust roots, service catalogue, governance and cross-site data-product ownership.
2. Edge nodes execute only workloads and data flows explicitly listed in a signed and time-bounded policy bundle.
3. Edge inference outputs are advisory analytical products; they cannot approve consequential decisions or initiate autonomous external actions.
4. Edge nodes cannot author platform-wide policies, promote models, grant authority or alter the permitted data-transfer envelope.
5. The disconnected mode is bounded by the last valid signed policy/model lease and local safety state. Expired policy or model validity results in HOLD / safe degraded operation, not a permissive fallback.
6. No person-level surveillance, person-risk scoring, target identification, coercive optimization or unauthorized cyber function is included in the Edge operating baseline.
7. Raw data is not transferred by default. Local minimization and aggregate output are preferred; each export class requires an explicit policy.
8. An Edge node is not trusted because it is inside a remote site or connected to a private network. Identity, device posture, workload identity and resource policy are checked.
9. Every inference and synchronization event carries provenance, model version, policy version, time and correlation identifiers.
10. Edge node compromise or loss must be containable without granting the node authority over the central platform.

## 3. Logical topology

`Central On-Prem Platform ↔ Federated Site Gateway ↔ Edge Compute Node(s) ↔ Approved Local Data Sources`

The WAN/site link is treated as an untrusted, intermittent transport path. Each edge site has a local trust boundary and separate identity.

### Central platform responsibilities

- Fleet inventory and node enrollment authority.
- Device identity, certificate lifecycle and attestation policy.
- Signed policy-bundle authoring and distribution.
- Model registry, model cards, validation, approval, signing and revocation.
- Edge workload catalogue and compatibility matrix.
- Data-transfer policy and export authorization.
- Event and schema governance.
- Central monitoring, audit and incident coordination.
- Site configuration, rollout rings and rollback authorization.
- Cross-site data products and analytics.

### Edge site responsibilities

- Authenticate approved local data sources and enforce source scope.
- Validate schema, integrity, classification, timestamps and purpose.
- Minimize, normalize and locally aggregate permitted data.
- Run only approved local feature processing and model inference.
- Preserve local evidence lineage and model/policy provenance.
- Buffer events and output products in encrypted bounded storage.
- Apply signed export/retention policy.
- Report health, policy age, model age, sync status and security posture.
- Enter degraded, disconnected or quarantine modes safely.

## 4. Edge node component architecture

| Component ID | Component | Responsibility | Persistent state | Trust / authority boundary |
|---|---|---|---|---|
| EDGE-C01 | Node Identity Agent | Workload/node identity, certificate renewal and identity status | Device identity reference, certificate metadata | Cannot issue trust for other nodes |
| EDGE-C02 | Attestation Agent | Verify secure boot / measured posture evidence where supported | Attestation result and timestamp | Reports posture; central policy decides acceptance |
| EDGE-C03 | Edge Workload Runtime | Run approved containers and model-serving processes | Runtime metadata and signed image references | Executes allow-listed workload only |
| EDGE-C04 | Local Data Gateway | Receive approved source/system data, validate origin and schema | Source refs, validation results | No unrestricted connector or arbitrary egress |
| EDGE-C05 | Data Minimization & Quality | Normalize, aggregate, redact/minimize and quarantine | Quality and transformation metadata | Cannot broaden data purpose |
| EDGE-C06 | Local Event Buffer | Store-and-forward event and result envelopes | Encrypted bounded queue, sequence state | Bounded by quota, TTL and retention |
| EDGE-C07 | Local Feature Processor | Compute approved local features for system-level/aggregate analytics | Feature version, lineage and freshness | No person-level profiling feature domain |
| EDGE-C08 | Edge Model Runtime | Execute approved and compatible model versions | Model package digest, runtime logs | Inference only; cannot approve or promote |
| EDGE-C09 | Edge Policy Enforcement Agent | Enforce cached signed policy and validity lease | Signed policy version and monotonic validity metadata | No local policy authoring or policy broadening |
| EDGE-C10 | Sync Agent | Authenticate central channel, sync manifests and approved data products | Sync cursor, sequence, retry and receipt records | Only policy-allowed channels and payload classes |
| EDGE-C11 | Observability Agent | Collect local metrics/logs/traces and queue when disconnected | Telemetry buffer and local counters | Redacts secrets and restricted payload data |
| EDGE-C12 | Update / Recovery Agent | Verify signed software/model/policy bundles, staged activation and rollback | Update manifest, previous approved version | Activation requires valid signature and compatibility |
| EDGE-C13 | Local Workspace Adapter | Present local service/analytics status and evidence | User session reference, read cache | Read-only or bounded operations; no decision authority |
| EDGE-C14 | Secure Local Store | Encrypt local source references, products, cache and queue | Encrypted local data and key handles | Keys protected by platform trust anchor where available |

## 5. Central Edge management services

| Service ID | Central capability | Authoritative function |
|---|---|---|
| EDGE-M01 | Edge Fleet Registry | Node/site inventory, lifecycle and ownership |
| EDGE-M02 | Device Trust / PKI Integration | Enrollment, credential lifecycle and revocation |
| EDGE-M03 | Attestation Policy Service | Posture rules and node acceptance decisions |
| EDGE-M04 | Edge Policy Authoring | Signed scope, data, model, retention and transfer policies |
| EDGE-M05 | Edge Model Release Manager | Model card, evaluation, approval, packaging, signing and staged release |
| EDGE-M06 | Edge Workload Catalogue | Approved images, runtimes, hardware compatibility and resource profiles |
| EDGE-M07 | Edge Sync Gateway | Authenticated ingest, receipt, sequence and replay control |
| EDGE-M08 | Fleet Observability | Node health, version compliance, model/policy age and sync state |
| EDGE-M09 | Edge Incident / Quarantine Manager | Quarantine, evidence preservation, release and recovery workflow |
| EDGE-M10 | Edge Configuration Baseline | Desired configuration, drift detection and signed configuration releases |

## 6. Workload placement profiles

| Profile | Hardware class | Workloads | Intended operating mode |
|---|---|---|---|
| EDGE-GW | Small gateway / general CPU | Local Data Gateway, Policy Agent, Buffer, Sync, Telemetry | Connector, validation and store-and-forward |
| EDGE-CPU | General CPU / memory | Gateway plus normalization, aggregate feature processing and light inference | CPU analytics |
| EDGE-AI | CPU + approved GPU/NPU | Approved local inference and bounded batch analytics | Accelerator inference; no autonomous decisions |
| EDGE-HA | Multiple nodes / redundant storage/network | Gateway, local buffer, runtime, monitoring and recovery | Site-level resilience |
| EDGE-DISCONNECTED | Isolated local hardware | Strictly pre-approved runtime, signed policy cache and encrypted local store | Bounded disconnected operation |

Not every candidate service is deployable at Edge. Deployment requires a specific site use case, workload profile, security review, service owner and data-transfer policy.

## 7. Functional allocation to Edge

| Source module / capability | Edge allocation | Gate / rationale |
|---|---|---|
| L1 authorized source intake | Selected connectors only | Source authorization and site scope required |
| L1 aggregate economic observations | Selected local normalization | Aggregate, licensed/public and purpose-limited datasets only |
| L2 multimodal/data normalization | Optional local preprocessing | Rights, privacy, integrity and resource review |
| L2 evidence/lineage | Local evidence references and integrity metadata | No uncontrolled central evidence-store ownership |
| L3 hypothesis / trend inference | Approved model inference only | No autonomous policy decision; confidence and uncertainty required |
| L3 systemic resilience analysis | Selected bounded analytics | Aggregate/system-level scope only |
| L4 Decision Governance | Central only | Human approval/decision records remain centrally authoritative |
| L5 Planning | Central by default | Edge may provide local read projections only |
| L6 Simulation | Optional bounded nonviolent resilience model only | Isolated quotas, approved model and explicit test/evaluation |
| L7 workflow / operations | Local health and alert capture only | No autonomous command execution; central workflow authority retained |
| F0 event buffer / schema cache | Local constrained capability | Central schema and event governance remains authoritative |
| F0 identity/policy integration | Local enforcement agent | Signed cache only; cannot author or broaden policy |
| F0 audit/observability | Local buffer and secure telemetry | Central retention and governance policy remains authoritative |

## 8. Data and inference path

1. Local source is registered in the permitted-source list.
2. The gateway authenticates the source and validates its allowed purpose.
3. The data quality component checks schema, integrity, timestamp and classification.
4. Data minimization removes or aggregates fields not required for the approved local use.
5. The feature processor derives only allow-listed aggregate/system features.
6. The model runtime verifies model ID, digest, compatibility and validity.
7. Inference creates a typed result including model version, policy version, input references, uncertainty, limitations and timestamps.
8. The policy agent classifies the output and decides whether it may be stored locally, synchronized, or must be quarantined.
9. The buffer stores the output in a bounded encrypted queue.
10. The Sync Agent transmits only an approved product class and receives an auditable central receipt.

## 9. Edge data classes

- **Local-only raw:** retained locally under approved source/legal/retention policy; no export by default.
- **Local derived:** features or intermediate products retained under local purpose and minimization policy.
- **Exportable aggregate:** explicitly approved summary/product for central synchronization.
- **Security telemetry:** minimized telemetry subject to security and privacy policy.
- **Control metadata:** node identity, versions, attestation and health; excludes credentials and private keys.
- **Quarantined:** invalid, unauthorized, stale or policy-incompatible material; inaccessible to analytical consumers until disposition.

## 10. Consistency and synchronization

- Central platform owns global identifiers and authoritative domain aggregates.
- Edge-created records use node-scoped ID namespace plus monotonic sequence and global correlation ID.
- Central synchronization is at-least-once; deduplication and idempotent application are mandatory.
- Event time, edge capture time, local processing time and central receipt time are distinct.
- A local product never silently overwrites central authoritative data.
- Conflicts are resolved by the owning context or quarantined for review.
- Local offline queues have a signed quota, TTL and retention policy.

## 11. Edge trust and security

- Device identity is unique and centrally enrolled.
- Workload identity is separate from human identity.
- Mutual authentication and encrypted communication protect the central channel.
- Secure boot / measured boot / TPM-backed trust may be selected according to hardware capability and threat model.
- Local data and queues are encrypted at rest.
- Policy bundles, models, container images and update packages are signature-verified.
- Revocation, expiry and policy freshness are evaluated before protected operation.
- Node quarantine blocks normal workload and export channels.
- The Edge node is not trusted solely by network location or physical site membership.

## 12. Failure and degradation model

- Central unavailable: Edge remains within last valid signed policy lease.
- Identity/attestation invalid: node enters quarantine.
- Policy expired: protected inference/sync is suspended; no permissive mode.
- Model expired/revoked: that model is disabled; only an explicitly approved compatible fallback may be used.
- Local storage full: apply bounded backpressure; reject or quarantine new payloads rather than silently dropping governed data.
- Clock out of tolerance: mark timestamps untrusted and block actions dependent on current validity/expiry.
- Sync conflict: hold conflicting batch and invoke owner reconciliation.
- Node integrity failure: quarantine and preserve approved forensic evidence.

## 13. Technology candidates

KubeEdge is one possible cloud-edge orchestration candidate. CNCF announced its graduation in October 2024 and describes it as extending Kubernetes orchestration, edge application management, metadata synchronization and device management. It is not selected by this architecture. Other lightweight Kubernetes, container and system-service approaches must be evaluated against the actual site profile.

## 14. Acceptance gates before a site is enabled

- Approved site purpose, owner and system boundary.
- Asset inventory and hardware/software bill of materials.
- Threat model and trust-boundary review.
- Node identity and attestation evidence.
- Approved source/data class and transfer policy.
- Approved workload/model list and compatibility matrix.
- Retention, deletion, backup and recovery plan.
- Offline mode lease and safe-degradation criteria.
- Monitoring, incident, quarantine and support procedures.
- Verification evidence and site acceptance authority.
