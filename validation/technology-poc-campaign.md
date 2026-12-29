# KAFIL Technology Proof-of-Concept Campaign

- Document ID: `KAFIL-DEP-POC-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `PLANNED_NOT_RUN`
- Governance: proposed ADR-019
- Candidate technology register: `system-catalog/technology-selection-candidate-register.csv`

## Rules

No PoC may use production personal data, unapproved source data, real secrets in fixtures, live operational targets or non-authorized external endpoints. Use synthetic, aggregate, approved and reproducible fixtures. Record candidate versions and image digests. Freeze success criteria before the test starts. All tests begin as NOT_RUN.

| Campaign | Capability | Candidates | Mandatory scenarios | Acceptance evidence | Current state |
|---|---|---|---|---|---|
| POC-001 | On-prem Kubernetes and network | RKE2 / kubeadm / OpenShift; Cilium / Calico | Offline install; three-control-plane failure; worker loss; node drain; upgrade/rollback; default-deny network policy; registry mirror recovery | Signed run manifest; cluster state; failure timeline; network policy tests; upgrade/restore report; resource profile | NOT_RUN |
| POC-002 | Identity, policy and key custody | Keycloak + SPIRE/SPIFFE; OPA; OpenBao; HSM/KMS interface | Human MFA; workload identity rotation; issuer/key rotation; revoked identity; expired policy; PDP outage; invalid signature; key custody ceremony; secret lease revocation | Identity and policy decision traces; fail-closed matrix; key lifecycle evidence; audit export; threat review | NOT_RUN |
| POC-003 | Transactional persistence | PostgreSQL HA profile | Concurrent writes; idempotency; migration upgrade/downgrade; outbox atomicity; leader failure; PITR; backup and isolated restore | Test results; migration reports; database failover evidence; restore digest; concurrency logs | NOT_RUN |
| POC-004 | Event backbone and contracts | Kafka / Redpanda; Apicurio Registry | Duplicate delivery; consumer crash; partition reassignment; ordering key; replay authorization; poison event quarantine; incompatible schema; broker outage | Producer/consumer contract results; lag/backlog measures; replay audit; compatibility report; recovery runbook | NOT_RUN |
| POC-005 | Evidence, object store and lakehouse | Ceph RGW / MinIO; Iceberg + Trino | Digest verification; object lock/retention; legal hold; deletion propagation; snapshot isolation; schema evolution; catalog recovery; node/disk failure | Integrity and retention proof; lineage capture; snapshot reproducibility; restore report; query performance report | NOT_RUN |
| POC-006 | AI model serving and governance | vLLM / Triton / KServe; MLflow | Signed artifact only; runtime isolation; model card completeness; evaluation gate; model revocation; rollback; GPU failure; concurrency and cold start; abstention on weak evidence | Model release manifest; evaluation report; artifact/SBOM digests; serving metrics; rollback and revocation evidence | NOT_RUN |
| POC-007 | Durable workflow and Edge store-forward | Temporal / Camunda; NATS JetStream | Workflow version change; deterministic replay; independent human approval; HOLD/STOP; offline lease expiry; disk quota; duplicate sync batch; sequence gap; re-attestation and rejoin | State transition report; human approval evidence; offline/rejoin reconciliation; queue quota and replay tests | NOT_RUN |

## Required record for every test execution

- Campaign and test-case ID.
- Requirement IDs and affected system/interface IDs.
- Candidate product, version, package digest, deployment configuration and source commit.
- Fixture/data digest, environment and test procedure.
- Expected result and threshold, set before execution.
- Actual result, disposition, raw evidence pointer and SHA-256 digest.
- Anomaly or waiver references, reviewer and owner decision.

## Campaign gates

- `NOT_RUN`: planned only.
- `IN_PROGRESS`: execution has begun; no pass claim.
- `PASS`: all mandatory cases pass and evidence is reviewed.
- `FAIL`: one or more mandatory cases fail.
- `INCONCLUSIVE`: fixture or environment does not support a reliable conclusion.
- `ACCEPTED`: System Owner and Platform Owner accept the PoC result and an ADR records the technology decision.

Passing a PoC does not deploy a technology. A selected technology is not production-ready until deployment qualification, security review, operational readiness, backup/restore and acceptance testing complete.
