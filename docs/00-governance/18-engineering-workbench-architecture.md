# KAFIL Architecture & Simulation Workbench (KASW)

- Document ID: KAFIL-GOV-KASW-ARCH-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED ENGINEERING-TOOLCHAIN ARCHITECTURE — NOT A KAFIL OPERATIONAL SYSTEM
- Governing platform baseline: `LogicGuard/kafil-system-architecture`, commit `06f2ecced9e2ab52f53d3daab5003bc6487fcc48`
- Related plan: `docs/00-governance/15-visualization-and-simulation-phase-entry-plan.md`

## 1. Architectural decision and system boundary

KASW is a separate, controlled engineering environment for model assurance, architecture visualization, traceability, scenario authoring and sandboxed simulation. It is **outside** the KAFIL operational platform boundary and is not one of the 15 KAFIL logical systems, one of the 38 candidate services, or an additional F0 capability.

The distinction is mandatory:

- KAFIL is the system being designed and, in a later lifecycle stage, may be implemented and operated.
- KASW is an engineering instrument used to inspect, validate, visualize and experiment with versioned KAFIL architecture artefacts.
- KASW may read approved repository snapshots and authorized analytical datasets. It has no write path to KAFIL operational domain stores, no operational command channel and no authority to approve a KAFIL decision.
- Any KASW change proposed for the engineering repository is emitted as a reviewable artifact or pull request. It is not applied directly to a running platform.

This separation prevents visualization, simulation or engineering automation from silently expanding the KAFIL system-of-interest boundary.

## 2. Mission and operating modes

KASW shall provide six capabilities:

1. **Baseline intake:** import an immutable repository snapshot, verify its commit and artifact digests, preserve source provenance and implementation gates.
2. **Model assurance:** run pinned SysML parsing, schema and API/event lint, static consistency rules, semantic checks and traceability coverage.
3. **Architecture visualization:** create navigable model-derived views and compare accepted or proposed baselines without duplicating the authoritative source model.
4. **Scenario engineering:** create controlled experiment charters, scenario sets, parameter sets, assumptions and uncertainty bounds.
5. **Isolated simulation:** schedule bounded deterministic or stochastic experiments in a segregated execution environment.
6. **Evidence and review:** package model lineage, assumptions, methods, outputs, limitations, reviewer decisions and reproducibility information.

Operating modes:

| Mode | Permitted activity | Prohibited interpretation |
|---|---|---|
| Repository inspection | Read a pinned branch/commit and its history | Repository presence is not design approval |
| Model validation | Parse and run declared static/semantic rules | Parser success is not complete semantic or stakeholder acceptance |
| Visualization | Generate and navigate views tied to model element IDs | A rendered diagram is not an authoritative model by itself |
| Scenario design | Define aggregate, nonviolent resilience and service-continuity experiments | A scenario is not an operational plan or instruction |
| Simulation | Execute isolated, quota-bounded experiments | A simulated result is not a fact, approval or command |
| Evidence review | Compare, annotate, accept or reject engineering evidence | A reviewer action in KASW does not authorize KAFIL operations |

## 3. Logical architecture

KASW is organized into five cooperating subsystems and an isolated execution zone. These are KASW components, not KAFIL operational microservices.

| ID | Subsystem | Principal components | Authority |
|---|---|---|---|
| KASW-01 | Baseline & Provenance Intake | Read-only Git connector; snapshot assembler; digest verifier; source/gate importer | Identifies the exact source baseline; cannot alter it |
| KASW-02 | Model Assurance | SysML parser adapter; schema/API/event validators; static rule runner; semantic checker; trace-graph builder | Reports validation evidence and gaps; cannot accept architecture on behalf of owners |
| KASW-03 | Architecture Visualization | Model graph/index; view generator; render service; model diff; view registry | Produces derived views tied to source IDs and baseline SHA |
| KASW-04 | Scenario & Simulation | Experiment charter manager; scenario/parameter registry; scheduler; isolated workers; engine adapters; calibration and uncertainty analysis | Runs approved experiments in a sandbox only |
| KASW-05 | Governance & Evidence | Identity/access gateway; purpose/classification guard; human review and approval records; append-only audit; evidence packager | Controls KASW access and publication of engineering evidence |
| KASW-X | Isolated Execution Zone | Ephemeral worker pools; resource quotas; sandbox filesystem; restricted artifact exchange | Executes approved simulation jobs without access to KAFIL operational networks or credentials |

### 3.1 Logical relationships

```mermaid
flowchart TB
  Repo[Versioned KAFIL Repository]
  Data[Authorized or Synthetic Datasets]
  subgraph KASW[KASW Engineering Environment]
    Intake[KASW-01 Baseline & Provenance Intake]
    Assurance[KASW-02 Model Assurance]
    Visual[KASW-03 Architecture Visualization]
    Gov[KASW-05 Governance & Evidence]
    Scenario[KASW-04 Scenario & Simulation]
    subgraph Sandbox[KASW-X Isolated Execution Zone]
      Worker[Ephemeral Simulation Workers]
      Engines[Approved Engine Adapters]
    end
    Stores[(Versioned Model, Trace, Scenario, Run & Evidence Stores)]
  end
  Repo -->|Read-only pinned snapshot| Intake
  Intake --> Assurance
  Intake --> Visual
  Assurance <--> Stores
  Visual <--> Stores
  Data -->|Permission and classification checked| Gov
  Gov --> Scenario
  Scenario -->|Approved run manifest| Sandbox
  Worker --> Engines
  Sandbox -->|Signed result bundle| Scenario
  Scenario --> Stores
  Gov --> Stores
  Stores -->|Reviewed evidence / proposed PR| Repo
```

The final arrow is a human-reviewed export or pull request, not a write to operational KAFIL data.

## 4. Baseline and model assurance architecture

### 4.1 Immutable baseline intake

Every import produces a `BaselineSnapshot` containing:

- repository identifier, branch and exact commit SHA;
- source tree digest and per-file content digests;
- SysML manifest version and registered package set;
- requirements, ADRs, source register, module and system catalogues;
- OpenAPI, AsyncAPI and JSON Schema versions;
- diagram source inventory and existing traceability links;
- importer identity, import timestamp and signature/attestation metadata.

A snapshot is immutable after ingestion. A newer repository commit creates a new snapshot; it never silently mutates an earlier run or diagram.

### 4.2 Independent validation dimensions

KASW shall not collapse all validation into one green/red badge. It records separate dimensions:

| Dimension | Question | Example evidence |
|---|---|---|
| Syntax / parser | Can the declared parser process the source files? | Pinned parser report |
| Cross-package resolution | Do imports and parser-supported references resolve in one model context? | Global model report |
| Structural rules | Are IDs unique and catalogue/register counts reconciled? | Static audit report |
| Semantic architecture | Are ownership, authority, invariants, types, states and allocations coherent? | Rule report and expert review |
| Contract integrity | Are schemas and API/event documents structurally valid and compatible? | Schema compilation and lint reports |
| Traceability | Can each requirement and view be traced to model/source/evidence IDs? | Digital-thread coverage report |
| Visual conformance | Does each view accurately represent the model baseline? | Element-level review |
| Owner acceptance | Did the accountable human authority accept the baseline and residual risks? | Signed decision record |

The current repository evidence records a whole-model parser pass for 46/46 SysML source files at commit `06f2ecc` (workflow run `52444156740`). This is parser-level evidence only. Semantic validation, element-level visual review and owner acceptance remain separate open gates.

### 4.3 Traceability graph

The trace graph shall support, at minimum:

`Source → SourceRequirement → StakeholderNeed → SystemRequirement → FunctionalLayer → Module → LogicalSystem → Component → Port/Interface → Contract → Behavior/State → VerificationCase → Evidence`

Additional typed edges include `allocatedTo`, `satisfies`, `verifies`, `ownedBy`, `produces`, `consumes`, `derivedFrom`, `supersedes` and `constrainedByGate`.

A trace edge must carry its own ID, source references, relation type, provenance, status and baseline SHA. Unresolved or disputed relationships are represented as unresolved; KASW must not infer an authoritative link from a name match alone.

## 5. Visualization architecture

Views are projections of the controlled source model and registers. Hand-authored source views may remain as historical or explanatory artifacts, but every current architecture view must state whether it is generated, manually curated or historical.

Each registered view carries:

- stable View ID and version;
- baseline commit SHA;
- source package and element IDs;
- view type, purpose and intended audience;
- generation tool/version and parameters;
- review status, reviewer and review timestamp;
- unresolved references and known omissions.

Required view families:

1. System context, external actors and trust boundaries.
2. Three platform partitions, 15 logical systems and parent/child relationships.
3. L1–L7 functional architecture, F0 overlay and 69-module gate map.
4. Module-to-system, module-to-service, DDD context and aggregate ownership maps.
5. Internal component, port, interface and contract views for each logical system.
6. Data product ownership, event flows, provenance, lineage, persistence and retention.
7. AI/ML lifecycle, model approval authority and central-to-Edge release paths.
8. Governed cross-system workflows, state machines, HOLD/STOP, cancellation and recovery paths.
9. On-prem trust zones, deployment dependencies, Edge control/data planes and offline states.
10. Requirement allocation, verification coverage, quality scenarios, issues and evidence status.
11. Baseline comparison showing added, changed, removed, disputed and reclassified elements.

The existing 72 Mermaid sources and 133-source historical diagram atlas remain separate inventories. A render pass does not satisfy element-level model mapping or visual review. No source view is deleted merely because a newer projection exists; supersession is recorded with provenance.

## 6. Simulation architecture

### 6.1 Model families and intended questions

| Model family | Approved question class | Inputs | Validation obligations |
|---|---|---|---|
| Discrete-event | Queueing, workflow delay, service capacity and bottleneck analysis | Arrival/service distributions, events, resources and process constraints | Event conservation, queue stability, calibration and confidence intervals |
| System dynamics | Aggregate economic, infrastructure and service-resilience feedback | Stocks, flows, rates, causal links and delay assumptions | Dimensional consistency, boundary tests, historical fit and sensitivity |
| Agent-based | High-level interactions among abstract organizational or market actor classes | Aggregate agent classes, bounded rules, incentives and network structure | Behavioural evidence, emergent-property tests and sensitivity |
| Network / graph | Supply-chain, service-dependency and infrastructure concentration/resilience | Versioned nodes, edges, weights and temporal relations | Topology sensitivity, missing-data impact and robustness |
| Monte Carlo / DMDU | Uncertainty, stress ranges and scenario robustness | Parameter distributions, bounds, scenario families and random seeds | Convergence, sensitivity, uncertainty communication and reproducibility |
| Aggregate digital twin | Compare an authorized, time-bounded digital state with source observations | Approved aggregate observations, timestamps, lineage and synchronization policy | Freshness, drift, reconciliation, uncertainty and provenance |

Method selection is driven by the experiment question, evidence quality and model validity—not by tool availability. Any game-theoretic or adaptive-actor method, if later proposed, requires a separate safety and scope review and is limited to high-level, nonviolent, aggregate policy/resilience analysis; it must not optimize coercion, harm, intrusion or targeting.

### 6.2 Separation of model authorities

KASW must keep three different model concepts distinct:

- **Architecture model:** SysML and related structural/behavioral definitions of KAFIL. It is governed by the architecture baseline and model authors/reviewers.
- **Simulation model:** mathematical/computational representation used for a declared experiment. It has a model owner, assumptions, calibration record and validation status.
- **ML model:** learned artifact with training lineage, model card, evaluation, security/safety review, release signature and serving lifecycle.

A simulation run cannot register, approve, sign or deploy an ML model. An ML prediction cannot modify an architecture baseline. An architecture parse pass cannot validate the scientific adequacy of a simulation model.

### 6.3 Experiment charter

No simulation can be queued without an approved `ExperimentCharter` containing:

- experiment ID, purpose, owner and intended-use boundary;
- model ID/version and immutable model digest;
- scenario set, initial conditions and time horizon;
- parameter set with units, allowed ranges, distributions and provenance;
- dataset identifiers, rights/purpose, classification and retention;
- assumptions, exclusions and prohibited interpretations;
- deterministic/stochastic mode and random seed policy;
- execution environment, resource quota and network-egress policy;
- calibration and independent-validation plan;
- acceptance metrics, uncertainty reporting and stopping conditions;
- approver, reviewer and decision timestamp.

If an input dataset, model version, parameter definition, purpose or approval changes, the charter must be versioned and the run must reference the exact approved version.

### 6.4 Simulation run manifest and result bundle

A `SimulationRunManifest` binds the charter to the exact run:

- baseline SHA; experiment/model/scenario/parameter IDs and versions;
- data and artifact digests; toolchain/container/engine versions;
- random seed(s), start/end state, run attempt and execution identity;
- resource profile, time/resource quotas and sandbox policy;
- logs, checkpoints, warnings and failure/termination reason.

A `SimulationResultBundle` contains:

- result ID, run ID and model digest;
- raw output artifact references and derived metric definitions;
- units, uncertainty intervals/distributions and sensitivity results;
- calibration and validation status, not merely execution status;
- data/model/parameter provenance and reproducibility statement;
- limitations, missing-data effects and out-of-distribution caveats;
- reviewer disposition and evidence digest.

“Completed” means the computation terminated. It does not mean the result is scientifically valid or approved for use.

## 7. Experiment lifecycle and safety invariants

### 7.1 State lifecycle

`DRAFT → CHARTER_REVIEW → APPROVED → QUEUED → RUNNING → COMPLETED | FAILED | CANCELLED`

After execution:

`COMPLETED → RESULTS_REVIEW → RELEASED | REJECTED | HELD`

Additional transitions:

- `APPROVED → HELD` when authorization, data rights, model status or safety controls become uncertain.
- `QUEUED/RUNNING → CANCEL_REQUESTED → CANCELLED` with a recorded cancellation result.
- A worker timeout with unknown completion outcome becomes `EXECUTION_UNKNOWN` until reconciled; it must not be blindly replayed.
- A released report may be superseded by a new reviewed version but is never silently overwritten.

### 7.2 Mandatory invariants

1. No run begins without a frozen baseline and an approved experiment charter.
2. No run uses a restricted/excluded module, data source or scenario outside its implementation gate.
3. No worker has credentials, routes or network access to operational KAFIL domain services.
4. No result is published as validated without calibration and independent review appropriate to the model class.
5. Missing, stale or conflicting input remains visible as UNKNOWN/INCOMPLETE; the system must not silently impute authoritative facts.
6. Cancellation, quota breach, policy revocation or integrity failure causes a safe stop and records the reason.
7. Simulation output is analytical evidence only; it does not issue commands, authorize external actions or replace human decision rights.
8. All random seeds, versions, assumptions and data references needed for reproducibility are retained under policy.

## 8. Data, privacy and permitted-use architecture

Default input classes are synthetic, public, licensed or explicitly authorized datasets. Use aggregate economic, enterprise, market, infrastructure and service-continuity data whenever feasible. Every dataset requires a source, rights/purpose basis, classification, owner, retention rule and lineage record.

The workbench must not support or operationalize:

- person-level surveillance, profiling, risk scoring, designation or targeting;
- individual vulnerability ranking or sensitive-trait inference;
- coercive action, sanctions-evasion, disruption or harmful adversarial optimization;
- cyber intrusion, credential abuse or unauthorized testing;
- autonomous consequential decisions or automatic external execution.

Defensive cybersecurity simulation is restricted to systems owned by or explicitly authorized for assessment, with written scope, a bounded test environment, stop conditions and remediation-focused output.

Data minimization applies to imported snapshots, indexes, caches, experiment inputs, logs and exports. Retention and deletion obligations propagate to derived outputs and cached datasets. Legal hold and audit preservation are controlled separately.

## 9. Security and isolation architecture

- Repository access is read-only by default. Export to the repository uses a human-reviewed commit or pull request.
- Identity is unique for each human, service and worker. Privileged roles are separated across author, reviewer, approver, operator and auditor.
- Authorization is purpose-, scope-, classification- and experiment-bound; default deny applies to data and worker network access.
- Simulation workers are ephemeral, isolated, resource-limited and unable to mount repository credentials or KAFIL operational secrets.
- Sandbox egress is denied by default. Explicitly approved data ingress and artifact egress are mediated, inspected and audited.
- Imported model files and datasets are treated as untrusted input. No repository script, package build hook or uploaded executable is run automatically.
- Toolchains, container images, model artifacts and dependencies are pinned and digest-verified.
- Secrets are injected at runtime from an approved secret manager and are never stored in scenario files, model artifacts or logs.
- Audit records are append-only, time-synchronized and bound to the baseline and experiment identifiers.
- Security incidents, corrupted artifacts, failed signatures or uncertain worker outcomes place the affected run or baseline on HOLD.

## 10. Quality attributes and operational design

Numerical targets are intentionally TBD until workload profiles and representative tests exist.

| Attribute | Required evidence |
|---|---|
| Reproducibility | Same model/data/parameters/seed/toolchain manifest; repeat-run comparison |
| Correctness | Model-specific invariants, numerical tests and independent benchmark |
| Performance | Workload-specific throughput, latency, memory and execution-time measurements |
| Scalability | Worker concurrency, queue/backlog behavior and large-model profile |
| Resilience | Worker loss, cancellation, retry, checkpoint and artifact reconciliation tests |
| Security | Isolation tests, authorization-negative tests, egress checks and supply-chain review |
| Traceability | Complete baseline-to-view and charter-to-result digital thread |
| Usability | Reviewer navigation, diff clarity, uncertainty and limitation presentation |
| Portability | Engine adapters and versioned artifacts without coupling the source model to one visualization tool |

KASW service-level objectives, storage sizing, worker quotas, retention periods and recovery objectives remain unapproved until named owners, workload archetypes and measured evidence exist.

## 11. Verification and acceptance plan

| Test family | Minimum test intent | Exit evidence |
|---|---|---|
| Baseline integrity | Commit, tree and artifact digests match; snapshot immutable | Import verification report |
| Model assurance | Parser, import, type, static and semantic checks are separately reported | Versioned validation report |
| Traceability | Broken, ambiguous and orphan links are surfaced | Coverage and orphan report |
| View conformance | Key nodes/edges/guards map to exact model IDs and baseline SHA | Reviewer-approved view record |
| Experiment governance | Missing purpose, rights, approval or scope blocks queueing | Negative authorization tests |
| Sandbox isolation | No route or credential path to operational KAFIL systems | Isolation and egress test report |
| Reproducibility | Repeat deterministic run and compare stochastic distributions | Reproduction report |
| Scientific validity | Calibration, holdout validation, sensitivity and uncertainty checked | Independent model validation report |
| Lifecycle | Cancel, timeout, worker loss, partial output and recovery tested | Run-lifecycle evidence |
| Evidence integrity | Report digest and linked artifacts can be independently verified | Evidence-package verification |

KASW acceptance is separate from KAFIL platform acceptance. A successful KASW pipeline is evidence about engineering artifacts and experiments only; it cannot waive System Owner, data owner, security owner or domain owner decisions.

## 12. Implementation-neutral technology boundary

This document defines logical roles and contracts, not a selected product stack. Visualization, graph indexing, SysML tooling, simulation engines, workflow scheduling, storage, identity and reporting products require separate option studies against:

- on-premises deployment and data locality;
- licensing and long-term support;
- SysML v2 and contract-format interoperability;
- model portability and exportability;
- isolation, audit and access-control capability;
- reproducibility and deterministic execution support;
- operational skills, backup/restore and upgrade strategy.

No vendor, runtime, database, broker, simulation engine or accelerator is selected by this architecture.

## 13. Readiness status and open decisions

| Item | Current status |
|---|---|
| Workbench boundary outside KAFIL operational platform | Defined by this proposal; System Owner review pending |
| Read-only repository snapshot and evidence model | Proposed |
| Model validation dimensions | Defined; semantic rule catalogue still to be authored and reviewed |
| View registry and element-level trace model | Proposed; 72 existing view mappings remain subject to element-level review |
| Simulation model families and charter | Defined at architecture level; experiment-specific charters not approved |
| Result provenance and independent validation | Defined; no validated experiment evidence claimed |
| Identity, role mapping and access policy | Logical requirements only; organizational owner and product selection pending |
| Isolation and operational qualification | Required; not implemented or tested |
| Workbench technology stack | NOT_SELECTED |
| KAFIL System Owner acceptance | NOT_RECORDED |

## 14. Immediate engineering sequence

1. Approve the KASW boundary as an external engineering toolchain; do not add it to the KAFIL 15-system operational decomposition.
2. Define typed data contracts for baseline snapshots, validation reports, model/view trace edges, experiment charters, run manifests, result bundles and review dispositions.
3. Build the source-to-model trace graph from existing IDs; mark uncertain links rather than inferring them.
4. Generate the first read-only architecture atlas from the frozen repository snapshot and complete element-level review.
5. Define one low-risk representative experiment charter for service-capacity or infrastructure-continuity analysis using synthetic/authorized aggregate data.
6. Validate the experiment model independently before enabling general-purpose simulation jobs.
7. Complete security isolation, role assignment, audit and recovery design before any non-synthetic dataset is imported.

**Decision rule:** KASW may progress as a controlled engineering design, but it does not make the KAFIL architecture ready for Phase 2 by itself. Phase entry remains governed by the nine gates in the Visualization and Simulation Phase Entry Plan.
