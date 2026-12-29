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
4. `KAFIL_Domain_Model` — domain concepts including hypothesis, causal model, plan and workflow.
5. `KAFIL_KNW_Analysis_Contracts` — AnalysisCase, HypothesisCandidate, CausalModelAssessment, CounterfactualAssessment and AnalysisPackage contracts.
6. `KAFIL_KNW_01_Requirements` — sixteen engineering-derived KNW-01 requirements; separate from source requirements.
7. `KAFIL_Data_Persistence_Architecture` — context-owned write stores and F0/derived data platforms.
8. `KAFIL_System_Decomposition` — proposed 3-partition / 15-logical-system candidate breakdown.
9. `KAFIL_System_Requirements`, `KAFIL_Derived_Architecture_Requirements` and `KAFIL_Edge_Requirements`.
10. `KAFIL_System_Context` — actors and external context.
11. `KAFIL_Application_Architecture` — candidate services, bounded-context groupings and API/event ports.
12. `KAFIL_L1_Guarded_Module_Designs`, `KAFIL_L2_Guarded_Module_Designs` and `KAFIL_Knowledge_Analysis_Architecture`.
13. `KAFIL_L2_Service_Realization` and `KAFIL_KNW_01_Service_Realization`.
14. `KAFIL_Behavior_Architecture`, `KAFIL_KNW_Analysis_State_Machines`, `KAFIL_KNW_Method_Lifecycle_State_Machines`, `KAFIL_KNW_Outbox_Dispatch_State_Machines` and the identity/governance/model lifecycle state-machine packages.
15. `KAFIL_Verification_Architecture`, `KAFIL_KNW_01_Verification_Architecture` and `KAFIL_Edge_Verification_Architecture`.
16. `KAFIL_Deployment_Architecture`, `KAFIL_Edge_Intelligence_Architecture`, `KAFIL_Edge_Site_Qualification` and `KAFIL_Edge_Technology_Architecture`.
17. `KAFIL_L3_Governed_Module_Designs`, `KAFIL_Decision_Support_Architecture`, `KAFIL_Planning_Resilience_Architecture`, `KAFIL_Simulation_Digital_Twin_Architecture`, `KAFIL_Workflow_Accountable_Coordination_Architecture`, `KAFIL_Integration_API_Mediation_Architecture`, `KAFIL_Runtime_Service_Operations_Architecture`, `KAFIL_Central_Edge_Fleet_Release_Architecture` and `KAFIL_Federated_Edge_Site_Execution_Architecture`.

The pinned 2026-10 SysML v2 pilot kernel (0.64.0), using Java 21, parsed and resolved all 51 packages registered in manifest v0.6.2 with zero package failures. Reproducible evidence is recorded in workflow run `52416166752` and the immutable artifact referenced from `validation/sysml-parser-validation-2026-12-29.md`. This is pilot parser/load evidence, not formal OMG conformance certification, semantic model acceptance, stakeholder validation or requirement verification. See [SysML v2 Toolchain Selection](../docs/00-governance/03-sysml-v2-toolchain-selection.md).

## Model status

- Functional model: source-aligned structural baseline.
- Application model: candidate decomposition, not accepted deployment design.
- L2 service realization: proposed FUS-03..FUS-07 composition; source contracts and service approvals pending.
- L3 Knowledge architecture: proposed 12-component SYS-DOM-003 model; additional gated structures exist for M3-C/M3-I and authorized defensive-only M3-H.
- L4–L7 logical system structures: proposed SYS-DOM-004 decision support, SYS-DOM-005 planning, SYS-DOM-006 aggregate simulation and SYS-DOM-007 human-governed workflow compositions.
- Platform/Edge structures: proposed SYS-PLT-005 integration, SYS-PLT-006 runtime/operations, SYS-EDG-001 central fleet/release and SYS-EDG-002 site execution packages.
- DDD map: seven candidate contexts, pending source conflict resolution.
- ESV ownership: proposed; pending ADR-003 acceptance.
- Behavioral model: safe governed workflow abstraction.
- Verification model: case definitions exist; all requirement verification cases remain NOT_RUN.
- Parser status: **PARSER_PASSED_NOT_ENGINEERING_ACCEPTED for manifest v0.6.2** (51/51 packages; zero parser failures). Semantic engineering review, system-owner acceptance, requirement verification and stakeholder acceptance remain separate gates.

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
8. The current manifest v0.6.2 passed parse/load for all 51 packages. Parser success is necessary but not sufficient: semantic model review, interface/connection conformance, requirement verification and owner acceptance must still pass before the model baseline can be tagged.

A parser pass does not prove requirement satisfaction. Verification cases need independent execution evidence.
