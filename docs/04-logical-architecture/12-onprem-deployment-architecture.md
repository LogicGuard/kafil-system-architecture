# KAFIL On-Premises Logical Deployment Architecture

- Document ID: KAFIL-DEPLOY-ARCH-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED LOGICAL DEPLOYMENT MODEL — NO PRODUCT OR CAPACITY APPROVAL
- Repository baseline: 4f9d8869d3417cd9bfe8b287a9503f51868d1e76

## 1. Deployment intent and constraints

KAFIL is intended to be hosted on-premises with a microservices-oriented software architecture. This document defines trust zones and deployment responsibilities, not specific products, node counts, machine sizes, Kubernetes distributions, database engines, network vendors or high-availability numbers.

The deployment model separates management/control plane, application/data plane, model/simulation execution, persistence, integration perimeter and federated Edge. Domain services do not share write databases. Platform services supply cross-cutting capabilities; their control authority remains distinct.

## 2. Logical trust zones

| Zone | Logical role | Typical workloads | Ingress / egress policy | Separation invariant |
|---|---|---|---|---|
| Z0 User Access | Browser/workstation clients and approved operator endpoints | UI, analyst console, admin workstation | TLS to approved application ingress; no direct data-store access | User session never equals workload identity |
| Z1 Application Ingress | Reverse proxy/API edge and web entry | UI/API gateway, WAF-equivalent controls | Allow-listed routes only; deny unsolicited inbound | Gateway is not domain authorization authority |
| Z2 Integration Perimeter | External source and partner connectivity | SYS-PLT-005 mediation, connector workers, file quarantine | Egress allow-list, destination/purpose policy, size/rate limits | No direct external-to-domain database path |
| Z3 Domain Application | Domain services and bounded contexts | SYS-DOM-001..007 | Service-to-service identity; contract-mediated calls/events | One authoritative write owner per aggregate |
| Z4 Platform Control Plane | Identity, governance, model registry, contract catalogue and operations control | SYS-PLT-001..006 | Privileged administrative access separated from user flows | Central policy/identity authority, hardened admin boundary |
| Z5 Data Persistence | Domain-owned stores, object/artifact stores, event infrastructure and backups | Per-context databases, immutable artefact store, queues | Private subnets; only owning service identities; no public access | No shared writable database across contexts |
| Z6 Model & Simulation Execution | Sandboxed compute for training, inference and simulation | SYS-DOM-006, model validation, approved inference | No-egress by default; explicit data/model mounts and quotas | Jobs are isolated, signed, reproducible and independently stoppable |
| Z7 Management & Supply Chain | Source control, build, registry, secrets, monitoring and admin plane | CI/CD, artifact signing, SBOM, secrets broker, observability | Privileged route from hardened admin zone only | Build identity, runtime identity and human identity are separate |
| Z8 Federated Edge | Site control-plane agent and local execution zone | SYS-EDG-001 central fleet; SYS-EDG-002 local runtime | Outbound authenticated sync; inbound signed control packages only | Site cannot extend lease, expand policy or self-promote model |

## 3. Logical placement patterns

- Stateless UI/API adapters may be horizontally replicated where measured workload and session design justify it.
- Domain services are independently deployable only after bounded-context, aggregate and ownership approval; one logical component does not imply one process.
- Stateful persistence is partitioned by authoritative owner. Replicas/projections are read-only from the consumer's perspective.
- Event infrastructure is platform-operated but domain event semantics and publishing authority belong to the producer context.
- Model registry and model execution are separate: SYS-PLT-004 governs signed ModelVersion; runtime executes only a signed release.
- Simulation jobs run in isolated workers with resource/time budget, immutable inputs and deterministic run manifest.
- Integration connectors execute in a perimeter worker pool, not inside domain database trust zones.
- Administrative control-plane services are not exposed through public user-facing routes.

## 4. Environment separation

Development, integration/test, staging/pre-production and production must use distinct trust boundaries, identities, secrets, data sets and artifact promotion paths. Production data is not copied to lower environments by default. Synthetic or minimized fixtures are preferred. A release is promoted by digest through an approved pipeline; a rebuild in each environment is not treated as the same artifact.

## 5. Network and identity controls

- Default-deny east-west network policy; allow specific service identity + destination + port/protocol after interface approval.
- mTLS or an equivalent authenticated workload channel is a candidate baseline, subject to architecture decision and platform capability validation.
- Human admin access uses strong authentication, privileged access workflow, time-bound elevation and dual control for sensitive changes.
- Secrets are referenced, not embedded in images, source, configuration or logs; rotation and revocation are explicit.
- Egress requests are bound to recipient, purpose, classification and approved destination immediately before transfer.
- Database ports are unreachable from user, integration and Edge networks; access is only from owning workload identities.
- Edge traffic terminates at the central fleet/synchronization perimeter; no Edge direct database connectivity.

## 6. Availability, failure domains and recovery

Separate failure domains by zone and persistence owner. Avoid a single shared gateway, identity replica, event bus or storage dependency becoming an unexamined platform-wide single point of failure. Design redundancy only after target RTO/RPO and workload are approved.

Each stateful context requires:
- owner-approved backup policy and encryption/key custody;
- restore sequence and dependency map;
- tested point-in-time restore where supported;
- integrity and reconciliation validation before service resumes;
- documented RPO/RTO from business impact analysis, never assumed;
- immutable/isolated recovery copies and privileged deletion safeguards.

The runtime platform must expose degraded/unknown health where telemetry is incomplete. A dashboard is not proof of availability. Recovery success requires reconciled domain sequence, outbox/inbox, event offsets, model/artifact digests and human review of uncertain transactions.

## 7. Edge placement and offline operation

Edge remains a separate site trust zone. Site qualification includes owner, physical access, boot integrity, supported OS/runtime, data rights, local support, network, power, storage, restore, offline duration and secure decommissioning. A signed lease bounds offline operations. Expiry or trusted-time uncertainty halts protected work; status and safe maintenance may remain. No local policy editing, lease extension or model release promotion.

## 8. Placement and technology decisions intentionally deferred

- Orchestration and container runtime
- Service mesh / mTLS implementation
- API gateway and WAF products
- Message broker and schema registry
- Relational, graph, time-series and object storage products
- Secrets/HSM/KMS
- Monitoring/logging/tracing suite
- Model serving/training and simulation scheduler
- Backup/DR and immutable storage
- Edge hardware and OS/runtime
- Network topology, switch/firewall vendors and bandwidth

Each selection requires ADRs covering security, operations, portability, licensing, support, failure modes, benchmark and recovery evidence.

## 9. Deployment acceptance gates

1. Zone/flow threat model and data-flow diagram approved.
2. Identity, policy, egress and secret controls pass negative tests.
3. Aggregate ownership and database boundaries approved.
4. Service deployment units justified by DDD and operational profile, not module count.
5. Capacity benchmarks cover peak, sustained, burst, concurrency and storage growth.
6. Backup/restore, RTO/RPO and disaster-recovery exercise pass.
7. Supply-chain provenance, SBOM, signing and artifact promotion pass.
8. Edge qualification and disconnected-mode tests pass for each approved site archetype.
9. Platform and service operators accept runbooks and on-call responsibility.

## 10. Maturity

PROPOSED_LOGICAL_DEPLOYMENT_ARCHITECTURE. No technology selection, sizing, SLO, RTO/RPO, rollout or production acceptance is claimed.
