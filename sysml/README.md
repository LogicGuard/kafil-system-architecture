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

The exact package/import resolution must be validated with a conformant parser. See `model-manifest.json`. The current recommended parser candidate and version-pinning process are documented in [SysML v2 Toolchain Selection](../docs/00-governance/03-sysml-v2-toolchain-selection.md).

## Model status

- Functional model: source-aligned structural baseline.
- Application model: candidate decomposition, not accepted deployment design.
- L2 service realization: proposed FUS-03..FUS-07 composition; source contracts and service approvals pending.
- L3 Knowledge architecture: proposed 12-component SYS-DOM-003 model; KNW-01 composed from guarded M3-A/M3-B/M3-J drafts.
- DDD map: seven candidate contexts, pending source conflict resolution.
- ESV ownership: proposed; pending ADR-003 acceptance.
- Behavioral model: safe governed workflow abstraction.
- Verification model: case definitions exist; none have been executed.
- Parser status: **NOT_PARSER_VALIDATED**; a separate workflow is configured with the official SysML v2 2026-10 pilot kernel (0.64.0), JDK 21, manifest dependency ordering and an archived JSON diagnostics report. Status remains unchanged until a successful run and engineering review.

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
