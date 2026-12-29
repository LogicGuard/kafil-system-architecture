# Architecture Decision Register

| ADR | Topic | Status | Accountable approver | Evidence before approval |
|---|---|---|---|---|
| ADR-012 | F0 horizontal data fabric authority | PROPOSED | SYS-PLT-001 owner + domain data owners | ESV and product/event ownership decisions |
| ADR-013 | DDD aggregate ownership before service freeze | PROPOSED | System Owner + bounded-context owners | Aggregate/root owner and transaction invariant register |
| ADR-014 | Event delivery and consistency semantics | PROPOSED | SYS-PLT-001 + SYS-PLT-006 + domain owners | Provider/consumer tests, outbox/inbox and failure proof |
| ADR-015 | Central model release and Edge offline lease | PROPOSED | SYS-PLT-004 + Edge + Security owners | Signing, revocation, lease and rejoin tests |
| ADR-016 | On-prem trust zones and network isolation | PROPOSED | Platform Operations + Security | Network policy, threat model and capacity evidence |
| ADR-017 | Model risk and non-actuating LLM/RAG | PROPOSED | AI Governance + Privacy + Security + Domain owners | Intended-use, evaluation, retrieval authorization and tool tests |

All entries are proposals. A document authoring or code commit is not approval. Approval requires a named authority, recorded rationale, accepted consequences, implementation/verification evidence and a controlled baseline.
