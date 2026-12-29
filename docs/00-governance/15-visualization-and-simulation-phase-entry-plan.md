# Phase 2 Entry Plan — Visualization and Simulation

- Document ID: KAFIL-GOV-PHASE2-ENTRY-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PREPARATION PLAN — NOT PHASE ENTRY APPROVAL
- Governing baseline: 42d63355d5aca0620ac4e65e7c5a7cb3e0afd368

## 1. Purpose and scope boundary

The next engineering stage is to make the accepted architecture observable, navigable and experimentally testable through model-derived visual views and controlled simulations. This stage does not include full application implementation, production integration, live operational execution, site deployment or release.

The phase must preserve source gates, human authority boundaries, data rights, trust boundaries and explicit exclusions. Simulations are sandboxed analytical experiments. A simulated recommendation is not an operational instruction or a permission to execute a real-world action.

## 2. Architecture baseline carried forward

| Baseline item | Current repository evidence | Status at phase preparation |
|---|---|---|
| System boundary | Platform-level KAFIL boundary | Proposed; System Owner acceptance pending |
| Deployment decision | On-premises trust-zone architecture | Proposed; product/hardware selection and acceptance pending |
| Software architecture | Microservice logical decomposition, not implementation | Candidate service boundaries pending owners |
| Logical system decomposition | 3 major partitions and 15 system candidates | 15 definition drafts exist; system owner decisions pending |
| Functional architecture | 7 functional layers, 69 source module records | 48 gate-eligible design drafts; 20 restricted + 1 excluded remain gated |
| Application/service decomposition | 38 service candidates | Proposed DDD/operating profiles; owner appointments pending |
| DDD model | 7 bounded-context candidates; 24 aggregate-root candidates; 14 explicit no-local-root dispositions | Domain approval and aggregate invariants pending |
| SysML v2 model | 47 packages registered in the current manifest | Current-HEAD parser validation is pending; semantic conformance and owner acceptance remain separate |
| API/event contracts | OpenAPI 3.1.0 and AsyncAPI 3.0.0 | Redocly lint successful; one license-metadata warning remains, provider/consumer tests pending |
| JSON Schemas | 57 Draft 2020-12 files, including the KASW baseline snapshot contract | CI compilation job passes on the workbench integration branch; contract semantics and consumer/provider tests remain open |
| Visual source views | 72 Mermaid diagrams | 72/72 previously rendered; visual and model-trace review pending |
| Legacy architecture issues | 59 OPEN records reassessed | None closed by inference; owner/source/evidence decisions remain |
| Acceptance records | 60 system/context/service sign-off records | NOT_APPOINTED / NOT_REVIEWED |

## 3. Phase workstreams

### VZ-01 — Model normalization and semantic closure

1. Complete parser validation over the full SysML source tree, with all packages compiled into a single global model context.
2. Resolve cross-package imports and verify unique IDs, names, type references, part definitions, interface typing and requirement allocation.
3. Compile all 57 JSON Schemas against Draft 2020-12 and resolve every reference.
4. Keep syntax/parser status, semantic validation status, owner acceptance and architecture baseline status as separate values.
5. Produce a machine-readable trace matrix: stakeholder/source requirements → systems → modules → components/interfaces → contracts → verification cases.

**Exit evidence:** parser report, semantic/model checks, schema compilation report, duplicate/reference report and trace coverage report.

### VZ-02 — Architecture view generation

Generate visual views from the controlled source model rather than maintaining disconnected hand-drawn copies. Every view must carry a stable view ID, source package/model elements, baseline SHA, view purpose, status and reviewer.

Required view families:

- System context and external actors.
- Three-partition platform decomposition and the 15-system hierarchy.
- Seven functional layers, 69 module trace and the 48/21 gate split.
- DDD context map, service boundaries, aggregate ownership and no-local-root rationale.
- Component, port, interface and contract views.
- Data products, provenance, event flows and persistence topology.
- Governance, identity, security and trust-boundary views.
- Workflow and Edge lifecycle/state-machine views.
- On-prem deployment and federated Edge topology.
- Requirement allocation, verification and quality-attribute views.

**Exit evidence:** 72/72 render artefacts, 72/72 model/view trace targets, visual review records, and a list of any source diagram that is obsolete, duplicate, contradictory or not yet model-backed.

### VZ-03 — Simulation architecture and experiment design

A simulation workbench is a separate analytical environment. It consumes approved model snapshots, synthetic or authorized datasets, explicit assumptions and versioned parameters. It does not write into authoritative domain stores or command operational services.

Simulation capabilities to formalize:

| Model family | Main question | Required inputs | Validation focus |
|---|---|---|---|
| Discrete-event simulation | Process latency, queueing, capacity and workflow bottlenecks | Events, resources, arrival/service distributions | Calibration, utilization, queue stability, confidence intervals |
| System dynamics | Feedback loops, accumulations, delays and policy effects | Stocks, flows, rates, causal links | Dimensional consistency, boundary tests, historical fit |
| Agent-based modelling | Heterogeneous actor adaptation and interaction | Agent classes, local rules, network, incentives | Behavioural evidence, sensitivity, emergent-property tests |
| Network/graph simulation | Propagation, dependencies, concentration and resilience | Nodes, edges, weights, temporal relations | Topology sensitivity, missing-data impact, robustness |
| Monte Carlo / DMDU | Parameter uncertainty, scenario robustness and regret | Distributions, bounds, scenario families | Convergence, sensitivity, reproducibility, uncertainty communication |
| Game-theoretic analysis | Strategic interaction under declared assumptions | Players, actions, payoffs, constraints | Equilibrium assumptions, alternative rationality models, sensitivity |
| Digital-twin state synchronization | Compare a versioned digital state with an authorized source state | Approved observations, timestamps, lineage, synchronization policy | State freshness, drift, uncertainty and provenance |

No method is approved simply because it appears in this table. Selection is based on the experiment question, evidence, uncertainty and independent validation.

### VZ-04 — Simulation governance and validation

Every experiment must have:
- Experiment ID, model ID/version and immutable model digest.
- Purpose, scope, prohibited use and accountable model owner.
- Source/permission basis, data classification and retention policy.
- Parameter registry with units, ranges, provenance and uncertainty.
- Scenario definition, initial conditions, random seed and execution environment.
- Calibration and independent validation evidence.
- Sensitivity, robustness and out-of-distribution limitations.
- Reproducible output package and human review disposition.
- Explicit separation between simulated result, analyst interpretation and human decision.

Results must disclose uncertainty and limitations. A simulation may be rejected or marked exploratory even when it runs successfully.

### VZ-05 — Visualization and simulation workbench

The workbench should be able to:
- Browse the system hierarchy and navigate from a view to its source model element.
- Compare model baselines and show changes by ID.
- Filter by system, layer, service, module, gate, trust zone and verification status.
- Open a scenario from a versioned model snapshot.
- Run deterministic and stochastic experiments in an isolated environment.
- Inspect parameter lineage, event timelines, state transitions and result provenance.
- Compare scenarios and export review-ready reports.
- Preserve human approval, dissent, assumptions and unresolved issues.

Tool selection and integration are separate decisions. The architecture must remain portable across visualization and simulation tools.

## 4. Phase entry gates

A gate is ready only when evidence exists. Document counts or green CI alone do not constitute owner acceptance.

| Gate | Mandatory condition | Current disposition |
|---|---|---|
| G-01 Architecture scope | System boundary, deployment posture, system hierarchy and exclusions accepted by System Owner | BLOCKED — owner acceptance pending |
| G-02 SysML integrity | 47 registered packages parse in one global context; all imports and type references resolve; semantic checks reported separately | BLOCKED — current-HEAD parser result pending |
| G-03 Contract integrity | OpenAPI and AsyncAPI lint; all 57 JSON Schemas compile; interface/provider/consumer semantics reviewed | PARTIAL — lint and schema compilation passed in integration CI; provider/consumer contract tests pending |
| G-04 View inventory | All 72 source views classified and mapped to model elements | BLOCKED — rendering passed previously; source-to-model mapping/review pending |
| G-05 Behavioral coverage | All critical workflows and Edge lifecycle states mapped to transitions, guards, failures and verification cases | PARTIAL — state-machine drafts exist; model validation pending |
| G-06 Simulation readiness | Model families, experiment questions, assumptions, calibration data and validation plans approved | BLOCKED — experiment charters and model validation not complete |
| G-07 Governance | Accountable system/context/service/data/security/operations roles appointed; residual risks accepted | BLOCKED — 60 approval records not appointed/reviewed |
| G-08 Source fidelity | Legacy source conflicts and missing source packs resolved or formally accepted as unavailable | BLOCKED — 59 issues remain OPEN |
| G-09 Security/privacy/legal | Trust, classification, source rights, purpose, retention and transfer rules accepted | BLOCKED — decisions pending |

## 5. Decision rule

The phase may begin in a controlled, non-acceptance preparation mode before every gate is green, but no model should be labelled accepted, any simulation result labelled validated, or any view labelled authoritative until its specific gate has passed. A System Owner may approve a conditional phase entry only with named owners, explicit exclusions, time-bounded conditions and recorded residual risks.

## 6. Deliverables at the end of Phase 2

1. Model-linked architecture atlas covering the full 72-view inventory.
2. Validated SysML v2 baseline and machine-readable trace matrix.
3. Validated API/event/JSON Schema contract bundle.
4. Simulation model catalogue and model selection rationale.
5. Scenario and parameter registry with evidence lineage.
6. Reproducible experiment runner and result provenance model.
7. Model calibration/validation reports and uncertainty register.
8. Owner-reviewed architecture baseline and signed phase-exit decision.

**Current decision:** Preparation can proceed, but formal Phase 2 entry remains blocked until the applicable technical, source, governance and owner-acceptance gates are evidenced.
