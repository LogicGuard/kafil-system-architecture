# Diagram-to-SysML Traceability Proposal

- Document ID: KAFIL-TRACE-DIAGRAM-SYSML-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED MAPPING — ELEMENT-LEVEL REVIEW REQUIRED

This register proposes a SysML package and supporting-source target for each of the 72 Mermaid views. It does not assert that a diagram is generated from SysML, that all nodes/edges already have stable model IDs, or that its semantics have been approved.

## Mapping policy

- Mapping confidence HIGH means the file purpose directly matches a named package or module family. It is still a proposed mapping.
- Mapping confidence MEDIUM means the view spans several systems, contracts or external source registers and needs line-by-line alignment.
- Mapping confidence LOW means source semantics, ownership or provenance must be recovered before assigning a definitive package mapping.
- All entries remain PROPOSED_TRACE_TARGET_REVIEW_REQUIRED, NOT_VISUALLY_REVIEWED and NOT_MODEL_CONFORMANCE_VALIDATED until a reviewer traces every important node, edge, guard and label to source-model IDs.

The row-level map is in `traceability/diagram-to-sysml-package-candidate-map.csv`.

## Required review

For each diagram, the reviewer must verify:
1. The source and destination package names exist in the manifest.
2. Every key node maps to a system, component, service, module, contract or requirement ID.
3. Every edge maps to a declared relationship, interface, allocation, flow, transition or dependency.
4. Trust boundaries, gates, ownership and prohibited functions have not been weakened.
5. The Mermaid view matches the SysML baseline SHA, or is explicitly recorded as a historical/source view.
6. Visual quality, layout and readability are acceptable.

## Current decision

The 72 Mermaid sources have previously passed syntactic rendering. They are not yet a model-linked architecture atlas. This proposed mapping closes the inventory gap only after element-level review and explicit reviewer acceptance.
