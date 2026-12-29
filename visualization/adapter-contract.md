# KAFIL Visualization and Simulation Adapter Contract

- Document ID: `KAFIL-VIS-ADAPTER-0001`
- Version: 0.1.0
- Status: `PROPOSED_IMPORT_EXPORT_CONTRACT_NOT_IMPLEMENTED`
- Machine-readable contract: `visualization/adapter-contract.json`
- Package manifest: `visualization/model-package-manifest.json`
- Package schema: `visualization/model-package-manifest.schema.json`

## 1. Purpose and authority

This contract defines how an external architecture visualizer and conceptual simulation workspace should import KAFIL's derived model package and return reviewable changes. It does not select a visualizer product or simulation engine, and it does not implement an adapter.

The Git repository remains the engineering source of truth. Source system/component/interface registers, requirement catalogues, SysML v2, owner-approved decisions and verification evidence are authoritative. JSON exports and Mermaid views are derived projections for visualization; they must not become a second source of truth.

## 2. Import datasets

| Dataset | File | Contents | Canonical counts |
|---|---|---|---:|
| DS-01 | `visualization/01-system-component-model.json` | Architecture partitions, systems and components | 3 partitions; 15 systems; 139 components |
| DS-02 | `visualization/02-system-interface-model.json` | System interface classes and ownership | 157 interfaces |
| DS-03 | `visualization/03-cross-domain-trace-model.json` | Modules, candidate services, F0 capability candidates, relationship recommendations, requirements and event candidates | 69 modules; 38 service candidates; 8 F0 candidates; 49 recommendations; 113 requirements; 35 event candidates |
| DS-04 | `visualization/04-system-behavior-model.json` | System state machines and transitions | 15 state machines; 219 transitions |
| DS-05 | `simulation-modeling/model-structure-catalog.json` | Symbolic model-family structures and variable primitives | 6 model families |

The manifest pins the source file revisions using Git blob SHA values. A stale or changed source hash requires regeneration and revalidation of the affected export; the importer must not silently accept mixed source revisions.

## 3. Import procedure

1. Read `visualization/model-package-manifest.json` and validate it against `visualization/model-package-manifest.schema.json`.
2. Verify every `baseline.sourceSnapshots[].blobSha` against the corresponding source file revision in the manifest's repository and branch.
3. Import DS-01 and establish partition → system → component containment.
4. Import DS-02 and attach each interface to its owning system by `system_id`. Preserve producer/consumer endpoint descriptions as source attributes; do not invent missing component endpoints.
5. Import DS-03 using `nodes[].type` as the entity discriminator. The single `nodes` array contains distinct element types; it is not a flat list of interchangeable entities.
6. Import DS-04 and join each state machine to DS-01 by `systemId`. State IDs are scoped to their state machine. Every transition's `from` and `to` must resolve within that machine.
7. Import DS-05 and join each model family to the model-family catalogue by `modelFamilyId`; join `modelComponentId` to DS-01 only when the component ID resolves.
8. Load `visualization/viewpoint-catalog.json` and associate each viewpoint with its Mermaid source file.
9. Load scenario, parameter-set, experiment, metric and validation-gate catalogues in the modeling workspace. All supplied scenarios and experiments remain drafts; parameter sets are empty.

## 4. Stable identifiers and joins

| Element | Canonical identifier | Join rule |
|---|---|---|
| System | `KAFIL-SYS-*` | Exact `id` in DS-01 |
| Component | `*-Cxx` | `component.systemId` → system `id` |
| Interface | `*-IF-xxx` | `interface.system_id` → system ID |
| Source module | `KAFIL-MOD-*` | `primarySystemCandidateId` and `candidateServiceId` are candidate references only |
| Candidate service | `KAFIL-SVC-*` | Exact service candidate ID; not proof of a deployable unit |
| Requirement | `KAFIL-*REQ-*` | `candidateSystemIds[]` and component references are traceability candidates |
| Relationship recommendation | `REL-*` | Keep original edge and proposed classification together |
| Event candidate | `EVT:<event-name>` in DS-03 | Candidate producer/consumer references are not activated channels |
| System behavior | `SM-*` and `systemId` | State and transition references are scoped to the machine |
| Model family | `MF-*` | `modelFamilyId` → model-family catalogue; `modelComponentId` → component where valid |

IDs must be used exactly as supplied. Never derive IDs from names, display labels, filenames, array indexes or Mermaid node labels. Duplicate canonical IDs within one entity collection are a hard import error. Cross-dataset references to the same canonical entity are joins, not duplicate nodes.

Missing references must remain unresolved findings. The importer must not synthesize an endpoint from descriptive prose or an untyped service dependency.

## 5. Relationship maturity and visualization semantics

| Relationship maturity | Required rendering semantics |
|---|---|
| Source-aligned containment/ownership | Containment/ownership edge with proposed maturity label |
| Candidate module or requirement allocation | Dashed edge labelled `PROPOSED` or `PENDING_OWNER_REVIEW` |
| 49 proposed service relationship classifications | Separate proposal overlay; never a confirmed runtime call |
| 35 event contract recommendations | Candidate event layer; no channel activation implied |
| Restricted/held/`NOT_AUTHORIZED` | Hidden from normal operational topology; visible only in a restricted governance/traceability layer |
| `UNCLASSIFIED` / `REVIEW_REQUIRED` | Unresolved marker; no directional API/runtime arrow |

Only an explicit accepted owner decision, accepted contract reference and accepted source status may be rendered as an accepted relationship. A candidate service is not an approved microservice. A logical interface is not a deployed endpoint. A module is not automatically a system, service or deployment unit.

F0 remains a horizontal Common Data Fabric and must never be drawn as functional layer L8. L1–L7, the system partitions and the platform boundary are separate viewpoints.

## 6. Viewport and drill-down behavior

Recommended starting point is DGM-037 (system responsibility/authority), followed by DGM-038 (component ownership), DGM-039 (interfaces), DGM-040 (candidate cross-system flows) and DGM-041 (requirement traceability). DGM-042 and DGM-050..056 form the planning, simulation, lifecycle and model-structure views. DGM-043..049 provide KNW-01 and Decision Support detail.

Recommended filters include partition, system ID, functional layer, implementation gate, design maturity, interface status, relationship maturity, requirement family, allocation status, event disposition, scenario status and model-family status.

The adapter should expose source register, source blob revision, maturity status, open decisions and owner acceptance state as drill-down metadata. It must not hide uncertainty by using the same styling for proposed and accepted elements.

## 7. Simulation workspace import

The simulation workspace imports the symbolic structures and templates separately:

- `simulation-modeling/model-structure-catalog.json`: six symbolic model-family structures;
- `simulation-modeling/scenario-template-catalog.json`: six draft scenario templates;
- `simulation-modeling/parameter-set-template-catalog.json`: six empty parameter sets;
- `simulation-modeling/experiment-design-template-catalog.json`: six draft experiment designs;
- `simulation-modeling/parameter-dimension-register.csv`: 25 unparameterized dimensions;
- `simulation-modeling/metric-catalog.csv`: 12 aggregate metrics with thresholds/baselines TBD;
- `simulation-modeling/validation-gate-matrix.csv`: 13 unexecuted validation gates.

First activity is structural modeling: inspect model boundaries, variables, symbolic stocks/flows, network classes, assumptions, units, parameter references, causal hypotheses and validation gates. The adapter must not launch numeric simulations solely because a scenario and model-family record exist.

## 8. Numerical simulation gate

If a counterfactual model fails its identification/support gate, its disposition is `NOT_IDENTIFIED` and the numeric result is withheld. Numeric execution is disabled until a scenario/model pair has an accepted intended use and aggregation boundary; reviewed equations/transition rules; explicit variable units and time basis; authorized immutable data snapshots; parameter values/ranges with source provenance and uncertainty; calibration/hold-out evidence; sensitivity and uncertainty plans; pre-registered experiment and stop conditions; passed validation gates; current policy/purpose authorization; and human approval bound to the exact run manifest.

Until those criteria are satisfied, the workspace remains in structural/qualitative modeling mode. It may show symbolic relationships, assumptions, ranges marked TBD and unresolved decisions, but it must not display invented predictions or calibrated-result styling.

## 9. Visualizer-to-repository change exchange

Writeback to authoritative source registers and SysML is prohibited. The visualizer may export a proposed changeset with:

- source entity ID and dataset;
- source file path and blob SHA;
- proposed field or relation change;
- old and proposed values;
- rationale and impact analysis;
- proposer/reviewer and requested disposition (`PENDING_REVIEW`, `ACCEPTED`, `REJECTED` or `DEFERRED`).

Only an accepted changeset approved by the System Architect and affected owner may be applied to source files. After applying it, regenerate impacted JSON exports, refresh source blob hashes, rerun consistency controls and review impacted viewpoints.

## 10. Error handling

- Invalid manifest/schema: reject the package import.
- Source hash mismatch: reject affected dataset and request a regenerated export.
- Duplicate canonical ID: reject affected entity collection.
- Missing join: create an explicit unresolved-link finding.
- Unknown maturity: render as unknown/proposed; never promote to accepted.
- Unsupported entity type: preserve the raw record and report the unsupported type; do not silently drop it.

## 11. Implementation status

This is a proposed adapter contract, not an implemented connector. No vendor, API, transport, writeback endpoint, storage technology or simulation engine is selected by this document.
