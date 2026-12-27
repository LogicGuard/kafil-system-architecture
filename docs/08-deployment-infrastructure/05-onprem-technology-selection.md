# On-Premises Technology Selection and Architecture Trade Study

- Document ID: `KAFIL-ARCH-DEP-0004`
- Version: 0.1.0
- Status: Trade-study framework; no products selected

## 1. Decision principle

The accepted decision is on-premises deployment. Vendor products and cloud-specific stack references in source documents are not accepted technology selections. Select platform products only after requirements, threat model, skills, hardware, lifecycle, cost and recovery constraints are known.

## 2. Technology domains and candidate classes

| Domain | Required capability | Candidate classes from source / architecture | Selection gates |
|---|---|---|---|
| Container orchestration | Scheduling, lifecycle, isolation, upgrades, policy enforcement | Kubernetes distribution | Offline installation, security hardening, HA, support, CNI/CSI compatibility |
| Virtualization substrate | VM lifecycle, HA, storage and network abstraction | Bare metal, hypervisor or hybrid | Recovery, operator skills, GPU passthrough, licensing, hardware compatibility |
| Container runtime | OCI runtime and image lifecycle | Distribution-supported OCI runtime | Patch lifecycle, provenance, isolation and support |
| Network fabric | Segmentation, CNI, ingress, egress, service identity | CNI, network policy, gateway and optional service mesh | Throughput, policy semantics, observability and operational complexity |
| Relational OLTP | Transactional aggregate state | PostgreSQL candidate | HA, backup/restore, extensions, support and operational ownership |
| Graph | Relationship and graph projection workloads | Neo4j candidate | Data model fit, clustering, backup, memory profile and licensing |
| Time series | Time-indexed telemetry and domain measures | TimescaleDB candidate | Retention, partitioning, compression, query and recovery |
| Vector retrieval | Embedding index and similarity retrieval | Milvus candidate | Index build, filters, backup, tenant isolation and lifecycle |
| Search | Text/index retrieval and logs | Elasticsearch candidate | Index lifecycle, scaling, backup and security |
| Object storage | Evidence objects, artifacts and datasets | MinIO / S3-compatible candidate | Durability, immutability, encryption, versioning and restore |
| Cache | Ephemeral online acceleration | Redis candidate | Persistence semantics, HA, eviction and failure behavior |
| Event backbone | Durable event streaming and replay | Kafka candidate | Partitioning, ordering, retention, schema governance and recovery |
| Model serving | CPU/GPU inference and model isolation | Triton, ONNX Runtime, vLLM, KServe or equivalent candidates | Model types, accelerator support, quantization, isolation and observability |
| Identity | Federation, MFA, service identity and authorization | Enterprise IdP / IAM | Protocols, offline mode, lifecycle, delegated authority and audit |
| Observability | Metrics, logs, traces and alert routing | Prometheus, Grafana, Loki, OpenTelemetry, Jaeger/Tempo candidates | Cardinality, storage, retention, access and offline alerting |
| CI/CD | Build, test, sign, scan and controlled promotion | GitLab CI, Argo CD / GitOps candidates | Air-gap support, approval gates, audit, SBOM, artifact signing |
| Secrets / PKI | Workload identity, certificates, key custody | Enterprise secrets manager / PKI | HSM integration, rotation, backup, recovery and break-glass control |

## 3. Weighted decision matrix

Use a scored trade study. Weights below are a proposed starting template and must be approved before scoring.

| Criterion | Proposed weight |
|---|---:|
| Security posture and patch lifecycle | 20% |
| On-prem / offline operating capability | 15% |
| Availability, backup and recovery | 15% |
| Integration and interoperability | 10% |
| Operational skill and supportability | 10% |
| Performance and capacity fit | 10% |
| Licensing and total cost of ownership | 10% |
| Data portability and exit strategy | 5% |
| Observability and automation | 5% |
| **Total** | **100%** |

Score each candidate 1–5, document evidence and confidence, and run sensitivity analysis on weights. An unsupported vendor claim receives no score until evidenced.

## 4. Selection workflow

1. Confirm functional and non-functional requirements.
2. Confirm data classification, threat model and disconnected-operation needs.
3. Define workload profiles and representative test datasets.
4. Shortlist candidate products with supported on-prem deployment.
5. Validate integration with identity, storage, network, backup and observability.
6. Perform proof of concept for critical paths.
7. Conduct security, privacy, licensing and supply-chain review.
8. Test upgrade, backup, restore, failure and export/migration.
9. Score candidates and record trade study report.
10. Approve with ADR and lifecycle/support owner.

## 5. Product lock-in controls

- Store data in documented, exportable formats.
- Keep service contracts independent of the chosen broker/database.
- Avoid exposing vendor-specific types in public API schemas.
- Automate export, backup verification and restoration.
- Record migration and rollback paths.
- Keep infrastructure configuration version controlled.

## 6. Not selected

No Kubernetes distribution, hypervisor, CNI, ingress, service mesh, database product, message broker, storage platform, GPU type, IAM, secrets manager or CI/CD product is approved by this document.
