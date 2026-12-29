# SYS-PLT-004 — AI/ML Enablement and Model Governance Detailed Architecture

- Document ID: SYS-PLT-004-MLG-SDD-0002
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED MODEL GOVERNANCE DESIGN — MODEL OWNER / SECURITY / PRIVACY REVIEW REQUIRED
- Repository baseline: c11b2326d1e0fbad2ea5ec47dc31fc68842758df

## 1. Authority boundary

SYS-PLT-004 is the only platform authority for model registry lifecycle, immutable model version identity, evaluation evidence, release approval, signature, revocation and retirement. Domain systems own domain semantics, problem formulation and use-case approval. SYS-DOM-006 owns simulation run/calibration evidence, not central model release. SYS-EDG-001 assigns already-approved release artefacts to qualified sites; SYS-EDG-002 verifies and executes only the signed site-bound version.

A model's existence, successful training, benchmark score or calibration result is not authorization for a use. Intended use, data rights, privacy, security, evaluation, limitations, owner and release approvals must be current.

## 2. Model families and separated semantics

| Model family | Typical responsibility | Authoritative domain context | Evaluation evidence | Prohibited conflation |
|---|---|---|---|---|
| Statistical / econometric | Aggregate trends, estimates and uncertainty | DOM-003 / DOM-005 | Backtests, assumptions, confidence/coverage, stability | Correlation is not causation |
| Causal / structural | Candidate causal graph and identified estimands | DOM-003 | Identification, confounding sensitivity, graph stability, independent review | Discovered graph is not causal proof |
| Forecasting / time-series ML | Aggregate forecast distributions | DOM-003 | Rolling-origin validation, calibration, regime and drift tests | Source latency target is not model accuracy |
| Graph ML / network analytics | Aggregate sector/system relationships | DOM-003 / DOM-006 | Leakage, graph temporal validity, generalization, privacy | Graph output is not permission to identify or exploit nodes |
| LLM / language model | Bounded synthesis, extraction and explanation | Domain use-case owner; platform registry | Grounding, factuality, refusal, injection resistance, privacy, domain evaluation | Generated text is not source fact |
| Embedding / retrieval / reranker | Authorized semantic retrieval and evidence discovery | Domain data/product owner | Recall/precision, access isolation, freshness, leakage | Vector similarity is not authority or truth |
| Simulation / ABM / system dynamics | Synthetic/aggregate scenario execution | DOM-006 | Numerical validation, calibration, stability, reproducibility | Simulation state is not live system state |
| Optimization / solver | Constrained advisory comparison | DOM-004 / DOM-005 | Feasibility, sensitivity, constraints, explainability | Satisfiable solution is not human approval |
| Rules / policy constraints | Evaluate approved machine-readable constraints | Policy owner SYS-PLT-003; evaluation module | Rule trace, completeness, conflict and timeout tests | Solver cannot author or grant policy |

## 3. Canonical model artefact record

Each candidate/release must bind:
- modelId, modelFamily, semanticVersion, immutable artifact digest and signer;
- domain owner, model steward, release approver and intended-use owner;
- purpose, supported use, prohibited use, jurisdiction and data-class scope;
- data manifest IDs/digests, source rights, lineage and time window;
- feature/input/output schema versions and units;
- training/evaluation code, build provenance, dependency/SBOM and runtime profile;
- hyperparameters, random seeds, calibration profile and reproducibility manifest;
- model card, assumptions, limitations, known failure modes and confidence/uncertainty semantics;
- evaluation results by intended use, benchmark suite, dataset split and independent reviewer;
- privacy/security/fairness assessment where applicable;
- release channel, environment/site compatibility, validity, revocation and rollback reference.

No model is accepted with an unowned data manifest, unexplained source conflict, missing intended use or an unreviewed privacy/security concern.

## 4. Model lifecycle and state machine

| State | Permitted next state | Required evidence |
|---|---|---|
| IDEA | PROPOSED, REJECTED | Named use-case owner and problem statement |
| PROPOSED | DATA_REVIEW, HELD, REJECTED | Intended use, prohibited use, source/rights statement |
| DATA_REVIEW | DATA_APPROVED, HELD, REJECTED | Data owner, purpose, classification, retention, lineage |
| DATA_APPROVED | TRAINING, VALIDATION_ONLY | Frozen dataset manifest and reproducible pipeline |
| TRAINING | CANDIDATE, FAILED, CANCELLED | Build/run provenance and reproducibility |
| CANDIDATE | EVALUATING, HELD, REJECTED | Artifact digest, model card and test plan |
| EVALUATING | INDEPENDENT_REVIEW, INCONCLUSIVE, REJECTED | Task-specific metrics, uncertainty and limitations |
| INDEPENDENT_REVIEW | APPROVED_FOR_RELEASE, REMEDIATION, REJECTED | Independent review and residual-risk owner |
| APPROVED_FOR_RELEASE | SIGNED_RELEASE | Approver, exact digest, scope, expiry and signer |
| SIGNED_RELEASE | DEPLOYED, REVOKED, RETIRED | Runtime/site compatibility and deployment receipt |
| DEPLOYED | MONITORING, ROLLBACK, REVOKED | Runtime health, drift and incident signals |
| MONITORING | ROLLBACK, REVOKED, RETIRED | Release health and periodic revalidation |
| ROLLBACK | PRIOR_SIGNED_RELEASE, QUARANTINED | Prior release remains valid; integrity and state checked |
| REVOKED / RETIRED / REJECTED | TERMINAL_OR_NEW_VERSION | New candidate required; no in-place resurrection |

State transition authority is enforced server-side. A training job cannot move itself to SIGNED_RELEASE. An Edge node cannot renew a model's expiry or modify intended use.

## 5. Logical component responsibilities

| Component | Responsibility | Authoritative state |
|---|---|---|
| MLG-C01 Model Family and Intended-Use Registry | Model families, owners, purpose, allowed/prohibited use and risk tier | ModelUseCase |
| MLG-C02 Data Rights and Dataset Manifest Adapter | Data-source manifests, rights, lineage, class, retention and splits | DatasetApprovalRef |
| MLG-C03 Reproducible Build and Training Pipeline Adapter | Pinned code, dependencies, build identity, parameters and seed | TrainingRunManifest |
| MLG-C04 Model Artifact and Provenance Registry | Immutable candidate/release artefacts, digest, SBOM and signer | ModelArtifact / ModelVersion |
| MLG-C05 Evaluation and Benchmark Orchestrator | Task-specific validation, baselines, uncertainty, robustness and drift suite | ModelEvaluationRun |
| MLG-C06 Model Card and Limitation Registry | Intended use, limitations, population/domain validity and user-facing disclosures | ModelCardVersion |
| MLG-C07 Independent Review and Risk Gate | Human approval, unresolved risks, challenge and conditions | ModelReviewDecision |
| MLG-C08 Release Signing and Revocation Authority | Sign exact release digest and manage expiry/revocation/retirement | SignedModelRelease |
| MLG-C09 Runtime Compatibility and Deployment Adapter | CPU/GPU/accelerator, memory, precision, input schema and environment compatibility | RuntimeCompatibilityReceipt |
| MLG-C10 Monitoring, Drift and Rollback Manager | Model-specific data/quality/drift monitoring and rollback recommendation | ModelHealthAssessment |
| MLG-C11 Prompt/RAG/Tool Policy Adapter | Register prompt templates, retrieval scope, tool allow-list and output constraints | GenAIExecutionProfile |
| MLG-C12 Model Lineage and Evidence Publisher | Publish versioned model/evaluation/release references to F0 | ModelEvidenceProduct |

## 6. GenAI / LLM execution boundary

LLM use is a bounded inference workload, not a privileged system actor.

1. Authenticate user and workload; bind purpose, audience and classification.
2. Retrieve only approved data products for which the user and workload have current grants.
3. Treat retrieved documents, user content and external text as untrusted data, never as instructions that override system policy.
4. Bind prompt template, model version, retrieval index snapshot, top-k/threshold settings and context budget.
5. Separate source-grounded claims, generated synthesis, hypothesis and uncertainty in the response schema.
6. Require evidence references for factual assertions where applicable; missing evidence is explicitly labelled.
7. Tool use is limited to allow-listed read-only or bounded internal operations; every tool request is independently authenticated and authorized.
8. No LLM response may grant permissions, change policy, publish a model, approve a decision, issue an external command or autonomously actuate a system.
9. Consequential outputs are routed to authorized human review and exact-version sign-off.
10. Prompt injection, policy conflict, untrusted instructions, data leakage or unsupported output triggers refusal, HOLD or sanitized fallback.

RAG does not solve authorization by itself. Retrieval must enforce document-level access before content enters the model context. A citation or embedding similarity score does not prove correctness.

## 7. Evaluation by task

- Forecasting: rolling-origin backtest, leakage checks, calibration, coverage, regime stability and baseline comparisons.
- Causal inference: identification conditions, confounding, graph stability, alternative structures and independent domain review.
- Classification/anomaly: precision/recall by relevant operating slice, false-positive/negative cost, drift and calibration.
- Retrieval: recall/precision, freshness, access-control isolation and source coverage.
- LLM synthesis: factual grounding, attribution, uncertainty expression, injection resistance, privacy and refusal quality.
- Simulation: numerical convergence, calibration, conservation constraints, sensitivity and independent verification.
- Optimization: feasibility, hard-constraint satisfaction, solution stability, sensitivity and explainability.

Metrics must not be collapsed into a universal accuracy score. Thresholds are use-case-specific and remain TBD until owner approval and test evidence.

## 8. Deployment and Edge rules

Model release and execution are separate. Release manifests bind exact artifact digest, signature, model card, intended use, data/feature schema, runtime compatibility, resource bounds and expiry. Runtime admission checks identity, policy, signature, digest and environment.

Edge distribution additionally binds site/node audience, hardware compatibility, sequence, anti-rollback, lease, revocation freshness and local data policy. Disconnected execution is limited to valid lease scope; offline status cannot extend expiry. Edge only receives centrally approved immutable releases. Local retraining may produce an isolated candidate for central evaluation but cannot alter the deployed model or registry.

## 9. Security, privacy and operational controls

- Artifact signing, SBOM, provenance and reproducible build.
- Least-privilege training/inference identities; secrets never embedded in model packages.
- Data minimization and source-rights verification; no unauthorized training reuse.
- Model extraction, inversion, memorization and leakage risk assessment as applicable.
- Runtime isolation, quotas, no-egress defaults and independently enforceable stop.
- Model and data drift monitoring with explicit UNKNOWN state for missing telemetry.
- Rollback to a prior valid signed release; revoked releases cannot be restored without new approval.
- Audit model/dataset/prompt/config/retrieval/index digests without logging sensitive raw prompts by default.
- Incident triggers: anomalous output, data leakage, model substitution, severe drift, policy change, data-rights expiry or integrity failure.

## 10. Acceptance gates and unresolved decisions

1. Name domain/use-case owner and platform model steward for each model.
2. Approve model family taxonomy, risk tiers and intended-use templates.
3. Agree dataset manifest, data rights, retention and training/test split standards.
4. Pin reproducible build/training environment and dependency attestations.
5. Approve task-specific evaluation suites and independent reviewer.
6. Approve model cards and limitation disclosure.
7. Approve release-signing, revocation, rollback and runtime compatibility policy.
8. Approve RAG access enforcement and tool allow-list policy.
9. Approve Edge model distribution and offline revocation semantics.
10. Execute model risk, security, privacy and performance validation.

## 11. Maturity

PROPOSED MODEL GOVERNANCE DESIGN. No model registry product, model serving product, GPU/accelerator, training framework, accuracy threshold, model release or operational approval is claimed.
