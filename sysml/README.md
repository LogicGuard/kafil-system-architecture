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

Exact package/import resolution passed for all 39 manifest packages with the pinned 2026-10 SysML v2 pilot kernel. This is a pilot parser result, not a formal conformance certification; see the commit-pinned evidence in `model-manifest.json`. The current recommended parser candidate and version-pinning process are documented in [SysML v2 Toolchain Selection](../docs/00-governance/03-sysml-v2-toolchain-selection.md).

## Model status

- Functional model: source-aligned structural baseline.
- Application model: candidate decomposition, not accepted deployment design.
- L2 service realization: proposed FUS-03..FUS-07 composition; source contracts and service approvals pending.
- L3 Knowledge architecture: proposed 12-component SYS-DOM-003 model; KNW-01 composed from guarded M3-A/M3-B/M3-J drafts.
- DDD map: seven candidate contexts, pending source conflict resolution.
- ESV ownership: proposed; pending ADR-003 acceptance.
- Behavioral model: safe governed workflow abstraction.
- Verification model: case definitions exist; all requirement verification cases remain NOT_RUN.
- Parser status: **PARSER_PASSED_NOT_ENGINEERING_ACCEPTED**. The official SysML v2 2026-10 pilot kernel (0.64.0), Java 21 and manifest dependency ordering parsed/resolved 39/39 packages with zero failed packages on manifest v0.5.10. Workflow run: `52407729911`; PR head: `d67b6f401bfd943eaa392f5d0455b2497116948c`; parser report commit: `74b530ba459e341e6a8ef88628c56249412c8608`; artifact ID: `18098110185`; SHA-256: `dc7b3621f2965ac6753924e5d92abde2a10039d7803964f2a9b7bcb16e504a32`. Semantic engineering review, requirement verification and stakeholder acceptance remain pending.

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
8. The parse/load gate is now passed for manifest version 0.5.7; only after semantic engineering review and owner acceptance may a model baseline be tagged.

A parser pass does not prove requirement satisfaction. Verification cases need independent execution evidence.
