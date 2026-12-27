# Edge Service Allocation and Placement Matrix

- Document ID: `KAFIL-ARCH-EDGE-0008`
- Version: 0.2.0
- Status: Proposed allocation; no Edge deployment approved

## 1. Allocation principle

Edge placement is a per-capability design decision. It does not imply that a functional module or candidate service is copied wholesale to every Edge site. The service owner must approve the data, model, resource and support profile for each site.

## 2. Candidate service allocation

| Candidate service | Edge mode | Eligibility | Allowed local scope |
|---|---|---|---|
| `KAFIL-SVC-COL-01` Restricted Policy & Designation Monitoring — Source Trace Only | CENTRAL_ONLY | NOT_ALLOCATED | Restricted source trace only; no Edge acquisition or inference path is proposed. |
| `KAFIL-SVC-COL-02` Restricted Maritime & Crypto Observation — Source Trace Only | CENTRAL_ONLY | NOT_ALLOCATED | Restricted source trace only; no Edge acquisition or inference path is proposed. |
| `KAFIL-SVC-COL-03` Global Standards & Regulatory Change Monitor | CENTRAL_ONLY | NOT_ALLOCATED | Guarded public/authorized source monitoring; no Edge allocation until data and site qualification. |
| `KAFIL-SVC-COL-04` Sales Channel Aggregate Analytics | CENTRAL_ONLY | NOT_ALLOCATED | Aggregate commercial indicators only; no customer-level data or Edge copy is approved. |
| `KAFIL-SVC-COL-05` Technology Market & Patent Trend Monitor | CENTRAL_ONLY | NOT_ALLOCATED | Public/authorized sector trends only; no Edge deployment or local cache is allocated. |
| `KAFIL-SVC-COL-06` Economic Infrastructure Resilience Indicators | CENTRAL_ONLY | NOT_ALLOCATED | Coarse-grained aggregate resilience indicators only; no local operational geography or Edge copy. |
| `KAFIL-SVC-FUS-01` Entity & Record Resolution — Restricted Source Trace | CENTRAL_ONLY | NOT_ALLOCATED | M2-D remains RESTRICTED_REDESIGN; no Edge execution, preprocessing or local match preparation is approved. |
| `KAFIL-SVC-FUS-02` Restricted Graph/Risk Scope — Source Trace Only | CENTRAL_ONLY | NOT_ALLOCATED | M2-A/M2-F restricted source-trace scope only; no Edge projection, computation or cache. |
| `KAFIL-SVC-FUS-03` Trade Flow Analysis | EDGE_AGGREGATE_ANALYTICS | ALLOW_WITH_SITE_SCOPE | Local aggregate trade-flow balancing/reconciliation where datasets and methods are approved. |
| `KAFIL-SVC-FUS-04` Multimodal Fusion | EDGE_LOCAL_PREPROCESSING | ALLOW_WITH_SITE_SCOPE | Local multimodal preprocessing, quality filtering and approved feature extraction. |
| `KAFIL-SVC-FUS-05` Evidence & Lineage | EDGE_EVIDENCE_BUFFER | ALLOW_WITH_SITE_SCOPE | Local evidence reference, digest and lineage envelope creation in a bounded queue, subject to independent site approval. |
| `KAFIL-SVC-FUS-06` Aggregate Network & Temporal Projection | CENTRAL_ONLY | NOT_ALLOCATED | Proposed aggregate read model only; Edge placement is not proposed pending data and site qualification. |
| `KAFIL-SVC-FUS-07` Payment Rail Capacity & Resilience Analytics | CENTRAL_ONLY | NOT_ALLOCATED | Proposed aggregate payment-rail resilience product only; no Edge data copy or routing/control path. |
| `KAFIL-SVC-KNW-01` Hypothesis & Causal Analysis | EDGE_INFERENCE_ONLY | ALLOW_WITH_MODEL_APPROVAL | Approved aggregate/system-level hypothesis or causal model inference; results remain advisory. |
| `KAFIL-SVC-KNW-02` Pattern & Trend Knowledge | CENTRAL_ONLY | NOT_ALLOCATED | Mixed restricted/guarded module boundary; no Edge inference until split and re-review. |
| `KAFIL-SVC-KNW-03` Restricted Adversarial & Threat Analysis — Source Trace Only | CENTRAL_ONLY | NOT_ALLOCATED | Restricted source trace only; no adversary modeling, threat scoring or doctrine inference. |
| `KAFIL-SVC-KNW-04` Governed Theory & Invariant Extraction | CENTRAL_ONLY | NOT_ALLOCATED | Aggregate theory/invariant product only; source, model and consumer contracts are pending. |
| `KAFIL-SVC-KNW-05` Long-Horizon Trend Analysis | CENTRAL_ONLY | NOT_ALLOCATED | Aggregate trend product only; no Edge inference or local model deployment. |
| `KAFIL-SVC-KNW-06` Authorized Defensive Vulnerability Assessment | CENTRAL_ONLY | NOT_ALLOCATED | Authorized defensive assessment only; no Edge execution until scope/site qualification and security approval. |
| `KAFIL-SVC-DEC-01` Decision Case & Workbench | CENTRAL_ONLY | NOT_ALLOCATED | Decision case, review task and human approval workflow remain central. |
| `KAFIL-SVC-DEC-02` Restricted Option Design & Course-of-Action Scope — Source Trace Only | CENTRAL_ONLY | NOT_ALLOCATED | Restricted source trace only; no operational option generation, scoring or decision-support path. |
| `KAFIL-SVC-DEC-03` Decision Explainability | CENTRAL_ONLY | NOT_ALLOCATED | Evidence-linked decision explanation remains central to preserve review context. |
| `KAFIL-SVC-DEC-04` Decision Record & Audit | CENTRAL_ONLY | NOT_ALLOCATED | Authoritative decision record and audit remain central. |
| `KAFIL-SVC-DEC-05` Governed Multi-Criteria Option Evaluation | CENTRAL_ONLY | NOT_ALLOCATED | Advisory deterministic scorecards only; human review required; no option execution or approval. |
| `KAFIL-SVC-OPS-06` Human-Governed Team Exercise Coordination | CENTRAL_ONLY | NOT_ALLOCATED | Human-authorized team exercise only; HOLD/STOP and separation of duties required. |
| `KAFIL-SVC-OPS-07` Authorized Defensive Exercise Validation | CENTRAL_ONLY | NOT_ALLOCATED | Defensive remediation reporting only; owned or explicitly authorized scope required; no exploit execution. |
| `KAFIL-SVC-PLN-01` Scenario & Robust Planning | CENTRAL_ONLY | NOT_ALLOCATED | Scenario and plan governance remains central by default. |
| `KAFIL-SVC-PLN-02` Resource & Timeline Planning | CENTRAL_ONLY | NOT_ALLOCATED | Resource and program scheduling remain central. |
| `KAFIL-SVC-SIM-01` Digital Twin & Calibration | CENTRAL_ONLY | NOT_ALLOCATED | Model registry, calibration approval and release authority remain central. |
| `KAFIL-SVC-SIM-02` Impact & Counterfactual Simulation | EDGE_BOUNDED_SIMULATION | RESTRICTED_APPROVAL_REQUIRED | Optional bounded nonviolent impact/resilience simulation using an approved model and isolated compute profile. |
| `KAFIL-SVC-SIM-03` Economic System Simulation | EDGE_BOUNDED_SIMULATION | RESTRICTED_APPROVAL_REQUIRED | Optional local aggregate economic/system-dynamics simulation where validated and site-appropriate. |
| `KAFIL-SVC-SIM-04` Network & Strategic Scenario Analysis | EDGE_AGGREGATE_SIMULATION | RESTRICTED_APPROVAL_REQUIRED | Optional aggregate network/service-continuity resilience simulation on approved topology data. |
| `KAFIL-SVC-SIM-05` Multi-Agent Simulation Sandbox | CENTRAL_OR_LAB_ONLY | NOT_EDGE_BASELINE | Multi-agent experimentation remains in isolated central lab pending separate risk review. |
| `KAFIL-SVC-OPS-01` Restricted Mosaic & Second-Order Coordination — Source Trace Only | CENTRAL_ONLY | NOT_ALLOCATED | Restricted source trace only; no operational workflow engine or generic state stream. |
| `KAFIL-SVC-OPS-02` Policy & Guardrail Runtime | CENTRAL_POLICY_AUTHORING | EDGE_ENFORCEMENT_AGENT_ONLY | Central policy service authors and signs policies; Edge agent enforces the cached bundle. |
| `KAFIL-SVC-OPS-03` Operator Workspace | EDGE_READ_ONLY_VIEW | ALLOW_WITH_ROLE_SCOPE | Local read-only workspace view for approved local health and inference products. |
| `KAFIL-SVC-OPS-04` Operational Audit & Review | EDGE_AUDIT_BUFFER | ALLOW_WITH_SITE_SCOPE | Local telemetry/audit buffer with signed sequencing and central receipt. |
| `KAFIL-SVC-OPS-05` Alert & Incident Management | EDGE_LOCAL_ALERT_CAPTURE | ALLOW_WITH_SITE_SCOPE | Local service, data-quality, security and safety alert capture and notification. |

## 3. F0 capability allocation

| F0 capability | Edge mode | Constraint |
|---|---|---|
| KAFIL-F0-SVC-01 Event Backbone | CENTRAL_AUTHORITATIVE; local event buffer only | Central broker owns durable transport; Edge has bounded local queues and no global broker authority. |
| KAFIL-F0-SVC-02 Schema Registry | CENTRAL_AUTHORITATIVE; signed schema cache at Edge | Schema publication and compatibility approval remain central. |
| KAFIL-F0-SVC-03 Data Catalog & Lineage | CENTRAL_AUTHORITATIVE; local metadata cache | Edge receives only site-relevant metadata and lineage references. |
| KAFIL-F0-SVC-04 ESV Data Product | CENTRAL_OWNER_TBD; Edge read-only snapshot cache only after approval | No Edge cache until an eligible owner/producer, purpose, classification, freshness and retention are approved; no local writes. |
| KAFIL-F0-SVC-05 Evidence Integrity Ledger | CENTRAL_AUTHORITATIVE; Edge digest/receipt buffer | Local hash and signed receipts may be buffered; central ledger acceptance remains authoritative. |
| KAFIL-F0-SVC-06 API & Integration Gateway | CENTRAL_GATEWAY; separate site-local connector gateway | Local gateway is limited to approved sources; it is not an alternate central API gateway. |
| KAFIL-F0-SVC-07 Identity & Policy Integration | CENTRAL_IDENTITY/POLICY; Edge enforcement agent | Node/workload identity and signed policy cache only; no local identity authority. |
| KAFIL-F0-SVC-08 Observability & Audit Pipeline | CENTRAL_ANALYTICS/AUDIT; Edge collection/buffer agent | Telemetry is minimized, queued and synchronized under policy. |

## 4. Explicit non-delegation

The following authorities remain central:
- policy authoring and signing;
- model evaluation, approval, release and revocation;
- decision case and decision record authority;
- human approval and workflow HOLD/STOP control;
- canonical entity/evidence ownership;
- central audit, fleet inventory and platform configuration authority.

Edge nodes may enforce a valid cached policy but cannot broaden it. Edge inference results are advisory and require review for any consequential use.

## 5. Site qualification

A row marked eligible is only an architecture permission candidate. A site may deploy it only after:
- site purpose and data sources are approved;
- local hardware/runtime compatibility is proven;
- threat/privacy/safety review is completed;
- signed policy/model bundles are issued;
- local retention and transfer limits are defined;
- test and recovery evidence is accepted.

## 6. Machine-readable register

The complete service-by-service mapping, source module IDs, eligibility and constraints is in `edge-service-allocation.json` and `edge-service-allocation.csv`.
