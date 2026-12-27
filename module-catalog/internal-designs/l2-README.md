# KAFIL L2 Module Internal Design Drafts

Only modules classified ALLOWED_WITH_GUARDS are decomposed in this package. The three RESTRICTED_REDESIGN modules remain source-preserved and receive no operational internal design.

| Source ID | Canonical module | Design sheet | Status |
|---|---|---|---|
| M2 | KAFIL-MOD-L2-001 | [KAFIL-MOD-L2-001-M2.md](KAFIL-MOD-L2-001-M2.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M4 | KAFIL-MOD-L2-002 | [KAFIL-MOD-L2-002-M4.md](KAFIL-MOD-L2-002-M4.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M2-B | KAFIL-MOD-L2-004 | [KAFIL-MOD-L2-004-M2-B.md](KAFIL-MOD-L2-004-M2-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M2-C | KAFIL-MOD-L2-005 | [KAFIL-MOD-L2-005-M2-C.md](KAFIL-MOD-L2-005-M2-C.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M2-E | KAFIL-MOD-L2-007 | [KAFIL-MOD-L2-007-M2-E.md](KAFIL-MOD-L2-007-M2-E.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M2-G | KAFIL-MOD-L2-009 | [KAFIL-MOD-L2-009-M2-G.md](KAFIL-MOD-L2-009-M2-G.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| M2-H | KAFIL-MOD-L2-010 | [KAFIL-MOD-L2-010-M2-H.md](KAFIL-MOD-L2-010-M2-H.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |

## Restricted source modules

- M2-A — original exposure/risk propagation remains RESTRICTED_REDESIGN.
- M2-D — original entity resolution remains RESTRICTED_REDESIGN; no natural-person identity resolution.
- M2-F — actor/cartel hypergraph discovery remains RESTRICTED_REDESIGN.

### Candidate service boundary conflict

M2, M2-C and M2-E currently map to KAFIL-SVC-FUS-02. That candidate service also contains restricted source modules M2-A and M2-F and is itself marked RESTRICTED_REDESIGN. These module-level design drafts do not authorize deployment through FUS-02. The service boundary must be split or redesigned and separately approved.

All seven drafts remain proposals; input/output, data models, interfaces, failure rules and verification evidence require review. No technology is selected.
