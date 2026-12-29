# KAFIL Module Internal Design Register

This index covers all 69 canonical source modules. PROPOSED_INTERNAL_DESIGN_DRAFT means a module-specific architecture document exists; it is not approved design, technology selection, parser pass, verified implementation or deployment permission. Source implementation gates remain binding.

## Coverage by functional layer

| Layer | Source modules | Design-eligible draft documents | Restricted / excluded | Status |
|---|---:|---:|---:|---|
| L1 | 12 | 4 | 8 | Draft coverage recorded |
| L2 | 10 | 7 | 3 | Draft coverage recorded |
| L3 | 10 | 6 | 4 | Draft coverage recorded |
| L4 | 9 | 7 | 2 | Draft coverage recorded |
| L5 | 8 | 8 | 0 | Draft coverage recorded |
| L6 | 10 | 10 | 0 | Draft coverage recorded |
| L7 | 10 | 6 | 4 | Draft coverage recorded |

Totals: 69 source modules; 48 design-eligible modules with proposed internal design drafts; 20 RESTRICTED_REDESIGN; 1 EXCLUDE_OPERATIONAL_IMPLEMENTATION. The 21 restricted/excluded modules are intentionally not given operational component/interface designs.

## Internal component-flow baseline

All 48 gate-eligible module architecture definitions now declare typed data-product input/output ports and explicit internal connectors. See [the machine-readable component-flow register](../module-internal-component-flow-register.csv) and [the seven-layer internal-flow design](../../docs/03-functional-architecture/02-seven-layer-module-internal-flow-design.md). These remain proposed logical connections, not parser-validated or owner-accepted designs. The 21 restricted/excluded modules remain without operational component/interface designs.

## Restricted redesign envelopes

The 21 restricted/excluded modules have individual non-operational redesign and assurance envelopes under [`restricted-design-dispositions/`](../restricted-design-dispositions/). These preserve the safe redesign scope and formal owner/legal/privacy/security/safety gates; they do not grant operational design permission.

## Design draft documents

| Layer | Source ID | Canonical module | Preserved source name | Gate | Design document | Status |
|---|---|---|---|---|---|---|
| L1 | M1-E | KAFIL-MOD-L1-006 | رصد کانال فروش | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L1-006-M1-E.md](KAFIL-MOD-L1-006-M1-E.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L1 | M1-F | KAFIL-MOD-L1-007 | ردیاب کسب فناوری | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L1-007-M1-F.md](KAFIL-MOD-L1-007-M1-F.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L1 | M1-G | KAFIL-MOD-L1-008 | رصد اهرم‌ها | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L1-008-M1-G.md](KAFIL-MOD-L1-008-M1-G.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L1 | M1-I | KAFIL-MOD-L1-010 | رصد استانداردها | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L1-010-M1-I.md](KAFIL-MOD-L1-010-M1-I.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L2 | M2 | KAFIL-MOD-L2-001 | S-Net (شبکه‌نگار اقتصادی) | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L2-001-M2.md](KAFIL-MOD-L2-001-M2.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L2 | M4 | KAFIL-MOD-L2-002 | S-Fusion (موتور همجوشی) | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L2-002-M4.md](KAFIL-MOD-L2-002-M4.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L2 | M2-B | KAFIL-MOD-L2-004 | ردیاب تبادل | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L2-004-M2-B.md](KAFIL-MOD-L2-004-M2-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L2 | M2-C | KAFIL-MOD-L2-005 | ردیاب ریل | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L2-005-M2-C.md](KAFIL-MOD-L2-005-M2-C.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L2 | M2-E | KAFIL-MOD-L2-007 | گراف زمان‌مند (Temporal KG) | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L2-007-M2-E.md](KAFIL-MOD-L2-007-M2-E.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L2 | M2-G | KAFIL-MOD-L2-009 | همجوشی چندوجهی | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L2-009-M2-G.md](KAFIL-MOD-L2-009-M2-G.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L2 | M2-H | KAFIL-MOD-L2-010 | مدیر زنجیره شواهد | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L2-010-M2-H.md](KAFIL-MOD-L2-010-M2-H.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L3 | M3-A | KAFIL-MOD-L3-001 | Hypothesis Generator | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L3-001-M3-A.md](KAFIL-MOD-L3-001-M3-A.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L3 | M3-B | KAFIL-MOD-L3-002 | Causal Engine | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L3-002-M3-B.md](KAFIL-MOD-L3-002-M3-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L3 | M3-C | KAFIL-MOD-L3-003 | Theory Extractor | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L3-003-M3-C.md](KAFIL-MOD-L3-003-M3-C.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L3 | M3-H | KAFIL-MOD-L3-008 | Vulnerability Analyzer | AUTHORIZED_DEFENSIVE_ONLY | [KAFIL-MOD-L3-008-M3-H.md](KAFIL-MOD-L3-008-M3-H.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L3 | M3-I | KAFIL-MOD-L3-009 | Trend Analyzer | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L3-009-M3-I.md](KAFIL-MOD-L3-009-M3-I.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L3 | M3-J | KAFIL-MOD-L3-010 | Counterfactual Reasoner | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L3-010-M3-J.md](KAFIL-MOD-L3-010-M3-J.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L4 | M7 | KAFIL-MOD-L4-002 | S-C2 | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L4-002-M7.md](KAFIL-MOD-L4-002-M7.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L4 | M4-B | KAFIL-MOD-L4-004 | MCDM Engine | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L4-004-M4-B.md](KAFIL-MOD-L4-004-M4-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L4 | M4-C | KAFIL-MOD-L4-005 | DSI Calculator | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L4-005-M4-C.md](KAFIL-MOD-L4-005-M4-C.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L4 | M4-D | KAFIL-MOD-L4-006 | Explainability Engine | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L4-006-M4-D.md](KAFIL-MOD-L4-006-M4-D.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L4 | M4-E | KAFIL-MOD-L4-007 | Risk Assessment | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L4-007-M4-E.md](KAFIL-MOD-L4-007-M4-E.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L4 | M4-F | KAFIL-MOD-L4-008 | Decision Recording | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L4-008-M4-F.md](KAFIL-MOD-L4-008-M4-F.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L4 | M4-G | KAFIL-MOD-L4-009 | Human-Machine Interface | ALLOWED_WITH_GUARDS | [KAFIL-MOD-L4-009-M4-G.md](KAFIL-MOD-L4-009-M4-G.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M3 | KAFIL-MOD-L5-001 | S-Sim | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-001-M3.md](KAFIL-MOD-L5-001-M3.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M5-A | KAFIL-MOD-L5-002 | Scenario Generator | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-002-M5-A.md](KAFIL-MOD-L5-002-M5-A.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M5-B | KAFIL-MOD-L5-003 | Backcasting Engine | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-003-M5-B.md](KAFIL-MOD-L5-003-M5-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M5-C | KAFIL-MOD-L5-004 | Wild Card Generator | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-004-M5-C.md](KAFIL-MOD-L5-004-M5-C.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M5-D | KAFIL-MOD-L5-005 | Robustness Analyzer | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-005-M5-D.md](KAFIL-MOD-L5-005-M5-D.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M5-E | KAFIL-MOD-L5-006 | DMDU Engine | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-006-M5-E.md](KAFIL-MOD-L5-006-M5-E.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M5-F | KAFIL-MOD-L5-007 | Resource Allocation | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-007-M5-F.md](KAFIL-MOD-L5-007-M5-F.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L5 | M5-G | KAFIL-MOD-L5-008 | Timeline Planner | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L5-008-M5-G.md](KAFIL-MOD-L5-008-M5-G.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-A | KAFIL-MOD-L6-001 | Digital Twin | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-001-M6-A.md](KAFIL-MOD-L6-001-M6-A.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-B | KAFIL-MOD-L6-002 | Impact Simulator | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-002-M6-B.md](KAFIL-MOD-L6-002-M6-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-C | KAFIL-MOD-L6-003 | Counterfactual Engine | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-003-M6-C.md](KAFIL-MOD-L6-003-M6-C.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-D | KAFIL-MOD-L6-004 | Mean-Field Engine | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-004-M6-D.md](KAFIL-MOD-L6-004-M6-D.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-E | KAFIL-MOD-L6-005 | MARL Engine | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-005-M6-E.md](KAFIL-MOD-L6-005-M6-E.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-F | KAFIL-MOD-L6-006 | Economic ABM | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-006-M6-F.md](KAFIL-MOD-L6-006-M6-F.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-G | KAFIL-MOD-L6-007 | System Dynamics | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-007-M6-G.md](KAFIL-MOD-L6-007-M6-G.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-H | KAFIL-MOD-L6-008 | Network Simulation | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-008-M6-H.md](KAFIL-MOD-L6-008-M6-H.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-I | KAFIL-MOD-L6-009 | Game Theory Engine | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-009-M6-I.md](KAFIL-MOD-L6-009-M6-I.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L6 | M6-J | KAFIL-MOD-L6-010 | Calibration Engine | GUARDED_HIGH_LEVEL | [KAFIL-MOD-L6-010-M6-J.md](KAFIL-MOD-L6-010-M6-J.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L7 | M9 | KAFIL-MOD-L7-001 | S-Red | AUTHORIZED_DEFENSIVE_ONLY | [KAFIL-MOD-L7-001-M9.md](KAFIL-MOD-L7-001-M9.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L7 | M7-B | KAFIL-MOD-L7-003 | Doctrine Runtime | GUARDED_HUMAN_GOVERNED | [KAFIL-MOD-L7-003-M7-B.md](KAFIL-MOD-L7-003-M7-B.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L7 | M7-E | KAFIL-MOD-L7-006 | War Room UI | GUARDED_HUMAN_GOVERNED | [KAFIL-MOD-L7-006-M7-E.md](KAFIL-MOD-L7-006-M7-E.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L7 | M7-F | KAFIL-MOD-L7-007 | Team Coordination | GUARDED_HUMAN_GOVERNED | [KAFIL-MOD-L7-007-M7-F.md](KAFIL-MOD-L7-007-M7-F.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L7 | M7-G | KAFIL-MOD-L7-008 | Operational Log | GUARDED_HUMAN_GOVERNED | [KAFIL-MOD-L7-008-M7-G.md](KAFIL-MOD-L7-008-M7-G.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |
| L7 | M7-I | KAFIL-MOD-L7-010 | After-Action Review | GUARDED_HUMAN_GOVERNED | [KAFIL-MOD-L7-010-M7-I.md](KAFIL-MOD-L7-010-M7-I.md) | PROPOSED_INTERNAL_DESIGN_DRAFT |

## Restricted and excluded dispositions

See module-catalog/restricted-module-disposition.csv and docs/00-governance/08-module-design-coverage-and-restricted-disposition.md. Restricted modules remain blocked until formal, source-preserving redesign and review. Excluded modules have no operational design path.

## Engineering rules

- Preserve original source statements, IDs, conflicts and blobs. Do not silently normalize or overwrite them.
- Missing source I/O must not be invented as a source fact. Derived envelopes require explicit labeling and owner approval.
- Source algorithm and target labels are not technology selections or SLOs.
- Candidate services do not automatically become microservices; DDD/aggregate ownership, transaction boundaries, security gates and operating profiles determine boundaries.
- No module design may expand its implementation gate.
- Verification remains NOT_RUN until test evidence exists; SysML parser validation is tracked separately.
