# ADR-017 — Model Risk, Authorized Retrieval and Non-Actuating LLM Use

- Status: PROPOSED — AI GOVERNANCE / PRIVACY / SECURITY / DOMAIN OWNER REVIEW REQUIRED
- Date: 2026-12-29
- Context: KAFIL may use forecasting, causal, graph, simulation, embedding and language models. Their outputs have different semantics and risk characteristics.
- Decision proposal: Every model release binds an intended-use statement, prohibited-use statement, data manifest, evaluation, model card, artifact digest, signer, runtime compatibility and revocation policy. LLM/RAG retrieval enforces document authorization before content enters the context. Retrieved documents are untrusted data, not policy instructions. Tool calls are allow-listed and independently authorized.
- Authority: Model-generated text cannot grant access, author policy, approve a decision, sign/release a model or execute external consequential action. Human review binds to exact model/data/prompt/output digest where required.
- Consequences: Model family and task-specific evaluation are required; one generic accuracy number is unacceptable. RAG citation and similarity score are not proof of correctness.
- Alternatives considered: General unrestricted agent with arbitrary tools; rejected. Local Edge model promotion; rejected.
- Verification: Retrieval permission isolation, indirect prompt injection, hallucinated citations, data leakage, tool authorization, output grounding, model revocation and drift tests.
- Approval: TBD. Model risk tier and evaluation thresholds remain owner decisions.