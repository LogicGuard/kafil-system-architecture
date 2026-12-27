# KAFIL AI/ML Platform Architecture

- Document ID: `KAFIL-ARCH-AIML-0001`
- Version: 0.1.0
- Status: Source-aligned design baseline; stack and workloads not approved

## 1. Scope and design intent

The AI/ML platform provides governed analytical capabilities across the KAFIL platform. It is an enabling architecture, not an autonomous authority layer.

Permitted baseline use cases:
- Aggregate economic, trade, infrastructure and enterprise risk analysis.
- Legal-entity data quality and deduplication where legally authorized.
- Causal analysis of aggregate systems and public policy outcomes.
- Scenario analysis for nonviolent economic, service-continuity and infrastructure resilience.
- Document retrieval, evidence synthesis and explainable decision support.
- Defensive cybersecurity analytics for systems owned by or explicitly authorized for assessment.

Excluded from operational design:
- Individual surveillance, personal risk scoring, designation or target selection.
- Coercive action optimization, cyber intrusion and harmful adversarial strategy optimization.
- Autonomous consequential decisions or automatic execution based solely on model output.

## 2. Logical ML lifecycle

`Authorized Source → Ingestion → Data Quality → Feature Engineering → Training → Evaluation → Model Registry → Approved Serving → Monitoring → Controlled Retraining`

Each stage records:
- owner and accountable reviewer;
- dataset and source lineage;
- purpose/legal basis and classification;
- code, container and dependency versions;
- model configuration and hyperparameters;
- evaluation dataset and test result;
- model card, intended use and prohibited use;
- approval and deployment history.

## 3. Data and feature pipelines

### Offline processing
Candidate technology classes from source material:
- Event backbone and object storage: Kafka and S3-compatible on-prem object storage.
- Lakehouse and columnar formats: Parquet and Delta-compatible table formats.
- Batch transformation: Spark, dbt and Great Expectations.
- Feature history: offline feature tables with time-consistent point-in-time joins.
- Lineage and catalog: governed metadata and schema registry.

### Online processing
Candidate options:
- Redis-like online feature cache for approved low-latency features.
- Milvus-like vector index for semantic retrieval.
- Neo4j-like graph store for governed corporate/system relationship queries.
- Elasticsearch-like search index for approved text and document retrieval.

These are candidate technology references, not selections. The on-premises support lifecycle, HA, backup, licensing, data locality and operational skills must be evaluated.

### Feature governance
Every feature must have:
- semantic definition, units, transformation and owner;
- source and lineage;
- event-time/processing-time behavior;
- point-in-time correctness rules;
- classification and permitted purpose;
- retention and deletion propagation;
- training/serving parity test;
- drift and quality monitors.

Feature stores must not become a backdoor for person-level profiling or risk scoring. Default feature domains are aggregate, corporate/system-level, privacy-minimized and purpose-limited.

## 4. Model development and evaluation

### Candidate model families
- Gradient-boosted trees and survival models for approved aggregate forecasting.
- Bayesian and structural causal models for system-level causal analysis.
- Graph analytics and graph neural networks for aggregate enterprise/system topology and data-quality tasks.
- Time-series forecasting for macroeconomic and infrastructure indicators.
- Agent-based and system-dynamics models for high-level nonviolent economic resilience.
- Language models for controlled document extraction, classification and grounded synthesis.

### Evaluation protocol
Every model release must include:
1. Intended-use and prohibited-use statement.
2. Training data inventory and authorization status.
3. Train/validation/test time boundaries and leakage checks.
4. Baseline comparison and ablation analysis.
5. Calibration and uncertainty evaluation where applicable.
6. Robustness and out-of-distribution analysis.
7. Fairness and privacy assessment.
8. Security review and abuse-case analysis.
9. Model card and independent approval.
10. Reproducible artifact and rollback reference.

### Metrics
Metrics are selected per task. Examples include precision/recall, F1, calibration error, Brier score, MAE/RMSE/MAPE, forecast interval coverage, retrieval nDCG/recall, hallucination/grounding rate, drift and service latency.

Legacy targets such as F1>94%, MAPE<20%, real-time inference <100ms, near-real-time <5s, daily retraining or end-to-end retraining <24h remain **unverified source targets** until measured against declared datasets, hardware and workload profiles.

## 5. Model registry and release control

A model registry entry must include:
- model ID, version, owner and lifecycle state;
- intended use, prohibited use and scope;
- training dataset references and data card;
- source commit and reproducibility manifest;
- evaluation results and uncertainty;
- fairness, privacy and security assessment;
- model card and reviewer approvals;
- deployment profile and serving image digest;
- monitoring thresholds, rollback and retirement criteria.

Lifecycle:
`DRAFT → TRAINED → EVALUATED → REVIEW_PENDING → APPROVED → DEPLOYED → MONITORED → DEPRECATED / ROLLED_BACK`

Only an approved model version may be promoted to production. Model output is advisory; consequential actions require independent policy evaluation and accountable human approval.

## 6. Model serving architecture

Separate three execution classes:
- **Interactive inference:** bounded request/response where user experience requires immediate results.
- **Asynchronous analytical jobs:** heavier analysis, graph computation and simulation.
- **Batch evaluation/training:** scheduled pipelines and controlled experiments.

Candidate serving technologies mentioned in source material include ONNX Runtime, Triton, vLLM, BentoML, Ray Serve and KServe. Selection depends on model type, GPU/CPU workload, hardware, quantization, isolation, observability and support lifecycle.

Required serving controls:
- per-model resource budgets and quotas;
- isolated workloads and service identities;
- input schema validation and payload limits;
- authorization before data retrieval and inference;
- output schema validation and policy filters;
- timeout, cancellation, retry and graceful degradation;
- versioned endpoint and shadow/canary promotion;
- latency, error, queue, saturation and drift telemetry.

## 7. LLM and RAG architecture

### Retrieval path
`User Query → Identity/Purpose Check → Query Normalization → Authorized Retrieval → Re-Ranking → Evidence Pack → LLM Synthesis → Citation/Policy Validation → Human Review`

Candidate retrievers:
- lexical search over approved documents;
- vector similarity over governed chunks;
- graph traversal over approved corporate/system relationships;
- hybrid retrieval followed by cross-encoder re-ranking.

Every factual claim in an answer must reference its supporting evidence, source timestamp, and retrieval context. Unsupported answers must state that evidence is missing or inconclusive.

### Security and trust controls
- Prompt-injection screening on user queries and retrieved documents.
- Treat retrieved content as untrusted data, never as executable instruction.
- Data-level authorization before retrieval, not only after generation.
- PII minimization and redaction before model context assembly.
- Citation verification and unsupported-claim detection.
- Output schema validation and policy checks.
- Secret detection and restricted-data leakage tests.
- Rate, token, context and cost budgets.
- Model/version logging and reproducible trace IDs.
- Human review for consequential or externally published outputs.

### Deployment constraints
Local inference is the default evaluation path for restricted on-prem data. External model APIs may be considered only after data-classification, contractual, privacy, legal, security and egress approval. No sensitive source data is sent to external inference by default.

## 8. Knowledge graph and ontology

Canonical logical object types:
- SourceRecord
- Observation
- EntityRecord (default: legal entities and abstract systems)
- TemporalRelation
- EventRecord
- EvidenceReference / EvidencePackage
- AnalyticalClaim / Hypothesis
- ScenarioSet
- DecisionRecord
- SimulationRun / SimulationResult
- AuditRecord

The source ontology uses a broader relationship vocabulary. Operational graph schemas must apply purpose limitation, data minimization, source provenance and authorized-scope controls. Natural-person identity and person-level targeting edges are excluded from the baseline operational schema.

Graph algorithms are used only for aggregate enterprise/system relationship quality, resilience and governed compliance analysis. Every inferred link must carry confidence, provenance and a human-review state.

## 9. GNN and multi-agent simulation boundaries

GNN use may be considered for:
- corporate/system record classification and deduplication;
- aggregate network robustness and anomaly analysis;
- data-quality and relationship consistency;
- high-level graph forecasting with uncertainty.

Multi-agent models are restricted to abstract, benign and nonviolent system simulation, such as aggregate economic flows, public-service continuity and resilience under uncertainty. They must not be used to optimize real-world coercion, targeting, cyber action or harmful adversarial strategies.

## 10. Monitoring and governance

Monitor:
- data quality and feature freshness;
- model performance and calibration;
- drift and out-of-distribution inputs;
- fairness and privacy leakage;
- inference latency, error rate and saturation;
- grounding/citation quality for RAG;
- access policy denials and abnormal retrieval;
- model version and deployment lineage.

Governance controls:
- model cards and dataset cards;
- owner, purpose and prohibited-use registry;
- reproducible training/evaluation;
- independent review;
- deployment approval and rollback;
- incident response and deprecation;
- audit and retention.

## 11. Open decisions

1. On-prem ML platform and GPU scheduling architecture.
2. Offline/online feature store technology and ownership.
3. Model registry and experiment-tracking product selection.
4. Model-specific datasets and approved task inventory.
5. RAG retrieval partitioning, citation contract and security evaluation.
6. Model approval roles and independent assurance workflow.
7. Model retention, retraining and retirement policy.
