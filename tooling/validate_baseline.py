#!/usr/bin/env python3
"""Static integrity checks for the KAFIL architecture baseline.

This script checks repository data consistency and JSON Schema validity.
It does NOT parse SysML v2 and must never be treated as SysML parser evidence.
"""
from __future__ import annotations

import csv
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


def parser_validation_is_evidence_backed(manifest: Any) -> bool:
    """Accept an explicit pending state or a whole-model parse pass with matching evidence."""
    if not isinstance(manifest, dict):
        return False
    status = manifest.get("parserValidationStatus")
    pending_states = {
        "NOT_PARSER_VALIDATED",
        "PENDING_CI_MONTICORE_SYNTAX_VALIDATION",
        "PENDING_CI_GLOBAL_MODEL_VALIDATION",
    }
    if status in pending_states:
        return True
    if status != "WHOLE_MODEL_PARSE_PASS":
        return False
    evidence = manifest.get("parserEvidence", {})
    toolchain = manifest.get("toolchain", {})
    packages = manifest.get("packages", [])
    return (
        isinstance(evidence, dict)
        and isinstance(toolchain, dict)
        and evidence.get("result") == "PASS"
        and evidence.get("workflowRunId") == toolchain.get("validationRunId")
        and evidence.get("commitSha") == toolchain.get("lastSuccessfulCommit")
        and evidence.get("sourceFileCount") == len(packages)
        and evidence.get("scope") == "whole-model-parse-and-parser-supported-checks"
    )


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
    event_gap_register = read_json("interfaces/event-contract-gap-register.json")
    service_slo_rows = read_csv("traceability/service-slo-register.csv")
    service_gate_conformance = read_csv("module-catalog/service-module-gate-conformance.csv")
    service_dependency_rows = read_csv("traceability/service-dependency-matrix.csv")
    derived_requirements = read_csv("requirements/derived-architecture-requirements.csv")
    derived_verification = read_csv("traceability/derived-requirements-verification.csv")
    edge_requirements = read_csv("requirements/derived-edge-requirements.csv")
    edge_verification = read_csv("traceability/edge-requirements-verification.csv")
    edge_service_allocation = read_json("module-catalog/edge-service-allocation.json")
    edge_tests = read_csv("validation/edge-verification-test-campaign.csv")
    cross_system_behavior_cases = read_csv("validation/cross-system-behavior-verification-campaign.csv")
    edge_fmea = read_csv("validation/edge-fmea-register.csv")
    digital_thread = read_csv("traceability/requirement-digital-thread.csv")
    ontology = read_json("source-register/legacy-ontology-import.json")
    ddd_variants = read_json("source-register/ddd-context-source-variants.json")
    f0_variants = read_json("source-register/f0-source-variants.json")
    system_decomposition = read_json("system-catalog/system-decomposition.json")
    module_system_allocation = read_csv("traceability/module-to-system-allocation.csv")
    module_design_register = read_csv("module-catalog/module-internal-design-register.csv")
    system_interface_register = read_csv("system-catalog/system-interface-register.csv")
    system_boundary_ports = read_csv("traceability/system-boundary-port-coverage.csv")
    check(len(system_boundary_ports) >= 41, "System boundary port coverage must retain at least 41 trace rows")
    boundary_keys = [(x.get("system_id"), x.get("interface_id")) for x in system_boundary_ports]
    check(len(boundary_keys) == len(set(boundary_keys)), "System boundary port coverage contains duplicate system/interface keys")
    for boundary in system_boundary_ports:
        source_path = boundary.get("sysml_package", "")
        port_name = boundary.get("sysml_port", "")
        port_type = boundary.get("port_type", "")
        source = read_text(source_path)
        declaration = f"port {port_name} : {port_type};"
        check(declaration in source,
              f"System boundary trace does not match SysML port declaration: {boundary.get('system_id')} {boundary.get('interface_id')} {port_name}:{port_type}")
    internal_flows = read_csv("traceability/component-internal-flow-coverage.csv")
    check(len(internal_flows) >= 10, "Runtime component internal-flow trace must contain at least 10 typed flows")
    internal_flow_keys = [(x.get("system_id"), x.get("flow_id")) for x in internal_flows]
    check(len(internal_flow_keys) == len(set(internal_flow_keys)), "Component internal-flow trace contains duplicate keys")
    for flow in internal_flows:
        source = read_text(flow.get("sysml_package", ""))
        producer_declaration = f"port {flow.get('producer_port', '')} : {flow.get('producer_port_type', '')};"
        consumer_declaration = f"port {flow.get('consumer_port', '')} : {flow.get('consumer_port_type', '')};"
        exchange_declaration = f"interface {flow.get('exchange_name', '')} : {flow.get('exchange_type', '')}"
        connection_statement = f"connect {flow.get('producer_instance', '')}.{flow.get('producer_port', '')} to {flow.get('consumer_instance', '')}.{flow.get('consumer_port', '')};"
        check(producer_declaration in source and consumer_declaration in source and exchange_declaration in source and connection_statement in source,
              f"Component internal-flow trace does not match typed SysML ports/connection: {flow.get('system_id')} {flow.get('flow_id')}")
    system_architecture_coverage = read_csv("traceability/system-internal-architecture-coverage.csv")
    check(len(system_architecture_coverage) == 15, f"Expected 15 logical system architecture coverage records; found {len(system_architecture_coverage)}")
    system_coverage_ids = [x.get("system_id") for x in system_architecture_coverage]
    check(len(system_coverage_ids) == len(set(system_coverage_ids)), "System architecture coverage contains duplicate system IDs")
    total_components = total_ports = total_internal_connections = 0
    for coverage in system_architecture_coverage:
        source = read_text(coverage.get("sysml_model", ""))
        component_count = len(re.findall(r"^\s{8}part\s+(?!def)[a-z][A-Za-z0-9_]*\s*:\s*[A-Z][A-Za-z0-9_]*\s*;", source, flags=re.MULTILINE))
        port_count = len(re.findall(r"^\s*port\s+[A-Za-z0-9_]+\s*:\s*[~A-Za-z0-9_]+\s*;", source, flags=re.MULTILINE))
        connection_count = len(re.findall(r"^\s*connect\s+[A-Za-z0-9_.]+\s+to\s+[A-Za-z0-9_.]+\s*;", source, flags=re.MULTILINE))
        check(component_count == int(coverage.get("component_parts", -1)),
              f"Component count drift in {coverage.get('system_id')}: register={coverage.get('component_parts')} source={component_count}")
        check(port_count == int(coverage.get("typed_port_declarations", -1)),
              f"Typed port count drift in {coverage.get('system_id')}: register={coverage.get('typed_port_declarations')} source={port_count}")
        check(connection_count == int(coverage.get("internal_connect_statements", -1)),
              f"Internal connection count drift in {coverage.get('system_id')}: register={coverage.get('internal_connect_statements')} source={connection_count}")
        total_components += component_count
        total_ports += port_count
        total_internal_connections += connection_count
    check((total_components, total_ports, total_internal_connections) == (143, 364, 120),
          f"System architecture coverage baseline drift: {(total_components, total_ports, total_internal_connections)}")
    sys_plt_002_components = read_csv("system-catalog/SYS-PLT-002-component-register.csv")
    sys_plt_002_interfaces = read_csv("system-catalog/SYS-PLT-002-interface-register.csv")
    sys_plt_003_components = read_csv("system-catalog/SYS-PLT-003-component-register.csv")
    sys_plt_003_interfaces = read_csv("system-catalog/SYS-PLT-003-interface-register.csv")
    sys_dom_001_components = read_csv("system-catalog/SYS-DOM-001-component-register.csv")
    sys_plt_004_components = read_csv("system-catalog/SYS-PLT-004-component-register.csv")
    sys_plt_004_interfaces = read_csv("system-catalog/SYS-PLT-004-interface-register.csv")
    sys_dom_001_interfaces = read_csv("system-catalog/SYS-DOM-001-interface-register.csv")
    edge_technology_decisions = read_csv("system-catalog/edge-technology-decision-register.csv")
    edge_profile_technology = read_csv("system-catalog/edge-profile-technology-allocation.csv")
    edge_component_technology = read_csv("system-catalog/edge-component-technology-mapping.csv")
    f0_architecture = read_json("system-catalog/f0-architecture-reconciliation.json")
    f0_components = read_csv("system-catalog/F0-component-register.csv")
    f0_interfaces = read_csv("system-catalog/F0-interface-register.csv")
    f0_source_crosswalk = read_csv("traceability/f0-source-to-canonical-crosswalk.csv")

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
        eligible_gates = {
            "ALLOWED_WITH_GUARDS",
            "AUTHORIZED_DEFENSIVE_ONLY",
            "GUARDED_HIGH_LEVEL",
            "GUARDED_HUMAN_GOVERNED",
        }
        blocked_gates = {"RESTRICTED_REDESIGN", "EXCLUDE_OPERATIONAL_IMPLEMENTATION"}
        eligible_source_ids = {
            x.get("source_module_id") for x in module_design_register
            if x.get("implementation_gate") in eligible_gates
        }
        blocked_source_ids = {
            x.get("source_module_id") for x in module_design_register
            if x.get("implementation_gate") in blocked_gates
        }
        draft_rows = [x for x in module_design_register if x.get("internal_design_status") == "PROPOSED_INTERNAL_DESIGN_DRAFT"]
        not_designed_rows = [x for x in module_design_register if x.get("internal_design_status") == "NOT_DESIGNED"]
        draft_source_ids = {x.get("source_module_id") for x in draft_rows}
        not_designed_source_ids = {x.get("source_module_id") for x in not_designed_rows}
        check(len(eligible_source_ids) == 48 and len(draft_rows) == 48
              and draft_source_ids == eligible_source_ids,
              "All and only the 48 gate-eligible modules must have proposed internal design drafts")
        check(len(blocked_source_ids) == 21 and len(not_designed_rows) == 21
              and not_designed_source_ids == blocked_source_ids,
              "All 20 restricted and one excluded module must remain NOT_DESIGNED")
        check(all(x.get("implementation_gate") in eligible_gates for x in draft_rows),
              "A restricted or excluded module entered the internal-design draft set")
        check(all(x.get("internal_design_status") == "NOT_DESIGNED"
                  for x in module_design_register
                  if x.get("implementation_gate") in blocked_gates),
              "Restricted/excluded modules must not receive operational internal designs")
        check(all(x.get("internal_design_status") in {"PROPOSED_INTERNAL_DESIGN_DRAFT", "NOT_DESIGNED"}
                  for x in module_design_register),
              "Module design status contains an unrecognized state")
        check(all(x.get("internal_design_spec_path") for x in draft_rows),
              "Every module design draft must reference its design specification")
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
        check(all((ROOT / x.get("internal_design_spec_path", "")).is_file() for x in draft_rows),
              "A module design register path does not resolve to an existing design sheet")
        module_flow_rows = read_csv("module-catalog/module-internal-component-flow-register.csv")
        check(len(module_flow_rows) == 196, f"Expected 196 module internal-flow records; found {len(module_flow_rows)}")
        flow_module_ids = {x.get("canonical_module_id") for x in module_flow_rows}
        check(flow_module_ids == {x.get("canonical_module_id") for x in draft_rows},
              "Internal-flow register must cover all and only the 48 design-eligible modules")
        flow_ids = [x.get("flow_id") for x in module_flow_rows]
        check(len(flow_ids) == len(set(flow_ids)), "Module internal-flow IDs must be unique")
        flow_sources = {"L1":"sysml/02-structure/04_L1_Guarded_Module_Designs.sysml","L2":"sysml/02-structure/05_L2_Guarded_Module_Designs.sysml","L3":"sysml/03-modules/01_L3_Knowledge_Module_Architecture.sysml","L4":"sysml/03-modules/02_L4_Decision_Module_Architecture.sysml","L5":"sysml/03-modules/03_L5_Planning_Module_Architecture.sysml","L6":"sysml/03-modules/04_L6_Simulation_Module_Architecture.sysml","L7":"sysml/03-modules/05_L7_Workflow_Governance_Module_Architecture.sysml"}
        module_source_text = {layer: read_text(path) for layer, path in flow_sources.items()}
        for flow in module_flow_rows:
            source = module_source_text.get(flow.get("layer"), "")
            connector = f"connect {flow.get('producer_component_usage')}.moduleOutput to {flow.get('consumer_component_usage')}.moduleInput;"
            check(connector in source, f"Module flow {flow.get('flow_id')} does not resolve to a SysML connector")
            check(f"part def {flow.get('producer_component_type')} :" in source and f"part def {flow.get('consumer_component_type')} :" in source,
                  f"Module flow {flow.get('flow_id')} has an unresolved component type")
        for row in draft_rows:
            design_text = read_text(row.get("internal_design_spec_path", ""))
            check("## 14. Internal component interaction and interface design" in design_text,
                  f"Missing internal interaction design section for {row.get('canonical_module_id')}")
        blocked_ids = {x.get("canonical_module_id") for x in not_designed_rows}
        check(not (blocked_ids & flow_module_ids), "Restricted/excluded module entered operational internal-flow register")
        restricted_design_rows = read_csv("module-catalog/restricted-design-dispositions/restricted-design-envelope-register.csv")
        check(len(restricted_design_rows) == 21,
              f"Expected 21 restricted redesign envelopes; found {len(restricted_design_rows)}")
        restricted_doc_ids = {x.get("canonical_module_id") for x in restricted_design_rows}
        check(restricted_doc_ids == blocked_ids,
              "Restricted redesign envelope register must cover all and only the 21 restricted/excluded modules")
        for disposition in restricted_design_rows:
            disposition_text = read_text(disposition.get("disposition_document", ""))
            check("non-operational redesign and assurance envelope" in disposition_text,
                  f"Restricted disposition document missing controlled scope label: {disposition.get('canonical_module_id')}")
            check(not re.search(r"^\\s*(?:part def|connect)\\s+", disposition_text, flags=re.MULTILINE),
                  f"Restricted module {disposition.get('canonical_module_id')} must not contain operational component/connect designs")
        check(all(x.get("technology_status") == "NOT_SELECTED" for x in module_design_register),
              "Module technology selections must remain NOT_SELECTED until ADR approval")
        check(all(x.get("verification_status") in {"NOT_DEFINED", "NOT_RUN"} for x in module_design_register),
              "Module verification status must remain NOT_RUN/NOT_DEFINED until evidence is recorded")
        check(len(system_interface_register) == 15,
              f"Expected 15 logical system-interface records; found {len(system_interface_register)}")
        system_interface_ids = [x.get("interface_id") for x in system_interface_register]
        check(all(system_interface_ids) and len(set(system_interface_ids)) == 15,
              "The 15 logical system-interface records must have 15 unique non-empty IDs")
        check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" for x in system_interface_register),
              "System interface register must not imply physical/interface design completion")
        check(all(x.get("protocol_or_transport") == "NOT_SELECTED" for x in system_interface_register),
              "System interface transport must remain NOT_SELECTED")
        for system_id, components, interfaces, expected_components, expected_interfaces in [
            ("KAFIL-SYS-PLT-002", sys_plt_002_components, sys_plt_002_interfaces, 10, 12),
            ("KAFIL-SYS-PLT-003", sys_plt_003_components, sys_plt_003_interfaces, 10, 12),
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
            check(all(x.get("implementation_status") == "PROPOSED_LOGICAL_COMPONENT" and
                      x.get("technology_status") == "NOT_SELECTED" and
                      x.get("verification_status") == "NOT_VERIFIED" for x in components),
                  f"{system_id} components must remain logical, unselected and unverified")
            check(len(interfaces) == expected_interfaces and
                  len({x.get("interface_id") for x in interfaces}) == expected_interfaces,
                  f"{system_id} interface register count or IDs are invalid")
            check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" and
                      x.get("protocol_transport") == "NOT_SELECTED" for x in interfaces),
                  f"{system_id} interfaces must remain logical-only and transport-unselected")
        plt002 = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-PLT-002"), {})
        plt003 = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-PLT-003"), {})
        check(plt002.get("candidateServices") == ["KAFIL-F0-SVC-07"],
              "SYS-PLT-002 must not claim OPS-02 as an identity/policy authority owner")
        check(plt003.get("candidateServices") == [],
              "SYS-PLT-003 organizational governance authority must not be inferred as an approved microservice")

        check(any(x.get("package") == "KAFIL_Identity_Trust_Architecture" for x in manifest.get("packages", [])),
              "SYS-PLT-002 SysML package is missing from the manifest")

        plt004 = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-PLT-004"), {})
        check(plt004.get("detailedDesignStatus") == "PROPOSED_SYSTEM_DEFINITION_DRAFT" and
              plt004.get("logicalComponentCount") == 10 and plt004.get("logicalInterfaceCount") == 12,
              "SYS-PLT-004 must remain a proposed 10-component/12-interface logical design draft")
        check(plt004.get("technologySelectionStatus") == "NOT_SELECTED" and
              plt004.get("verificationStatus") == "NOT_RUN",
              "SYS-PLT-004 technology and verification status must remain unselected/unrun")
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
        check(any(x.get("package") == "KAFIL_L1_Guarded_Module_Designs" for x in manifest.get("packages", [])),
              "L1 guarded module design SysML package is missing from the manifest")
        check(any(x.get("package") == "KAFIL_Source_Acquisition_Architecture" for x in manifest.get("packages", [])),
              "SYS-DOM-001 SysML structure package is missing from the manifest")
        check(parser_validation_is_evidence_backed(manifest),
              "SysML parser status must be pending or supported by matching whole-model evidence")
        detailed = next((x for x in systems if x.get("systemId") == "KAFIL-SYS-DOM-001"), {})
        check(detailed.get("detailedDesignStatus") == "PROPOSED_SYSTEM_DEFINITION_DRAFT",
              "SYS-DOM-001 must remain a proposed system-definition draft")
        check(detailed.get("logicalComponentCount") == 11 and detailed.get("logicalInterfaceCount") == 12,
              "SYS-DOM-001 component/interface counts do not match its system catalogue record")

        check(len(sys_plt_004_components) == 10 and len({x.get("component_id") for x in sys_plt_004_components}) == 10,
              "SYS-PLT-004 must contain 10 unique proposed logical components")
        check(len(sys_plt_004_interfaces) == 12 and len({x.get("interface_id") for x in sys_plt_004_interfaces}) == 12,
              "SYS-PLT-004 must contain 12 unique logical interfaces")
        check(all(x.get("status") == "PROPOSED_LOGICAL_COMPONENT" and
                  x.get("technology_status") == "NOT_SELECTED" and
                  x.get("verification_status") == "NOT_VERIFIED" for x in sys_plt_004_components),
              "SYS-PLT-004 component records must remain proposed, technology-unselected and unverified")
        check(all(x.get("status") == "LOGICAL_ONLY_NOT_DESIGNED" and
                  x.get("protocol_transport") == "NOT_SELECTED" for x in sys_plt_004_interfaces),
              "SYS-PLT-004 interfaces must remain logical-only and technology-unselected")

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
        print(f"PASS system decomposition: {len(systems)} proposed systems; {len(module_system_allocation)} module allocations; 48 gate-eligible module design drafts; 21 restricted/excluded modules remain NOT_DESIGNED; {len(system_interface_register)} unique logical system interfaces")
        print(f"PASS SYS-DOM-001: {len(sys_dom_001_components)} proposed logical components; {len(sys_dom_001_interfaces)} logical interfaces; technology NOT_SELECTED")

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
        check(parser_validation_is_evidence_backed(manifest),
              "Edge technology package status must not overstate parser evidence")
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
        check(parser_validation_is_evidence_backed(manifest),
              "F0 package status must not overstate parser evidence")
        print(f"PASS F0: 3 source variants (2/7/8); {len(f0_components)} proposed components; {len(f0_interfaces)} logical interfaces; {len(f0_source_crosswalk)} source crosswalk rows")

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
          "Expected 40 SysML derived architecture requirement definitions")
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
    check(len(digital_thread) == 85, f"Expected 73 digital thread requirement rows; found {len(digital_thread)}")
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
        "sysml/06-behavior/03_AI_Model_Lifecycle_State_Machines.sysml",
        "sysml/05-interfaces/05_AI_Model_Lifecycle_Contracts.sysml",
        "sysml/02-structure/09_AI_ML_Model_Governance_Architecture.sysml",
        "sysml/03-requirements/01_System_Requirements.sysml",
        "sysml/03-requirements/02_Derived_Architecture_Requirements.sysml",
        "sysml/04-application/01_Candidate_Service_Architecture.sysml",
        "sysml/05-interfaces/01_Canonical_Data_Contracts.sysml",
        "sysml/05-interfaces/02_Domain_Model.sysml",
        "sysml/05-interfaces/03_Data_Persistence_Architecture.sysml",
        "sysml/05-interfaces/04_Identity_Governance_Contracts.sysml",
        "sysml/06-behavior/01_Governed_Workflow_State_Machines.sysml",
        "sysml/06-behavior/02_Identity_Governance_State_Machines.sysml",
        "sysml/07-verification/01_Verification_Cases.sysml",
        "sysml/08-deployment/01_OnPrem_Deployment_Architecture.sysml",
        "sysml/09-edge/01_Edge_Intelligence_Architecture.sysml",
        "sysml/09-edge/02_Edge_Site_Qualification_And_Hardware.sysml",
        "sysml/07-verification/02_Edge_Verification_Cases.sysml",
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
    system_interface_contracts = read_text("sysml/05-interfaces/06_System_Interface_Contracts.sysml")
    check(
        "KAFIL_System_Interface_Contracts::*" in application
        and "KAFIL_EventPublisherPort" in application
        and "KAFIL_EventSubscriberPort" in application
        and "out item domainEvent : KAFILDomainEvent;" in system_interface_contracts
        and "in item domainEvent : KAFILDomainEvent;" in system_interface_contracts,
        "Application model must expose canonical domain events through shared typed event ports",
    )
    expected_behavior_states = {
        "GovernedPlatformWorkflow",
        "LawfulOptionLifecycle",
        "OperationalAlertLifecycle",
        "KAFIL_SimulationRunLifecycle",
        "KAFIL_IntegrationContractLifecycle",
        "KAFIL_EdgeNodeTrustLifecycle",
        "KAFIL_PlatformIncidentRecoveryLifecycle",
    }
    actual_behavior_states = set(re.findall(r"state\s+def\s+([A-Za-z_][A-Za-z0-9_]*)", behavior))
    check(actual_behavior_states == expected_behavior_states,
          f"Behavioral state machine inventory mismatch: expected {sorted(expected_behavior_states)}, found {sorted(actual_behavior_states)}")
    check("state hold;" in behavior and "state stopped;" in behavior,
          "HOLD and STOP states are required")
    check("HumanResumeAuthorized" in behavior and "HumanStopAuthorized" in behavior,
          "Human-only resume and stop triggers are required")
    check(len(re.findall(r"verification\s+def\s+", verify)) == 12,
          "Expected 12 SysML verification case definitions")
    check(len(re.findall(r"objective\s+[A-Za-z_][A-Za-z0-9_]*\s*\{", verify)) == 12,
          "Each SysML verification case must have one named objective")
    check(len(re.findall(r"verify\s+[A-Za-z_][A-Za-z0-9_]*\s*;", verify)) == 63,
          "Expected 63 requirement and behavioral verification links")
    expected_behavior_cases = {"SIM_001", "SIM_002", "SIM_003", "INT_001", "INT_002", "EDGE_001", "EDGE_002", "EDGE_003", "OPS_001", "OPS_002"}
    observed_behavior_cases = {x.get("case_id") for x in cross_system_behavior_cases}
    check(observed_behavior_cases == expected_behavior_cases,
          f"Cross-system behavior campaign inventory mismatch: {sorted(observed_behavior_cases)}")
    check(all(x.get("execution_status") == "NOT_RUN" for x in cross_system_behavior_cases),
          "Architecture verification campaign must not imply execution results")
    check(len(observed_behavior_cases) == len(cross_system_behavior_cases),
          "Cross-system behavior campaign has duplicate case IDs")
    for case in cross_system_behavior_cases:
        check(f"verify {case.get('case_id')};" in verify,
              f"Cross-system behavior case is not allocated in SysML verification: {case.get('case_id')}")
        check(all(case.get(field) for field in ["machine_name", "precondition", "stimulus", "expected_state", "forbidden_transition", "evidence_required", "stop_condition"]),
              f"Cross-system behavior case has incomplete verification procedure: {case.get('case_id')}")
    check("KAFIL_OnPremisesSite" in deployment and "KAFIL_WorkerPool" in deployment,
          "On-premises deployment SysML model is missing site or worker pool definitions")
    check(all(name in deployment for name in ["ExternalIntegrationZone", "EdgeDmzZone", "ManagementZone", "ApplicationZone", "DataZone", "AiMlComputeZone", "ObservabilityZone", "BackupRecoveryZone"]),
          "On-prem deployment model must define all eight logical zones")
    check("KAFIL_QualifiedEdgeSite" in edge_site_model and "KAFIL_EdgeRootOfTrust" in edge_site_model,
          "Edge site model must define qualified site and root-of-trust types")
    check(len(re.findall(r"verification\s+def\s+", edge_verify)) == 8,
          "Expected eight SysML Edge verification cases")
    check(len(re.findall(r"verify\s+[A-Za-z_][A-Za-z0-9_]*\s*;", edge_verify)) == 16,
          "Expected 16 Edge requirement verification links")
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
    check(parser_validation_is_evidence_backed(manifest),
          "Model manifest parser status must be pending or backed by matching whole-model evidence")
    tool_candidate = manifest.get("toolchainCandidate", {}) if manifest else {}
    check(
        tool_candidate.get("officialSysMLv2Release") == "Systems-Modeling/SysML-v2-Release@2026-10"
        and tool_candidate.get("independentParser") == "MontiCore/sysmlv2@00d13755facef44d63921312efc0c9c3609d73bd"
        and tool_candidate.get("status") in {"PENDING_CI_GLOBAL_MODEL_VALIDATION", "WHOLE_MODEL_PARSE_PASS_SEMANTIC_CONFORMANCE_PENDING"},
        "SysML official baseline and independent parser must be pinned while validation remains pending",
    )
    print("PASS SysML structure inventory (static checks only; no SysML parser invoked)")

    # JSON Schema structural validation.
    try:
        from jsonschema import Draft202012Validator
        schema_paths = sorted((ROOT / "interfaces/json-schema").glob("*.schema.json"))
        for path in schema_paths:
            schema = json.loads(path.read_text(encoding="utf-8"))
            Draft202012Validator.check_schema(schema)
        check(len(schema_paths) == 57, f"Expected 57 JSON Schemas (including the KASW baseline snapshot contract); found {len(schema_paths)}")
        print(f"PASS JSON Schemas: {len(schema_paths)} Draft 2020-12 schemas valid")
    except ImportError:
        ERRORS.append("Missing jsonschema dependency; install tooling/requirements-dev.txt")
    except Exception as exc:
        ERRORS.append(f"JSON Schema validation failed: {exc}")

    # OpenAPI and AsyncAPI documents: YAML syntax and baseline structure only.
    try:
        import yaml
        openapi_path = ROOT / "interfaces/openapi/kafil-platform.openapi.yaml"
        asyncapi_path = ROOT / "interfaces/asyncapi/kafil-events.asyncapi.yaml"
        openapi_doc = yaml.safe_load(openapi_path.read_text(encoding="utf-8")) if openapi_path.is_file() else None
        asyncapi_doc = yaml.safe_load(asyncapi_path.read_text(encoding="utf-8")) if asyncapi_path.is_file() else None
        check(isinstance(openapi_doc, dict), "OpenAPI document missing or not a YAML mapping")
        check(openapi_doc.get("openapi") == "3.1.0", "OpenAPI document must declare 3.1.0")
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
        print(f"PASS interface YAML: OpenAPI {len(openapi_doc.get('paths', {}))} paths; AsyncAPI {len(asyncapi_doc.get('channels', {}))} channels")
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

    # Diagram views and issue register.
    diagram_files = list((ROOT / "docs/diagrams").glob("*.mmd"))
    issue_text = read_text("validation/architecture-issue-register.md")
    issue_count = len(re.findall(r"^\| OPEN-\d{3} \|", issue_text, flags=re.MULTILINE))
    reassessment_rows = read_csv("validation/architecture-issue-reassessment-register.csv")
    source_issue_ids = {row.get("issue_id") for row in reassessment_rows}
    closure_matrix_text = read_text("docs/00-governance/19-architecture-closure-evidence-matrix.md")
    closure_matrix_ids = []
    for line in closure_matrix_text.splitlines():
        if line.startswith("| CL-"):
            fields = line.split("|")
            if len(fields) > 2:
                for token in fields[2].split(","):
                    value = token.strip()
                    if value:
                        closure_matrix_ids.append(value if value.startswith("OPEN-") else f"OPEN-{value.zfill(3)}")
    check(len(source_issue_ids) == 59, f"Expected 59 reassessed issue records; found {len(source_issue_ids)}")
    check(set(closure_matrix_ids) == source_issue_ids,
          "Closure workstreams must cover every reassessed issue exactly at least once")
    check(len(closure_matrix_ids) == len(set(closure_matrix_ids)),
          "Closure workstreams must not assign an issue to more than one primary workstream")
    check(len(diagram_files) >= 37, f"Expected at least 37 Mermaid views; found {len(diagram_files)}")
    check(issue_count >= 49, f"Expected at least 49 architecture issue records; found {issue_count}")
    print(f"PASS documentation views: {len(diagram_files)} diagrams; {issue_count} issue records; {len(closure_matrix_ids)} closure assignments")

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
