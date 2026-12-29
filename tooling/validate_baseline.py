#!/usr/bin/env python3
"""Static integrity checks for the KAFIL architecture baseline.

This script checks repository data consistency and JSON Schema validity.
It does NOT parse SysML v2 and must never be treated as SysML parser evidence.
"""
from __future__ import annotations

import csv
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
ERRORS: list[str] = []
WARNINGS: list[str] = []


def read_json(relative: str) -> Any:
    path = ROOT / relative
    if not path.is_file():
        ERRORS.append(f"Missing file: {relative}")
        return None
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception as exc:
        ERRORS.append(f"Invalid JSON {relative}: {exc}")
        return None


def read_text(relative: str) -> str:
    path = ROOT / relative
    if not path.is_file():
        ERRORS.append(f"Missing file: {relative}")
        return ""
    return path.read_text(encoding="utf-8")


def read_csv(relative: str) -> list[dict[str, str]]:
    path = ROOT / relative
    if not path.is_file():
        ERRORS.append(f"Missing CSV: {relative}")
        return []
    try:
        with path.open(newline="", encoding="utf-8") as handle:
            return list(csv.DictReader(handle))
    except Exception as exc:
        ERRORS.append(f"Invalid CSV {relative}: {exc}")
        return []


def check(condition: bool, message: str) -> None:
    if not condition:
        ERRORS.append(message)


def main() -> int:
    module_catalog = read_json("module-catalog/69-module-source-catalog.json")
    service_catalog = read_json("module-catalog/candidate-service-catalog.json")
    atlas = read_json("source-register/diagram-atlas-133.json")
    enriched = read_json("module-catalog/69-module-enriched-catalog.json")
    source_req = read_json("requirements/source-requirements-catalog.json")
    manifest = read_json("sysml/model-manifest.json")
    aggregate_catalog = read_json("module-catalog/ddd-aggregate-catalog.json")
    ownership_reconciliation = read_json("module-catalog/ddd-ownership-reconciliation.json")
    service_profiles = read_json("module-catalog/candidate-service-operating-profiles.json")
    service_relationships = read_json("module-catalog/service-relationship-register.json")
    service_dependency_recommendations = read_json("validation/service-dependency-recommendations.json")
    system_decomposition = read_json("system-catalog/system-decomposition.json")
    l2_event_contracts = read_json("interfaces/l2-event-contract-candidates.json")
    knw_event_contracts = read_json("interfaces/knw-01-event-contracts.json")
    knw_requirements = read_csv("requirements/knw-01-derived-requirements.csv")
    knw_verification = read_csv("traceability/knw-01-requirements-verification.csv")
    sys_dom_004_requirements = read_csv("requirements/sys-dom-004-derived-requirements.csv")
    sys_dom_004_verification = read_csv("traceability/sys-dom-004-requirements-verification.csv")
    requirement_system_allocation_review = read_csv("traceability/requirement-system-allocation-review.csv")
    event_gap_register = read_json("interfaces/event-contract-gap-register.json")
    event_contract_recommendations = read_json("validation/event-contract-recommendations.json")
    service_slo_rows = read_csv("traceability/service-slo-register.csv")
    service_gate_conformance = read_csv("module-catalog/service-module-gate-conformance.csv")
    service_dependency_rows = read_csv("traceability/service-dependency-matrix.csv")
    derived_requirements = read_csv("requirements/derived-architecture-requirements.csv")
    derived_verification = read_csv("traceability/derived-requirements-verification.csv")
    edge_requirements = read_csv("requirements/derived-edge-requirements.csv")
    edge_verification = read_csv("traceability/edge-requirements-verification.csv")
    edge_service_allocation = read_json("module-catalog/edge-service-allocation.json")
    edge_tests = read_csv("validation/edge-verification-test-campaign.csv")
    edge_fmea = read_csv("validation/edge-fmea-register.csv")
    digital_thread = read_csv("traceability/requirement-digital-thread.csv")
    ontology = read_json("source-register/legacy-ontology-import.json")
    ddd_variants = read_json("source-register/ddd-context-source-variants.json")
    f0_variants = read_json("source-register/f0-source-variants.json")
    system_decomposition = read_json("system-catalog/system-decomposition.json")
    module_system_allocation = read_csv("traceability/module-to-system-allocation.csv")
    module_design_register = read_csv("module-catalog/module-internal-design-register.csv")
    system_interface_register = read_csv("system-catalog/system-interface-register.csv")
    system_design_realization = read_csv("system-catalog/system-design-realization-matrix.csv")
    module_internal_design_register = read_csv("module-catalog/module-internal-design-register.csv")
    module_design_realization = read_csv("module-catalog/module-design-realization-matrix.csv")
    technology_selection_candidate_register = read_csv("system-catalog/technology-selection-candidate-register.csv")
    core_system_design_expansion_text = read_text("docs/04-logical-architecture/15-core-system-internal-design-expansion.md")
    service_implementation_wave_plan_text = read_text("docs/11-implementation/01-service-implementation-wave-plan.md")
    visualization_package = read_json("visualization/model-package-manifest.json")
    visualization_package_schema = read_json("visualization/model-package-manifest.schema.json")
    visualization_view_catalog = read_json("visualization/viewpoint-catalog.json")
    visualization_system_component_model = read_json("visualization/01-system-component-model.json")
    visualization_system_interface_model = read_json("visualization/02-system-interface-model.json")
    visualization_cross_domain_model = read_json("visualization/03-cross-domain-trace-model.json")
    visualization_behavior_model = read_json("visualization/04-system-behavior-model.json")
    visualization_readme_text = read_text("visualization/README.md")
    visualization_adapter_contract = read_json("visualization/adapter-contract.json")
    visualization_adapter_contract_text = read_text("visualization/adapter-contract.md")
    phase2_readiness_text = read_text("docs/12-simulation-modeling/03-phase-2-visualization-and-simulation-readiness.md")
    diagram_index_text = read_text("docs/diagrams/README.md")
    simulation_model_families = read_json("simulation-modeling/model-family-catalog.json")
    simulation_model_structure_catalog = read_json("simulation-modeling/model-structure-catalog.json")
    simulation_scenario_templates = read_json("simulation-modeling/scenario-template-catalog.json")
    simulation_parameter_templates = read_json("simulation-modeling/parameter-set-template-catalog.json")
    simulation_experiment_templates = read_json("simulation-modeling/experiment-design-template-catalog.json")
    simulation_dependency_model = read_json("simulation-modeling/simulation-dependency-model.json")
    simulation_scenario_portfolio = read_csv("simulation-modeling/scenario-portfolio.csv")
    simulation_parameter_register = read_csv("simulation-modeling/parameter-dimension-register.csv")
    simulation_metric_catalog = read_csv("simulation-modeling/metric-catalog.csv")
    simulation_experiment_campaigns = read_csv("simulation-modeling/experiment-campaign-register.csv")
    simulation_validation_gates = read_csv("simulation-modeling/validation-gate-matrix.csv")
    simulation_architecture_text = read_text("docs/12-simulation-modeling/01-simulation-architecture-and-readiness.md")
    sys_plt_002_components = read_csv("system-catalog/SYS-PLT-002-component-register.csv")
    sys_plt_002_interfaces = read_csv("system-catalog/SYS-PLT-002-interface-register.csv")
    sys_plt_003_components = read_csv("system-catalog/SYS-PLT-003-component-register.csv")
    sys_plt_003_interfaces = read_csv("system-catalog/SYS-PLT-003-interface-register.csv")
    sys_dom_001_components = read_csv("system-catalog/SYS-DOM-001-component-register.csv")
    sys_dom_001_interfaces = read_csv("system-catalog/SYS-DOM-001-interface-register.csv")
    sys_dom_003_components = read_csv("system-catalog/SYS-DOM-003-component-register.csv")
    sys_dom_003_interfaces = read_csv("system-catalog/SYS-DOM-003-interface-register.csv")
    sys_plt_004_components = read_csv("system-catalog/SYS-PLT-004-component-register.csv")
    sys_plt_004_interfaces = read_csv("system-catalog/SYS-PLT-004-interface-register.csv")
    edge_technology_decisions = read_csv("system-catalog/edge-technology-decision-register.csv")
    edge_profile_technology = read_csv("system-catalog/edge-profile-technology-allocation.csv")
    edge_component_technology = read_csv("system-catalog/edge-component-technology-mapping.csv")
    f0_architecture = read_json("system-catalog/f0-architecture-reconciliation.json")
    f0_components = read_csv("system-catalog/F0-component-register.csv")
    f0_interfaces = read_csv("system-catalog/F0-interface-register.csv")
    f0_source_crosswalk = read_csv("traceability/f0-source-to-canonical-crosswalk.csv")

    # Complete system/component/interface/document realization crosswalk.
    if system_decomposition:
        system_rows = system_decomposition.get("systems", [])
        matrix_ids = [x.get("system_id") for x in system_design_realization]
        system_map = {x.get("systemId"): x for x in system_rows}
        check(len(system_design_realization) == 15 and len(set(matrix_ids)) == 15 and
              set(matrix_ids) == set(system_map),
              "System realization matrix must cover each of the 15 proposed systems exactly once")
        component_total = 0
        interface_total = 0
        for row in system_design_realization:
            system_id = row.get("system_id")
            definition = system_map.get(system_id, {})
            component_rows = read_csv(row.get("component_register_path", ""))
            interface_rows = read_csv(row.get("interface_register_path", ""))
            component_count = int(row.get("component_count", "0"))
            interface_count = int(row.get("interface_count", "0"))
            component_total += component_count
            interface_total += interface_count
            check(component_count == definition.get("logicalComponentCount") and
                  interface_count == definition.get("logicalInterfaceCount"),
                  f"{system_id} register counts do not match system decomposition")
            check(len(component_rows) == component_count and len(interface_rows) == interface_count,
                  f"{system_id} component/interface CSV rows do not match realization matrix")
            check((ROOT / row.get("system_definition_path", "")).is_file(),
                  f"{system_id} system definition document is missing")
            check(row.get("design_status") == "PROPOSED_SYSTEM_DEFINITION_DRAFT" and
                  row.get("technology_status") == "NOT_SELECTED" and
                  row.get("verification_status") == "NOT_VERIFIED",
                  f"{system_id} must remain an unaccepted draft with technology and verification open")
            check(row.get("internal_flow_detail_status") in {
                "ADDED_COMPONENT_ORCHESTRATION_AND_LIFECYCLE",
                "EXISTING_LOGICAL_DECOMPOSITION_REVIEW_REQUIRED"
            }, f"{system_id} has an invalid internal-flow detail status")
        check(component_total == 139 and interface_total == 157,
              f"System realization totals must be 139 components and 157 interfaces; found {component_total}/{interface_total}")
        print(f"PASS system realization matrix: 15/15 systems; {component_total} components; {interface_total} interfaces; all remain proposed")

    # Module internal-design realization coverage for the 48 gate-eligible modules.
    if module_internal_design_register and module_design_realization:
        source_design_rows = [
            row for row in module_internal_design_register
            if (row.get("internal_design_spec_path") or "").strip()
        ]
        source_module_id_field = next(
            (key for key in ("module_id", "canonical_module_id", "canonical_id")
             if key in module_internal_design_register[0]),
            None
        )
        source_design_ids = {
            row.get(source_module_id_field) for row in source_design_rows
        } if source_module_id_field else set()
        matrix_design_ids = [row.get("module_id") for row in module_design_realization]
        check(len(module_internal_design_register) == 69,
              f"Module internal-design register must preserve 69 source modules; found {len(module_internal_design_register)}")
        check(len(source_design_rows) == 48 and len(module_design_realization) == 48,
              "Exactly 48 gate-eligible modules must have design specification paths and realization-matrix rows")
        check(source_module_id_field is not None and
              len(source_design_ids) == 48 and
              set(matrix_design_ids) == source_design_ids and
              len(set(matrix_design_ids)) == 48,
              "Module design realization matrix must map the 48 source register module IDs exactly once")
        check(all((ROOT / row.get("design_spec_path", "")).is_file()
                  for row in module_design_realization),
              "Every module design realization row must link to an existing design specification")
        check(all(row.get("acceptance_status") == "PENDING_INTERNAL_DESIGN_REVIEW"
                  for row in module_design_realization),
              "Module design realization matrix must not imply owner acceptance, implementation or verification")
        print("PASS module design realization: 48/48 eligible design paths; 69 source modules preserved; all 48 remain pending review")

    # Proposed on-prem technology candidate register remains unselected.
    if technology_selection_candidate_register:
        tech_ids = [row.get("decision_id") for row in technology_selection_candidate_register]
        check(len(technology_selection_candidate_register) == 24 and
              len(set(tech_ids)) == 24,
              "Technology selection candidate register must contain 24 unique capability decisions")
        check(all(row.get("decision_status") == "CANDIDATE_NOT_SELECTED" and
                  row.get("reference_candidate") and row.get("alternatives") and
                  row.get("selection_criteria") and row.get("proof_of_concept_gate")
                  for row in technology_selection_candidate_register),
              "Technology candidates must retain alternatives, selection criteria, PoC gates and NOT_SELECTED status")
        print("PASS technology selection register: 24/24 candidates; 0 selected or production-authorized by this register")

    # Proposed internal design expansion for the six core domain/platform systems.
    if core_system_design_expansion_text:
        required_core_system_ids = {
            "SYS-DOM-001", "SYS-DOM-003", "SYS-PLT-001",
            "SYS-PLT-002", "SYS-PLT-003", "SYS-PLT-004"
        }
        check(all(system_id in core_system_design_expansion_text for system_id in required_core_system_ids),
              "Core internal-design expansion must cover all six designated systems")
        check(all(token in core_system_design_expansion_text for token in (
            "State model", "Verification focus", "Invariants",
            "Required source-register reconciliation", "Acceptance state"
        )), "Core system internal design must include behavior, invariants, verification and owner acceptance gates")
        check("No component is renamed or reallocated" in core_system_design_expansion_text and
              "No technology is selected" in core_system_design_expansion_text,
              "Proposed core system design must preserve source component IDs and unselected technology status")
        print("PASS core system internal design expansion: 6/6 systems; source IDs and acceptance gates preserved")

    # Dependency-ordered service implementation wave plan.
    if service_implementation_wave_plan_text:
        wave_ids = [f"W{i}" for i in range(7)]
        check(all(f"{wave} —" in service_implementation_wave_plan_text or
                  f"{wave} -" in service_implementation_wave_plan_text
                  for wave in wave_ids),
              "Service implementation plan must define all seven dependency-ordered waves W0-W6")
        check(all(term in service_implementation_wave_plan_text for term in (
            "Global service implementation gate", "Contract-first", "HOLD/STOP",
            "Source Intake", "KNW-01", "Current readiness"
        )), "Service implementation plan must preserve service gates, vertical-slice status and readiness evidence")
        check("0 are owner-accepted" in service_implementation_wave_plan_text and
              "all are NOT_RUN" in service_implementation_wave_plan_text,
              "Service plan must not claim unapproved relationships or unexecuted PoCs as accepted")
        print("PASS implementation wave plan: seven dependency waves and release gates documented")

    # Architecture visualization exchange package and canonical view projections.
    if visualization_package and visualization_system_component_model and visualization_system_interface_model and visualization_cross_domain_model:
        package_datasets = {row.get("datasetId"): row for row in visualization_package.get("datasets", [])}
        component_counts = visualization_system_component_model.get("counts", {})
        interface_counts = visualization_system_interface_model.get("counts", {})
        cross_counts = visualization_cross_domain_model.get("counts", {})
        cross_nodes = visualization_cross_domain_model.get("nodes", [])
        cross_node_types = {}
        for item in cross_nodes:
            node_type = item.get("type")
            cross_node_types[node_type] = cross_node_types.get(node_type, 0) + 1
        check(visualization_package.get("status") == "WORKING_VISUALIZATION_PACKAGE_NOT_ACCEPTED",
              "Visualization package must remain a working derived view, not an accepted architecture baseline")
        check(len(package_datasets) == 5 and
              package_datasets.get("DS-01", {}).get("counts", {}).get("systems") == 15 and
              package_datasets.get("DS-01", {}).get("counts", {}).get("components") == 139 and
              package_datasets.get("DS-02", {}).get("counts", {}).get("interfaces") == 157 and
              package_datasets.get("DS-03", {}).get("counts", {}).get("modules") == 69 and
              package_datasets.get("DS-03", {}).get("counts", {}).get("services") == 38 and
              package_datasets.get("DS-03", {}).get("counts", {}).get("requirements") == 113,
              "Visualization manifest dataset counts do not match the canonical architecture inventory")
        behavior_systems = visualization_behavior_model.get("systems", [])
        behavior_ids = [x.get("systemId") for x in behavior_systems]
        behavior_transition_count = sum(len(x.get("transitions", [])) for x in behavior_systems)
        check(len(behavior_systems) == 15 and len(set(behavior_ids)) == 15 and
              set(behavior_ids) == {x.get("id") for x in visualization_system_component_model.get("systems", [])},
              "DS-04 must provide one state machine for each of the 15 logical systems")
        check(behavior_transition_count == 219 and
              all(x.get("status") == "PROPOSED_BEHAVIORAL_MODEL_PENDING_OWNER_REVIEW" and
                  x.get("ownerDecision") == "PENDING" for x in behavior_systems),
              "DS-04 must preserve 219 proposed transitions pending system-owner review")
        for machine in behavior_systems:
            state_ids = {x.get("stateId") for x in machine.get("states", [])}
            check(machine.get("initialState") in state_ids and
                  all(t.get("from") in state_ids and t.get("to") in state_ids
                      for t in machine.get("transitions", [])),
                  f"{machine.get('systemId')} behavioral model has an invalid state/transition reference")
        check(package_datasets.get("DS-04", {}).get("counts", {}).get("stateMachines") == 15 and
              package_datasets.get("DS-04", {}).get("counts", {}).get("transitions") == 219,
              "DS-04 package manifest counts must declare 15 state machines and 219 transitions")
        check(component_counts == {"partitions": 3, "systems": 15, "components": 139} and
              len(visualization_system_component_model.get("systems", [])) == 15 and
              len(visualization_system_component_model.get("components", [])) == 139,
              "DS-01 must contain 3 partitions, 15 systems and 139 components")
        check(interface_counts.get("systems") == 15 and interface_counts.get("interfaces") == 157 and
              len(visualization_system_interface_model.get("interfaces", [])) == 157,
              "DS-02 must contain all 157 system interface classes")
        check(cross_counts.get("modules") == 69 and cross_counts.get("services") == 38 and
              cross_counts.get("f0Capabilities") == 8 and
              cross_counts.get("serviceRelationshipRecommendations") == 49 and
              cross_counts.get("requirements") == 113 and
              cross_counts.get("eventContractRecommendations") == 35 and
              cross_counts.get("verificationLinks") == 131,
              "DS-03 cross-domain counts do not match source traceability and recommendation registers")
        expected_types = {
            "sourceModule": 69, "candidateService": 38, "f0CapabilityCandidate": 8,
            "relationshipRecommendation": 49, "requirement": 113, "eventCandidate": 35
        }
        check(all(cross_node_types.get(key) == count for key, count in expected_types.items()),
              "DS-03 entity type counts do not match the canonical module/service/relationship/requirement/event inventory")
        check(len({x.get("id") for x in visualization_system_component_model.get("systems", [])}) == 15 and
              len({x.get("id") for x in visualization_system_component_model.get("components", [])}) == 139 and
              len({x.get("interface_id") for x in visualization_system_interface_model.get("interfaces", [])}) == 157 and
              len({x.get("id") for x in cross_nodes}) == len(cross_nodes),
              "Visualization datasets contain duplicate canonical entity IDs")
        check(all(item.get("status") == "PROPOSED_LOGICAL" for item in visualization_system_component_model.get("relationships", [])) and
              visualization_system_interface_model.get("semantics", {}).get("ownerApproval") == "PENDING" and
              visualization_system_interface_model.get("semantics", {}).get("protocolTransport") == "NOT_SELECTED",
              "Visualization package must preserve proposed system/component maturity and unapproved interface status")
        snapshots = visualization_package.get("baseline", {}).get("sourceSnapshots", [])
        snapshot_paths = [x.get("path") for x in snapshots]
        check(len(snapshots) >= 45 and len(set(snapshot_paths)) == len(snapshot_paths) and
              all(len(x.get("blobSha", "")) == 40 and (ROOT / x.get("path", "")).is_file() for x in snapshots),
              "Visualization package source snapshots must uniquely pin existing source files by Git blob SHA")
        for snapshot in snapshots:
            source_path = ROOT / snapshot.get("path", "")
            if source_path.is_file():
                source_bytes = source_path.read_bytes()
                git_header = f"blob {len(source_bytes)}\0".encode("utf-8")
                actual_blob_sha = hashlib.sha1(git_header + source_bytes).hexdigest()
                check(actual_blob_sha == snapshot.get("blobSha"),
                      f"Visualization source snapshot is stale: {snapshot.get('path')}")
        dataset_paths = [x.get("path") for x in package_datasets.values()]
        check(all((ROOT / p).is_file() for p in dataset_paths),
              "Visualization package references a missing dataset export")
        check(all(x.get("relation") and x.get("from") and x.get("to")
                  for x in visualization_package.get("joins", [])),
              "Visualization package must define explicit stable-ID joins")
        check(visualization_package.get("simulationGuidance", {}).get("modelingOnly") is True and
              visualization_package.get("simulationGuidance", {}).get("noRunsExecuted") is True,
              "Visualization package must remain modeling-only and must not imply executed simulations")
        print("PASS visualization model package: 15 systems; 139 components; 157 interfaces; 69 modules; 38 service candidates; 113 requirements")
        adapter_datasets = visualization_adapter_contract.get("importDatasets", [])
        adapter_ids = {x.get("datasetId") for x in adapter_datasets}
        check(visualization_adapter_contract.get("status") == "PROPOSED_IMPORT_EXPORT_CONTRACT_NOT_IMPLEMENTED" and
              len(adapter_datasets) == 5 and adapter_ids == {"DS-01", "DS-02", "DS-03", "DS-04", "DS-05"},
              "Adapter contract must define the five canonical datasets and remain unimplemented")
        check(visualization_adapter_contract.get("changeExchange", {}).get("toolWritebackToSource") == "PROHIBITED" and
              visualization_adapter_contract.get("changeExchange", {}).get("exportMode") == "PROPOSED_CHANGESET_ONLY" and
              visualization_adapter_contract.get("simulationWorkspace", {}).get("executionAllowed") is False,
              "Adapter must forbid direct source writeback and numerical simulation execution")
        check("source of truth" in visualization_adapter_contract_text.lower() and
              "NOT_IDENTIFIED" in visualization_adapter_contract_text and
              "numerical simulation gate" in visualization_adapter_contract_text.lower(),
              "Adapter documentation must preserve source authority and numeric simulation gates")
        check("READY_FOR_VISUALIZATION_AND_CONCEPTUAL_MODELING_NOT_READY_FOR_NUMERIC_SIMULATION" in phase2_readiness_text and
              "Numerical simulation entry criteria" in phase2_readiness_text and
              "BLOCKED" in phase2_readiness_text,
              "Phase-2 readiness assessment must separate visual modeling from numeric simulation readiness")
        check(visualization_package.get("visualizationGuidance", {}).get("adapterContract") == "visualization/adapter-contract.json" and
              visualization_package.get("simulationGuidance", {}).get("readinessAssessment") == "docs/12-simulation-modeling/03-phase-2-visualization-and-simulation-readiness.md",
              "Model package manifest must link the adapter contract and phase-2 readiness assessment")
        required_adapter_snapshots = {"visualization/adapter-contract.json", "visualization/adapter-contract.md",
                                      "docs/12-simulation-modeling/03-phase-2-visualization-and-simulation-readiness.md"}
        check(required_adapter_snapshots.issubset(set(snapshot_paths)),
              "Adapter and readiness artifacts must be represented in the source snapshot register")
        print("PASS adapter and phase-2 readiness: five datasets; changeset-only writeback; numeric execution blocked")

    # Controlled viewpoints and curated Mermaid diagrams.
    if visualization_view_catalog and diagram_index_text:
        views = visualization_view_catalog.get("views", [])
        view_paths = [x.get("path") for x in views]
        diagram_files = list((ROOT / "docs/diagrams").glob("*.mmd"))
        check(len(views) == 31 and len(set(view_paths)) == 31 and
              all((ROOT / p).is_file() for p in view_paths),
              "The viewpoint catalogue must contain 31 unique views with existing Mermaid source files")
        check(len(diagram_files) == 57 and
              "57 curated Mermaid views" in diagram_index_text and
              "133 source diagram specifications" in diagram_index_text,
              "Controlled diagram index must reconcile 57 curated views separately from the 133-entry source atlas")
        required_new_views = [
            "37-system-responsibility-authority.mmd", "38-component-ownership-map.mmd",
            "39-system-interface-map.mmd", "40-cross-system-data-flow.mmd",
            "41-requirement-traceability.mmd", "42-planning-simulation-architecture.mmd",
            "50-scenario-lifecycle.mmd", "51-simulation-run-lifecycle.mmd",
            "52-model-validation-gates.mmd", "53-simulation-experiment-matrix.mmd",
            "54-system-lifecycle-overview.mmd", "55-simulation-model-structure-catalog.mmd",
            "56-simulation-experiment-and-evidence-flow.mmd"
        ]
        check(all((ROOT / "docs/diagrams" / p).is_file() for p in required_new_views),
              "System, interface, traceability, behavior and simulation diagrams DGM-037..042 / DGM-050..056 must exist")
        check("F0 is horizontal" in diagram_index_text and "F0 is horizontal" in visualization_readme_text and "not L8" in visualization_readme_text,
              "Viewpoint and import guidance must preserve F0 as horizontal, not L8")
        print("PASS architecture views: 57 Mermaid diagrams; 31 indexed viewpoints; 133 source atlas entries preserved")

    # Scenario, model-family, parameter, metric, experiment and validation model readiness.
    if simulation_model_families and simulation_scenario_templates and simulation_parameter_templates and simulation_experiment_templates:
        families = simulation_model_families.get("families", [])
        scenarios = simulation_scenario_templates.get("scenarios", [])
        parameter_sets = simulation_parameter_templates.get("parameterSets", [])
        experiments = simulation_experiment_templates.get("experiments", [])
        structural_families = simulation_model_structure_catalog.get("families", [])
        check(len(structural_families) == 6 and
              {x.get("modelFamilyId") for x in structural_families} == {x.get("id") for x in families},
              "Symbolic model structure catalog must define one structural record per model family")
        check(all(x.get("status") == "SYMBOLIC_MODEL_STRUCTURE_DRAFT_NOT_CALIBRATED" for x in structural_families) and
              package_datasets.get("DS-05", {}).get("counts", {}).get("modelFamilies") == 6,
              "DS-05 structures must remain symbolic and uncalibrated")
        check(all(eq.get("status") == "SYMBOLIC_ONLY"
                  for family in structural_families
                  for eq in family.get("symbolicRelations", [])),
              "Symbolic equations must not be represented as executable/calibrated model results")
        check(all(stock.get("valueStatus") == "NOT_PARAMETERIZED"
                  for family in structural_families
                  for stock in family.get("stocks", [])),
              "Stock values must remain unparameterized until source/owner evidence exists")
        check(len(families) == 6 and len({x.get("id") for x in families}) == 6,
              "Simulation model-family catalogue must define six unique aggregate model families")
        check(len(scenarios) == 6 and len({x.get("scenarioId") for x in scenarios}) == 6 and
              all(x.get("lifecycleStatus") == "DRAFT" and
                  x.get("ownerContext") == "BC-PLN" and
                  all(v is False for v in x.get("prohibitedScope", {}).values()) and
                  any(a.get("confidence") == "UNASSESSED" for a in x.get("assumptions", []))
                  for x in scenarios),
              "Six scenario templates must remain DRAFT, aggregate-scope and explicitly unassessed")
        check(len(parameter_sets) == 6 and
              all(x.get("values") == [] and x.get("provenanceComplete") is False for x in parameter_sets),
              "Scenario parameter-set templates must remain unpopulated until evidence-backed values and units are approved")
        check(len(experiments) == 6 and
              all(x.get("status") == "DRAFT" and x.get("parameterSetRef", "").endswith("-TBD")
                  for x in experiments),
              "Six experiment designs must remain DRAFT and must not imply accepted parameter sets")
        check(len(simulation_scenario_portfolio) == 6 and
              all(x.get("maturity_status") == "TEMPLATE_ONLY_NO_PARAMETER_VALUES" for x in simulation_scenario_portfolio),
              "Scenario portfolio must retain six unparameterized templates")
        check(len(simulation_parameter_register) == 25 and
              all(x.get("status") == "NOT_PARAMETERIZED" and x.get("baseline_value") == "TBD"
                  for x in simulation_parameter_register),
              "Parameter register must preserve 25 dimensions with no invented values")
        check(len(simulation_metric_catalog) == 12 and
              all("TBD" in x.get("threshold_or_baseline_status", "") or "No numeric" in x.get("threshold_or_baseline_status", "")
                  for x in simulation_metric_catalog),
              "Metric catalogue must contain 12 aggregate metrics with thresholds/baselines still explicit TBD")
        check(len(simulation_experiment_campaigns) == 6 and
              all(x.get("execution_status") == "NOT_RUN" for x in simulation_experiment_campaigns),
              "All six simulation experiment campaigns must remain NOT_RUN")
        check(len(simulation_validation_gates) == 13 and
              all(x.get("execution_status", "").strip().lower().startswith("not run") for x in simulation_validation_gates),
              "All thirteen simulation validation gates must remain NOT_RUN")
        check(simulation_dependency_model.get("status") == "PROPOSED_LOGICAL_BEHAVIOR_MODEL" and
              all(x.get("maturity") == "PROPOSED_NOT_RUNTIME" for x in simulation_dependency_model.get("edges", [])),
              "Planning/simulation component dependencies must remain proposed logical behavior, not runtime calls")
        check(visualization_package.get("simulationGuidance", {}).get("noRunsExecuted") is True and
              "0 simulation runs executed" in simulation_architecture_text,
              "Simulation architecture must explicitly state that no runs have been executed")
        # Validate representative instances against the v0.1 contracts, not only schema syntax.
        try:
            from jsonschema import Draft202012Validator
            instance_checks = [
                ("visualization package manifest", visualization_package, "visualization/model-package-manifest.schema.json"),
            ]
            for item in scenarios:
                instance_checks.append((f"scenario template {item.get('scenarioId')}", item, "interfaces/json-schema/scenario-model-v0.1.schema.json"))
            for item in parameter_sets:
                instance_checks.append((f"parameter set {item.get('parameterSetId')}", item, "interfaces/json-schema/simulation-parameter-set-v0.1.schema.json"))
            for item in experiments:
                instance_checks.append((f"experiment design {item.get('experimentId')}", item, "interfaces/json-schema/simulation-experiment-design-v0.1.schema.json"))
            contract_cache = {}
            for label, instance, schema_path in instance_checks:
                if schema_path not in contract_cache:
                    contract_cache[schema_path] = read_json(schema_path)
                contract = contract_cache[schema_path]
                if contract:
                    errors = list(Draft202012Validator(contract).iter_errors(instance))
                    check(not errors, f"{label} does not validate against {schema_path}: " + "; ".join(e.message for e in errors[:3]))
            print("PASS model contract instances: package + 6 scenarios + 6 parameter sets + 6 experiment designs")
        except ImportError:
            ERRORS.append("Missing jsonschema dependency for visualization/simulation contract instance validation")
        print("PASS simulation modeling baseline: 6 model families; 6 scenarios; 25 parameter dimensions; 12 metrics; 6 campaigns; 13 validation gates; 0 runs")

    # Canonical module catalogue.
    if module_catalog:
        modules = module_catalog.get("modules", [])
        ids = [m.get("canonicalId") for m in modules]
        expected = {"L1": 12, "L2": 10, "L3": 10, "L4": 9, "L5": 8, "L6": 10, "L7": 10}
        actual = {
            layer: sum(1 for m in modules if m.get("layer") == layer)
            for layer in expected
        }
        check(len(modules) == 69, f"Expected 69 modules; found {len(modules)}")
        check(len(set(ids)) == 69, "Canonical module IDs are not unique")
        check(actual == expected, f"Layer counts mismatch: {actual}")
        check(all(m.get("sourceId") for m in modules), "A module is missing its original source ID")
        print(f"PASS modules: {len(modules)}; layer counts: {actual}")

    # Proposed system decomposition and module internal-design readiness.
    if system_decomposition:
        systems = system_decomposition.get("systems", [])
        partitions = system_decomposition.get("partitions", [])
        system_ids = [x.get("systemId") for x in systems]
        check(len(systems) == 15, f"Expected 15 proposed logical system candidates; found {len(systems)}")
        check(len(set(system_ids)) == 15, "System candidate IDs are not unique")
        check(len(partitions) == 3, f"Expected 3 architecture partitions; found {len(partitions)}")
        check(system_decomposition.get("status") == "PROPOSED_LOGICAL_SYSTEM_DECOMPOSITION",
              "System decomposition must remain proposed pending owner acceptance")
        check(system_decomposition.get("acceptedContext", {}).get("commonDataFabric") == "F0_HORIZONTAL_NOT_LAYER_8",
              "F0 must remain a horizontal capability, not a functional layer")
        check(len(module_system_allocation) == 69,
              f"Expected 69 module-to-system allocation rows; found {len(module_system_allocation)}")
        alloc_ids = [x.get("canonical_module_id") for x in module_system_allocation]
        check(len(set(alloc_ids)) == 69, "Module-to-system allocation has duplicate canonical IDs")
        check(set(alloc_ids) == {x.get("canonicalId") for x in module_catalog.get("modules", [])},
              "Module-to-system allocation does not cover the canonical source catalogue exactly")
        check(all(x.get("primary_system_candidate_id") in set(system_ids) for x in module_system_allocation),
              "A module allocation references an unknown system candidate")
        check(sum(1 for x in module_system_allocation if x.get("candidate_service_id") not in {"", "EXCLUDED-OPERATIONAL-SCOPE"}) == 68,
              "Expected 68 candidate-service links in the system allocation matrix")
        excluded = [x for x in module_system_allocation if x.get("system_allocation_status") == "SOURCE_TRACEABILITY_ONLY"]
        check(len(excluded) == 1 and excluded[0].get("source_module_id") == "M7-D",
              "M7-D must remain the single source-trace-only module allocation")
        gate_counts = {}
        for row in module_system_allocation:
            gate = row.get("implementation_gate")
            gate_counts[gate] = gate_counts.get(gate, 0) + 1
        check(gate_counts == system_decomposition.get("moduleAllocationSummary", {}).get("implementationGateCounts"),
              "System decomposition gate counts do not match the module allocation register")
        check(len(module_design_register) == 69,
              f"Expected 69 module internal-design register rows; found {len(module_design_register)}")
        check({x.get("canonical_module_id") for x in module_design_register} == set(alloc_ids),
              "Module internal-design register does not match the source module IDs")
        eligible_design_gates = {
            "ALLOWED_WITH_GUARDS", "GUARDED_HIGH_LEVEL",
            "GUARDED_HUMAN_GOVERNED", "AUTHORIZED_DEFENSIVE_ONLY",
        }
        boundary_only_gates = {"RESTRICTED_REDESIGN", "EXCLUDE_OPERATIONAL_IMPLEMENTATION"}
        draft_rows = [x for x in module_design_register if x.get("internal_design_status") == "PROPOSED_INTERNAL_DESIGN_DRAFT"]
        not_designed_rows = [x for x in module_design_register if x.get("internal_design_status") == "NOT_DESIGNED"]
        expected_draft_ids = {x.get("canonical_module_id") for x in module_design_register
                              if x.get("implementation_gate") in eligible_design_gates}
        expected_boundary_ids = {x.get("canonical_module_id") for x in module_design_register
                                 if x.get("implementation_gate") in boundary_only_gates}
        check(len(draft_rows) == 48 and {x.get("canonical_module_id") for x in draft_rows} == expected_draft_ids,
              "All 48 gate-eligible modules must have proposed internal-design drafts; no restricted gate may be drafted")
        check(len(not_designed_rows) == 21 and {x.get("canonical_module_id") for x in not_designed_rows} == expected_boundary_ids,
              "Exactly 20 restricted modules and one operational exclusion must remain NOT_DESIGNED")
        check(all(x.get("implementation_gate") in eligible_design_gates for x in draft_rows),
              "Only gate-eligible modules may have internal design drafts")
        check(all(x.get("implementation_gate") in boundary_only_gates for x in not_designed_rows),
              "Modules remaining NOT_DESIGNED must be restricted or explicitly excluded")
        check(all(x.get("internal_design_spec_path") for x in draft_rows),
              "Every module design draft must reference its design specification")
        restricted_register = read_csv("module-catalog/restricted-boundaries/restricted-module-boundary-register.csv")
        check(len(restricted_register) == 21 and
              {x.get("canonical_module_id") for x in restricted_register} == expected_boundary_ids,
              "All restricted/excluded modules must have one explicit non-operational boundary disposition")
        check(all(x.get("operational_design_status") == "NOT_DESIGNED" and
                  x.get("disposition_document") for x in restricted_register),
              "Restricted/excluded disposition records must preserve NOT_DESIGNED and link a boundary document")
        check(all((ROOT / x.get("disposition_document", "")).is_file() for x in restricted_register),
              "A restricted/excluded boundary disposition document is missing")
        check(all(x.get("inputs_outputs_status") == "DRAFT_REVIEW_REQUIRED"
                  and x.get("data_model_status") == "DRAFT_REVIEW_REQUIRED"
                  and x.get("interfaces_status") == "DRAFT_REVIEW_REQUIRED"
                  and x.get("failure_recovery_status") == "DRAFT_REVIEW_REQUIRED"
                  for x in draft_rows),
              "Drafted module design dimensions must remain review-required")
        check({x.get("source_module_id") for x in module_design_register
               if x.get("layer") == "L2" and x.get("implementation_gate") == "RESTRICTED_REDESIGN"
               and x.get("internal_design_status") == "NOT_DESIGNED"} == {"M2-A", "M2-D", "M2-F"},
              "Restricted L2 modules M2-A, M2-D and M2-F must remain without operational internal designs")
        check({x.get("source_module_id") for x in module_design_register
               if x.get("layer") == "L3" and x.get("implementation_gate") == "ALLOWED_WITH_GUARDS"
               and x.get("internal_design_status") == "PROPOSED_INTERNAL_DESIGN_DRAFT"} == {"M3-A", "M3-B", "M3-C", "M3-I", "M3-J"},
              "Guarded M3-A, M3-B, M3-C, M3-I and M3-J must have proposed design drafts")
        check({x.get("source_module_id") for x in module_design_register
               if x.get("layer") == "L3" and x.get("implementation_gate") == "AUTHORIZED_DEFENSIVE_ONLY"
               and x.get("internal_design_status") == "PROPOSED_INTERNAL_DESIGN_DRAFT"} == {"M3-H"},
              "M3-H may only have a bounded authorized-defensive design draft")
        check({x.get("source_module_id") for x in module_design_register
               if x.get("layer") == "L3" and x.get("implementation_gate") == "RESTRICTED_REDESIGN"
               and x.get("internal_design_status") == "NOT_DESIGNED"} == {"M3-D", "M3-E", "M3-F", "M3-G"},
              "Restricted L3 modules M3-D through M3-G must remain source-trace only")
        check(all((ROOT / x.get("internal_design_spec_path", "")).is_file() for x in draft_rows),
              "A module design register path does not resolve to an existing design sheet")
        check(all(x.get("technology_status") == "NOT_SELECTED" for x in module_design_register),
              "Module technology selections must remain NOT_SELECTED until ADR approval")
        check(all(x.get("verification_status") in {"NOT_DEFINED", "NOT_RUN"} for x in module_design_register),
              "Module verification status must remain NOT_RUN/NOT_DEFINED until evidence is recorded")
        check(len(system_interface_register) == 15,
              f"Expected 15 logical system-interface records; found {len(system_interface_register)}")
        check(len({x.get("interface_id") for x in system_interface_register}) == 15,
              "System interface register IDs are not unique")
        check(all(x.get("status") == "PROPOSED_ICD_DRAFT" for x in system_interface_register),
              "System interface records must remain proposed ICD drafts, not approved or implemented interfaces")
        check(all(x.get("protocol_or_transport") == "NOT_SELECTED" for x in system_interface_register),
              "System interface transport must remain NOT_SELECTED")
        for system_id, components, interfaces, expected_components, expected_interfaces in [
            ("KAFIL-SYS-PLT-002", sys_plt_002_components, sys_plt_002_interfaces, 10, 12),
            ("KAFIL-SYS-PLT-003", sys_plt_003_components, sys_plt_003_interfaces, 10, 12),
            ("KAFIL-SYS-DOM-003", sys_dom_003_components, sys_dom_003_interfaces, 12, 12),
            ("KAFIL-SYS-PLT-004", sys_plt_004_components, sys_plt_004_interfaces, 10, 12),
        ]:
            system_record = next((x for x in systems if x.get("systemId") == system_id), {})
            check(system_record.get("detailedDesignStatus") == "PROPOSED_SYSTEM_DEFINITION_DRAFT",
                  f"{system_id} must remain a proposed system-definition draft")
            check(system_record.get("logicalComponentCount") == expected_components and
                  system_record.get("logicalInterfaceCount") == expected_interfaces,
                  f"{system_id} component/interface counts do not match its system catalogue record")
            check(len(components) == expected_components and
                  len({x.get("component_id") for x in components}) == expected_components,
                  f"{system_id} component register count or IDs are invalid")
            check(all(x.get("implementation_status", x.get("status")) == "PROPOSED_LOGICAL_COMPONENT" and
                      x.get("technology_status") == "NOT_SELECTED" and
                      x.get("verification_status") == "NOT_VERIFIED" for x in components),
                  f"{system_id} components must remain logical, unselected and unverified")
            check(len(interfaces) == expected_interfaces and
                  len({x.get("interface_id") for x in interfaces}) == expected_interfaces,
                  f"{system_id} interface register count or IDs are invalid")
            check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" and
                      x.get("protocol_transport") == "NOT_SELECTED" for x in interfaces),
                  f"{system_id} interfaces must remain logical-only and transport-unselected")
            if system_id == "KAFIL-SYS-PLT-004":
                check(all(x.get("status") == "PROPOSED_LOGICAL_COMPONENT" and
                          x.get("technology_status") == "NOT_SELECTED" and
                          x.get("verification_status") == "NOT_VERIFIED" for x in components),
                      "SYS-PLT-004 components must remain proposed, technology-unselected and unverified")
                check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" and
                          x.get("protocol_transport") == "NOT_SELECTED" for x in interfaces),
                      "SYS-PLT-004 interfaces must remain logical-only and technology-unselected")
        plt002 = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-PLT-002"), {})
        plt003 = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-PLT-003"), {})
        plt004 = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-PLT-004"), {})
        check(len(sys_plt_004_components) == 10 and
              len({x.get("component_id") for x in sys_plt_004_components}) == 10,
              "SYS-PLT-004 must contain 10 unique proposed logical components")
        check(len(sys_plt_004_interfaces) == 12 and
              len({x.get("interface_id") for x in sys_plt_004_interfaces}) == 12,
              "SYS-PLT-004 must contain 12 unique logical interfaces")
        check(plt004.get("detailedDesignStatus") == "PROPOSED_SYSTEM_DEFINITION_DRAFT" and
              plt004.get("logicalComponentCount") == 10 and plt004.get("logicalInterfaceCount") == 12,
              "SYS-PLT-004 must remain a proposed 10-component/12-interface logical design draft")
        check(plt004.get("technologyStatus") == "NOT_SELECTED" and
              plt004.get("verificationStatus") == "NOT_VERIFIED",
              "SYS-PLT-004 technology and verification status must remain unselected/unrun")
        check(plt002.get("candidateServices") == ["KAFIL-F0-SVC-07"],
              "SYS-PLT-002 must not claim OPS-02 as an identity/policy authority owner")
        check(plt003.get("candidateServices") == [],
              "SYS-PLT-003 organizational governance authority must not be inferred as an approved microservice")

        check(any(x.get("package") == "KAFIL_Identity_Trust_Architecture" for x in manifest.get("packages", [])),
              "SYS-PLT-002 SysML package is missing from the manifest")
        check(any(x.get("package") == "KAFIL_Governance_Privacy_Assurance_Architecture" for x in manifest.get("packages", [])),
              "SYS-PLT-003 SysML package is missing from the manifest")
        check(any(x.get("package") == "KAFIL_Identity_Governance_Contracts" for x in manifest.get("packages", [])),
              "Identity/Governance contract SysML package is missing from the manifest")
        check(any(x.get("package") == "KAFIL_Identity_Governance_State_Machines" for x in manifest.get("packages", [])),
              "Identity/Governance state machine SysML package is missing from the manifest")
        check(any(x.get("package") == "KAFIL_System_Decomposition" for x in manifest.get("packages", [])),
              "System Decomposition SysML package is missing from the manifest")
        check(any(x.get("package") == "KAFIL_L2_Guarded_Module_Designs" for x in manifest.get("packages", [])),
              "L2 guarded module design SysML package is missing from the manifest")
        l2_service_package = next((x for x in manifest.get("packages", []) if x.get("package") == "KAFIL_L2_Service_Realization"), None)
        check(l2_service_package is not None and
              l2_service_package.get("path") == "sysml/04-application/02_L2_Service_Realization.sysml" and
              set(l2_service_package.get("dependsOn", [])) == {"KAFIL_Application_Architecture", "KAFIL_L2_Guarded_Module_Designs", "KAFIL_Data_Contracts"},
              "L2 service realization package is missing or has invalid dependencies in the SysML manifest")
        check((ROOT / "sysml/04-application/02_L2_Service_Realization.sysml").is_file(),
              "L2 service realization SysML file is missing")
        check(any(x.get("package") == "KAFIL_L1_Guarded_Module_Designs" for x in manifest.get("packages", [])),
              "L1 guarded module design SysML package is missing from the manifest")
        for package_name, package_path in [
            ("KAFIL_KNW_Analysis_Contracts", "sysml/05-interfaces/06_KNW_Analysis_Contracts.sysml"),
            ("KAFIL_Knowledge_Analysis_Architecture", "sysml/02-structure/10_Knowledge_Analysis_Architecture.sysml"),
            ("KAFIL_KNW_01_Service_Realization", "sysml/04-application/03_KNW_01_Service_Realization.sysml"),
            ("KAFIL_KNW_Analysis_State_Machines", "sysml/06-behavior/04_KNW_Analysis_State_Machines.sysml"),
            ("KAFIL_KNW_Outbox_Dispatch_State_Machines", "sysml/06-behavior/06_KNW_Outbox_Dispatch_State_Machines.sysml"),
            ("KAFIL_KNW_01_Requirements", "sysml/03-requirements/04_KNW_01_Requirements.sysml"),
            ("KAFIL_KNW_01_Verification_Architecture", "sysml/07-verification/03_KNW_01_Verification_Cases.sysml"),
        ]:
            entry = next((x for x in manifest.get("packages", []) if x.get("package") == package_name), None)
            check(entry is not None and entry.get("path") == package_path,
                  f"{package_name} package is missing or has incorrect path in the SysML manifest")
            check((ROOT / package_path).is_file(), f"{package_path} is missing")
        check(any(x.get("package") == "KAFIL_Source_Acquisition_Architecture" for x in manifest.get("packages", [])),
              "SYS-DOM-001 SysML structure package is missing from the manifest")
        check(manifest.get("parserValidationStatus") in {"NOT_PARSER_VALIDATED", "PARSER_PASSED_NOT_ENGINEERING_ACCEPTED"},
              "Current SysML manifest must be parser-pending or carry evidence for every registered package")
        package_names = {x.get("package") for x in manifest.get("packages", [])}
        external_sysml_dependencies = {"VerificationCases library"}
        unresolved_manifest_dependencies = sorted({
            dependency
            for package in manifest.get("packages", [])
            for dependency in package.get("dependsOn", [])
            if dependency not in package_names and dependency not in external_sysml_dependencies
        })
        check(not unresolved_manifest_dependencies,
              "SysML manifest contains unresolved package dependencies: " +
              ", ".join(unresolved_manifest_dependencies))
        total_component_records = total_interface_records = 0
        for system in systems:
            component_path = system.get("componentRegister")
            interface_path = system.get("interfaceRegister")
            check(bool(component_path) and bool(interface_path),
                  f"{system.get('systemId')} must reference component and interface registers")
            if not component_path or not interface_path:
                continue
            check((ROOT / component_path).is_file() and (ROOT / interface_path).is_file(),
                  f"{system.get('systemId')} component/interface register path does not resolve")
            components = read_csv(component_path)
            interfaces = read_csv(interface_path)
            total_component_records += len(components)
            total_interface_records += len(interfaces)
            check(len(components) == system.get("logicalComponentCount"),
                  f"{system.get('systemId')} component count does not match system decomposition")
            check(len(interfaces) == system.get("logicalInterfaceCount"),
                  f"{system.get('systemId')} interface count does not match system decomposition")
            component_ids = [x.get("component_id") for x in components]
            interface_ids = [x.get("interface_id") for x in interfaces]
            check(len(component_ids) == len(set(component_ids)) and all(component_ids),
                  f"{system.get('systemId')} component IDs must be non-empty and unique")
            check(len(interface_ids) == len(set(interface_ids)) and all(interface_ids),
                  f"{system.get('systemId')} interface IDs must be non-empty and unique")
            check(all((x.get("implementation_status") or x.get("status")) == "PROPOSED_LOGICAL_COMPONENT"
                      for x in components),
                  f"{system.get('systemId')} components must remain logical proposals")
            check(all(x.get("technology_status") == "NOT_SELECTED" for x in components),
                  f"{system.get('systemId')} component technology must remain NOT_SELECTED")
            check(all(x.get("verification_status") == "NOT_VERIFIED" for x in components),
                  f"{system.get('systemId')} components must remain NOT_VERIFIED")
            check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" for x in interfaces),
                  f"{system.get('systemId')} interfaces must remain LOGICAL_ONLY_NOT_DESIGNED")
            check(all((x.get("protocol_transport") or x.get("protocol_or_transport")) == "NOT_SELECTED"
                      for x in interfaces),
                  f"{system.get('systemId')} interface transport must remain NOT_SELECTED")
        check(len(systems) == 15 and total_component_records == 139 and total_interface_records == 157,
              "All 15 systems must have 134 logical component and 152 logical interface records in total")
        detailed = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-DOM-001"), {})
        check(detailed.get("detailedDesignStatus") == "PROPOSED_SYSTEM_DEFINITION_DRAFT",
              "SYS-DOM-001 must remain a proposed system-definition draft")
        check(detailed.get("logicalComponentCount") == 11 and detailed.get("logicalInterfaceCount") == 12,
              "SYS-DOM-001 component/interface counts do not match its system catalogue record")
        check(len(sys_dom_001_components) == 11,
              f"Expected 11 SYS-DOM-001 component records; found {len(sys_dom_001_components)}")
        check(len({x.get("component_id") for x in sys_dom_001_components}) == 11,
              "SYS-DOM-001 component IDs are not unique")
        check(all(x.get("implementation_status") == "PROPOSED_LOGICAL_COMPONENT" for x in sys_dom_001_components),
              "SYS-DOM-001 components must remain logical proposals")
        check(all(x.get("technology_status") == "NOT_SELECTED" for x in sys_dom_001_components),
              "SYS-DOM-001 technology must remain NOT_SELECTED")
        check(all(x.get("verification_status") == "NOT_VERIFIED" for x in sys_dom_001_components),
              "SYS-DOM-001 components must remain NOT_VERIFIED")
        check(len(sys_dom_001_interfaces) == 12,
              f"Expected 12 SYS-DOM-001 logical interface records; found {len(sys_dom_001_interfaces)}")
        check(len({x.get("interface_id") for x in sys_dom_001_interfaces}) == 12,
              "SYS-DOM-001 interface IDs are not unique")
        check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" for x in sys_dom_001_interfaces),
              "SYS-DOM-001 interface records must remain logical and not fully designed")
        check(all(x.get("protocol_transport") == "NOT_SELECTED" for x in sys_dom_001_interfaces),
              "SYS-DOM-001 physical interface transports must remain NOT_SELECTED")
        print(f"PASS system decomposition: {len(systems)} proposed systems; {len(module_system_allocation)} module allocations; 48 gated module design drafts; 21 restricted/excluded boundary dispositions; {total_component_records} components; {total_interface_records} interfaces; {len(system_interface_register)} system-level interfaces")
        print(f"PASS SYS-DOM-001: {len(sys_dom_001_components)} proposed logical components; {len(sys_dom_001_interfaces)} logical interfaces; technology NOT_SELECTED")
        print(f"PASS SYS-DOM-003: {len(sys_dom_003_components)} proposed logical components; {len(sys_dom_003_interfaces)} logical interfaces; technology NOT_SELECTED")

    # Edge technology architecture: candidate-only decision and allocation controls.
    if system_decomposition:
        edge_system = next((x for x in system_decomposition.get("systems", [])
                            if x.get("systemId") == "KAFIL-SYS-EDG-002"), {})
        check(edge_system.get("technologyArchitectureStatus") == "PROPOSED_REFERENCE_NO_SELECTION",
              "Edge technology architecture must remain a proposed reference with no selection")
        check(edge_system.get("technologySelectionStatus") == "NOT_SELECTED",
              "Edge technology selection must remain NOT_SELECTED")
        check(edge_system.get("siteQualificationStatus") == "NOT_QUALIFIED",
              "Edge site qualification must remain NOT_QUALIFIED")
        check(edge_system.get("technologyDecisionCount") == 22,
              "Edge system catalogue must record 22 technology decision candidates")
        check(edge_system.get("siteProfileCount") == 5,
              "Edge system catalogue must record five candidate site profiles")
        check(edge_system.get("mappedLogicalEdgeComponentCount") == 14,
              "Edge system catalogue must map 14 logical Edge components")
        check(len(edge_technology_decisions) == 22,
              f"Expected 22 Edge technology decision rows; found {len(edge_technology_decisions)}")
        edge_decision_ids = [x.get("decision_id") for x in edge_technology_decisions]
        check(len(set(edge_decision_ids)) == 22, "Edge technology decision IDs are not unique")
        check(all(x.get("decision_status") == "CANDIDATE_NOT_SELECTED" for x in edge_technology_decisions),
              "All Edge technology decisions must remain CANDIDATE_NOT_SELECTED")
        check(all(x.get("evidence_status") not in {"SELECTED", "QUALIFIED", "VERIFIED"} for x in edge_technology_decisions),
              "Edge technology evidence must not imply selection or qualification")
        check(len(edge_profile_technology) == 5,
              f"Expected five Edge site profile technology rows; found {len(edge_profile_technology)}")
        check(len({x.get("profile_id") for x in edge_profile_technology}) == 5,
              "Edge site profile IDs are not unique")
        check(all(x.get("selection_status") == "CANDIDATE_PROFILE_NOT_QUALIFIED" for x in edge_profile_technology),
              "Every Edge profile must remain unqualified")
        check(len(edge_component_technology) == 14,
              f"Expected 14 Edge component technology mappings; found {len(edge_component_technology)}")
        expected_edge_components = {f"EDGE-C{x:02d}" for x in range(1, 15)}
        check({x.get("edge_component_id") for x in edge_component_technology} == expected_edge_components,
              "Edge component technology mapping must cover EDGE-C01 through EDGE-C14 exactly")
        check(all(x.get("technology_selection_status") == "NOT_SELECTED" for x in edge_component_technology),
              "Edge component technology selections must remain NOT_SELECTED")
        check(all(x.get("verification_status") == "NOT_VERIFIED" for x in edge_component_technology),
              "Edge component mappings must remain NOT_VERIFIED")
        check(any(x.get("package") == "KAFIL_Edge_Technology_Architecture" for x in manifest.get("packages", [])),
              "Edge technology SysML package missing from manifest")
        check(manifest.get("parserValidationStatus") in {"NOT_PARSER_VALIDATED", "PARSER_PASSED_NOT_ENGINEERING_ACCEPTED"},
              "Edge package parser status must match the pinned 39-package parser result")
        tech_doc = read_text("docs/08-deployment-infrastructure/16-edge-technology-architecture.md")
        check("NO PRODUCT OR HARDWARE SELECTED" in tech_doc,
              "Edge technology document must explicitly state no product/hardware selected")
        check((ROOT / "docs/diagrams/23-edge-technology-stack.mmd").is_file(),
              "DGM-023 Edge technology stack diagram is missing")
        print(f"PASS Edge technology reference: {len(edge_technology_decisions)} unselected candidates; {len(edge_profile_technology)} unqualified profiles; {len(edge_component_technology)} logical component mappings")

    # F0 source preservation, ownership and proposed internal architecture.
    if f0_architecture:
        check(f0_architecture.get("systemId") == "KAFIL-SYS-PLT-001",
              "F0 architecture must belong to SYS-PLT-001")
        check(f0_architecture.get("invariant", "").find("not L8") >= 0,
              "F0 must remain horizontal and must not become L8")
        counts = f0_architecture.get("sourceCounts", {})
        check(counts == {"legacyTwoComponentVariant": 2, "unnamedEnginesPlusLedger": 7, "engineeringCapabilityCandidates": 8},
              "F0 source variant counts must remain 2 / 7 / 8")
        variants = f0_architecture.get("sourceVariantsPreserved", [])
        check({x.get("variantId") for x in variants} == {"F0-ARCH-2", "F0-ENGINES-PLUS-LEDGER", "F0-CANDIDATE-CAPABILITIES"},
              "F0 source variants are not all preserved")
        engines = next((x for x in variants if x.get("variantId") == "F0-ENGINES-PLUS-LEDGER"), {})
        handles = engines.get("recoveryHandles", [])
        check(sum(1 for x in handles if x.startswith("UNRECOVERED-ENGINE-")) == 6,
              "Exactly six unnamed F0 engines must remain represented by recovery placeholders")
        check(len(f0_components) == 6,
              f"Expected six proposed F0 logical components; found {len(f0_components)}")
        f0_component_ids = [x.get("component_id") for x in f0_components]
        check(set(f0_component_ids) == {f"F0-C0{i}" for i in range(1,7)},
              "F0 component register must cover F0-C01 through F0-C06 exactly")
        check(all(x.get("status") == "PROPOSED_LOGICAL_COMPONENT" for x in f0_components),
              "F0 components must remain proposed logical elements")
        check(all(x.get("technology_status") == "NOT_SELECTED" for x in f0_components),
              "F0 technology choices must remain NOT_SELECTED")
        check(len(f0_interfaces) == 12,
              f"Expected 12 logical F0 interfaces; found {len(f0_interfaces)}")
        check(len({x.get("interface_id") for x in f0_interfaces}) == 12,
              "F0 interface IDs are not unique")
        check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" for x in f0_interfaces),
              "F0 interfaces must remain logical-only and not fully designed")
        check(len(f0_source_crosswalk) == 17,
              f"Expected 17 F0 source/capability crosswalk records; found {len(f0_source_crosswalk)}")
        check(sum(1 for x in f0_source_crosswalk if x.get("source_variant_id") == "F0-ENGINES-PLUS-LEDGER" and x.get("source_element_id_or_recovery_handle", "").startswith("UNRECOVERED-ENGINE-")) == 6,
              "All six unnamed F0 engines must remain unresolved and separately visible")
        check(sum(1 for x in f0_source_crosswalk if x.get("source_variant_id") == "F0-CANDIDATE-CAPABILITIES") == 8,
              "All eight F0 engineering capability candidates must be crosswalked")
        check(f0_architecture.get("ESVDisposition", {}).get("currentDisposition") == "NO_ACTIVE_ESV_PRODUCER_OR_F0_OWNED_ESV_STORE",
              "F0 must not claim an active ESV producer/store before ADR-003")
        esv_disposition = f0_architecture.get("ESVDisposition", {})
        check(esv_disposition.get("candidateProducer") == "UNASSIGNED_NO_APPROVED_PRODUCER" and
              esv_disposition.get("candidateProducerGate") == "NONE_APPROVED" and
              esv_disposition.get("ownerStatus") == "UNASSIGNED_PENDING_ADR_003",
              "ESV owner and producer must remain unassigned; restricted FUS-01 cannot be nominated")
        ddd_esv = ownership_reconciliation.get("dataProducts", [{}])[0]
        check(ddd_esv.get("producerCandidate") == "UNASSIGNED_NO_APPROVED_PRODUCER" and
              ddd_esv.get("ownerCandidate") == "UNASSIGNED",
              "DDD ESV product must not retain FUS-01 or any unapproved producer/owner")
        ev = f0_architecture.get("eventSemantics", {}).get("eventCoverageCurrent", {})
        check(ev == {"candidateProducedEventNames": 30, "mappedToAsyncApi": 8, "notMapped": 22, "asyncApiDomainMessagesWithoutProducerMapping": 5},
              "F0 event coverage gap counts differ from the controlled event-gap register")
        f0system = next((x for x in system_decomposition.get("systems", []) if x.get("systemId") == "KAFIL-SYS-PLT-001"), {})
        check(f0system.get("detailedDesignStatus") == "PROPOSED_SYSTEM_DEFINITION_DRAFT",
              "F0 detailed system design must remain a proposal")
        check(f0system.get("logicalComponentCount") == 6 and f0system.get("logicalInterfaceCount") == 12,
              "F0 system catalogue component/interface counts do not match")
        check(any(x.get("package") == "KAFIL_Common_Data_Fabric_Architecture" for x in manifest.get("packages", [])),
              "F0 SysML package is missing from the manifest")
        check(manifest.get("parserValidationStatus") in {"NOT_PARSER_VALIDATED", "PARSER_PASSED_NOT_ENGINEERING_ACCEPTED"},
              "F0 package parser status must match the pinned 39-package parser result")
        print(f"PASS F0: 3 source variants (2/7/8); {len(f0_components)} proposed components; {len(f0_interfaces)} logical interfaces; {len(f0_source_crosswalk)} source crosswalk rows")

    # KNW-01 requirements, verification and event-contract inventory.
    if knw_requirements and knw_verification:
        knw_req_ids = {row.get("requirement_id") for row in knw_requirements}
        knw_test_ids = {row.get("test_id") for row in knw_verification}
        check(len(knw_requirements) == 16 and len(knw_req_ids) == 16,
              "KNW-01 must define 16 unique proposed engineering requirements")
        check(len(knw_verification) == 28 and len(knw_test_ids) == 28,
              "KNW-01 must define 28 unique verification cases")
        check({row.get("requirement_id") for row in knw_verification} <= knw_req_ids,
              "KNW-01 verification matrix references an unknown requirement")
        check(all(row.get("status") == "NOT_RUN" for row in knw_verification),
              "KNW-01 verification cases must remain NOT_RUN until evidence exists")
        check(all(row.get("status") == "PROPOSED" and row.get("provenance") == "ENGINEERING_DERIVED" for row in knw_requirements),
              "KNW-01 requirements must remain proposed and engineering-derived")
    if knw_event_contracts:
        inbound = knw_event_contracts.get("inbound", [])
        outbound = knw_event_contracts.get("outbound", [])
        check(len(inbound) == 1 and inbound[0].get("eventType") == "EvidencePackagePublished"
              and inbound[0].get("producer") == "KAFIL-SVC-FUS-05",
              "KNW-01 must consume only the FUS-05 EvidencePackagePublished logical event")
        check(len(outbound) == 1 and outbound[0].get("eventType") == "AnalysisPackagePublished"
              and outbound[0].get("producer") == "KAFIL-SVC-KNW-01",
              "KNW-01 must define exactly one AnalysisPackagePublished output event")
        check("No autonomous analysis" in inbound[0].get("trigger", ""),
              "EvidencePackagePublished must not autonomously trigger analysis")
        check(any("human approval" in x.lower() for x in outbound[0].get("preconditions", [])),
              "AnalysisPackagePublished requires human approval")
        check(knw_event_contracts.get("status") == "DRAFT_LOGICAL_CONTRACTS_NOT_PROVISIONED",
              "KNW-01 event contracts must remain logical and unprovisioned")

    # Candidate microservice decomposition.
    crosswalk = read_csv("module-catalog/module-to-service-crosswalk.csv")
    if service_catalog:
        services = service_catalog.get("services", [])
        check(len(services) == 38, f"Expected 38 candidate service families; found {len(services)}")
        check(service_catalog.get("sourceModules") == 69, "Service catalogue source module count must be 69")
        check(service_catalog.get("mappedSourceModuleCount") == 68, "Expected 68 mapped source modules")
        check(len(service_catalog.get("excludedFromOperationalImplementation", [])) == 1,
              "Expected one explicitly excluded source module")
        check(len(service_catalog.get("f0Capabilities", [])) == 8, "Expected 8 F0 candidates")
        check(len(crosswalk) == 69, f"Expected 69 crosswalk rows; found {len(crosswalk)}")
        statuses = [row.get("mapping_status") for row in crosswalk]
        mapped_rows = [row for row in crosswalk if row.get("mapping_status") == "CANDIDATE"]
        excluded_rows = [row for row in crosswalk if row.get("mapping_status") == "SOURCE_RETAINED_NOT_IMPLEMENTED"]
        candidate_ids = {service.get("candidateServiceId") for service in services}
        referenced_ids = {row.get("candidate_service_id") for row in mapped_rows}
        check(len(mapped_rows) == 68, f"Expected 68 mapped modules; found {len(mapped_rows)}")
        check(len(excluded_rows) == 1, f"Expected 1 source-only module; found {len(excluded_rows)}")
        check(referenced_ids == candidate_ids, "Crosswalk and candidate service catalogue IDs do not match")
        check(all(row.get("candidate_service_id") == "EXCLUDED-OPERATIONAL-SCOPE" for row in excluded_rows),
              "The excluded module must be explicitly marked as source-only")
        check(all(row.get("canonical_module_id") for row in crosswalk),
              "A crosswalk row is missing canonical module identity")
        print(f"PASS service decomposition: {len(services)} candidates; {len(crosswalk)} crosswalk rows")

    # Candidate service operating profiles and dependency resolution.
    if service_profiles and service_catalog:
        profiles = service_profiles.get("services", [])
        f0_profiles = service_profiles.get("f0Capabilities", [])
        known_ids = {x.get("serviceId") for x in profiles + f0_profiles}
        check(len(profiles) == 38, f"Expected 38 service operating profiles; found {len(profiles)}")
        check(len(f0_profiles) == 8, f"Expected 8 F0 operating profiles; found {len(f0_profiles)}")
        check(service_profiles.get("counts", {}).get("mappedModules") == 68,
              "Service operating profile must state 68 mapped modules")
        unresolved = [
            (service.get("serviceId"), dependency)
            for service in profiles
            for dependency in service.get("candidateDependencies", [])
            if dependency not in known_ids
        ]
        check(not unresolved, f"Unresolved candidate service dependencies: {unresolved}")
        check(all(service.get("serviceOwner") == "TBD" for service in profiles),
              "Candidate service owner must remain TBD until organizational assignment")
        check(len(service_slo_rows) == 38, f"Expected 38 service SLO rows; found {len(service_slo_rows)}")
        check(all(row.get("evidence_status") == "NOT_MEASURED" and row.get("approval_status") == "NOT_APPROVED" for row in service_slo_rows),
              "Service SLOs must remain unmeasured and unapproved until evidence exists")
        check(len(service_gate_conformance) == 38,
              f"Expected 38 service/module gate conformance rows; found {len(service_gate_conformance)}")
        conformance_ids = {row.get("candidate_service_id") for row in service_gate_conformance}
        check(conformance_ids == candidate_ids,
              "Service/module gate conformance register does not match the candidate service catalogue")
        conformance_counts = {}
        for row in service_gate_conformance:
            status = row.get("conformance_status")
            conformance_counts[status] = conformance_counts.get(status, 0) + 1
        expected_conformance_counts = {
            "MIXED_MODULE_GATES": 0,
            "RESTRICTED_SOURCE_TRACE_ONLY": 8,
            "HOMOGENEOUS_GATE_MATCH": 28,
            "SERVICE_GATE_ADDS_CONTROL": 2,
            "SERVICE_GATE_WEAKENING_OR_UNRESOLVED": 0,
        }
        for status in expected_conformance_counts:
            conformance_counts.setdefault(status, 0)
        check(conformance_counts == expected_conformance_counts,
              f"Unexpected service/module gate conformance counts: {conformance_counts}")
        add_control_rows = [row for row in service_gate_conformance
                            if row.get("conformance_status") == "SERVICE_GATE_ADDS_CONTROL"]
        check({row.get("candidate_service_id") for row in add_control_rows} ==
              {"KAFIL-SVC-DEC-01", "KAFIL-SVC-SIM-05"} and
              all(row.get("gate_combination_rule") == "SERVICE_ADDS_DOCUMENTED_RESTRICTION"
                  and bool(row.get("service_level_controls")) for row in add_control_rows),
              "Stricter service-level gate differences must have explicit, approved control deltas")
        check(not any(row.get("conformance_status") == "SERVICE_GATE_WEAKENING_OR_UNRESOLVED"
                      for row in service_gate_conformance),
              "A service gate may not weaken or leave unresolved any source-module gate")

        check(len(service_dependency_rows) == 38 and
              {row.get("service_id") for row in service_dependency_rows} == candidate_ids,
              "Service dependency matrix must have exactly one row for each of the 38 candidates")
        crosswalk_by_source = {row.get("source_module_id"): row for row in crosswalk}
        expected_fus_mapping = {
            "M2": "KAFIL-SVC-FUS-06",
            "M2-E": "KAFIL-SVC-FUS-06",
            "M2-C": "KAFIL-SVC-FUS-07",
            "M2-A": "KAFIL-SVC-FUS-02",
            "M2-F": "KAFIL-SVC-FUS-02",
            "M2-D": "KAFIL-SVC-FUS-01",
        }
        check(all(crosswalk_by_source.get(module, {}).get("candidate_service_id") == service
                  for module, service in expected_fus_mapping.items()),
              "FUS source-module to candidate-service mapping is inconsistent")
        profile_by_id_for_fus = {x.get("serviceId"): x for x in profiles}
        for service_id in ("KAFIL-SVC-FUS-01", "KAFIL-SVC-FUS-02"):
            profile = profile_by_id_for_fus.get(service_id, {})
            check(profile.get("boundaryDisposition") == "SOURCE_TRACE_ONLY_NOT_DEPLOYABLE"
                  and not profile.get("aggregateRoots")
                  and not profile.get("ownedDataProducts")
                  and not profile.get("consumedLogicalEvents")
                  and not profile.get("candidateDependencies"),
                  f"{service_id} must remain a restricted source-trace placeholder")
        for service_id in ("KAFIL-SVC-FUS-05", "KAFIL-SVC-KNW-01"):
            profile = profile_by_id_for_fus.get(service_id, {})
            check("EntitySnapshotPublished" not in profile.get("consumedLogicalEvents", [])
                  and "KAFIL-SVC-FUS-01" not in profile.get("candidateDependencies", []),
                  f"{service_id} must not consume the restricted FUS-01 EntitySnapshotPublished candidate")
        fus05 = profile_by_id_for_fus.get("KAFIL-SVC-FUS-05", {})
        check("GraphProjectionPublished" in fus05.get("consumedLogicalEvents", [])
              and "KAFIL-SVC-FUS-06" in fus05.get("candidateDependencies", []),
              "FUS-05 must reference only the proposed FUS-06 graph projection path")

        print(f"PASS service profiles: {len(profiles)} candidate services; {len(f0_profiles)} F0 capabilities; dependencies resolved; {len(service_slo_rows)} SLO placeholders")

    # Enriched module catalogue.
    if enriched:
        rows = enriched.get("modules", [])
        with_detail = sum(1 for m in rows if m.get("interfaceDetail") is not None)
        without_detail = len(rows) - with_detail
        conflicts = sum(1 for m in rows if m.get("sourceConflictFields"))
        check(len(rows) == 69, f"Expected 69 enriched module rows; found {len(rows)}")
        check(with_detail == 42, f"Expected 42 input/output detail records; found {with_detail}")
        check(without_detail == 27, f"Expected 27 modules without input/output detail; found {without_detail}")
        check(conflicts == 42, f"Expected 42 source discrepancy rows; found {conflicts}")
        print(f"PASS enriched catalogue: {with_detail} detailed; {without_detail} missing I/O; {conflicts} conflicts")

    # Diagram atlas.
    if atlas:
        diagrams = atlas.get("diagrams", [])
        ids = [d.get("id") for d in diagrams]
        categories = atlas.get("categorySummary", [])
        check(len(diagrams) == 133, f"Expected 133 diagram records; found {len(diagrams)}")
        check(len(set(ids)) == 133, "Diagram IDs are not unique")
        check(len(categories) == 15, f"Expected 15 diagram categories; found {len(categories)}")
        check(all(x in ids for x in ["BR5", "DM1", "DM2", "DM3", "DM4"]),
              "Expected BR5 and DM1–DM4 atlas specifications")
        print(f"PASS diagram atlas: {len(diagrams)} diagrams in {len(categories)} categories")

    # Source requirement completeness is not to be overstated.
    if source_req:
        claim = source_req.get("sourceClaim", {})
        explicit = source_req.get("explicitRequirementsFoundInLegacySysmlData", [])
        check(claim.get("totalRequirements") == 90, "Source 90-requirement claim not preserved")
        check(claim.get("informationRequirements") + claim.get("operationalRequirements") == 90,
              "Source requirement group arithmetic is inconsistent")
        check(len(explicit) == 8, f"Expected 8 explicit legacy requirement examples; found {len(explicit)}")
        check(claim.get("status") == "SOURCE_CLAIM_NOT_INDEPENDENTLY_VERIFIED",
              "Source requirement total must remain marked unverified")

    # Requirement and verification traceability.
    req_csv = read_csv("traceability/requirements-to-architecture.csv")
    vv_csv = read_csv("traceability/verification-requirements.csv")
    req_sysml = read_text("sysml/03-requirements/01_System_Requirements.sysml")
    derived_req_sysml = read_text("sysml/03-requirements/02_Derived_Architecture_Requirements.sysml")
    edge_req_sysml = read_text("sysml/03-requirements/03_Edge_Requirements.sysml")
    req_defs = re.findall(r"requirement\s+def\s+<['\"]([^'\"]+)['\"]>", req_sysml)
    check(len(req_defs) == 17, f"Expected 17 SysML requirement definitions; found {len(req_defs)}")
    check(len(re.findall(r"requirement\s+def\s+", derived_req_sysml)) == 52,
          "Expected 52 SysML derived architecture requirement definitions")
    check(len(req_csv) == 17, f"Expected 17 requirement architecture trace rows; found {len(req_csv)}")
    check(len(vv_csv) == 17, f"Expected 17 verification trace rows; found {len(vv_csv)}")
    check(set(req_defs) == {row.get("requirement_id") for row in req_csv},
          "Requirement IDs in SysML and architecture traceability do not match")
    print(f"PASS requirements: {len(req_defs)} defined and allocated to architecture and verification")

    derived_ids = {row.get("derived_requirement_id") for row in derived_requirements}
    derived_trace_ids = {row.get("derived_requirement_id") for row in derived_verification}
    derived_model_ids = set(re.findall(r"requirement\s+def\s+<'([^']+)'>", derived_req_sysml))
    check(len(derived_requirements) == 52, f"Expected 52 derived architecture requirements; found {len(derived_requirements)}")
    check(len(derived_verification) == 52, f"Expected 52 derived verification allocations; found {len(derived_verification)}")
    check(derived_ids == derived_trace_ids == derived_model_ids,
          "Derived requirement CSV, verification trace and SysML IDs do not match")
    check(len(derived_ids) == len(derived_requirements) == 52 and
          len(derived_trace_ids) == len(derived_verification) == 52 and
          len(derived_model_ids) == 52,
          "Derived architecture requirement IDs and verification IDs must be unique")
    check(len({row.get("verification_case") for row in derived_verification}) == 52,
          "Derived architecture verification identifiers must be unique")
    check(all(row.get("provenance") == "ENGINEERING_DERIVED" and row.get("status") == "PROPOSED" for row in derived_requirements),
          "Derived requirements must remain explicitly proposed and engineering-derived")

    edge_requirement_ids = {row.get("derived_requirement_id") for row in edge_requirements}
    edge_verification_ids = {row.get("derived_requirement_id") for row in edge_verification}
    edge_model_ids = set(re.findall(r"requirement\s+def\s+<'([^']+)'>", edge_req_sysml))
    check(len(edge_requirements) == 16, f"Expected 16 Edge derived requirements; found {len(edge_requirements)}")
    check(len(edge_verification) == 16, f"Expected 16 Edge verification allocations; found {len(edge_verification)}")
    check(edge_requirement_ids == edge_verification_ids == edge_model_ids,
          "Edge requirement CSV, verification trace and SysML IDs do not match")
    check(all(row.get("provenance") == "ENGINEERING_DERIVED" and row.get("status") == "PROPOSED" for row in edge_requirements),
          "Edge requirements must remain proposed and engineering-derived")
    check(len(digital_thread) == 85, f"Expected 85 digital thread requirement rows; found {len(digital_thread)}")
    check(len({row.get("requirement_id") for row in digital_thread}) == 85,
          "Digital thread requirement identifiers must be unique across system, general-derived and Edge rows")
    if sys_dom_004_requirements and sys_dom_004_verification:
        dec_req_ids = {row.get("requirement_id") for row in sys_dom_004_requirements}
        dec_ver_req_ids = {row.get("requirement_id") for row in sys_dom_004_verification}
        check(len(sys_dom_004_requirements) == 12 and len(dec_req_ids) == 12,
              "Decision Support must define 12 unique proposed engineering requirements")
        check(len(sys_dom_004_verification) == 18 and dec_ver_req_ids == dec_req_ids and
              all(row.get("status") == "NOT_RUN" for row in sys_dom_004_verification),
              "Decision Support verification must cover all 12 requirements with 18 NOT_RUN verification cases")
    all_known_requirement_rows = (
        req_csv + derived_requirements + edge_requirements +
        knw_requirements + sys_dom_004_requirements
    )
    all_known_requirement_ids = [
        row.get("requirement_id") or row.get("derived_requirement_id")
        for row in all_known_requirement_rows
    ]
    check(len(all_known_requirement_rows) == 113 and len(set(all_known_requirement_ids)) == 113,
          "The 113 known requirements across system, general, Edge, KNW-01 and Decision Support must have globally unique IDs")
    allocation_ids = [row.get("requirement_id") for row in requirement_system_allocation_review]
    allocation_family_counts = {}
    for row in requirement_system_allocation_review:
        family = row.get("requirement_family")
        allocation_family_counts[family] = allocation_family_counts.get(family, 0) + 1
    expected_allocation_families = {
        "SYSTEM": 17,
        "DERIVED_GENERAL": 52,
        "EDGE": 16,
        "KNW-01": 16,
        "DECISION_SUPPORT": 12,
    }
    check(len(requirement_system_allocation_review) == 113 and
          len(allocation_ids) == 113 and len(set(allocation_ids)) == 113,
          "Requirement-to-system allocation review must contain 113 globally unique requirement IDs")
    check(allocation_family_counts == expected_allocation_families and
          set(allocation_ids) == set(all_known_requirement_ids),
          "Requirement allocation matrix families and IDs must match all 113 authoritative requirement records")
    check(all(row.get("verification_reference_ids") and
              int(row.get("verification_item_count", "0")) >= 1
              for row in requirement_system_allocation_review),
          "Every requirement allocation row must carry at least one verification reference")
    check(all(row.get("verification_execution_status") == "NOT_RUN"
              for row in requirement_system_allocation_review),
          "Requirement allocation review must not imply that planned verification has been executed")
    check(sum(1 for row in requirement_system_allocation_review
              if row.get("allocation_status") == "CROSS_SYSTEM_BASELINE_ALLOCATION_REQUIRED") == 17 and
          sum(1 for row in requirement_system_allocation_review
              if row.get("allocation_status") == "NO_EXPLICIT_SYSTEM_ALLOCATION_REQUIRES_REVIEW") == 16,
          "Unallocated system-level and derived requirements must remain explicitly open")
    print("PASS requirement allocation review: 113/113 unique; 5 families; all verification references linked; 0 executed")
    check(len(edge_tests) == 30, f"Expected 30 Edge verification test cases; found {len(edge_tests)}")
    check(len(edge_fmea) == 18, f"Expected 18 Edge FMEA records; found {len(edge_fmea)}")
    if edge_service_allocation:
        check(edge_service_allocation.get("sourceServiceCount") == 38, "Edge allocation must cover 32 candidate services")
        check(len(edge_service_allocation.get("edgeServiceProfiles", [])) == 38, "Edge service allocation profile count mismatch")
        check(len(edge_service_allocation.get("f0Capabilities", [])) == 8, "Edge allocation must define 8 F0 capability treatments")

    # SysML model package and structural inventory checks.
    sysml_paths = [
        "sysml/00-core/00_KAFIL_Core.sysml",
        "sysml/01-context/01_System_Context.sysml",
        "sysml/02-structure/01_Functional_Architecture.sysml",
        "sysml/02-structure/07_Identity_Trust_Architecture.sysml",
        "sysml/02-structure/08_Governance_Privacy_Assurance_Architecture.sysml",
        "sysml/02-structure/10_Knowledge_Analysis_Architecture.sysml",
        "sysml/02-structure/11_L3_Governed_Module_Designs.sysml",
        "sysml/02-structure/12_L4_Decision_Support_Architecture.sysml",
        "sysml/02-structure/13_L5_Planning_Resilience_Architecture.sysml",
        "sysml/02-structure/14_L6_Simulation_Digital_Twin_Architecture.sysml",
        "sysml/02-structure/15_L7_Workflow_Accountable_Coordination_Architecture.sysml",
        "sysml/02-structure/16_PLT005_Integration_API_Mediation_Architecture.sysml",
        "sysml/02-structure/17_PLT006_Runtime_Service_Operations_Architecture.sysml",
        "sysml/02-structure/18_EDG001_Central_Edge_Fleet_Release_Architecture.sysml",
        "sysml/02-structure/19_EDG002_Federated_Edge_Site_Execution_Architecture.sysml",
        "sysml/03-requirements/01_System_Requirements.sysml",
        "sysml/03-requirements/02_Derived_Architecture_Requirements.sysml",
        "sysml/03-requirements/04_KNW_01_Requirements.sysml",
        "sysml/04-application/01_Candidate_Service_Architecture.sysml",
        "sysml/04-application/02_L2_Service_Realization.sysml",
        "sysml/04-application/03_KNW_01_Service_Realization.sysml",
        "sysml/05-interfaces/01_Canonical_Data_Contracts.sysml",
        "sysml/05-interfaces/02_Domain_Model.sysml",
        "sysml/05-interfaces/03_Data_Persistence_Architecture.sysml",
        "sysml/05-interfaces/04_Identity_Governance_Contracts.sysml",
        "sysml/05-interfaces/06_KNW_Analysis_Contracts.sysml",
        "sysml/06-behavior/01_Governed_Workflow_State_Machines.sysml",
        "sysml/06-behavior/02_Identity_Governance_State_Machines.sysml",
        "sysml/06-behavior/04_KNW_Analysis_State_Machines.sysml",
        "sysml/07-verification/01_Verification_Cases.sysml",
        "sysml/08-deployment/01_OnPrem_Deployment_Architecture.sysml",
        "sysml/09-edge/01_Edge_Intelligence_Architecture.sysml",
        "sysml/09-edge/02_Edge_Site_Qualification_And_Hardware.sysml",
        "sysml/07-verification/02_Edge_Verification_Cases.sysml",
        "sysml/07-verification/03_KNW_01_Verification_Cases.sysml",
        "sysml/06-behavior/03_AI_Model_Lifecycle_State_Machines.sysml",
        "sysml/05-interfaces/05_AI_Model_Lifecycle_Contracts.sysml",
        "sysml/02-structure/09_AI_ML_Model_Governance_Architecture.sysml",
    ]
    sysml_sources = {p: read_text(p) for p in sysml_paths}
    structure = sysml_sources["sysml/02-structure/01_Functional_Architecture.sysml"]
    application = sysml_sources["sysml/04-application/01_Candidate_Service_Architecture.sysml"]
    domain_model = sysml_sources["sysml/05-interfaces/02_Domain_Model.sysml"]
    persistence_model = sysml_sources["sysml/05-interfaces/03_Data_Persistence_Architecture.sysml"]
    behavior = sysml_sources["sysml/06-behavior/01_Governed_Workflow_State_Machines.sysml"]
    verify = sysml_sources["sysml/07-verification/01_Verification_Cases.sysml"]
    deployment = sysml_sources["sysml/08-deployment/01_OnPrem_Deployment_Architecture.sysml"]
    edge_arch = sysml_sources["sysml/09-edge/01_Edge_Intelligence_Architecture.sysml"]
    edge_site_model = sysml_sources["sysml/09-edge/02_Edge_Site_Qualification_And_Hardware.sysml"]
    edge_verify = sysml_sources["sysml/07-verification/02_Edge_Verification_Cases.sysml"]
    knw_architecture = sysml_sources["sysml/02-structure/10_Knowledge_Analysis_Architecture.sysml"]
    knw_contracts = sysml_sources["sysml/05-interfaces/06_KNW_Analysis_Contracts.sysml"]
    knw_service = sysml_sources["sysml/04-application/03_KNW_01_Service_Realization.sysml"]
    knw_behavior = sysml_sources["sysml/06-behavior/04_KNW_Analysis_State_Machines.sysml"]
    knw_req_model = sysml_sources["sysml/03-requirements/04_KNW_01_Requirements.sysml"]
    knw_verify_model = sysml_sources["sysml/07-verification/03_KNW_01_Verification_Cases.sysml"]
    check(len(re.findall(r"part\s+def\s+KAFIL_MOD_", structure)) == 69,
          "Functional SysML model must define 69 canonical module part types")
    check("part f0 : F0_Common_Data_Fabric;" in structure, "F0 part missing from functional model")
    check("L8" not in structure, "Unexpected L8 reference in functional model")
    check(len(re.findall(r"part\s+def\s+KAFIL_SVC_", application)) == 38,
          "Application model must define 28 candidate service part types")
    check(len(re.findall(r"part\s+def\s+KAFIL_F0_SVC_", application)) == 8,
          "Application model must define 8 F0 service candidate types")
    check("KAFIL_Data_Contracts::*" in application, "Application model must import canonical data contracts")
    check("KAFIL_Domain_Model::*" in application, "Application model must import canonical domain model")
    check("EntityRecord" in domain_model and "WorkflowInstance" in domain_model,
          "Canonical domain model missing expected domain concepts")
    check("KAFIL_DataPersistenceTopology" in persistence_model and "KAFIL_EventBackbone" in persistence_model,
          "Data persistence SysML model is missing the topology or event backbone")
    check("KAFILDomainEvent" in application, "Application model does not use canonical domain event type")
    check("KAFIL_SYS_DOM_003_Knowledge_Analysis" in knw_architecture and
          all(name in knw_architecture for name in ["KAFIL_MOD_L3_001_M3A_Design","KAFIL_MOD_L3_002_M3B_Design","KAFIL_MOD_L3_010_M3J_Design"]),
          "KNW SysML system model must compose M3-A, M3-B and M3-J only")
    check(all(name in knw_contracts for name in ["KAFIL_AnalysisCase","KAFIL_HypothesisCandidate","KAFIL_CausalModelAssessment","KAFIL_CounterfactualAssessment","KAFIL_AnalysisPackage"]),
          "KNW SysML logical data contracts are incomplete")
    check("KAFIL_SVC_KNW_01_Realization" in knw_service and "evidencePackageExchange" in knw_service and "analysisPackageExchange" in knw_service,
          "KNW-01 SysML service composition and event exchanges are missing")
    check("state def KAFIL_AnalysisCaseLifecycle" in knw_behavior and "HumanReviewAccepted" in knw_behavior and "PublicationCommitted" in knw_behavior,
          "KNW AnalysisCase lifecycle and human publication gate are missing")
    check("state stopped;" in knw_behavior and "state hold;" in knw_behavior,
          "KNW lifecycle must include HOLD and terminal STOP")
    knw_sysml_req_ids = set(re.findall(r"requirement\s+def\s+<'([^']+)'>", knw_req_model))
    knw_csv_req_ids = {row.get("requirement_id") for row in knw_requirements}
    check(len(knw_sysml_req_ids) == 16 and knw_sysml_req_ids == knw_csv_req_ids,
          "KNW-01 SysML requirement IDs must match all 16 proposed requirement CSV rows")
    check(len(re.findall(r"verification\s+def\s+", knw_verify_model)) == 5,
          "KNW-01 SysML package must define five verification cases")
    knw_verify_links = re.findall(
        r"verify\s+requirement\s+([A-Za-z_][A-Za-z0-9_]*)\s*:\s*([A-Za-z_][A-Za-z0-9_]*)\s*;",
        knw_verify_model,
    )
    knw_verify_types = {requirement_type for _usage, requirement_type in knw_verify_links}
    expected_knw_verify_types = {"AnalysisCasePurposeAndEvidenceBinding","HypothesisEvidenceAndFalsifiability","CitationGrounding","FactInferenceSeparation","CausalAssumptionsAndIdentifiability","CounterfactualIdentificationGate","ApprovedModelIntendedUse","HumanPublicationApproval","KNW01ScopeExclusions","AnalyticalReproducibility","DerivedDataGovernancePropagation","UntrustedEvidenceAndPromptInjection","MethodProfileAndIntendedUseApproval","DatasetReadinessGate","CausalEquivalenceAndUncertaintyPreservation","CounterfactualIdentificationAndSupportGate"}
    check(len(knw_verify_links) == 16 and expected_knw_verify_types <= knw_verify_types,
          "KNW-01 SysML verification cases must allocate all 16 typed requirement definitions")
    check(len(re.findall(r"state\s+def\s+", behavior)) == 3,
          "Expected 3 behavioral state machine definitions")
    check("state hold;" in behavior and "state stopped;" in behavior,
          "HOLD and STOP states are required")
    check("HumanResumeAuthorized" in behavior and "HumanStopAuthorized" in behavior,
          "Human-only resume and stop triggers are required")
    check(len(re.findall(r"verification\s+def\s+", verify)) == 8,
          "Expected 8 SysML verification case definitions")
    check(len(re.findall(r"objective\s+[A-Za-z_][A-Za-z0-9_]*\s*\{", verify)) == 8,
          "Each SysML verification case must have one named objective")
    check(len(re.findall(r"verify\s+requirement\s+[A-Za-z_][A-Za-z0-9_]*\s*:\s*[A-Za-z_][A-Za-z0-9_]*\s*;", verify)) == 55,
          "Expected 55 typed requirement verification links after GOV-013/014 allocation")
    check("KAFIL_OnPremisesSite" in deployment and "KAFIL_WorkerPool" in deployment,
          "On-premises deployment SysML model is missing site or worker pool definitions")
    check(all(name in deployment for name in ["ExternalIntegrationZone", "EdgeDmzZone", "ManagementZone", "ApplicationZone", "DataZone", "AiMlComputeZone", "ObservabilityZone", "BackupRecoveryZone"]),
          "On-prem deployment model must define all eight logical zones")
    check("KAFIL_QualifiedEdgeSite" in edge_site_model and "KAFIL_EdgeRootOfTrust" in edge_site_model,
          "Edge site model must define qualified site and root-of-trust types")
    check(len(re.findall(r"verification\s+def\s+", edge_verify)) == 8,
          "Expected eight SysML Edge verification cases")
    check(len(re.findall(r"verify\s+requirement\s+[A-Za-z_][A-Za-z0-9_]*\s*:\s*[A-Za-z_][A-Za-z0-9_]*\s*;", edge_verify)) == 16,
          "Expected 16 typed Edge requirement verification links")
    l3_additional = sysml_sources["sysml/02-structure/11_L3_Governed_Module_Designs.sysml"]
    l4_model = sysml_sources["sysml/02-structure/12_L4_Decision_Support_Architecture.sysml"]
    l4_contracts = read_text("sysml/02-structure/11_Decision_Support_Architecture.sysml")
    l5_model = sysml_sources["sysml/02-structure/13_L5_Planning_Resilience_Architecture.sysml"]
    l6_model = sysml_sources["sysml/02-structure/14_L6_Simulation_Digital_Twin_Architecture.sysml"]
    l7_model = sysml_sources["sysml/02-structure/15_L7_Workflow_Accountable_Coordination_Architecture.sysml"]
    plt005_model = sysml_sources["sysml/02-structure/16_PLT005_Integration_API_Mediation_Architecture.sysml"]
    plt006_model = sysml_sources["sysml/02-structure/17_PLT006_Runtime_Service_Operations_Architecture.sysml"]
    edge001_model = sysml_sources["sysml/02-structure/18_EDG001_Central_Edge_Fleet_Release_Architecture.sysml"]
    edge002_model = sysml_sources["sysml/02-structure/19_EDG002_Federated_Edge_Site_Execution_Architecture.sysml"]
    check(all(name in l3_additional for name in [
        "KAFIL_M3C_Module_Design", "KAFIL_M3I_Module_Design", "KAFIL_M3H_Defensive_Module_Design"
    ]), "L3 supplemental SysML must compose M3-C, M3-I and authorized defensive-only M3-H")
    check("KAFIL_M3H_DefensiveResilienceAnalyzer" in l3_additional,
          "M3-H must remain a bounded defensive-only logical design")
    check("KAFIL_SYS_DOM_004_Logical_Design" in l4_model and
          "KAFIL_Decision_Support_Contracts::*" in l4_model,
          "SYS-DOM-004 L4 realization must reuse its registered Decision Support contract structure")
    check(len(re.findall(r"part\s+def\s+KAFIL_DEC_C[0-9]{2}\s*;", l4_contracts)) == 12 and
          len(re.findall(r"part\s+[A-Za-z_][A-Za-z0-9_]*\s*:\s*KAFIL_DEC_C[0-9]{2}\s*;", l4_contracts)) == 12,
          "SYS-DOM-004 contract package must define and compose all 12 registered logical components")
    check("KAFIL_SYS_DOM_004_Decision_Support" in l4_contracts,
          "SYS-DOM-004 contract package must define the system's authoritative part structure")

    expected_system_model_parts = [
        (l5_model, "KAFIL_SYS_DOM_005_Logical_Design", 7, "KAFIL_PLN_"),
        (l6_model, "KAFIL_SYS_DOM_006_Logical_Design", 9, "KAFIL_SIM_"),
        (l7_model, "KAFIL_SYS_DOM_007_Logical_Design", 7, "KAFIL_OPS_"),
        (plt005_model, "KAFIL_SYS_PLT_005_Logical_Design", 7, "KAFIL_INT_"),
        (plt006_model, "KAFIL_SYS_PLT_006_Logical_Design", 8, "KAFIL_RTO_"),
        (edge001_model, "KAFIL_SYS_EDG_001_Logical_Design", 8, "KAFIL_ECF_"),
        (edge002_model, "KAFIL_SYS_EDG_002_Logical_Design", 10, "KAFIL_ESE_"),
    ]
    for model_text, design_name, component_count, component_prefix in expected_system_model_parts:
        check(design_name in model_text,
              f"Missing SysML logical realization {design_name}")
        check(len(re.findall(r"part\s+def\s+" + re.escape(component_prefix) + r"(?!Component)[A-Za-z0-9_]+", model_text)) == component_count,
              f"{design_name} component definition count mismatch")
    check("KAFIL_ESE_AdvisoryLocalModelRuntime" in edge002_model and
          "KAFIL_ESE_LocalPolicyEnforcementPoint" in edge002_model,
          "Edge site model must preserve advisory inference and local policy enforcement boundaries")
    check("KAFIL_ECF_PolicyConfigurationDistribution" in edge001_model and
          "KAFIL_ECF_ModelWorkloadReleaseOrchestrator" in edge001_model,
          "Central Edge control plane must separate policy distribution from model/workload release")

    check("KAFIL_EdgeNode" in edge_arch and "KAFIL_CentralEdgeManagement" in edge_arch,
          "Edge SysML model must define central management and Edge node")
    check(len(re.findall(r"state\s+def\s+KAFIL_Edge", edge_arch)) == 2,
          "Edge SysML model must define node and connectivity state machines")
    check(all(name in edge_arch for name in ["KAFIL_EdgePolicyEnforcementAgent","KAFIL_EdgeModelRuntime","KAFIL_EdgeSyncAgent","KAFIL_EdgeAttestationAgent"]),
          "Edge SysML model is missing critical trust, model or sync components")
    check(any(x.get("package") == "KAFIL_Edge_Intelligence_Architecture" for x in manifest.get("packages", [])),
          "Edge SysML architecture package missing from model manifest")
    check(any(x.get("package") == "KAFIL_Edge_Requirements" for x in manifest.get("packages", [])),
          "Edge requirements package missing from model manifest")
    check(manifest is not None and len(manifest.get("packages", [])) == 51,
          "Expanded SysML manifest must register all 51 source packages")
    check(manifest is not None and manifest.get("parserValidationStatus") in {
              "NOT_PARSER_VALIDATED", "PARSER_PASSED_NOT_ENGINEERING_ACCEPTED"},
          "SysML manifest status must be parser-pending or parsed without engineering acceptance")
    parser_evidence = manifest.get("toolchain", {}) if manifest else {}
    parser_report = manifest.get("parserValidationEvidence", {}) if manifest else {}
    if manifest.get("parserValidationStatus") == "NOT_PARSER_VALIDATED":
        check(parser_evidence.get("validationStatus") == "NOT_RUN_AFTER_REQUIREMENT_ID_RECONCILIATION" and
              parser_report.get("status") == "STALE_FOR_UPDATED_REQUIREMENT_SOURCE" and
              parser_report.get("previousManifestVersion") == "0.6.1" and
              parser_report.get("previousParsedPackages") == 51 and
              parser_report.get("currentManifestVersion") == manifest.get("version") and
              parser_report.get("currentManifestPackageCount") == len(manifest.get("packages", [])) and
              parser_report.get("currentSysMLSourceFileCount") == len(list((ROOT / "sysml").rglob("*.sysml"))),
              "Pending parser status must mark prior v0.6.1/51-package evidence stale and identify the complete updated source model")
    else:
        required_parser_fields = (
            "validationRunId", "validationRunUrl", "validationBranchHeadSha", "validationCommitSha",
            "validationArtifactId", "validationArtifactName", "validationArtifactSha256", "validationTimestampUtc",
        )
        check(all(isinstance(parser_evidence.get(key), str) and parser_evidence.get(key).strip()
                  for key in required_parser_fields),
              "SysML parser evidence must include a complete run, source commit, branch head and artifact receipt")
        check(bool(re.fullmatch(r"[0-9]+", parser_evidence.get("validationRunId") or "")) and
              bool(re.fullmatch(r"[0-9]{10,}", parser_evidence.get("validationArtifactId") or "")) and
              bool(re.fullmatch(r"[0-9a-f]{40}", parser_evidence.get("validationCommitSha") or "")) and
              bool(re.fullmatch(r"[0-9a-f]{40}", parser_evidence.get("validationBranchHeadSha") or "")) and
              bool(re.fullmatch(r"[0-9a-f]{64}", parser_evidence.get("validationArtifactSha256") or "")),
              "SysML parser run, commit, branch head, artifact ID or SHA-256 has an invalid format")
        check(parser_evidence.get("passedPackages") == len(manifest.get("packages", [])) and parser_evidence.get("failedPackages") == 0,
              "SysML parser evidence must record all registered manifest packages parsed and zero failures")
        check(parser_report.get("status") == manifest.get("parserValidationStatus") and
              parser_report.get("manifestVersion") == manifest.get("version") and
              parser_report.get("parsedPackages") == len(manifest.get("packages", [])) and parser_report.get("failedPackages") == 0 and
              parser_report.get("workflowRunId") == parser_evidence.get("validationRunId") and
              parser_report.get("validationCommitSha") == parser_evidence.get("validationCommitSha") and
              parser_report.get("artifactId") == parser_evidence.get("validationArtifactId") and
              parser_report.get("artifactSha256") == parser_evidence.get("validationArtifactSha256"),
              "SysML parser evidence summary and immutable artifact receipt must be internally consistent")
    tool_candidate = manifest.get("toolchainCandidate", {}) if manifest else {}
    check(tool_candidate.get("release") == "2026-10" and
          tool_candidate.get("implementation") == "Systems-Modeling/SysML-v2-Pilot-Implementation" and
          tool_candidate.get("jupyterKernelVersion") == "0.64.0" and
          tool_candidate.get("status") in {"PARSER_EXECUTED_SUCCESSFULLY_PENDING_ENGINEERING_REVIEW","PINNED_NOT_RUN_FOR_CURRENT_MANIFEST"},
          "SysML pilot parser implementation, release and pending engineering-review status must remain pinned")
    print("PASS SysML structure inventory (static checks only; no SysML parser invoked)")

    # JSON Schema structural validation.
    try:
        from jsonschema import Draft202012Validator
        schema_paths = sorted((ROOT / "interfaces/json-schema").glob("*.schema.json"))
        for path in schema_paths:
            schema = json.loads(path.read_text(encoding="utf-8"))
            Draft202012Validator.check_schema(schema)
        check(len(schema_paths) == 64, f"Expected 64 JSON Schemas; found {len(schema_paths)}")
        print(f"PASS JSON Schemas: {len(schema_paths)} Draft 2020-12 schemas valid")
    except ImportError:
        ERRORS.append("Missing jsonschema dependency; install tooling/requirements-dev.txt")
    except Exception as exc:
        ERRORS.append(f"JSON Schema validation failed: {exc}")

    # OpenAPI and AsyncAPI documents: YAML syntax and baseline structure only.
    try:
        import yaml
        openapi_path = ROOT / "interfaces/openapi/kafil-platform.openapi.yaml"
        knw_openapi_path = ROOT / "interfaces/openapi/knw-01-analysis.openapi.yaml"
        asyncapi_path = ROOT / "interfaces/asyncapi/kafil-events.asyncapi.yaml"
        openapi_doc = yaml.safe_load(openapi_path.read_text(encoding="utf-8")) if openapi_path.is_file() else None
        knw_openapi_doc = yaml.safe_load(knw_openapi_path.read_text(encoding="utf-8")) if knw_openapi_path.is_file() else None
        asyncapi_doc = yaml.safe_load(asyncapi_path.read_text(encoding="utf-8")) if asyncapi_path.is_file() else None
        check(isinstance(openapi_doc, dict), "OpenAPI document missing or not a YAML mapping")
        check(openapi_doc.get("openapi") == "3.1.0", "OpenAPI document must declare 3.1.0")
        check(isinstance(knw_openapi_doc, dict) and knw_openapi_doc.get("openapi") == "3.1.0",
              "KNW-01 OpenAPI draft must declare 3.1.0")
        check(len(knw_openapi_doc.get("paths", {})) == 10,
              "KNW-01 OpenAPI draft must define ten logical paths")
        check(len(openapi_doc.get("paths", {})) >= 15, "OpenAPI logical contract has fewer than 15 paths")
        check("bearerAuth" in openapi_doc.get("components", {}).get("securitySchemes", {}),
              "OpenAPI bearerAuth placeholder is missing")
        check(isinstance(asyncapi_doc, dict), "AsyncAPI document missing or not a YAML mapping")
        check(asyncapi_doc.get("asyncapi") == "3.0.0", "AsyncAPI document must declare 3.0.0")
        check(len(asyncapi_doc.get("channels", {})) == 22,
              f"Expected 22 logical event channels; found {len(asyncapi_doc.get('channels', {}))}")
        check(len(asyncapi_doc.get("operations", {})) >= 20,
              "AsyncAPI document must define at least 20 publish operations")

        # Validate all external local schema references resolve relative to their contract file.
        for contract_path, contract_doc in [
            (openapi_path, openapi_doc),
            (asyncapi_path, asyncapi_doc),
            (knw_openapi_path, knw_openapi_doc),
        ]:
            refs: list[str] = []
            def collect_refs(value: Any) -> None:
                if isinstance(value, dict):
                    for key, child in value.items():
                        if key == "$ref" and isinstance(child, str) and child.startswith("../"):
                            refs.append(child.split("#", 1)[0])
                        else:
                            collect_refs(child)
                elif isinstance(value, list):
                    for child in value:
                        collect_refs(child)
            collect_refs(contract_doc)
            for ref in refs:
                target = (contract_path.parent / ref).resolve()
                check(target.is_file(), f"Unresolved local contract reference: {contract_path.relative_to(ROOT)} -> {ref}")
        print(f"PASS interface YAML: OpenAPI {len(openapi_doc.get('paths', {}))} paths; KNW-01 OpenAPI {len(knw_openapi_doc.get('paths', {}))} paths; AsyncAPI {len(asyncapi_doc.get('channels', {}))} channels")
        # Compare service-produced domain events against AsyncAPI message coverage.
        if event_gap_register and service_profiles:
            profile_events = {
                name
                for service in service_profiles.get("services", [])
                for name in service.get("producedLogicalEvents", [])
            }
            message_names = set(asyncapi_doc.get("components", {}).get("messages", {}).keys())
            domain_messages = set(event_gap_register.get("baseline", {}).get("asyncApiDomainMessages", []))
            edge_messages = set(event_gap_register.get("baseline", {}).get("asyncApiEdgeMessages", []))
            expected_profile_events = set(event_gap_register.get("candidateServiceProducedEvents", []))
            expected_matched = set(event_gap_register.get("matchedCandidateEvents", []))
            expected_unmapped = set(event_gap_register.get("unmappedCandidateProducedEvents", []))
            producer_gaps = {
                x.get("event")
                for x in event_gap_register.get("contractedDomainMessagesWithoutProfileProducerMapping", [])
            }
            system_producer_events = {
                x.get("event")
                for x in event_gap_register.get("systemProducerMappings", [])
            }
            check(profile_events == expected_profile_events,
                  "Event coverage register and service-produced event names do not match")
            domain_channel_keys = set(event_gap_register.get("baseline", {}).get("asyncApiDomainChannelKeys", []))
            edge_channel_keys = set(event_gap_register.get("baseline", {}).get("asyncApiEdgeChannelKeys", []))
            check(domain_channel_keys | edge_channel_keys == set(asyncapi_doc.get("channels", {}).keys()) and
                  len(domain_channel_keys) == 15 and len(edge_channel_keys) == 7,
                  "Event coverage register does not match the 20 AsyncAPI channel keys")
            check(domain_messages | edge_messages == message_names and
                  len(domain_messages) == 15 and len(edge_messages) == 7,
                  "AsyncAPI message register does not match components/messages")
            check(expected_matched == profile_events & domain_messages,
                  "Matched event coverage set is inconsistent")
            check(expected_unmapped == profile_events - domain_messages and len(expected_unmapped) == 22,
                  "Unexpected service-produced event gap count")
            check(producer_gaps == domain_messages - profile_events - system_producer_events and len(producer_gaps) == 5,
                  "Expected five AsyncAPI domain messages without service or system producer mapping")
            check(system_producer_events == {"PolicyBundlePublished", "ModelVersionPublished"} and
                  system_producer_events.isdisjoint(profile_events) and
                  all(
                      (x.get("producerSystem"), x.get("producerComponent"), x.get("status")) in {
                          ("KAFIL-SYS-PLT-003", "GOV-C10", "CANDIDATE_SYSTEM_PRODUCER_NO_RUNTIME"),
                          ("KAFIL-SYS-PLT-004", "MLG-C09", "CANDIDATE_SYSTEM_PRODUCER_NO_RUNTIME"),
                      }
                      for x in event_gap_register.get("systemProducerMappings", [])
                  ),
                  "PolicyBundlePublished system producer mapping must remain SYS-PLT-003/GOV-C10 candidate-only")
            print("PASS event coverage: 30 service events; 8 mapped; 22 contract gaps; 5 producer gaps; 2 system producer candidates")
    except ImportError:
        ERRORS.append("Missing PyYAML dependency; install tooling/requirements-dev.txt")
    except Exception as exc:
        ERRORS.append(f"Interface YAML validation failed: {exc}")

    # System-level Interface Control Draft coverage.
    if system_decomposition:
        source_interfaces = read_csv("system-catalog/system-interface-register.csv")
        icd_draft = read_text("system-catalog/system-interface-control-drafts.md")
        interface_ids = {x.get("interface_id") for x in source_interfaces}
        check(len(source_interfaces) == 15 and len(interface_ids) == 15,
              "System interface register must contain 15 unique source interface IDs")
        check(all(interface_id in icd_draft for interface_id in interface_ids),
              "System Interface Control Draft must cover all 15 source interface IDs")
        check("ENGINEERING_DRAFT_PENDING_SYSTEM_OWNER_AND_INTERFACE_OWNER_REVIEW" in icd_draft and
              "NOT_SELECTED" in icd_draft and "ICD-VERIFIED" in icd_draft,
              "Interface-control drafts must preserve pending review, unselected technology and lifecycle gates")
        check(all(x.get("status") == "PROPOSED_ICD_DRAFT" for x in source_interfaces),
              "Draft ICD content must remain proposed and must not imply interface approval or implementation")
        print("PASS system ICD coverage: 15/15 interface drafts; 0 approved; transport and schemas remain unselected/TBD")
    # Typed service relationship and L2 event contract integrity.
    if service_relationships:
        relationships = service_relationships.get("relationships", [])
        check(service_relationships.get("counts", {}).get("services") == 38 and
              service_relationships.get("counts", {}).get("relationships") == 49 and
              len(relationships) == 49,
              "Typed service relationship register must preserve 38 services and all 49 candidate dependency edges")
        check(all(x.get("relationType") == "UNCLASSIFIED" and x.get("status") == "REVIEW_REQUIRED"
                  for x in relationships),
              "Candidate dependency edges must remain unclassified until owner adjudication")
        check(len({x.get("relationshipId") for x in relationships}) == 49,
              "Typed service relationship register contains duplicate relationship IDs")
    if service_dependency_recommendations and service_relationships:
        source_relationships = service_relationships.get("relationships", [])
        proposed_relationships = service_dependency_recommendations.get("recommendations", [])
        source_ids = {x.get("relationshipId") for x in source_relationships}
        proposed_ids = {x.get("relationshipId") for x in proposed_relationships}
        check(service_dependency_recommendations.get("status") ==
              "ENGINEERING_RECOMMENDATIONS_PENDING_OWNER_REVIEW",
              "Service dependency recommendations must remain explicitly unaccepted")
        check(len(proposed_relationships) == 49 and proposed_ids == source_ids,
              "Dependency recommendations must cover each of the 49 original edges exactly once")
        allowed_recommendation_types = set(service_relationships.get("allowedRelationTypes", [])) | {"UNCLASSIFIED"}
        check(all(x.get("recommendedRelationType") in allowed_recommendation_types
                  for x in proposed_relationships),
              "Dependency recommendation contains an unsupported relationship type")
        check(all(x.get("ownerDecision") is None and x.get("contractReference") is None and
                  x.get("architectureApproval") == "PENDING_DOMAIN_OWNER_AND_SECURITY_REVIEW" and
                  x.get("implementationStatus") == "NOT_AUTHORIZED" and
                  x.get("technologyStatus") == "NOT_SELECTED"
                  for x in proposed_relationships),
              "Dependency recommendation must not imply owner acceptance, implementation approval or technology selection")
        computed_types = {}
        for item in proposed_relationships:
            relation_type = item.get("recommendedRelationType")
            computed_types[relation_type] = computed_types.get(relation_type, 0) + 1
            if relation_type in {"ASYNCHRONOUS_EVENT", "DATA_PRODUCT_READ"}:
                check(bool(item.get("providerServiceId")) and bool(item.get("consumerServiceId")),
                      f"{item.get('relationshipId')} must define product/event provider and consumer")
            elif relation_type == "WORKFLOW_PARTICIPATION":
                check(bool(item.get("processCoordinatorServiceId")) and
                      bool(item.get("processParticipantServiceId")),
                      f"{item.get('relationshipId')} must define workflow coordinator and participant")
            elif relation_type == "GOVERNANCE_CONTROL":
                check(bool(item.get("policyEnforcementServiceId")) and
                      bool(item.get("protectedServiceId")) and
                      item.get("governanceAuthoritySystemId") == "KAFIL-SYS-PLT-003",
                      f"{item.get('relationshipId')} must separate policy enforcement from SYS-PLT-003 authority")
            elif relation_type == "UNCLASSIFIED":
                check(item.get("recommendedDisposition") in {
                    "RETIRE_REVERSE_CANDIDATE_DEPENDENCY", "HOLD_RESTRICTED_SOURCE_TRACE_ONLY"
                } and not item.get("providerServiceId") and not item.get("consumerServiceId"),
                f"{item.get('relationshipId')} unclassified recommendation must remain held or proposed for retirement")
        check(computed_types == service_dependency_recommendations.get("summary", {}).get("recommendationsByType"),
              "Dependency recommendation summary does not match the 49 detailed recommendations")
        check(service_dependency_recommendations.get("summary", {}).get("ownerAccepted") == 0 and
              service_dependency_recommendations.get("summary", {}).get("pendingReview") == 49 and
              service_dependency_recommendations.get("summary", {}).get("synchronousRuntimeEdgesProposed") == 0 and
              service_dependency_recommendations.get("summary", {}).get("synchronousAcyclicityStatus") ==
              "NOT_PROVABLE_PENDING_OWNER_ACCEPTANCE",
              "Dependency recommendations must not claim owner acceptance or synchronous-graph proof")
        restricted_ids = {
            x.get("relationshipId") for x in source_relationships
            if "KAFIL-SVC-OPS-05" in {x.get("sourceServiceId"), x.get("targetServiceId")}
        }
        restricted_recommendations = [
            x for x in proposed_relationships if x.get("relationshipId") in restricted_ids
        ]
        check(len(restricted_ids) == 3 and len(restricted_recommendations) == 3 and
              all(x.get("recommendedRelationType") == "UNCLASSIFIED" and
                  x.get("recommendedDisposition") == "HOLD_RESTRICTED_SOURCE_TRACE_ONLY"
                  for x in restricted_recommendations),
              "All OPS-05 relationships must remain held and non-operational")
        check(all(x.get("relationType") == "UNCLASSIFIED" and x.get("status") == "REVIEW_REQUIRED"
                  for x in source_relationships),
              "Recommendations must not silently rewrite the original 49 unclassified source relationships")
        print("PASS dependency recommendations: 49/49 proposed; 0 owner-accepted; 3 restricted relationships held; synchronous graph remains unproven")

    # Event coverage and producer/consumer ownership recommendations.
    if event_gap_register and event_contract_recommendations and service_profiles:
        event_recs = event_contract_recommendations.get("recommendations", [])
        source_unmapped = set(event_gap_register.get("unmappedCandidateProducedEvents", []))
        source_unmapped_profile = {x.get("eventName") for x in event_recs if x.get("gapClass") == "SERVICE_PRODUCED_EVENT_NOT_IN_ASYNCAPI"}
        source_profile_gaps = {x.get("event") for x in event_gap_register.get("contractedDomainMessagesWithoutProfileProducerMapping", [])}
        rec_profile_gaps = {x.get("eventName") for x in event_recs if x.get("gapClass") == "ASYNCAPI_DOMAIN_MESSAGE_WITHOUT_PROFILE_PRODUCER"}
        source_system_gaps = {x.get("event") for x in event_gap_register.get("systemProducerMappings", [])}
        rec_system_gaps = {x.get("eventName") for x in event_recs if x.get("gapClass") == "SYSTEM_LEVEL_PRODUCER_CANDIDATE"}
        source_additional = set(event_gap_register.get("additionalProcessEventCandidatesNotInServiceProfiles", []))
        rec_additional = {x.get("eventName") for x in event_recs if x.get("gapClass") == "ADDITIONAL_PROCESS_EVENT_CANDIDATE_NOT_IN_SERVICE_PROFILES"}
        check(event_contract_recommendations.get("status") == "PROPOSED_GAP_DISPOSITION_PENDING_OWNER_REVIEW",
              "Event contract recommendations must remain pending owner review")
        check(event_contract_recommendations.get("baseline", {}).get("candidateServiceProfiles") == 38 and
              event_contract_recommendations.get("baseline", {}).get("distinctServiceProducedEventNames") == 30 and
              event_contract_recommendations.get("baseline", {}).get("mappedServiceProducedEvents") == 8 and
              event_contract_recommendations.get("baseline", {}).get("unmappedServiceProducedEvents") == 22,
              "Event recommendation baseline must preserve 38 profiles, 30 produced names, 8 mapped and 22 unmapped")
        check(len(event_recs) == 35 and source_unmapped_profile == source_unmapped and
              rec_profile_gaps == source_profile_gaps and rec_system_gaps == source_system_gaps and
              rec_additional == source_additional,
              "Event recommendation register must cover all 35 source gaps/candidates exactly")
        check(all(x.get("ownerDecision") is None and x.get("contractReference") is None and
                  x.get("schemaReference") is None and x.get("channelActivation") == "NOT_AUTHORIZED" and
                  x.get("implementationStatus") == "NOT_AUTHORIZED"
                  for x in event_recs),
              "Event recommendations must not imply owner acceptance, schema approval, implementation or channel activation")
        service_by_id = {x.get("serviceId"): x for x in service_profiles.get("services", [])}
        service_event_recs = [x for x in event_recs if x.get("gapClass") == "SERVICE_PRODUCED_EVENT_NOT_IN_ASYNCAPI"]
        for item in service_event_recs:
            producer = service_by_id.get(item.get("candidateProducerServiceId"))
            check(producer is not None and item.get("eventName") in producer.get("producedLogicalEvents", []) and
                  item.get("producerImplementationGate") == producer.get("implementationGate"),
                  f"{item.get('eventName')} producer recommendation does not match the source operating profile")
            if producer and producer.get("implementationGate") == "RESTRICTED_REDESIGN":
                check(item.get("disposition") == "HELD_RESTRICTED_PRODUCER_NO_RUNTIME",
                      f"Restricted producer event {item.get('eventName')} must remain held")
        restricted_source_events = {"SourceRecordRegistered", "IngestionCompleted", "WorkflowStateChanged"}
        held_restricted = [x for x in event_recs if x.get("eventName") in restricted_source_events or
                           x.get("eventName") in {"AgentExperimentCompleted", "IncidentClosed"}]
        check(len(held_restricted) == 5 and all(x.get("disposition") == "HELD_RESTRICTED_PRODUCER_NO_RUNTIME"
                                                for x in held_restricted),
              "All five restricted-producer event candidates must remain held with no runtime")
        check(event_contract_recommendations.get("coverage", {}).get("ownerAccepted") == 0 and
              event_contract_recommendations.get("coverage", {}).get("pendingOwnerReview") == 35 and
              event_contract_recommendations.get("coverage", {}).get("schemaReferencesAssigned") == 0 and
              event_contract_recommendations.get("coverage", {}).get("contractReferencesAssigned") == 0 and
              event_contract_recommendations.get("coverage", {}).get("channelsAuthorizedForActivation") == 0,
              "Event recommendation summary must not claim owner, schema, contract or channel approval")
        command_candidate = next((x for x in event_recs if x.get("eventName") == "SimulationRequested"), None)
        check(command_candidate is not None and
              command_candidate.get("disposition") == "PENDING_COMMAND_VS_EVENT_SEMANTIC_DECISION" and
              command_candidate.get("semanticRecommendation") == "COMMAND_OR_REQUEST_NOT_A_DOMAIN_FACT_UNLESS_EXPLICITLY_DECIDED",
              "SimulationRequested must remain a command/request-vs-event decision, not an assumed domain fact")
        print("PASS event gap recommendations: 35/35 accounted; 0 channels activated; 5 restricted producer events held; SimulationRequested semantics unresolved")
    if l2_event_contracts:
        contracts = l2_event_contracts.get("contracts", [])
        expected_events = {"TradeFlowReconciled", "FusionResultPublished", "GraphProjectionPublished", "EvidencePackagePublished"}
        check(len(contracts) == 4 and {x.get("eventType") for x in contracts} == expected_events,
              "L2 event contract candidates must define the four approved logical event names")
        check(l2_event_contracts.get("status") == "DRAFT_LOGICAL_CONTRACTS_NOT_PROVISIONED",
              "L2 event contract candidates must remain unprovisioned until source and owner approval")
        check(all(x.get("producer") in {"KAFIL-SVC-FUS-03", "KAFIL-SVC-FUS-04", "KAFIL-SVC-FUS-05", "KAFIL-SVC-FUS-06"}
                  for x in contracts),
              "L2 event candidate has an invalid producer service")

    # DDD aggregate catalogue.
    if aggregate_catalog:
        contexts = aggregate_catalog.get("contextCandidates", [])
        check(len(contexts) == 7, f"Expected 7 proposed context candidates; found {len(contexts)}")
        aggregate_names = [name for context in contexts for name in context.get("aggregateRoots", [])]
        check(len(aggregate_names) >= 15, "Aggregate catalogue appears incomplete")
        check(aggregate_catalog.get("status") == "PROPOSED",
              "DDD aggregate ownership must remain proposed pending domain review")

    # DDD aggregate catalogue and service-level ownership reconciliation.
    if aggregate_catalog:
        contexts = aggregate_catalog.get("contextCandidates", [])
        aggregate_names = [name for context in contexts for name in context.get("aggregateRoots", [])]
        check(len(contexts) == 7, f"Expected 7 proposed context candidates; found {len(contexts)}")
        check(len(aggregate_names) >= 15, "Aggregate catalogue appears incomplete")
        check(aggregate_catalog.get("status") == "PROPOSED",
              "DDD aggregate ownership must remain proposed pending domain review")

    if ownership_reconciliation and service_profiles:
        candidates = ownership_reconciliation.get("serviceLevelOwnershipCandidates", [])
        candidate_ids = [x.get("serviceId") for x in candidates]
        profile_ids = [x.get("serviceId") for x in service_profiles.get("services", [])]
        dispositions = [x.get("disposition") for x in candidates]
        expected_dispositions = {
            "AGGREGATE_ROOT_CANDIDATE": 16,
            "READ_MODEL_OR_DATA_PRODUCT_REVIEW": 14,
            "OWNERSHIP_CONFLICT_CENTRAL_POLICY_AUTHORITY": 0,
            "RESTRICTED_SOURCE_TRACE_ONLY": 8,
        }
        actual_dispositions = {key: dispositions.count(key) for key in expected_dispositions}
        check(len(candidates) == 38, f"Expected 38 service-level ownership candidates; found {len(candidates)}")
        check(len(set(candidate_ids)) == 38, "DDD ownership service IDs are not unique")
        check(set(candidate_ids) == set(profile_ids),
              "DDD ownership catalogue and candidate service profile IDs do not match")
        check(actual_dispositions == expected_dispositions,
              f"DDD ownership disposition counts mismatch: {actual_dispositions}")
        profile_by_id = {x.get("serviceId"): x for x in service_profiles.get("services", [])}
        for item in candidates:
            profile = profile_by_id.get(item.get("serviceId"), {})
            disposition = item.get("disposition")
            if disposition == "AGGREGATE_ROOT_CANDIDATE":
                check(item.get("candidateRoot") in profile.get("aggregateRoots", []),
                      f"Aggregate ownership candidate does not match service profile root: {item.get('serviceId')}")
            elif disposition == "READ_MODEL_OR_DATA_PRODUCT_REVIEW":
                check(item.get("candidateRoot") in profile.get("ownedDataProducts", []),
                      f"Read-model candidate does not match service profile data product: {item.get('serviceId')}")
            elif disposition == "RESTRICTED_SOURCE_TRACE_ONLY":
                check(item.get("candidateRoot") is None and
                      profile.get("boundaryDisposition") == "SOURCE_TRACE_ONLY_NOT_DEPLOYABLE",
                      f"Restricted trace-only ownership record is inconsistent: {item.get('serviceId')}")
            check(bool(item.get("invariantSummary")),
                  f"Ownership candidate missing invariant summary: {item.get('serviceId')}")
        legacy_roots = ownership_reconciliation.get("legacyContextAggregateCrosswalk", [])
        check(len(legacy_roots) == 15, f"Expected 15 legacy context aggregate roots; found {len(legacy_roots)}")
        check(len({x.get("root") for x in legacy_roots}) == 15,
              "Legacy aggregate root crosswalk contains duplicate root names")
        legacy_entity = next((x for x in legacy_roots if x.get("root") == "EntityRecord"), None)
        check(legacy_entity is not None and
              legacy_entity.get("serviceMapping") == "KAFIL-SVC-FUS-01 source trace only; no operational aggregate" and
              legacy_entity.get("reconciliation") == "LEGACY_ROOT_CLAIM_PRESERVED_SERVICE_BOUNDARY_RESTRICTED",
              "Legacy EntityRecord source claim must not imply an operational FUS-01 aggregate")
        governance = ownership_reconciliation.get("crossCuttingGovernanceReconciliation", [])
        check({x.get("concept") for x in governance} == {"AccessPolicy", "ClassificationPolicy", "AuditRecord", "PolicyBundle", "ModelRegistry"},
              "Cross-cutting governance candidates are incomplete")
        esv = ownership_reconciliation.get("dataProducts", [])
        check(len(esv) == 1 and esv[0].get("product") == "EntityStateSnapshot (ESV)" and
              esv[0].get("readSemantics") == "GOVERNED_READ_ONLY",
              "ESV must remain a separate governed read-only data product")
        policy = next((x for x in candidates if x.get("serviceId") == "KAFIL-SVC-OPS-02"), None)
        check(policy is not None and
              policy.get("candidateRoot") == "PolicyDecisionReceipt" and
              policy.get("disposition") == "READ_MODEL_OR_DATA_PRODUCT_REVIEW" and
              "PolicyBundle" not in profile_by_id.get("KAFIL-SVC-OPS-02", {}).get("aggregateRoots", []),
              "OPS-02 must own only a workflow PolicyDecisionReceipt, not PolicyBundle")
        governance_policy = next((x for x in governance if x.get("concept") == "PolicyBundle"), None)
        check(governance_policy is not None and
              governance_policy.get("authority") == "SYS-PLT-003 Governance, Privacy & Assurance",
              "PolicyBundle governance authority must be SYS-PLT-003")
        print("PASS DDD ownership: 38 service candidates reconciled; 15 legacy roots preserved; PolicyBundle authority separated from OPS-02; ESV remains governed")

    # Legacy ontology and source-variant registers.
    if ontology:
        counts = ontology.get("counts", {})
        check(counts.get("ontologyEntities") == 13, "Expected 13 legacy ontology entities")
        check(counts.get("engineeringRecords") == 13, "Expected 13 legacy engineering records")
        check(len(ontology.get("entities", [])) == 13, "Ontology entity import count mismatch")
        check(len(ontology.get("engineeringRecords", [])) == 13, "Engineering record import count mismatch")
        check(all(x.get("verificationEvidenceStatus") == "UNVERIFIED_SOURCE_CLAIM"
                  for x in ontology.get("engineeringRecords", [])),
              "Legacy validation labels must remain marked as unverified source claims")
        print("PASS legacy ontology: 13 entities and 13 engineering records")

    if ddd_variants:
        variants = ddd_variants.get("sourceVariants", [])
        check({x.get("sourceVariantId") for x in variants} == {"DA1", "DM1"},
              "Both DDD source variants must remain preserved")
        check(all(x.get("sourceCount") == 6 for x in variants),
              "DA1 and DM1 source variants should each retain six source contexts")
        check(ddd_variants.get("candidateCanonicalModel", {}).get("status") == "PROPOSED_NOT_ACCEPTED",
              "Candidate DDD map must remain proposed")

    if f0_variants:
        variants = f0_variants.get("sourceVariants", [])
        check(len(variants) == 3, "Expected three preserved F0 source/decomposition variants")
        check(f0_variants.get("canonicalDecision", {}).get("decisionId") == "ADR-005",
              "F0 horizontal rule must trace to ADR-005")

    # KNW-01 executable vertical-slice inventory (static presence only).
    knw_runtime_files = [
        "implementation/services/knw-analysis/app/main.py",
        "implementation/services/knw-analysis/app/adapters.py",
        "implementation/services/knw-analysis/app/outbox_dispatcher.py",
        "implementation/services/knw-analysis/pyproject.toml",
        "implementation/services/knw-analysis/README.md",
        "implementation/services/knw-analysis/Dockerfile",
        "implementation/services/knw-analysis/alembic.ini",
        "implementation/services/knw-analysis/migrations/env.py",
        "implementation/services/knw-analysis/migrations/versions/0001_initial_knw_analysis.py",
        "implementation/services/knw-analysis/migrations/versions/0002_outbox_dispatch_state.py",
        "implementation/services/knw-analysis/tests/test_knw_analysis.py",
        "implementation/services/knw-analysis/tests/test_outbox_dispatcher.py",
        "implementation/services/knw-analysis/tests/test_postgres_outbox_concurrency.py",
        "tooling/validate_sysml_with_jupyter.py",
        ".github/workflows/sysml-v2-parser-validation.yml",
    ]
    for relative in knw_runtime_files:
        check((ROOT / relative).is_file(), f"KNW-01 implementation artifact missing: {relative}")
    knw_runtime_source = read_text("implementation/services/knw-analysis/app/main.py")
    check(all(token in knw_runtime_source for token in [
        "def create_case", "def revalidate_evidence", "def add_hypothesis",
        "def record_method_run", "def review_case", "class OutboxEventRow",
        "DenyAllAuthorizationContextAdapter", "RECORDED_NOT_EXECUTABLE_WORKER_NOT_IMPLEMENTED",
    ]), "KNW-01 vertical-slice API, fail-closed trust boundary or execution guard is incomplete")
    outbox_dispatcher_source = read_text("implementation/services/knw-analysis/app/outbox_dispatcher.py")
    check(all(token in outbox_dispatcher_source for token in [
        "with_for_update(skip_locked=True)", '"RETRYABLE"', '"DEAD_LETTER"',
        '"PUBLISHED"', "lease_expires_at", "eventId",
    ]), "KNW-01 outbox dispatcher must implement leased at-least-once delivery and retry/dead-letter states")
    adapter_source = read_text("implementation/services/knw-analysis/app/adapters.py")
    check(all(token in adapter_source for token in [
        "DenyAllAuthorizationContextAdapter", "DenyAllEvidencePackageVerifier",
        "DenyAllModelApprovalVerifier", "DenyAllDatasetReadinessVerifier",
    ]), "KNW-01 must retain deny-all defaults for external trust and governance adapters")
    print("PASS KNW-01 implementation inventory: trust adapters, governed analysis workflow and leased outbox relay present (external providers remain unconnected)")

    # Diagram views and issue register.
    diagram_files = list((ROOT / "docs/diagrams").glob("*.mmd"))
    issue_text = read_text("validation/architecture-issue-register.md")
    issue_count = len(re.findall(r"^\| OPEN-\d{3} \|", issue_text, flags=re.MULTILINE))
    check(len(diagram_files) >= 37, f"Expected at least 37 Mermaid views; found {len(diagram_files)}")
    check(issue_count >= 49, f"Expected at least 49 architecture issue records; found {issue_count}")
    print(f"PASS documentation views: {len(diagram_files)} diagrams; {issue_count} issue records")

    print("\nSysML parser validation: NOT RUN (separate required validation stage)")
    if ERRORS:
        print("\nFAILED:")
        for error in ERRORS:
            print(f" - {error}")
        return 1
    print("\nSUCCESS: repository baseline static checks passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
