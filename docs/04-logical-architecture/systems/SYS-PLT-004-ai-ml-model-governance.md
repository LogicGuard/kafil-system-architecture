# SYS-PLT-004 — AI/ML Enablement & Model Governance

- System ID: KAFIL-SYS-PLT-004
- Document ID: KAFIL-SYS-PLT-004-SDD-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED SYSTEM DEFINITION DRAFT — MODEL OWNER / SECURITY / DOMAIN REVIEW REQUIRED
- System of Interest: KAFIL Platform, on-premises and centrally governed Edge federation
- Component register: system-catalog/SYS-PLT-004-component-register.csv
- Interface register: system-catalog/SYS-PLT-004-interface-register.csv
- Companion SysML package: sysml/02-structure/09_AI_ML_Model_Governance_Architecture.sysml

## 1. Mission and system boundary

SYS-PLT-004 is the central model lifecycle and governance control plane. It provides model registration, intended-use governance, dataset and feature lineage references, reproducible build/training orchestration adapters, evaluation and safety/security evidence, human approval, artifact supply-chain verification, signed release manifests, rollout coordination, drift/quality monitoring, revocation and retirement.

It is not a universal model runtime, data lake, feature store, simulation engine or autonomous agent authority.

### 1.1 Responsibility separation

| Concern | System authority |
|---|---|
| Domain model meaning, calibration facts, simulation runs and analytical conclusions | Owning domain system, e.g. SYS-DOM-006 / SIM services |
| Model registry, release identity, intended-use metadata, model card, evaluation and release approval state | SYS-PLT-004 |
| Data source/product authority, purpose, classification, privacy and retention | SYS-PLT-003 and product/source owners |
| Human/workload/device identity, signing-key handles and trust | SYS-PLT-002 |
| Build workers, container orchestration, runtime capacity, storage and telemetry plumbing | SYS-PLT-006 |
| Central Edge fleet, site qualification and deployment execution | SYS-EDG-001 / SYS-EDG-002 |
| Model serving and inference execution | PLT-006 central runtime or approved Edge runtime; model-specific domain services |
| Human decision and authority | Authorized human roles using governed workflows; model output is advisory |

ModelVersion is a platform registry/release entity under SYS-PLT-004. SIM-01 owns CalibrationRun, CalibrationEvidence and CalibratedModelCandidate; it submits candidate references and does not issue the canonical ModelVersionPublished release event.

## 2. Scope and permitted model classes

The registry can represent:
- classical statistical and forecasting models;
- tabular/gradient-boosted models;
- time-series and aggregate system dynamics;
- graph/network resilience models;
- simulation/digital-twin model families;
- NLP/document retrieval models;
- embeddings, rerankers and vectorization models;
- LLMs, adapters/fine-tunes, tokenizers and quantized runtime variants;
- prompt/template versions, retrieval corpora/index snapshots and tool schemas where they materially affect model behavior.

Every artifact must declare type, intended use, prohibited use, permitted domain/module scope, data purpose/classification, input/output contract, runtime requirements, uncertainty/limitations and human-review conditions.

Restricted source modules/services cannot be made deployable by registering their artifacts. SIM-05/M6-E remains restricted under its service-level gate; no registration can override that status. The service and module gate intersection remains mandatory for every model and workload.

## 3. Logical component architecture

The ten components below are logical responsibilities, not a mandatory ten-process deployment:

| ID | Component | Primary responsibility | Authoritative state |
|---|---|---|---|
| MLG-C01 | Model Catalog & Registration | Immutable model family/version identity and artifact references | ModelRegistration, ModelVersionManifest |
| MLG-C02 | Model Card & Intended-Use Governance | Intended/prohibited use, limits, uncertainty and runtime constraints | ModelCard, IntendedUsePolicyReference |
| MLG-C03 | Dataset, Feature & Retrieval Lineage Adapter | Bind data/feature/prompt/index snapshots and data admissibility | DatasetSnapshotReference, FeatureLineageReference |
| MLG-C04 | Reproducible Build & Training Orchestration Adapter | Run bounded, pinned, policy-approved build/training workflows | BuildRun, BuildAttestationReference |
| MLG-C05 | Evaluation & Benchmark Framework | Reproducible quality, calibration, robustness and performance evaluation | ModelEvaluationRun, BenchmarkResult |
| MLG-C06 | Model Safety, Robustness & Security Testing | Authorized prompt/RAG/model/dependency/security assessment | ModelSecurityAssessment, SafetyEvaluation |
| MLG-C07 | Human Model-Risk Approval Workflow | Independent, digest-bound human review and release eligibility | ModelRiskReview, ModelApproval |
| MLG-C08 | Artifact Supply Chain, SBOM & Signing Adapter | Provenance, SBOM, digest, signing and verification | ArtifactAttestation, SignatureVerificationReceipt |
| MLG-C09 | Model Release & Deployment Coordinator | Immutable release manifest and centrally controlled rollout | ModelReleaseManifest, DeploymentAssignment |
| MLG-C10 | Model Observability, Drift, Rollback & Retirement | Monitor quality/drift and coordinate HOLD, rollback, revoke, retire | ModelHealthAssessment, DriftAssessment |

## 4. Model registration and model card

A model registration binds:
- stable model family ID, version, owner and domain/system reference;
- artifact and runtime image digest;
- source repository/commit and reproducible build recipe;
- dependency lockfile, SBOM, license inventory and provenance;
- dataset snapshots and all feature/transform/prompt/retrieval/index versions;
- model architecture, modality, tokenizer, context/window or input-shape constraints;
- inference input/output schema, resource profile and supported central/Edge runtimes;
- model card, intended-use scope, prohibited uses, assumptions, uncertainty, limitations and known failure conditions;
- evaluation and security/safety report references.

Model cards are immutable per model version. A materially changed model card or intended-use scope requires new versioning and review. A registry entry is not a permission grant and does not authorize deployment.

## 5. Data and training pipeline governance

Training and evaluation data are references to approved immutable data snapshots, not arbitrary access to producer databases.

A training dataset reference must bind:
- source product and exact version/digest;
- approved processing purpose and legal/contract authority reference;
- classification and handling constraints;
- privacy/minimization review status;
- data-quality and freshness evidence;
- lineage, transformation code/version and feature definitions;
- retention/disposition references and authorized training/evaluation scope.

Prohibit:
- training on restricted or unlicensed data without an explicit new approval;
- silent mixing of source datasets with incompatible purpose/class/retention;
- reuse of evaluation/test data for training without governed dataset-version change;
- promotion of a model because it has seen more production data or has a higher metric;
- leaking data, secrets, prompts or credential values into training logs or telemetry.

Point-in-time correctness, temporal leakage checks, split reproducibility, label provenance and dataset snapshot integrity are mandatory for applicable model classes.

## 6. Reproducible build and software/model supply chain

Every model build is a provenance-bearing build:
1. Freeze source commit, pipeline version, container image, dependency lockfiles and build recipe.
2. Resolve and pin approved dataset/feature snapshots and their purpose/classification references.
3. Run under an attested workload identity with scoped resource and egress permissions.
4. Record all parameters, seeds where applicable, hardware/runtime, library versions and environment.
5. Produce immutable artifacts and a digest.
6. Generate SBOM/dependency/license inventory and build provenance attestation.
7. Verify artifact digest and attestation before evaluation.
8. Keep build logs minimized; store evidence references and test output digests.

Candidate supply-chain patterns include SLSA build provenance, in-toto attestations, Sigstore/Cosign for artifact signing and OCI artifacts for distribution. On-prem keyless signing with public cloud transparency services is not assumed; KAFIL must compare organization-managed offline-capable PKI/HSM and transparency alternatives. No technology is selected by this document.

## 7. Evaluation and model assurance

A release-eligible model must have evaluation evidence matched to intended use and model risk:
- functional and regression tests;
- accuracy/quality and calibration metrics suitable for the model type;
- uncertainty, confidence interval and out-of-distribution behavior;
- temporal/data leakage checks and robustness to missing/stale/inconsistent input;
- safety, bias/fairness and subgroup analysis where relevant;
- performance, throughput, memory/latency and hardware-compatibility measurement;
- LLM/RAG-specific prompt injection, retrieval poisoning, data leakage, output safety and tool-call boundary tests;
- dependency, artifact, container and runtime vulnerability assessments;
- deterministic/reproducible evaluation where feasible.

The acceptance threshold is explicit per use case, dataset and runtime profile. A universal scalar quality score is insufficient. Model risk, evaluation limitations and residual risk must be accepted by accountable humans, not inferred from benchmark performance.

## 8. Human approval and immutable release

Proposed release lifecycle:

DRAFT → REGISTERED → DATA_APPROVED → BUILT → EVALUATED → SAFETY_SECURITY_REVIEWED → HUMAN_APPROVED → SIGNED → CENTRAL_READY → EDGE_ELIGIBLE → STAGED → CANARY → ACTIVE

Failure paths include REJECTED, QUARANTINED, SUSPENDED, REVOKED and RETIRED.

Approval binds the exact model ID/version, artifact digest, model-card digest, dataset/build provenance, evaluation reports, risk review, policy bundle digest, runtime compatibility and target site scope. Any change to a bound item invalidates the approval.

No autonomous model promotion. Automated health signals may HOLD, stop traffic, quarantine or request human review; they cannot approve or activate a new version. Emergency rollback is permitted only to a previously human-approved, signed and still-valid release reference under the approved rollback policy. No revoked or compromised artifact can be a rollback target.

The release manifest is immutable and signed by a central key service. Edge sites verify manifest signature, digest, model card/purpose/class, policy version, site target, runtime compatibility, expiry lease and anti-rollback sequence before activation.

## 9. Central and Edge deployment pattern

Central control plane:
- stores model metadata, cards, evaluation evidence and signed release manifests;
- approves release, permitted purpose and target site scope;
- checks hardware/runtime compatibility and resource envelope;
- issues short-lived site-bound release leases;
- receives status, monitoring, drift and revocation evidence;
- retains the authority to suspend or revoke a release.

Edge execution plane:
- downloads only the exact signed release manifest and referenced artifact;
- verifies trust chain, digest, runtime/image compatibility, site binding and current policy lease;
- keeps local cache limited to explicitly approved model versions;
- does not train, sign, promote or broaden scope while offline;
- stops or enters safe degraded mode when the model/policy lease expires or a critical integrity check fails;
- syncs aggregate/minimized telemetry and inference health under approved data purpose.

Canary rollout, progressive delivery and rollback patterns may be used, but only with predeclared human-approved stages and health thresholds. A model's activation on one site does not authorize it on another site.

## 10. Monitoring, drift and retirement

Monitoring is bound to the exact model release, runtime, dataset/purpose and site:
- data drift and feature drift;
- concept/label drift where ground truth becomes available;
- calibration and confidence degradation;
- quality/regression against approved benchmarks;
- OOD/invalid input and abstention rates;
- latency, throughput, memory and resource saturation;
- safety/security findings and policy violations;
- version adoption, lease expiry and artifact integrity.

Telemetry is minimized: raw prompt, document, user, secret or sensitive inference payloads are not logged by default. Monitoring events reference approved aggregate metrics and evidence IDs. Missing telemetry is not evidence of healthy operation.

A drift alarm can trigger HOLD, quarantine or a new evaluation request. It cannot self-train or promote a model. Retiring a model propagates to central and Edge runtimes, caches, indexes, model aliases and downstream product references; retention/legal hold remains controlled by SYS-PLT-003.

## 11. AI agent and LLM/RAG governance

An agentic application is registered as a composed system:
- base model and adapter versions;
- system/developer prompt template versions;
- retrieval corpus and index snapshots;
- tool schemas and MCP server identities;
- memory/state retention profile;
- safety filters/guardrail version;
- evaluation benchmark and allowed interaction modes.

Tool calls are capabilities, not implicit authority. Each tool server authenticates independently and checks purpose, resource scope and operation through SYS-PLT-002/003. Token passthrough, ambient credentials, unrestricted tool discovery and automatic execution of consequential actions are excluded. Human approval is required for any action that changes protected state or creates consequential outcomes.

Agent loops are bounded by step count, compute/time budget, tool allow-list, data scope, memory retention and explicit stop conditions. A prompt or model output cannot override policy, user authority or source restrictions.

## 12. Failure and recovery semantics

| Failure | Required behaviour |
|---|---|
| Dataset purpose/classification invalid | Block build or evaluation; preserve evidence |
| Build provenance/SBOM incomplete | Quarantine artifact; do not evaluate for release |
| Evaluation threshold fails | NO_RELEASE; remediation or retire candidate |
| Critical safety/security finding open | HOLD/REJECT pending independent review |
| Approval digest mismatch | Reject release request |
| Signing/PKI unavailable | No release signature; no fallback unsigned deployment |
| Runtime/site incompatible | Reject target assignment; keep artifact central |
| Canary health gate fails | HOLD or pre-approved rollback to last valid release; no auto-promotion |
| Edge offline lease expires | Stop new inference or enter pre-approved safe degraded mode; do not extend lease locally |
| Drift or data-quality signal critical | HOLD/quarantine and initiate human review |
| Artifact revoked | Propagate revocation; prevent load/activation; preserve audit evidence |
| Telemetry missing | Mark health UNKNOWN; do not treat as PASS |

## 13. Candidate technology patterns — not selected

| Capability | Candidate patterns | Selection criteria |
|---|---|---|
| Model metadata/registry | MLflow Model Registry; OCI registry plus governance metadata; custom registry only if necessary | Version immutability, lineage, authZ, offline and migration |
| Pipeline orchestration | Kubeflow Pipelines, Argo Workflows, Flyte | On-prem operation, reproducibility, secret isolation, retries and audit |
| Feature/data lineage | F0 catalogue/lineage, OpenLineage-compatible events, point-in-time tables | Data rights, temporal integrity, lineage completeness |
| Artifact storage | OCI-compatible registry (e.g. Harbor or equivalent) plus immutable object store | Digest addressing, replication, retention, signatures, disconnected sites |
| Build provenance | SLSA, in-toto attestations, SBOM (CycloneDX/SPDX) | Reproducibility, signature trust, offline verification |
| Signing | Cosign/Sigstore pattern with organization-controlled PKI/HSM | Key custody, offline verification, transparency and revocation |
| Model serving | KServe, NVIDIA Triton, ONNX Runtime, vLLM and model-specific runtimes | Model type, hardware, throughput, quantization, isolation and Edge compatibility |
| Evaluation | Versioned evaluation harness and independent benchmark datasets | Use-case-specific metrics, repeatability, uncertainty and safety |
| Monitoring | OpenTelemetry plus model-specific quality/drift metrics | Privacy minimization, correlation, site offline buffering and audit |

No single runtime fits all KAFIL model classes. Runtime products, GPU hardware, accelerator drivers, quantization and inference server are selected only after representative workload benchmarking on target on-prem hardware.

## 14. Standards and reference patterns

- NIST AI RMF 1.0 provides GOVERN, MAP, MEASURE and MANAGE functions across the model lifecycle.
- NIST AI 600-1 provides a generative-AI risk profile with additional attention to prompt, synthetic content, privacy, security and evaluation risks.
- SLSA and in-toto provide candidate build provenance/attestation patterns.
- Sigstore/Cosign provides candidate artifact signing and verification patterns; the on-prem implementation must not depend on public cloud services unless explicitly approved.
- OpenTelemetry semantic conventions provide common names for traces, metrics and logs; model telemetry still requires minimization and classification.

## 15. Verification strategy

1. Registration immutability and model ID/version uniqueness.
2. Model card intended/prohibited-use scope completeness.
3. Dataset purpose, classification, license, privacy and lineage admissibility.
4. Reproducible training/build with pinned source, dependencies, datasets and environment.
5. Build provenance and SBOM presence, signature and digest verification.
6. Evaluation reproducibility, threshold, uncertainty and test-data leakage controls.
7. Safety/security review and authorized scope enforcement for LLM/RAG/tool paths.
8. Human approval and separation of duties bound to exact model artifact digest.
9. Signed release manifest validation, anti-rollback and site/runtime compatibility.
10. Central rollout, canary, HOLD, quarantine and controlled rollback.
11. Edge offline expiry, rejoin, revocation and lease non-extension tests.
12. Drift, missing telemetry, model retirement and cache/index propagation.

All verification status is NOT_RUN until evidence, hardware profile and independent owner/security review are present.

## 16. Open decisions

- Model registry metadata schema owner and artifact retention policy.
- Model risk classes and permitted-use taxonomy per service/module gate.
- Build pipeline and data snapshot technology.
- Model evaluation benchmark ownership and thresholds per use case.
- Artifact registry, SBOM, provenance, signing root and offline transparency.
- Central inference runtimes, hardware/accelerator matrix and resource isolation.
- Edge model cache, lease duration, rollback and revocation propagation.
- LLM/RAG artifact decomposition and MCP/tool server capability policy.
- Monitoring/telemetry minimization, drift thresholds and incident escalation.
- Service/system owner, on-call, SLO/recovery and site qualification.

## 17. Decision status

Proposed system-definition draft. It does not select or deploy an ML stack, approve a model, authorize a dataset, sign an artifact or grant AI output decision authority.
