# KAFIL Architecture Visualization Model Package

- Package ID: `KAFIL-VIS-MODEL-PACKAGE-0001`
- Version: 0.1.0
- Status: `WORKING_VISUALIZATION_PACKAGE_NOT_ACCEPTED`
- Intended use: import into the project's IcePanel-like visualizer and conceptual simulation workspace.
- Package manifest: `visualization/model-package-manifest.json`
- Viewpoints: `visualization/viewpoint-catalog.json`

## 1. What is included

The package separates the architecture into five canonical, joinable datasets:

| Dataset | File | Entities |
|---|---|---|
| DS-01 | `01-system-component-model.json` | 3 partitions, 15 logical systems, 139 logical components |
| DS-02 | `02-system-interface-model.json` | 157 system interface classes with producer/consumer endpoint text and contract status |
| DS-03 | `03-cross-domain-trace-model.json` | 69 source modules, 38 candidate services, 8 F0 candidates, 49 relation recommendations, 113 requirements and 35 event recommendations |
| DS-04 | `04-system-behavior-model.json` | 15 system state machines and 219 proposed transitions |
| DS-05 | `../simulation-modeling/model-structure-catalog.json` | 6 symbolic model-family structures with stocks/flows/classes/network/DAG/queue primitives |
| DS-04 | `04-system-behavior-model.json` | 15 system state machines and 219 proposed transitions |
| DS-05 | `../simulation-modeling/model-structure-catalog.json` | 6 symbolic model-family structures with stocks/flows/classes/network/DAG/queue primitives |

The 57 curated Mermaid views live under `docs/diagrams/`. Import/export behavior is governed by `visualization/adapter-contract.json` and `visualization/adapter-contract.md`. The repository's 133-entry source diagram atlas remains a distinct source reference; it is not a set of validated diagrams or an alternative canonical model.

## 2. Import order

1. Read `model-package-manifest.json` and validate its schema.
2. Import DS-01 and build partitions, systems and component ownership.
3. Import DS-02 and attach interface nodes to owning systems using `systemId`.
4. Import DS-03 and build modules, candidate services, F0 capability candidates, relationship recommendations, requirements and event candidates from the single `nodes` array. Use `type` to discriminate entity classes.
5. Import DS-04 and join each system state machine to DS-01 by `systemId`; use each machine's `stateId` and transition endpoints as the behavior model.
6. Import DS-05 to populate the simulation workspace with symbolic model structures. Join `modelComponentId` to DS-01 components and `modelFamilyId` to the model-family catalogue.
7. Apply the join rules from the manifest. Preserve missing references as unresolved findings; do not invent endpoints from descriptive text.
8. Load `viewpoint-catalog.json` and map view IDs to the Mermaid files in `docs/diagrams/`.
9. Load the simulation-modeling records and v0.1 schemas only in the modeling workspace; no run is implied.

## 3. Canonical identifiers and relationship semantics

- Use each record's `id` exactly. Display names and labels are not keys.
- System/component ownership comes from the 15 system component registers.
- Interface ownership comes from the system interface registers.
- Module-to-system allocation is a proposed primary traceability allocation.
- Module-to-service references are candidate mappings only.
- The 49 service relationship recommendations remain pending domain-owner and security/privacy review.
- The 35 event contract recommendations remain pending owner review; no additional channels are activated.
- Candidate requirement allocations are not owner-accepted allocations.
- An untyped candidate dependency is not a synchronous call edge.

Render edge maturity as separate visual semantics:

| Maturity | Recommended display |
|---|---|
| Source-aligned containment | Solid containment edge, with proposed system maturity visible |
| Proposed candidate allocation | Dashed edge, labelled `PROPOSED` |
| Pending owner/security review | Dashed amber/neutral edge with decision ID |
| Restricted / held / NOT_AUTHORIZED | Hidden in normal operational view; available in a separate traceability layer |
| Unknown / unclassified | No directional runtime arrow; show an unresolved relationship marker |

The platform boundary, L1–L7 functional layers and horizontal F0 must remain separate concepts. F0 is horizontal and is not L8. A functional module is not automatically a system, service or deployable.

## 4. Viewpoint usage

Start from the system responsibility view (DGM-037), then drill into component ownership (DGM-038), interfaces (DGM-039), cross-system flow (DGM-040) and requirements (DGM-041). DGM-042 and DGM-050..056 form the simulation-modeling view family. Use DGM-049 for the detailed Decision Support view and DGM-043..048 for KNW-01.

Recommended filters:
- partition, system ID and functional layer;
- implementation gate and operational disposition;
- internal design maturity;
- interface contract status and direction;
- requirement family and allocation status;
- relationship recommendation maturity;
- event disposition and channel activation;
- scenario/model/experiment status.

Do not hide maturity labels. Do not style a candidate service as an approved microservice. Do not interpret an interface record as a deployed endpoint.

## 5. Simulation workspace hand-off

The architecture package is structural and traceability-oriented. The separate `simulation-modeling/` directory contains:
- six symbolic model-family structures and six model-family definitions;
- six scenario templates;
- 25 parameter dimensions (not values);
- 12 metric definitions (thresholds TBD);
- six experiment-design templates (DRAFT / NOT_RUN);
- 13 model/result validation gates (NOT_RUN);
- v0.1 JSON Schemas for scenario, parameter set, experiment design, run manifest, result and validation report.

Recommended first simulation-tool activity is **structural modeling and scenario review**: inspect model boundaries, stocks/flows or state variables, assumptions, dependencies, parameter dimensions, output metrics and uncertainty relationships. Do not run numerical experiments until data snapshots, equations, parameter values/ranges, calibration evidence and approval references exist.

## 6. Data maturity and refresh

The five JSON datasets are derived from the repository source registers and SysML. The source registers remain authoritative. When a source register changes:
1. regenerate the affected JSON export;
2. re-run ID, count and reference-integrity validation;
3. update the source blob references in the package manifest;
4. review all impacted views;
5. record whether the change is source-aligned, proposed or owner-accepted.

A model export is a view dataset, not a replacement for SysML, requirement registers, interface contracts or decision records. The phase-2 readiness assessment is `docs/12-simulation-modeling/03-phase-2-visualization-and-simulation-readiness.md`; it permits visual/conceptual modeling only and keeps numeric simulation blocked.

## 7. Current limitations

- System and component designs remain proposed; system-owner acceptance is open.
- 49 service relation recommendations have zero owner acceptances.
- 35 event recommendations have zero channel activations.
- 113 requirements have planned verification references, but no verification execution is claimed by this package.
- All simulation scenario templates remain DRAFT; all parameter sets are unpopulated; all experiment templates remain DRAFT; zero simulation runs have been executed.
- No simulation engine, visualization vendor, storage, runtime, protocol or deployment technology is selected.
