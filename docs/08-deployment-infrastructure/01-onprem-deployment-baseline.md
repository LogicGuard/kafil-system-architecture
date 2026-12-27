# On-Premises Deployment Architecture Baseline

- Document ID: `KAFIL-ARCH-DEP-0001`
- Version: 0.1.0
- Status: Logical deployment baseline; infrastructure sizing and products not selected

## 1. Deployment decision

The accepted deployment baseline is on-premises. Cloud-specific technologies appearing in source material remain source references or optional comparison candidates and do not override this decision.

## 2. Logical deployment zones

| Zone | Purpose | Boundary controls |
|---|---|---|
| External connectivity | Approved inbound/outbound enterprise integrations | Explicit allowlist, ingress/egress policy, source authorization |
| Edge / DMZ | API ingress and controlled external adapters | Reverse proxy, gateway, rate limit, request validation, no direct data-tier access |
| Application | Stateless APIs, workers and workflow services | Workload identity, service authorization, network policy, resource quotas |
| Data | Transactional stores, graph/time-series, object, vector and search stores | Private network, per-service credentials, encryption, backup policy |
| AI/ML compute | Training, evaluation, model registry and inference | Dataset access policy, isolated jobs, model approval and artifact provenance |
| Management | Cluster, storage, network and security administration | Privileged access, MFA, just-in-time access, separate admin plane |
| Backup / recovery | Backup repositories and recovery control plane | Immutable/offline copies where justified, separate credentials, restore tests |

## 3. Runtime platform candidates

Kubernetes is a candidate orchestration layer for on-premises container workloads. Bare-metal, virtualization, and platform distributions remain options pending a non-functional requirements and operations assessment.

Potential infrastructure patterns:
- Dedicated control-plane and worker nodes.
- Separate general-purpose, memory-optimized, compute-optimized and GPU workload pools where justified.
- Stateful data platforms deployed with operator-supported lifecycle or on dedicated managed infrastructure.
- Isolated namespaces and network policies by environment and domain.
- Separate production, staging, test and development trust boundaries.
- Private artifact and image registries.
- Central monitoring, logging and distributed tracing.

These are logical patterns, not an approved hardware bill of materials.

## 4. Environment topology

DEV, TEST, STAGING and PROD must be logically isolated. Isolation includes identity, secrets, data stores, event infrastructure, network policy and artifact promotion controls. Production data must not be copied into lower environments without an approved masking/minimization process.

## 5. Availability and recovery

Design for:
- health-based traffic management and graceful degradation;
- redundant application instances for critical stateless services;
- appropriate replication and backup for stateful systems;
- documented RPO/RTO per data class and service tier;
- restore tests and controlled failover exercises;
- dependency failure behavior and circuit breakers;
- controlled release and rollback.

Source figures such as 99.9%, 99.95%, 10k requests/s, RTO 15 minutes or RPO 1 hour remain unverified targets/claims until workload definition, sizing, tests and telemetry establish feasibility.

## 6. Network controls

- Default-deny between zones and namespaces.
- Explicit ingress and egress policies.
- No public exposure of data stores or cluster control planes.
- Separate administrative access path.
- Mutual service authentication where supported.
- DNS, time synchronization, certificate and secrets management are core dependencies.
- All cross-zone transfers are logged and policy checked.

## 7. Technology selection gates

Before selecting Kubernetes distribution, virtualization, CNI, ingress, service mesh, storage, databases, event bus or GPU platform, evaluate:
- support lifecycle and patch availability;
- offline/air-gapped installation and update procedure;
- hardware compatibility;
- HA, backup and recovery maturity;
- observability and support skills;
- security hardening and supply-chain integrity;
- licensing and total cost of ownership;
- integration and migration paths.

## 8. Open decisions

1. Bare metal vs virtualization vs hybrid.
2. Kubernetes distribution and lifecycle owner.
3. Storage classes and CSI platform.
4. Network segmentation, CNI and ingress pattern.
5. Database/event-platform placement and HA model.
6. GPU sharing/scheduling and model-serving isolation.
7. Backup media, immutable retention and recovery site strategy.
8. Final SLO/SLA and capacity targets based on workload models.
