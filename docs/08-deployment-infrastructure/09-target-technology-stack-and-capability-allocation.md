# KAFIL Target Technology Stack and Capability Allocation

- Document ID: `KAFIL-DEP-TECH-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `CANDIDATE_ARCHITECTURE_PENDING_TRADE_STUDY_AND_OWNER_APPROVAL`
- Machine-readable register: `system-catalog/technology-selection-candidate-register.csv`
- Architecture baseline: on-premises deployment; microservices; L1–L7 with horizontal F0; bounded federated Edge.

## 1. Purpose

This document defines a coherent target technology profile to guide proof-of-concept work and implementation planning. It does not select or authorize production technology. The machine-readable register identifies 24 capabilities, reference candidates, alternatives, decision criteria, system allocation and a verification-oriented PoC gate. All records remain `CANDIDATE_NOT_SELECTED` until a technology ADR is accepted.

## 2. Target technology architecture

### 2.1 Control and execution plane

- **Orchestration:** on-prem Kubernetes is the deployment control plane. RKE2 is the current reference candidate; kubeadm-managed Kubernetes and OpenShift remain alternatives. Use a minimum three-control-plane topology for high availability, separate management and workload pools, and explicit disconnected/air-gap image promotion.
- **Container runtime:** containerd candidate; image signature verification and runtime admission are mandatory controls.
- **Network:** Cilium candidate for network policy and observability; Calico remains an alternative. Default-deny segmentation is required between management, application, data, AI, observability, backup and external integration trust zones.
- **Exposure:** a dedicated API gateway/ingress tier, with allow-listed external connectors and separate internal service exposure. Do not expose service ports directly to user or external networks.
- **Deployment management:** GitOps is the target operating pattern. Argo CD is a candidate; release promotion must be signed and environment-specific. A green build is not production authorization.

### 2.2 Domain and data plane

- **Transactional authority:** PostgreSQL is the reference OLTP candidate. Each bounded context owns its write model and credentials. A shared physical cluster may host isolated databases during the first release, but cross-service writes and shared persistence models are prohibited.
- **Event distribution:** Kafka is the central event backbone candidate. Redpanda is an alternative; NATS JetStream is a candidate for bounded Edge store-and-forward rather than a blanket replacement for central event governance.
- **Contract governance:** JSON Schema, OpenAPI 3.1 and AsyncAPI 3.0 remain the contract languages already represented in the repository. Add a schema registry only after the actual contract inventory, compatibility policy and ownership are agreed.
- **Evidence and artifacts:** an S3-compatible object store is required for immutable evidence, source snapshots, model artifacts and dataset snapshots. Ceph RGW is the reference candidate, MinIO an alternative; retention/legal hold and digest verification are acceptance tests.
- **Analytical lakehouse:** Apache Iceberg with Trino is a candidate for snapshot-governed analytical tables; Flink is a candidate for streaming transformations. These workloads must not become the domain write authority.
- **Search and graph:** OpenSearch is the reference candidate for full-text/hybrid search; Neo4j is the reference graph candidate with Apache AGE as a PostgreSQL-aligned alternative. Select only after the ontology, temporal provenance and data deletion tests are demonstrated.

### 2.3 AI and analytical plane

- **Inference:** vLLM is the reference candidate for GPU model serving; Triton and KServe-managed serving remain alternatives. Run inference in isolated worker pools with explicit model digest, runtime image digest, GPU quota and purpose scope.
- **Model lifecycle:** MLflow is a candidate tracking/registry component, but it does not replace SYS-PLT-004 approval authority. Model release requires model card, evaluation, data lineage, SBOM, artifact signature, approval receipt, validity and revocation path.
- **Agent orchestration:** LangGraph is a candidate for stateful reasoning inside bounded analytical workers. Temporal remains the separate candidate for durable business/process orchestration. Agent state must not become the authoritative workflow, decision, policy or domain record.
- **Semantic retrieval:** pgvector is the low-complexity starting candidate; Qdrant or OpenSearch vector indexing may be selected if measured retrieval or scale tests justify a separate vector service.
- **Analytical methods:** causal discovery, causal estimation, scenario and digital-twin workers must be version-pinned, reproducible, evaluated on approved aggregate datasets and able to abstain when identification/support/quality gates fail. No numeric result is produced when those gates fail.

### 2.4 Trust, governance and operations plane

- **Human identity:** Keycloak is an OIDC/SAML IdP candidate; enterprise IdP federation remains an option. Human MFA, group/role lifecycle, session expiry and revocation are mandatory.
- **Workload identity:** SPIFFE/SPIRE is a candidate for short-lived service/workload identity. Authentication and authorization remain separate.
- **Policy enforcement:** OPA is a policy decision/enforcement technology candidate. SYS-PLT-003 remains policy authoring, approval and revocation authority; OPS-02/PEPs evaluate and enforce only.
- **Secrets and keys:** OpenBao is a candidate for secret lifecycle, integrated with an HSM/KMS root of trust for signing keys. No signing key or long-lived credential may be embedded in source, image or general configuration.
- **Observability:** OpenTelemetry, Prometheus, Grafana, Loki and Tempo form the reference observability stack. Telemetry must be minimized and redacted; missing telemetry is UNKNOWN, not healthy.
- **Supply chain:** signed builds, SBOM, provenance attestation, vulnerability scanning, mirrored advisory data and policy-gated promotions are release prerequisites.

### 2.5 Federated Edge

- Use a site-qualified Kubernetes profile only where the hardware footprint and operator model justify it; RKE2 is a candidate for full site clusters, with a lighter Kubernetes distribution subject to hardware and resilience qualification.
- Use a small durable local queue/outbox with store-and-forward, stable batch IDs, monotonic sequence, checksums and durable central receipts.
- Edge nodes consume centrally signed policy/model bundles and bounded offline leases. They cannot author policy, approve models, extend their lease or convert local inference into a consequential decision.
- Export only minimized, purpose-authorized aggregate products. Rejoin requires fresh attestation, current policy and sequence reconciliation.

## 3. Reference deployment topology

### Zone A — Management and control

GitOps controller, cluster API, identity federation, policy authoring and signing interfaces, secrets control, image registry/mirror, artifact provenance and deployment approvals. Privileged management access is separate from application access.

### Zone B — API and application

API gateway, user-facing application, domain microservices, workflow services, internal event consumers and bounded workers. Each bounded context has separate identity, persistence ownership, quotas and deployment unit.

### Zone C — Data and evidence

PostgreSQL clusters, object/evidence store, event backbone, schema registry, lakehouse catalog/table storage, search/graph read products and backup. Data products carry lineage, purpose, classification and freshness.

### Zone D — AI/ML and simulation

GPU inference pools, model registry/artifact references, feature/retrieval services, causal/scenario/digital-twin workers and evaluation jobs. AI workloads have quota isolation, egress restrictions and immutable run manifests.

### Zone E — Observability and recovery

Metrics/logs/traces, alerting, audit evidence, backup and restore, incident tooling and recovery verification. Observability cannot hold secrets or unrestricted input payloads.

### Zone F — External integration DMZ

Dedicated egress/ingress gateways, allow-listed connectors, protocol mediation and quarantine. No workload receives unrestricted outbound network access.

### Zone G — Federated Edge

Separate site trust zone and local data plane. Central control plane sends signed bundles; sites return attested health and bounded aggregate sync batches. No direct site-to-site trust is assumed.

## 4. Non-functional design targets to baseline

Numerical SLO/RTO/RPO/throughput targets must not be invented before workload profiling. The first implementation baseline must measure and approve:

- service availability and recovery by criticality class;
- API p50/p95/p99 latency by operation class;
- event publish-to-consume lag and backlog-drain time;
- source-to-product freshness and lineage completeness;
- analytical job queue delay, runtime, reproducibility and abstention rate;
- GPU utilization, model cold-start, tokens/sec and concurrency under representative approved loads;
- backup recovery point, restore time and integrity verification;
- Edge offline lease, local queue capacity, sync throughput and rejoin convergence;
- telemetry loss, alert detection time and incident response objectives.

## 5. Technology selection process

Each technology decision must complete the following gates:

1. Define workload, scale envelope, data class, trust zone, operational owner and mandatory controls.
2. Compare at least two viable candidates against functional fit, security, license, maintainability, air-gap behavior, failure recovery, interoperability and total cost.
3. Run reproducible PoC with explicit success/failure thresholds and representative fault injection.
4. Confirm release lifecycle, patching, SBOM, vulnerability feed mirroring, backup/restore, support boundary and exit/migration strategy.
5. Record an ADR with selected option, rejected alternatives, rationale, risks, owner and review date.
6. Update architecture, deployment manifests, security controls, runbooks, SLOs and verification tests together.

Until accepted, the status of every row in `system-catalog/technology-selection-candidate-register.csv` remains `CANDIDATE_NOT_SELECTED`. No technology in this document is a production selection.

## 6. Initial proof-of-concept sequence

| Order | PoC | Objective | Blocks |
|---:|---|---|---|
| 1 | On-prem cluster + network segmentation | HA, air-gap install, zero-trust network policy, upgrade/restore | All runtime services |
| 2 | Identity + policy + secret/key custody | User/workload identity, authorization, signed policy, key rotation, fail-closed | Every protected interface |
| 3 | PostgreSQL + outbox + event backbone + schema registry | Atomic fact publication, schema evolution, replay/dedup, failure recovery | Domain service implementation |
| 4 | Object store + lakehouse + search/graph | Evidence immutability, lineage, query isolation, temporal provenance | F0 and analytics |
| 5 | AI inference + model governance + agent worker | Signed model release, isolated inference, evaluation, reproducibility and abstention | AI/ML service implementation |
| 6 | Workflow + human review | Durable process versioning, independent approval, HOLD/STOP and audit | Decision and workflow services |
| 7 | Edge store-and-forward | Offline lease, quota, duplicate-safe sync, rejoin and quarantine | Federated deployment |

## 7. Acceptance state

- 24 technology capability rows are registered.
- 0 technology decisions are approved by this document.
- 0 production endpoints, cluster distributions, broker products or GPU profiles are selected.
- Every selected technology requires an ADR and a reproducible PoC result.
- Technology selection must preserve the approved system boundary, on-prem deployment decision, microservices style, L1–L7 and horizontal F0.
