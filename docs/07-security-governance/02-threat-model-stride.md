# KAFIL Security Threat Model — STRIDE Baseline

- Document ID: `KAFIL-ARCH-SEC-0002`
- Version: 0.1.0
- Status: Initial threat model; risk scoring and control testing pending

## 1. Scope

This threat model covers the KAFIL on-premises platform boundary, external integrations, user access, microservice interactions, data stores, AI/ML workloads, administrative plane and backup/recovery. It is an architecture-level defensive assessment, not an intrusion playbook.

## 2. Assets

- Identity credentials, tokens, certificates and signing keys.
- Source records, evidence references, integrity digests and provenance.
- Entity/system records, temporal relations and published data products.
- Analysis packages, model artifacts, datasets and inference outputs.
- Decision cases, approvals, workflow state and audit records.
- API and event contracts, schema registry and message logs.
- Infrastructure configuration, container images and deployment credentials.
- Backup, archive and recovery media.
- Logs, metrics, traces and security telemetry.

## 3. Trust boundaries

1. External source / provider boundary.
2. User and identity boundary.
3. API ingress / DMZ boundary.
4. Application service-to-service boundary.
5. Data and event-store boundary.
6. AI/ML development and serving boundary.
7. Privileged management boundary.
8. Backup and recovery boundary.
9. Disconnected / cross-domain transfer boundary, if deployed.

Every crossing has an identified owner, protocol, authentication, authorization, data classification, purpose, logging and failure mode.

## 4. STRIDE threat catalogue

| STRIDE class | KAFIL threat scenario | Impact | Architectural controls |
|---|---|---|---|
| Spoofing | A forged user, service identity or source claims an approved identity | Unauthorized access or false provenance | MFA, workload identity, mTLS where selected, source authorization, credential rotation and trust-boundary validation |
| Tampering | Source, event, evidence, model or decision data is altered in transit or at rest | Corrupted analysis, decision or audit record | TLS, integrity digests, signed artifacts, append-only audit, immutable versions and reconciliation |
| Repudiation | User or service disputes a consequential action or approval | Accountability and legal evidence failure | Correlation IDs, actor/authority references, authenticated approval, tamper-evident audit and clock synchronization |
| Information disclosure | Sensitive data leaks through API, search, RAG, logs, exports or model prompts | Privacy, contractual, security or reputational harm | Classification, purpose checks, least privilege, output filtering, minimization, redaction, export controls and retention |
| Denial of service | Ingestion, API, event backlog, graph query or GPU job exhausts shared capacity | Service degradation and queue collapse | Rate limits, quotas, backpressure, circuit breakers, workload isolation, queue limits and graceful degradation |
| Elevation of privilege | A user, service account, administrator or CI process gains authority beyond its role | Unauthorized state change or data access | RBAC/ABAC, separation of duties, just-in-time privilege, signed artifacts, hardened CI runners and policy-as-code |

## 5. AI/ML-specific threat scenarios

| Threat | Potential impact | Required control direction |
|---|---|---|
| Prompt injection in source documents | Model follows untrusted embedded instructions | Treat retrieved content as data, isolate instructions, input/output screening and citation checks |
| Data poisoning | Model or retrieval index learns corrupted relationships | Source trust levels, dataset validation, provenance, independent evaluation and quarantine |
| Model leakage or extraction | Sensitive model or training information disclosed | Authentication, rate limits, output controls, model access monitoring and data minimization |
| Sensitive-data memorization | Model reveals restricted content | Dataset minimization, privacy testing, redaction, approved training scope and release review |
| Hallucinated claims | Unsupported statements appear as facts | Evidence-grounded retrieval, claim citations, uncertainty labels and human review |
| Model drift | Quality degrades due to changing data or environment | Drift monitoring, re-evaluation, rollback and approval before retraining/promotion |
| Unsafe automation | Model output triggers consequential workflow without authority | Separate model recommendation from policy decision and human approval; no direct model-to-execution path |

## 6. Supply-chain threats

- Compromised dependencies, base images, build tooling or CI runners.
- Unsigned or unverified model/container artifacts.
- Dependency confusion or unreviewed external package sources.
- Compromised update bundles in disconnected environments.
- Inadequate provenance for datasets, model weights or firmware.

Controls: pinned dependency sources, SBOM, artifact signatures, isolated build, vulnerability scanning, code review, provenance attestations, controlled mirrors, and offline verification.

## 7. Privileged and administrative threats

- Over-broad cluster or database administrator role.
- Shared service credentials.
- Uncontrolled break-glass path.
- CI/CD pipeline promotion without approval.
- Backup administrator able to alter both primary and recovery copies.
- Audit administrator able to delete evidence.

Controls: independent administrative identities, least privilege, approval separation, time-bounded elevation, separate backup credentials, immutable audit and periodic access review.

## 8. Safety and fail-secure behavior

- Protected workflow transitions fail closed when identity/policy evaluation is unavailable.
- HOLD can only be exited by separately authenticated human authorization after revalidation.
- STOPPED is terminal for the workflow instance.
- Model outputs cannot approve or execute consequential actions.
- Security incidents are handled within authorized defensive scope only.
- Recovery is validated for data integrity before normal service is restored.

## 9. Risk assessment method

For each threat record:
- asset and owner;
- threat actor class and trust boundary;
- attack precondition (high-level only);
- business/safety/privacy impact;
- likelihood and evidence confidence;
- inherent risk and residual risk;
- prevention, detection, response and recovery controls;
- control owner, due date and verification evidence.

Use the organization's approved risk scale. STRIDE categories are not a substitute for risk scoring or legal/privacy impact assessment.

## 10. Required next steps

1. Build data-flow diagrams for each trust boundary.
2. Inventory identities, secrets, data classes and external interfaces.
3. Perform abuse-case and privacy-impact review.
4. Map controls to the selected NIST / ISO baseline.
5. Define threat owners and risk acceptance authority.
6. Verify controls through authorized security tests and tabletop exercises.
