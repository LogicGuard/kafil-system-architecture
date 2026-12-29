# Seven-Layer Functional Architecture

- Document ID: `KAFIL-ARCH-FUNC-0001`
- Version: 0.1.0
- Status: Source-aligned functional baseline

## 1. Model intent

The seven-layer architecture is the platform's functional decomposition. It does not prescribe seven deployable processes, seven databases, or a one-to-one mapping to bounded contexts.

## 2. Layer definitions

| Layer | Name | Primary responsibility | Main input | Main output |
|---|---|---|---|---|
| L1 | Collection | Register and ingest approved data and observations with provenance | Authorized sources and connectors | Source records, normalized observations, ingestion metadata |
| L2 | Fusion | Resolve, normalize, correlate and assemble evidence across approved datasets | Source records and events | Linked records, temporal relations, evidence packages |
| L3 | Knowledge | Develop explainable analytical knowledge and uncertainty-aware interpretations | Evidence, context and historical data | Hypotheses, claims, causal analysis, trend and pattern products |
| L4 | Decision | Support human-governed evaluation, risk review and decision recording | Knowledge products, constraints and policies | Decision cases, evaluation results, rationale and approvals |
| L5 | Planning | Compare lawful high-level plans, scenarios, resources and timelines | Approved decision context and assumptions | Plan alternatives, scenario sets, resource envelopes and schedules |
| L6 | Simulation | Model system-level outcomes, sensitivity, uncertainty and resilience | Scenario definitions, model versions and parameters | Reproducible simulation runs, outcome distributions and calibration reports |
| L7 | Command & Control | Coordinate authorized workflows, service state, alerts, human approvals and feedback | Approved plans, workflow events and operator decisions | Governed state transitions, status, audit records and feedback |

## 3. Functional flow

### Information flow

`L1 → L2 → L3 → L4 → L5 → L6 → L7`

This is the principal information progression, not an exclusive physical routing path. Cross-layer reads may be exposed through approved data products and contracts.

### Command and feedback flow

`L7 → L6/L5/L4/L3/L2/L1`

This denotes governed workflow requests, feedback, task status, and approval signals. It does not imply unrestricted control of lower-layer components. Commands require authentication, authorization, policy validation, state validation, audit correlation, and human approval where consequential.

## 4. F0 Common Data Fabric

F0 spans the full platform horizontally. It provides shared transport, integration, schema, lineage, catalog, evidence-integrity, and governed data-product distribution capabilities. It is not L8 and does not own every domain's business data.

## 5. Quality attributes and constraints

- Data provenance and lineage are mandatory for analytical outputs.
- Uncertainty, source quality, and model limitations must be represented.
- Data collection is limited to authorized sources and purposes.
- Personal data is minimized and excluded from person-level scoring or targeting use.
- All consequential decisions remain human-governed and auditable.
- The system must support degraded mode, recovery, and safe stop/hold.
- Performance figures in imported source material are targets until measured.

## 6. Layer-level acceptance criteria

- L1: ingestion provenance, schema validation, authorization checks and replayable failure handling.
- L2: entity/record linking quality, conflict handling, evidence lineage and temporal consistency.
- L3: explainability, uncertainty, reproducibility and separation of evidence from inference.
- L4: policy checks, decision rationale, approval workflow and immutable decision history.
- L5: scenario assumptions, constraint traceability, sensitivity and versioned plans.
- L6: reproducible models, calibration evidence, sensitivity, uncertainty and validation datasets.
- L7: bounded workflow state machine, human approval, audit, hold/stop, alert ownership and after-action feedback.

## 7. Module internal architecture completion

The 48 gate-eligible module drafts now have explicit typed component hand-offs. See [Seven-layer module internal flow design](02-seven-layer-module-internal-flow-design.md) and the [machine-readable module internal component-flow register](../../module-catalog/module-internal-component-flow-register.csv). Restricted/excluded modules remain under their formal redesign disposition. Static connector checks do not constitute SysML parser validation or owner acceptance.

## 8. Traceability

The module membership and source-to-canonical identifier map are maintained in:
- `module-catalog/69-module-source-catalog.json`
- `module-catalog/module-traceability.csv`
- `module-catalog/implementation-boundary-matrix.md`
- `sysml/02-structure/01_Functional_Architecture.sysml`
