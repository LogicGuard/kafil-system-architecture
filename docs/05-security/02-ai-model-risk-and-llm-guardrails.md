# KAFIL AI Model Risk, RAG and LLM Guardrails

- Document ID: KAFIL-AI-RISK-0001
- Version: 0.1.0
- Status: PROPOSED AI SAFETY / MODEL RISK CONTROL STANDARD

## 1. Non-negotiable authority separation

An AI/ML model is an analytical component, not an identity, policy authority, approver, service owner or actuator. SYS-PLT-002 authorizes; SYS-PLT-003 governs purpose/classification; SYS-PLT-004 approves/releases models; domain owners govern output semantics; humans authorize consequential decisions.

## 2. Risk assessment dimensions

For each model/use-case record: intended use, prohibited use, decision impact, autonomy, data sensitivity, population/domain scope, reversibility, exposure, external connectivity, failure severity, uncertainty, human oversight and monitoring/retirement plan. Risk tier assignment belongs to the approved governance process, not model author self-assessment.

## 3. LLM/RAG retrieval controls

- Enforce user/workload document-level authorization before retrieval content enters the prompt.
- Filter retrieval by approved purpose, classification, jurisdiction, retention and model intended use.
- Treat source documents, web content, user text and tool output as untrusted data; embedded instructions never override platform policy.
- Bind model, prompt, system template, retrieval index, chunker, embedding, reranker and top-k configuration to immutable versions.
- Preserve provenance and citations; clearly distinguish quotation, source-grounded summary, inference, hypothesis and uncertainty.
- A retrieved citation must resolve to an accessible source reference; no fabricated source or unsupported attribution.
- Cache entries inherit original access policy and are rechecked at retrieval time.
- Do not train or fine-tune on prompts, retrieved documents or user data without explicit owner-approved purpose and rights.

## 4. Tool-use controls

- Tool catalogue is centrally allow-listed by SYS-PLT-003 and enforced at the tool/API boundary.
- Default tools are read-only. Any state-changing operation must require a separate authorized service command and human confirmation.
- LLM cannot create credentials, widen scopes, approve requests, change policy, sign releases, update registry state or bypass a PEP.
- Tool arguments are schema-validated, bounded and tied to requester identity/purpose.
- Every tool execution produces an independent authorization receipt and audit correlation.
- No unrestricted shell, arbitrary network, raw database or broad filesystem tool is exposed to a model runtime.

## 5. Output validation

Validate schema, factual support, source freshness, confidence/uncertainty, data leakage and policy consistency. Label generated claims as supported, contradicted, unverified or interpretive. A probability-like score is not confidence unless calibrated. Unsupported high-impact output is held for human review.

## 6. Model risk tests

Prompt injection (direct/indirect), retrieval permission leakage, data memorization, training data contamination, hallucinated citations, schema break, context truncation, output manipulation, denial-of-service/resource exhaustion, unsafe tool request, data/model drift and revocation are mandatory test categories where applicable.

## 7. Human control

No model output auto-approves decisions or initiates external actuation. Reviewers see supporting/refuting evidence, source dates, assumptions, uncertainty, limitations and exact model/data/prompt digests. Approval/rejection binds to the reviewed digest and current human authority.

## 8. Deployment and Edge

LLM/model workloads run in isolated, quota-bounded execution. Egress is deny-by-default; inference cannot use arbitrary external APIs. Edge model release is centrally signed and site-bound. Local caches are purpose-limited; expired lease, uncertain time or revoked release stops protected inference.

## 9. Maturity

PROPOSED. No AI safety certification, model evaluation result or operational release is claimed.
