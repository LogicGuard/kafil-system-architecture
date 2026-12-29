# KAFIL Architecture Closure & Evidence Matrix

- Document ID: KAFIL-GOV-CLOSURE-MATRIX-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: CONTROLLED CLOSURE PLAN — NOT AN ACCEPTANCE RECORD
- Source register: `validation/architecture-issue-reassessment-register.csv`
- Governing phase gate: `docs/00-governance/15-visualization-and-simulation-phase-entry-plan.md`

## 1. Why this matrix exists

The architecture repository has broad document and model coverage. That is not the same as a closed architecture baseline. This matrix converts the 59 reassessed architecture issues into explicit closure workstreams, accountable decision roles and evidence requirements.

Current issue accounting:

| Reassessment class | Count | Meaning |
|---|---:|---|
| `PARTIALLY_ADDRESSED*` | 32 | Engineering work exists, but at least one source, owner, semantic, contract, verification or acceptance obligation remains |
| `OPEN_*` | 27 | A decision, source recovery, technical qualification or validation obligation remains open |
| Formally closed by this matrix | 0 | This matrix does not close issues or accept residual risk |
| Total | 59 | OPEN-001 through OPEN-059 |

A partially addressed issue remains open until its closure evidence and accountable decision are recorded in the source issue register. A new document, a successful parser run or a green static CI run does not close a stakeholder, legal, security or domain decision.

## 2. Closure workstreams

The workstreams below partition all 59 issue IDs exactly once. Cross-cutting dependencies may be referenced by more than one workstream, but each issue has one primary closure route.

| Workstream | Issue IDs | Primary accountable roles | Closure evidence |
|---|---|---|---|
| CL-01 — Authority, ownership and architecture decisions | OPEN-001, 003, 004, 010, 011, 020, 024, 025, 028, 029, 031, 032, 033, 034, 043, 044, 048, 056 | System Owner; domain/system owners; data owner; legal/privacy; security; site and operations owners | Named appointments; signed accept/reject decisions; ownership and RACI; approved purpose/classification/retention rules; accepted hierarchy and residual risks |
| CL-02 — Source recovery and provenance | OPEN-002, 005, 006, 007, 008, 014, 015, 016, 023, 042 | Source custodian; architecture authority; domain/data owners; legal/source-rights reviewer | Original source files and hashes; revision crosswalk; complete identifier map; source conflict decisions; explicit source-unavailable dispositions where recovery is impossible |
| CL-03 — Contracts, data products and event semantics | OPEN-012, 022, 027, 045, 046, 047, 051, 052, 053, 054, 055 | Producing and consuming system owners; domain owner; data/product owner; security/privacy; human-governance owner | Versioned schemas; producer/consumer maps; command-versus-fact semantics; idempotency/order/replay rules; compatibility tests; authorization-negative tests; approved human and defensive exercise charters |
| CL-04 — Model, parser and diagram assurance | OPEN-017, 018, 021 | Architecture authority; MBSE/model owner; independent reviewer | Pinned toolchain and full-model parse report; separate semantic rule report; dependency and reference closure; element-level diagram trace; visual review evidence |
| CL-05 — Workload, performance and availability qualification | OPEN-009, 013 | Service owner; SRE/operations; platform owner; independent test lead | Named workload archetypes; measurement windows; representative load/soak tests; measured availability arithmetic; approved SLI/SLO and capacity thresholds |
| CL-06 — Platform, deployment and Edge qualification | OPEN-019, 026, 030, 036, 037, 038, 039, 040, 057 | Platform and operations owners; security/key-custody owner; Edge/site owner; supply-chain owner | On-prem and Edge trade studies; site qualification; benchmarked hardware/runtime/storage/queue; trust-root/key-custody design; signed artifact and offline revocation/rollback tests |
| CL-07 — Module and service gate conformance | OPEN-041, 049, 050 | Module source owner; domain owner; security owner; service owner | 48 draft designs reviewed against exact source gate; FUS-02 boundary/split decision; typed-gate crosswalk; downstream contract review; restricted placeholders demonstrably non-deployable |
| CL-08 — AI/ML, simulation and release authority | OPEN-035, 058, 059 | Model owner; SYS-PLT-004 authority; simulation/domain owner; security and Edge owners | Explicit separation of model registry, calibration, simulation and inference authority; approved model card and release policy; independent model validation; supply-chain qualification; Edge release, revocation and recovery evidence |

### 2.1 Workstream sequencing

The order below reflects dependency, not organizational priority.

1. **Restore source truth (CL-02).** Preserve original identifiers, hashes, revisions and conflicts before deciding which interpretation becomes authoritative.
2. **Appoint decision authorities (CL-01).** Every system, bounded context, data product, security boundary and operational service requires an accountable owner before its contract or SLO can be accepted.
3. **Freeze authority and contract semantics (CL-01 / CL-03).** Agree write ownership, command-versus-event meaning, producer/consumer obligations, purpose and data classification.
4. **Complete model and view assurance (CL-04).** Parser, semantic checks, trace graph and element-level visual review are separate evidence dimensions.
5. **Verify module gates and derived service boundaries (CL-07).** The 21 restricted/excluded source modules remain non-operational; no service or system boundary may weaken their gates.
6. **Qualify platform, Edge and workload assumptions (CL-05 / CL-06).** Numerical targets and product selection follow workload and site evidence, not vendor preference or source claims.
7. **Close AI/ML and simulation assurance (CL-08).** Validate intended use, model provenance, calibration, independent review, release control and sandbox boundaries.
8. **Reconcile the final baseline.** Re-run CI on one immutable commit, regenerate the traceability and diagram reports, obtain required signatures, and publish a new baseline record.

## 3. Source recovery: explicit blocking inventory

The following records must not be reconstructed from titles or partial diagrams alone:

| Source gap | Current evidence | Closure requirement |
|---|---|---|
| Batches 03, 05, 09 and 10 | Referenced by project history; independent source files not present in the source register | Recover exact original files and hashes, or record a formally accepted source-unavailable disposition |
| Legacy requirements | Source code claims 50 IR + 40 OR; the complete 90 statements have not been recovered | Recover full statements, revision history and source-to-requirement crosswalk |
| Behavioral source packs | Some behavior material consolidated from conversation and later architecture drafts | Recover the original behavioral batches; preserve excluded BD5 treatment; map source transitions to the controlled state model |
| Data architecture identifier drift | DA1–DA16 naming and revision crosswalk incomplete | Reconcile legacy identifiers to current data architecture and atlas records |
| Module I/O | 42/69 module records have partial legacy I/O detail; 27 have no detailed I/O record in that source | Preserve source facts, mark missing fields explicitly and require owner-approved interface design for new derived values |
| Competing catalogues | Two module catalogues differ in at least one field for all 42 matched records | Resolve each disputed field with source citation and owner decision; do not silently select a winner |
| F0 / ESV variants | The two/six/ledger source variations and ESV semantic ownership remain unresolved | Recover underlying decomposition source, appoint owner and producer, and approve the ESV authority record |

**Source rule:** where a source cannot be recovered, the architecture may record a constrained proposal and a blocking assumption. It may not present the missing source as reviewed, complete or authoritative.

## 4. Evidence states that must remain separate

| Evidence state | What it proves | What it does not prove |
|---|---|---|
| Imported | A source artifact or record is preserved in the repository | Source correctness, completeness or owner agreement |
| Parsed | The pinned parser can process the syntax within its supported scope | Full normative semantic conformance or design validity |
| Structurally checked | Declared static rules and count/reference checks pass | Domain correctness, security approval or operational suitability |
| Contract-linted / schema-compiled | API, event and schema artifacts are structurally valid | Provider/consumer behavior, data rights or activation permission |
| Rendered | A diagram source produced a render artifact | Visual accuracy or conformance to the SysML baseline |
| Trace-mapped | A candidate relationship links two controlled artifacts | That the relationship is semantically correct or accepted |
| Independently verified | A defined requirement/model result passed its approved verification method | Generalization beyond the verified scope |
| Owner accepted | A named accountable authority signed a specific baseline and scope | Future compliance after a changed baseline |

### 4.1 CI evidence discipline

Every report must carry the exact commit SHA, workflow/run ID, tool version, source file count, report digest and validation scope. A status from an older commit must not be copied forward after any relevant source file changes.

For SysML, record at least:
- parser status and parser evidence;
- semantic validation status and rule-set version;
- owner acceptance status;
- architecture baseline status.

For simulation, record at least:
- execution completion;
- calibration status;
- independent validation status;
- result review/publication status.

A computationally completed run is not automatically a validated result.

## 5. Visualization and simulation phase gate mapping

| Gate | Required closure path | Current disposition |
|---|---|---|
| G-01 Architecture scope | CL-01 and accepted system hierarchy/exclusions | BLOCKED — no System Owner acceptance recorded |
| G-02 SysML integrity | CL-04; parser and semantic reports against the same current commit | PARTIAL — prior 46/46 parser evidence exists; latest SIM-C and AI lifecycle model changes require fresh parser evidence; semantic validation remains separate |
| G-03 Contract integrity | CL-03; provider/consumer, authorization-negative and policy review | PARTIAL — schema/API/event lint evidence exists; contract behavior and activation approvals remain open |
| G-04 View inventory | CL-04; 72 view-to-model mappings and visual approval | PARTIAL — render evidence exists; element-level model trace and reviewer approval pending |
| G-05 Behavioral coverage | CL-02, CL-03, CL-04 and CL-07; source-aligned state/sequence/guard/recovery verification | PARTIAL — behavioral drafts exist; complete source reconciliation and transition verification remain open |
| G-06 Simulation readiness | CL-08 plus experiment-specific calibration and independent validation | BLOCKED — no experiment family is claimed scientifically validated |
| G-07 Governance | CL-01; named owners, separation of duties and risk acceptance | BLOCKED — 60 approval records remain unappointed / unreviewed |
| G-08 Source fidelity | CL-02; recovered sources or formal unavailability dispositions | BLOCKED — source and identifier decisions remain open |
| G-09 Security/privacy/legal | CL-01, CL-03 and CL-06; signed policy, data-rights and trust-boundary decisions | BLOCKED — owner, legal and security decisions remain open |

The KASW engineering workbench is outside the KAFIL operational system boundary. Its proposal in `18-engineering-workbench-architecture.md` does not waive any of these gates and does not create a 16th KAFIL system.

## 6. Minimum closure record

A closure entry for an issue must include:

1. Exact issue ID and the original statement being closed.
2. Disposition: resolved, superseded, accepted as unavailable, or accepted residual risk.
3. Source evidence or test report references, including hashes and baseline SHA.
4. Impacted system, module, interface, requirement, view and verification IDs.
5. Named accountable approver and required independent reviewers.
6. Decision reference, date, conditions and expiry/review trigger where applicable.
7. Updated issue-register status and a reproducible CI/audit reference.

A partially addressed issue must remain partially addressed until the final acceptance evidence is recorded. An open owner decision cannot be changed to closed by an engineering author.

## 7. Exit rule

`READY_FOR_VISUALIZATION_AND_SIMULATION` may be declared only when all nine phase gates are passed or a formally authorized conditional entry is recorded with named owners, time-bounded conditions, explicit exclusions and residual-risk acceptance.

The current state remains **NOT READY**. The next activity is closure evidence generation and owner/source decisions, not production deployment or full application implementation.
