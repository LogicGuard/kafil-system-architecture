# KAFIL L3 Module Internal Design Drafts

Only modules whose source gate permits guarded analytical use are included. These drafts do not authorize production implementation or relax source restrictions.

| Source ID | Canonical module ID | Module | Design document | Status |
|---|---|---|---|---|
| M3-A | `KAFIL-MOD-L3-001` | Hypothesis Generator | [KAFIL-MOD-L3-001-M3-A.md](KAFIL-MOD-L3-001-M3-A.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M3-B | `KAFIL-MOD-L3-002` | Causal Engine | [KAFIL-MOD-L3-002-M3-B.md](KAFIL-MOD-L3-002-M3-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M3-J | `KAFIL-MOD-L3-010` | Counterfactual Reasoner | [KAFIL-MOD-L3-010-M3-J.md](KAFIL-MOD-L3-010-M3-J.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |

## Scope controls

- M3-A produces evidence-grounded, falsifiable candidates; LLM output is not fact or authority.
- M3-B must disclose assumptions, confounding, graph equivalence, stability and identifiability.
- M3-J evaluates only declared, identified aggregate estimands using reviewed causal models.
- Personal profiling, adversarial targeting, evasion playbooks and harmful operational optimization are excluded.
- M3-J detailed source I/O was not recovered; all interface details in its design are engineering-derived proposals.
- Source/legacy field conflicts are preserved in the 69-module enriched catalogue.
- All APIs, schemas, storage, methods, deployment and performance targets remain unapproved/unselected until review.

The remaining L3 modules are not implicitly designed by these three drafts. M3-D/M3-E/M3-F/M3-G remain restricted source trace only; M3-H remains authorized defensive-only; M3-C and M3-I remain separate guarded candidates awaiting their own designs.
