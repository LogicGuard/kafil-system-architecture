# KAFIL Simulation Model Structures and Variable Semantics

- Document ID: `KAFIL-SIM-STRUCTURE-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `SYMBOLIC_STRUCTURE_DRAFT_NOT_CALIBRATED`
- Machine-readable catalog: `simulation-modeling/model-structure-catalog.json`

## Purpose

This document turns the six candidate model families into visible structural primitives for a system-dynamics, causal, network, agent-class or queueing workspace. It defines the kinds of stocks, flows, classes, relationships, variables and gates that the modeling tool must be able to display. It does not provide numerical values, calibrated equations, causal arrows or executable model code.

## 1. Modeling layers

1. **Scenario layer:** approved question, intended use, aggregation boundary, time horizon, assumptions and constraints.
2. **Data layer:** immutable aggregate dataset snapshots, temporal coverage, quality and provenance.
3. **Structural layer:** stocks/flows, synthetic aggregate classes, authorized network classes, causal variables or queue states.
4. **Parameter layer:** typed parameter references, units, source, range and uncertainty representation.
5. **Experiment layer:** baseline, scenario comparison, sensitivity, stress, counterfactual or reproducibility plan.
6. **Result layer:** metric values/distributions, uncertainty, calibration, identification and limitations.
7. **Acceptance layer:** independent human review tied to the exact run/result digest.

## 2. Model-family structures

### MF-SD-001 — Aggregate System Dynamics

Use the system dynamics editor to display aggregate stocks, inflows, outflows, delays and feedback loops. The first symbolic structure contains aggregate input availability, service backlog and output/service capacity stocks. Conservation-style equations are expressed symbolically in the catalog. No unit, time step, initial value or coefficient has been selected; dimensional checks and calibration must precede execution.

### MF-ABM-002 — Aggregate Economic Agent-Class Model

Use synthetic classes such as sector class, enterprise/service-provider class and public-service/institutional class. Each class carries aggregate capacity, demand, availability and continuity state—not an individual or named target identity. Interaction rules remain TBD until source evidence and domain owners approve them.

### MF-NET-003 — Owned Network and Service Resilience

Visualize only an explicitly owned/authorized network or service model. Nodes and edges use aggregate service/infrastructure classes, capacities and recovery dependencies. A topology is not inferred from an untyped candidate service relationship graph. No target-selection or disruption/bypass objective is permitted.

### MF-CAUSAL-004 — Aggregate Impact and Counterfactual

Use a DAG editor with explicit node types for aggregate exposure/intervention, outcome, pre-treatment confounders, mediators and contextual modifiers. All arrows are owner-specified hypotheses; none are generated automatically from correlations or diagrams. Every estimate requires a pre-registered estimand, temporal ordering, support/positivity review and confounding sensitivity. Otherwise the output is NOT_IDENTIFIED.

### MF-COOP-005 — Cooperative Aggregate Experiment

Use synthetic aggregate actor classes and abstract service/coordination states. Reward/objective design remains TBD and requires policy/domain review. The model is limited to cooperative, nonviolent, policy-compliant and non-actuating experiments; no operational adversary simulation or coercive optimization.

### MF-EDGE-006 — Federated Edge Availability and Rejoin

Use an abstract site-class and queueing model. Represent aggregate queued batches, arrival/transfer rates, offline lease expiry and rejoin reconciliation. The queue equation is symbolic only; no hardware, site-specific topology, runtime or network values are assumed.

## 3. Variable and parameter handling

Every model variable has an ID, semantic type, definition, unit, time basis, owner and provenance reference. Every parameter has a baseline status, permissible range/distribution and sensitivity requirement. `TBD`, `UNASSESSED` and `NOT_IDENTIFIED` are valid model states; they are not values to be silently replaced.

## 4. Validation before execution

- structural and dimensional consistency;
- data provenance, aggregation and temporal readiness;
- calibration and hold-out assessment;
- parameter and structural sensitivity;
- uncertainty separation (data, parameter, structural, stochastic);
- boundary/extreme-condition behavior;
- reproducibility and immutable run manifests;
- causal identification/support (where applicable);
- privacy/scope and no-actuation controls;
- independent human acceptance.

## 5. Current model status

- 6 model-family structures are described.
- 3 families have symbolic stock/flow or queue equations; these are not executable solver definitions.
- 25 parameter dimensions exist; no numerical values have been approved.
- 0 models are calibrated or approved for an intended use.
- 0 simulation runs have been executed.
- Every experiment and validation gate remains NOT_RUN.
