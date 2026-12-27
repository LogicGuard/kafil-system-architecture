# KAFIL On-Premises Runtime Topology

- Document ID: `KAFIL-ARCH-DEP-0002`
- Version: 0.1.0
- Status: Proposed logical target topology aligned to accepted on-premises decision

## 1. Design objective

Define the logical on-premises runtime topology for the KAFIL platform without prematurely selecting hardware vendors, a Kubernetes distribution, network appliances, storage products, or numerical cluster size.

The topology must support:
- independently deployable microservices and bounded state ownership;
- seven functional layers and F0 horizontal shared infrastructure;
- production isolation from non-production environments;
- data, application, management, AI/ML and backup trust boundaries;
- controlled ingress/egress and approved source integration;
- high availability, backup, restore and disaster recovery;
- workload isolation for general, memory, CPU-compute and GPU workloads;
- offline or disconnected operation where justified by the approved security model.

## 2. Logical deployment planes

| Plane | Components | Access / responsibility |
|---|---|---|
| External integration | Approved provider endpoints, enterprise systems, user access boundary | Only approved integrations; no direct data-tier access |
| Edge / DMZ | Ingress gateway, reverse proxy, WAF/API mediation, connector relay | North-south traffic inspection, authentication integration, rate limits and egress policy |
| Management | Kubernetes control plane, infrastructure control, identity administration, secrets/certificates, backup administration | Separate privileged access path; MFA and just-in-time privilege |
| Application | Stateless APIs, domain services, policy integration, workflow, event consumers | Workload identity, service-level authorization and network policies |
| Data | Relational, graph, temporal, search, vector, object, event and cache platforms | Private subnets, per-service credentials, encryption, explicit data ownership |
| AI/ML compute | Feature processing, training/evaluation jobs, model registry and inference | Dataset access approvals, model release controls, resource isolation |
| Observability | Metrics, logs, traces, security events, audit pipelines and dashboards | Restricted access; retention and export controlled by classification |
| Backup / recovery | Backup control plane, immutable copies, recovery environment and archive | Separate credentials and failure domain; restoration tested independently |

## 3. Environment topology

DEV, TEST, STAGING and PROD are distinct trust and lifecycle domains.

Minimum isolation requirements:
- separate identity clients/roles, secrets and service accounts;
- independent data stores and event infrastructure or independently secured partitions;
- network segmentation and explicit environment-to-environment denial;
- immutable artifact promotion from lower to higher environment;
- no direct production data cloning into lower environments;
- masked/minimized test fixtures and documented approval;
- separate administrative and audit records.

Production and disaster-recovery environments should be separate failure domains. Whether they use separate sites, rooms, power domains or campuses is an infrastructure decision based on the risk assessment.

## 4. Kubernetes logical topology

Kubernetes is a candidate orchestration platform, not yet an approved product/distribution.

### Control plane
- Highly available control-plane instances sized from selected distribution requirements.
- API access restricted to management plane and authenticated operators.
- etcd/control-plane backup and restore plan.
- Admission controls, RBAC, network policies and image provenance enforcement.
- Cluster upgrades and certificate rotation governed by change windows.

### Worker pools

| Pool | Workload class | Placement policy |
|---|---|---|
| General application | API services, policy adapters, workflow, UI backends | Anti-affinity for critical replicas; resource requests/limits; disruption budgets |
| Stateful data | Database, broker, object, graph, vector and search data nodes | Dedicated storage classes; data locality; controlled maintenance and operator lifecycle |
| Memory optimized | Graph analytics, in-memory indexes, selected analytical workers | Memory requests/limits, eviction protection, admission quotas |
| CPU compute | ETL, batch analytics, optimization, non-GPU simulation | Queue-based scheduling and per-job CPU/time quotas |
| GPU compute | Approved model inference, training and ML workloads | Device plugin/operator selected later; per-tenant quotas, model isolation and approved datasets |
| Platform services | Observability agents, ingress, DNS, cert/secrets agents | Separate namespace and privileged policy review |

### Namespaces and logical tenancy

Namespaces should group by environment and operational trust boundary rather than blindly mirror every module. Candidate namespace domains:
- platform-system
- platform-security
- platform-observability
- platform-integration
- data-platform
- ai-ml-platform
- app-l1 through app-l7 only where a clear policy or lifecycle boundary justifies it

Namespaces do not replace service identity, data access control or network segmentation.

## 5. Data-platform deployment patterns

Legacy source references include PostgreSQL, Neo4j, TimescaleDB, Milvus, Elasticsearch, MinIO, Redis and Kafka. They remain candidate technologies.

Logical placement:
- transactional databases in the data plane;
- event backbone on isolated durable broker nodes or supported operator-managed deployment;
- object/evidence storage on resilient object storage with independent backup policy;
- graph/vector/search engines in separate workload and storage failure domains;
- cache treated as disposable unless a data owner explicitly defines durable semantics;
- schema registry and catalog integrated with CI/CD and contract ownership.

A single shared cluster may host multiple products only if storage, credentials, network policy, upgrade lifecycle, resource guarantees and backup ownership remain isolated. High-risk stateful systems may require dedicated nodes or dedicated clusters after capacity and failure-domain analysis.

## 6. Network topology rules

- North-south access passes through the approved ingress / egress boundary.
- Application-to-data traffic is private and allowlisted.
- Service-to-service traffic uses workload identity and explicit policy.
- Management traffic is separate from application traffic.
- No database, event broker, vector store, object store or Kubernetes control-plane endpoint is directly exposed to public networks.
- Egress is deny-by-default except for approved feeds, update proxies, identity and time services.
- DNS, PKI, NTP, secrets, artifact registry and monitoring are platform dependencies and require HA design.
- Cross-domain or one-way transfer controls are separately threat-modeled and reviewed.

## 7. Resilience and failure domains

Resilience layers:
1. Process / container restart and health checks.
2. Replica-level redundancy and anti-affinity.
3. Node failure tolerance.
4. Rack / power / network failure tolerance where infrastructure allows.
5. Storage replication and tested recovery.
6. Site-level disaster recovery.
7. Offline or immutable backup recovery.

Critical application services should retain a defined degraded mode if non-critical analytics, search or model serving is unavailable. Protected state transitions must fail closed if identity, authorization or policy validation is unavailable.

## 8. Backup and disaster recovery architecture

Source values such as warm standby, RTO 15 minutes and RPO 1 hour remain unverified targets. Each service and data class must define:
- recovery tier and owner;
- RPO and RTO;
- backup frequency and consistency mechanism;
- retention and legal-hold policy;
- immutability / offline copy requirement;
- backup encryption and separate credentials;
- restore ordering and dependency map;
- restore test frequency and test evidence;
- integrity validation before returning to service.

Restore tests are mandatory; backup job success alone is not evidence of recoverability.

## 9. Offline and disconnected operation

Disconnected operation is an optional deployment profile, not a blanket assumption:
- maintain signed, versioned and scanned software artifacts;
- mirror required dependencies and container images;
- define update bundles and approval process;
- preserve local identity, time, PKI, policy and audit dependencies;
- buffer approved events with explicit replay controls;
- define data synchronization and conflict rules before reconnection;
- never silently bypass a security or policy gate during isolation.

## 10. Infrastructure sizing constraints

Node counts, CPU, RAM, GPU, network bandwidth, storage capacity and IOPS remain TBD. Sizing must use the workload model and formulas in `06-capacity-sizing-methodology.md`, not module counts or unverified throughput targets.

## 11. Architecture decisions still open

- Bare metal, virtualization or hybrid substrate.
- Kubernetes distribution and upgrade owner.
- CNI, ingress, service mesh and network firewall platform.
- Stateful data placement: Kubernetes operators vs dedicated data nodes.
- Primary/DR site topology and physical failure domains.
- Storage class, backup product and immutable archive.
- GPU type, scheduler and tenancy model.
- Offline patch, artifact and dependency distribution process.
