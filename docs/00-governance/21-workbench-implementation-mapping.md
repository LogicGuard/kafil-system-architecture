# KASW Workbench Implementation Mapping

- Document ID: KAFIL-GOV-KASW-APP-MAP-0001
- Version: 0.1.0
- Status: IMPLEMENTATION BASELINE — APPLICATION MAPPING, NOT PRODUCT ACCEPTANCE
- Date: 2026-12-29
- Reference architecture: `docs/00-governance/18-engineering-workbench-architecture.md`
- Phase plan: `docs/00-governance/15-visualization-and-simulation-phase-entry-plan.md`
- Application repository: `LogicGuard/kafil.arch`

## 1. Purpose

Map the approved logical KASW architecture to the existing standalone React application without changing the KAFIL operational system boundary. The application is the user-facing engineering instrument. This repository remains the authoritative source for KAFIL architecture artefacts and model governance.

## 2. Repository contract

- `LogicGuard/kafil-system-architecture` owns source SysML, requirements, architecture decisions, interface contracts, source lineage and validation evidence.
- `LogicGuard/kafil.arch` owns the KASW user experience, derived view projections, model inspection tools, scenario authoring, simulation presentation and export experience.
- The application imports immutable snapshots pinned to exact repository commit SHAs.
- Any proposed source-model change is exported as a reviewable patch or pull request. The KASW application must not directly mutate the source repository's default branch or any KAFIL operational system.

## 3. Initial application mapping

| KASW subsystem | Application-side responsibility | Authority boundary |
|---|---|---|
| KASW-01 Baseline & Provenance Intake | Snapshot registry, repository ref display, digest/provenance inspector | Read-only, pinned inputs |
| KASW-02 Model Assurance | Validation status panels and issue/traceability projections | Reports findings; does not approve |
| KASW-03 Architecture Visualization | Model-backed architecture canvas, module explorer, view registry | Derived views keyed by source IDs |
| KASW-04 Scenario & Simulation | Scenario parameters, deterministic/stochastic run adapters, run history and comparison | Synthetic/authorized aggregate inputs; isolated execution |
| KASW-05 Governance & Evidence | Review status, provenance panel, evidence export and audit display | Human authority remains external to the application |
| KASW-X Isolated Execution | Separate sandbox execution service, resource quotas and network isolation | Never runs in the browser or with operational credentials |

The React client may provide local deterministic preview calculations, but these are explicitly labelled illustrative and are not equivalent to the isolated KASW-X execution zone or a validated simulation engine.

## 4. Snapshot interchange contract

The shared JSON Schema is:

`interfaces/json-schema/kasw-baseline-snapshot.schema.json`

An example immutable baseline is:

`workbench/baselines/kafil-2026-12-29.snapshot.json`

Every snapshot binds both repositories to commit SHAs and carries inventory counts, validation states and non-negotiable operating constraints. The application copy must be byte-for-byte equivalent to the reference snapshot for the same snapshot ID and version.

## 5. Visualization conformance rules

Every generated view must:

1. Identify the pinned snapshot ID and architecture repository commit.
2. Use stable source IDs for all model elements and relationships.
3. Separate F0 (horizontal Common Data Fabric) from the seven functional layers L1–L7.
4. State whether content is source-derived, application-enriched, illustrative or manually curated.
5. Display proposed, restricted, excluded, disputed and verified statuses distinctly.
6. Preserve unresolved links instead of inferring authoritative relationships from similar labels.
7. Keep the historic 133-item source diagram specification inventory separate from the 72 Mermaid source views.
8. Record view type, version, generator, parameters, provenance and review state.

## 6. Simulation preview and execution rules

A browser-side preview may be used for interface development and explanatory examples only. It must:

- use synthetic values by default;
- identify the model family, assumptions, units, parameter bounds and engine version;
- be deterministic when declared deterministic;
- show input values and derived metrics;
- surface limits and uncertainty;
- remain clearly marked as uncalibrated until evidence supports validation.

A production-capable experiment requires an approved Experiment Charter, signed execution envelope, isolated worker, bounded resources, denied-by-default egress, immutable run manifest and result evidence. Existing simulation schemas in `interfaces/json-schema/` remain authoritative and must be reused or extended through versioned changes rather than bypassed.

## 7. Initial workbench stages

1. Application baseline and snapshot intake.
2. Read-only architecture canvas and element inspector.
3. Traceability and model validation projection.
4. Scenario authoring and deterministic local preview.
5. Isolated execution adapter and reproducible run evidence.
6. AI-assisted model queries and reviewable change proposals.
7. Presentation studio generated from a pinned model snapshot.

## 8. Current status

This mapping defines the integration contract and boundaries. It does not claim that the complete KASW product, parser assurance, sandbox worker, simulation engine, or architecture acceptance has been implemented. Product acceptance remains subject to the phase gates and evidence requirements in the KASW architecture and visualization/simulation phase plan.
