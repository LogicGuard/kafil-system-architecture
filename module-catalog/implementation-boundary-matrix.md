# Module Implementation Boundary Matrix

- Matrix ID: `KAFIL-MTX-IMPL-0001`
- Version: 1.0.0
- Status: Engineering control baseline
- Catalogue: `KAFIL-CAT-MODULES-0001`

## Classification vocabulary

- `ALLOWED_WITH_GUARDS` — lawful implementation may proceed subject to privacy, authorization, security, and audit controls.
- `GUARDED_HIGH_LEVEL` — restrict implementation to aggregate, civilian/economic resilience, policy, and high-level simulation use.
- `GUARDED_HUMAN_GOVERNED` — workflow/status support only, with accountable human authorization and stop/hold controls.
- `RESTRICTED_REDESIGN` — retain source capability and identifier; redesign into the stated safe scope before any implementation.
- `AUTHORIZED_DEFENSIVE_ONLY` — only owned systems or explicitly authorized defensive testing/tabletop environments.
- `EXCLUDE_OPERATIONAL_IMPLEMENTATION` — source record retained; do not build operational implementation or actionable technical workflow.

## Module-level disposition

| Canonical ID | Source ID | Layer | Module | Gate | Permitted implementation boundary |
|---|---|---|---|---|---|
| KAFIL-MOD-L1-001 | M1 | L1 | S-Watch (نگهبان تحریم) | `RESTRICTED_REDESIGN` | Public regulatory-change monitoring and aggregate policy alerts; no person-level designation prediction. |
| KAFIL-MOD-L1-002 | M1-A | L1 | رادار تعیین (Designation Radar) | `RESTRICTED_REDESIGN` | Aggregate regulatory and policy-change forecasting only; no prediction or ranking of people or targets. |
| KAFIL-MOD-L1-003 | M1-B | L1 | رصد فشار سیاسی | `RESTRICTED_REDESIGN` | Aggregate public-policy discourse analysis; no individual political profiling. |
| KAFIL-MOD-L1-004 | M1-C | L1 | ردیاب انطباق کشور ثالث | `RESTRICTED_REDESIGN` | Institution-level compliance indicators using authorized data; no covert intermediary tracking. |
| KAFIL-MOD-L1-005 | M1-D | L1 | رصد ناوگان (Maritime Tracker) | `RESTRICTED_REDESIGN` | Aggregate maritime trade and safety statistics; no operational vessel tracking or evasion-detection workflow. |
| KAFIL-MOD-L1-006 | M1-E | L1 | رصد کانال فروش | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L1-007 | M1-F | L1 | ردیاب کسب فناوری | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L1-008 | M1-G | L1 | رصد اهرم‌ها | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L1-009 | M1-H | L1 | رصد کریپتو | `RESTRICTED_REDESIGN` | Aggregate blockchain compliance research; no wallet attribution or targeted tracing of persons. |
| KAFIL-MOD-L1-010 | M1-I | L1 | رصد استانداردها | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L1-011 | M1-J | L1 | رصد رسانه و روایت | `RESTRICTED_REDESIGN` | Public-source media trend analysis at aggregate level; no individual profiling or influence operations. |
| KAFIL-MOD-L1-012 | M1-K | L1 | رصد منطقه‌ای | `RESTRICTED_REDESIGN` | Aggregate regional economic and public-event indicators; no person tracking. |
| KAFIL-MOD-L2-001 | M2 | L2 | S-Net (شبکه‌نگار اقتصادی) | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L2-002 | M4 | L2 | S-Fusion (موتور همجوشی) | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L2-003 | M2-A | L2 | ممیزی مواجهه | `RESTRICTED_REDESIGN` | Organization-level exposure and compliance assessment with documented legal basis; no personal risk scoring. |
| KAFIL-MOD-L2-004 | M2-B | L2 | ردیاب تبادل | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L2-005 | M2-C | L2 | ردیاب ریل | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L2-006 | M2-D | L2 | حل موجودیت (Entity Resolution) | `RESTRICTED_REDESIGN` | Entity resolution limited to legal entities and data-quality deduplication; exclude natural-person identification. |
| KAFIL-MOD-L2-007 | M2-E | L2 | گراف زمان‌مند (Temporal KG) | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L2-008 | M2-F | L2 | شبکه مرتبه بالاتر | `RESTRICTED_REDESIGN` | Aggregate network topology and systemic-risk analysis; no actor-target discovery. |
| KAFIL-MOD-L2-009 | M2-G | L2 | همجوشی چندوجهی | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L2-010 | M2-H | L2 | مدیر زنجیره شواهد | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L3-001 | M3-A | L3 | Hypothesis Generator | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L3-002 | M3-B | L3 | Causal Engine | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L3-003 | M3-C | L3 | Theory Extractor | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L3-004 | M3-D | L3 | Pattern Library | `RESTRICTED_REDESIGN` | Defensive typology library for fraud prevention and compliance; no evasion playbooks or operational countermeasure tactics. |
| KAFIL-MOD-L3-005 | M3-E | L3 | Adversary Mirror | `RESTRICTED_REDESIGN` | High-level analytical perspective modeling for scenario awareness; no adversarial operational prediction or manipulation. |
| KAFIL-MOD-L3-006 | M3-F | L3 | Doctrine Extractor | `RESTRICTED_REDESIGN` | Documented policy/doctrine text analysis at strategic level; no inference of actionable hostile tactics. |
| KAFIL-MOD-L3-007 | M3-G | L3 | Threat Assessment | `RESTRICTED_REDESIGN` | Aggregate institutional/systemic risk assessment; no individual threat scoring. |
| KAFIL-MOD-L3-008 | M3-H | L3 | Vulnerability Analyzer | `AUTHORIZED_DEFENSIVE_ONLY` | Assess only owned or explicitly authorized systems and supply chains; report remediation and resilience controls. |
| KAFIL-MOD-L3-009 | M3-I | L3 | Trend Analyzer | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L3-010 | M3-J | L3 | Counterfactual Reasoner | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L4-001 | M5 | L4 | S-Counter | `RESTRICTED_REDESIGN` | Lawful regulatory compliance and economic resilience analysis; no sanctions evasion design. |
| KAFIL-MOD-L4-002 | M7 | L4 | S-C2 | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L4-003 | M4-A | L4 | COA Generator | `RESTRICTED_REDESIGN` | Generate high-level lawful enterprise risk-response options for human review; no coercive, kinetic, cyber-offensive, or targeting courses of action. |
| KAFIL-MOD-L4-004 | M4-B | L4 | MCDM Engine | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L4-005 | M4-C | L4 | DSI Calculator | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L4-006 | M4-D | L4 | Explainability Engine | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L4-007 | M4-E | L4 | Risk Assessment | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L4-008 | M4-F | L4 | Decision Recording | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L4-009 | M4-G | L4 | Human-Machine Interface | `ALLOWED_WITH_GUARDS` | Use authorized data, purpose limitation, privacy minimization, provenance, access control, and audit. |
| KAFIL-MOD-L5-001 | M3 | L5 | S-Sim | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L5-002 | M5-A | L5 | Scenario Generator | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L5-003 | M5-B | L5 | Backcasting Engine | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L5-004 | M5-C | L5 | Wild Card Generator | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L5-005 | M5-D | L5 | Robustness Analyzer | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L5-006 | M5-E | L5 | DMDU Engine | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L5-007 | M5-F | L5 | Resource Allocation | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L5-008 | M5-G | L5 | Timeline Planner | `GUARDED_HIGH_LEVEL` | Scenario and resource planning limited to civilian/economic resilience, business continuity, and lawful policy analysis. |
| KAFIL-MOD-L6-001 | M6-A | L6 | Digital Twin | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-002 | M6-B | L6 | Impact Simulator | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-003 | M6-C | L6 | Counterfactual Engine | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-004 | M6-D | L6 | Mean-Field Engine | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-005 | M6-E | L6 | MARL Engine | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-006 | M6-F | L6 | Economic ABM | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-007 | M6-G | L6 | System Dynamics | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-008 | M6-H | L6 | Network Simulation | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-009 | M6-I | L6 | Game Theory Engine | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L6-010 | M6-J | L6 | Calibration Engine | `GUARDED_HIGH_LEVEL` | System-level simulation for nonviolent economic, infrastructure-resilience, and public-policy analysis; disclose assumptions and uncertainty. |
| KAFIL-MOD-L7-001 | M9 | L7 | S-Red | `AUTHORIZED_DEFENSIVE_ONLY` | Red-team activity limited to authorized tabletop exercises and defensive validation in controlled environments. |
| KAFIL-MOD-L7-002 | M7-A | L7 | Mosaic C2 Engine | `RESTRICTED_REDESIGN` | Governed workflow coordination, status and approvals only; no autonomous operational command execution. |
| KAFIL-MOD-L7-003 | M7-B | L7 | Doctrine Runtime | `GUARDED_HUMAN_GOVERNED` | Human authorization, bounded workflow states, audit, stop/hold and separation of duties are mandatory. |
| KAFIL-MOD-L7-004 | M7-C | L7 | Second-Order Engine | `RESTRICTED_REDESIGN` | High-level, non-operational stakeholder-perspective scenario analysis only. |
| KAFIL-MOD-L7-005 | M7-D | L7 | Kill Web Engine | `EXCLUDE_OPERATIONAL_IMPLEMENTATION` | Retain source capability record only; no implementation design, routing logic, interfaces, or execution workflow. |
| KAFIL-MOD-L7-006 | M7-E | L7 | War Room UI | `GUARDED_HUMAN_GOVERNED` | Human authorization, bounded workflow states, audit, stop/hold and separation of duties are mandatory. |
| KAFIL-MOD-L7-007 | M7-F | L7 | Team Coordination | `GUARDED_HUMAN_GOVERNED` | Human authorization, bounded workflow states, audit, stop/hold and separation of duties are mandatory. |
| KAFIL-MOD-L7-008 | M7-G | L7 | Operational Log | `GUARDED_HUMAN_GOVERNED` | Human authorization, bounded workflow states, audit, stop/hold and separation of duties are mandatory. |
| KAFIL-MOD-L7-009 | M7-H | L7 | Alert & Escalation | `RESTRICTED_REDESIGN` | Escalation restricted to service incidents, safety events, and lawful governance workflows; no coercive escalation ladder. |
| KAFIL-MOD-L7-010 | M7-I | L7 | After-Action Review | `GUARDED_HUMAN_GOVERNED` | Human authorization, bounded workflow states, audit, stop/hold and separation of duties are mandatory. |

## Mandatory controls applying to all modules

1. Source preservation does not grant implementation authorization.
2. Do not build individual surveillance, individual risk/target scoring, designation targeting, covert tracking, or personal profiling workflows.
3. Data acquisition must use authorized sources, declared purposes, legal basis, minimization, provenance, retention controls, and auditable access.
4. Red-team work is limited to authorized defensive validation and tabletop exercises.
5. Decision-support outputs must disclose evidence, provenance, uncertainty, limitations, and policy constraints.
6. Human approval, override, hold, and stop controls are mandatory for consequential workflows.
7. No operational design for coercive action, lethal/kinetic workflows, cyber intrusion, or adversarial optimization is in scope.
8. `EXCLUDE_OPERATIONAL_IMPLEMENTATION` modules may only be represented as source references and explicit architectural exclusions.

## Change control

A module's gate may be tightened immediately. Relaxing a gate requires a documented legal, privacy, safety, and architecture review and an explicit project-owner decision. The source catalogue itself must not be rewritten to hide the original source scope.
