# SysML v2 Model Workspace

## Language baseline

The model is authored against OMG Systems Modeling Language (SysML) v2.0 textual notation. The normative language specification is published by the Object Management Group:

- https://www.omg.org/spec/SysML/2.0
- State definitions and transitions: SysML v2.0 Language Specification, clauses 7.18–7.18.3.
- Ports and interfaces: clauses 7.12–7.14.
- Verification cases: clause 7.24.

## Package load order

1. `KAFIL_Core` — shared core vocabulary.
2. `KAFIL_Functional_Architecture` — seven layers, all 69 module parts and horizontal F0.
3. `KAFIL_Data_Contracts` — canonical data objects, API envelopes and domain events.
4. `KAFIL_Domain_Model` — entity, temporal relation, hypothesis, causal model, plan, model, workflow and incident concepts.
5. `KAFIL_Data_Persistence_Architecture` — context-owned write stores and F0/derived data platforms.
6. `KAFIL_System_Requirements` — 17 derived system requirements.
7. `KAFIL_System_Context` — actors and external context.
10. `KAFIL_Application_Architecture` — candidate services, bounded-context groupings, API/event ports.
11. `KAFIL_Behavior_Architecture` — governed state machines.
12. `KAFIL_Verification_Architecture` — verification cases using the standard `VerificationCases` library.
13. `KAFIL_Edge_Verification_Architecture` — eight Edge verification cases covering the 16 Edge-derived requirements.
13. `KAFIL_Deployment_Architecture` — on-premises zones, environments, control plane and worker pools.
14. `KAFIL_Edge_Intelligence_Architecture` — central Edge management, node components, signed contracts and Edge lifecycle state machines.
15. `KAFIL_Edge_Site_Qualification` — hardware trust, compute/storage/network baseline and site acceptance.

The exact package/import resolution must be validated with a conformant parser. See `model-manifest.json`. The current recommended parser candidate and version-pinning process are documented in [SysML v2 Toolchain Selection](../docs/00-governance/03-sysml-v2-toolchain-selection.md).

## Model status

- Functional model: source-aligned structural baseline.
- Application model: candidate decomposition, not accepted deployment design.
- DDD map: seven candidate contexts, pending source conflict resolution.
- ESV ownership: proposed; pending ADR-003 acceptance.
- Behavioral model: safe governed workflow abstraction.
- Verification model: case definitions exist; none have been executed.
- Parser status: **NOT_PARSER_VALIDATED**.

## Modeling rules

- Canonical IDs are unique; original source IDs are preserved in comments and traceability data.
- Functional module ≠ bounded context ≠ deployable service.
- F0 is horizontal and not L8.
- Consequential workflow transitions require policy validation and authorized human approval.
- HOLD can only be exited by separately authenticated human authorization after revalidation.
- STOPPED is terminal for the workflow instance.
- Restricted source capabilities remain in the source register and are not represented as operational behavior.

## Validation sequence

1. Load files in dependency order.
2. Resolve package imports and standard library dependencies.
3. Parse syntax and generate diagnostics.
4. Check qualified-name resolution and type conformance.
5. Check cardinality, interface direction and connection conformance.
6. Check requirement verification references.
7. Export an immutable validation report tied to the exact Git commit SHA.
8. Only after successful parse and review may a model baseline be tagged.

A parser pass does not prove requirement satisfaction. Verification cases need independent execution evidence.


## System definition packages added — 2026-12-29

- `KAFIL_Knowledge_Analytical_Architecture` — `sysml/02-structure/10_Knowledge_Analytical_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Decision_Human_Review_Architecture` — `sysml/02-structure/11_Decision_Human_Review_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Planning_Resilience_Architecture` — `sysml/02-structure/12_Planning_Resilience_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Simulation_Digital_Twin_Architecture` — `sysml/02-structure/13_Simulation_Digital_Twin_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Workflow_Coordination_Architecture` — `sysml/02-structure/14_Workflow_Coordination_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Integration_API_Mediation_Architecture` — `sysml/02-structure/15_Integration_API_Mediation_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Platform_Runtime_Operations_Architecture` — `sysml/02-structure/16_Platform_Runtime_Operations_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Central_Edge_Fleet_Architecture` — `sysml/09-edge/04_Central_Edge_Fleet_Architecture.sysml`; logical structure only, parser validation pending.
- `KAFIL_Edge_Site_Execution_Architecture` — `sysml/09-edge/05_Edge_Site_Execution_Architecture.sysml`; logical structure only, parser validation pending.

The manifest now registers 38 packages. The complete package set must be loaded with resolved dependencies and parsed using a pinned conformant SysML v2 toolchain. Registration is not parser or semantic validation.


## Module decomposition packages — 2026-12-29

- `KAFIL_Module_Design_Core` — shared logical module/component types.
- `KAFIL_L3_Module_Architecture` — L3 module and internal component structures for 6 modules.
- `KAFIL_L4_Decision_Module_Architecture` — L4 module and internal component structures for 7 modules.
- `KAFIL_L5_Planning_Module_Architecture` — L5 module and internal component structures for 8 modules.
- `KAFIL_L6_Simulation_Module_Architecture` — L6 module and internal component structures for 10 modules.
- `KAFIL_L7_Workflow_Governance_Module_Architecture` — L7 module and internal component structures for 6 modules.

These packages structurally represent 37 L3–L7 module design drafts. They remain proposed and parser validation is NOT_PARSER_VALIDATED; component parts do not represent deployable units.
