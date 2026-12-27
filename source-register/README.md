# Source Register and Provenance Rules

## Purpose

This register protects the integrity of project inputs. Source statements, derived engineering interpretations, and newly proposed design decisions must remain distinguishable.

## Primary sources and archived snapshots

| Source | New-repo artifact | Source revision / identifier | Status |
|---|---|---|---|
| 69-module catalogue | `module-catalog/69-module-source-catalog.json` | `deliveryDocumentData.ts` · blob `a75c1095aa0749667ed08dca7eec02b35791686a` | 69/69 imported |
| 133-diagram atlas | `source-register/diagram-atlas-133.json` | `diagramAtlasData.ts` · blob `78d0a3c8ea46d94cf9bad0e0e075a950873cd8af` | 133/133 imported |
| Architecture engine | `source-register/snapshots/legacy-architecture.ts` | `architecture.ts` · blob `8963d68bf5893c6e99436962fb482de8b4b7c368` | Snapshot archived |
| Initial SysML package records | `source-register/snapshots/legacy-sysmlData.ts` | `sysmlData.ts` · blob `925c0bb5fb9e23e48ca28d8c4c749d7e66a2fa32` | Snapshot archived |
| Sequence and system design rows | `source-register/snapshots/legacy-sysmlSequenceData.ts` | `sysmlSequenceData.ts` · blob `5ff86a43d7ec5aaa939ed6470ef06f6e59cd9466` | Snapshot archived |
| Ontology and engineering records | `source-register/snapshots/legacy-palantirOntologyData.ts` | `palantirOntologyData.ts` · blob `018fe2776b6b160b69e57c9b4fa07e40c4dd940b` | Snapshot archived |
| Delivery document source | `source-register/snapshots/legacy-deliveryDocumentData.ts` | `deliveryDocumentData.ts` · same blob as module catalogue | Snapshot archived |
| Diagram atlas source | `source-register/snapshots/legacy-diagramAtlasData.ts` | `diagramAtlasData.ts` · same blob as atlas import | Snapshot archived |

## Conversation source inventory

| Source | Known content | Status |
|---|---|---|
| `4.5.6.md` | Earlier architecture batches including L3/L4 and related system-design material | Available in conversation/library source; import/line-level traceability pending |
| `7, 8.md` | Data architecture, data models, data flows and governance | Available in conversation/library source; import/line-level traceability pending |
| Batch 11–12 | Security, deployment, network, Kubernetes, CI/CD, HA, DR and federation | Content consolidated from prior review; independent source-pack archive pending |
| Batch 13 | AI/ML architecture | Content consolidated from prior review; independent source-pack archive pending |
| Batch 14 | Operational architecture | Content consolidated from prior review; independent source-pack archive pending |
| Batch 15 | Behavioral architecture and state models | Content consolidated from prior review; independent source-pack archive pending |
| Batch 16 | DevOps and governance | Content consolidated from prior review; independent source-pack archive pending |
| Batch 17 | QA, business and DDD material | Partial. BR5 and DM1–DM4 diagram specifications do exist in the 133-item atlas; full independent detailed source packs remain recovery-needed |
| Batch 03, 05, 09, 10 | Source batches referenced by project history | Independent source content recovery required |

## Partial input/output detail import

The legacy `architecture.ts` source provides 44 additional module records: 42 of the 69 L1–L7 modules plus two F0 variants. The 42 vertical-layer records include names, missions, algorithms, input labels, output labels and source target strings.

- `source-register/legacy-module-detail-import.json` preserves the partial 44-record source.
- `module-catalog/69-module-enriched-catalog.json` joins the 42 available records with the 69-module canonical catalogue.
- `traceability/module-source-discrepancies.csv` records source differences.

The two catalogues differ in at least one source field for all 42 matched records. The 27 remaining vertical modules have no detailed input/output record in that legacy architecture file. Neither source has been silently overwritten or selected as authoritative for conflicting fields.

## Diagram completeness clarification

The source atlas includes all 133 diagram identifiers and their structured card specifications, including BR5, DM1, DM2, DM3 and DM4. The atlas import preserves category, title, standard, archetype, layer accent, core label, nodes, flow note and metric tag.

A diagram card/specification is not equivalent to a full detailed engineering source pack, rendered diagram, validated SysML model, or included PDF page. These evidence states are tracked separately.

## Legacy model inventory

See `source-register/legacy-model-inventory.json` for the inventory of the original SysML-like package records, sequence messages, ontology entities and engineering records. Those source objects are not automatically treated as normatively valid SysML v2 constructs or verified measurements.

## Provenance labels

- `SOURCE_VERBATIM` — directly preserved source statement.
- `SOURCE_NORMALIZED` — formatting or terminology normalized without changing meaning.
- `ENGINEERING_DERIVED` — engineering interpretation derived from source material.
- `PROPOSED` — new proposal not yet accepted.
- `ACCEPTED_DECISION` — explicit project-owner decision.
- `MISSING_SOURCE` — referenced source content not available for inspection.
- `CONFLICT` — two or more sources disagree.
- `RESTRICTED_IMPLEMENTATION` — retained as source capability, but not specified as an operational implementation.

## Identifier preservation

Original IDs are immutable provenance keys. If an ID is reused in different layers or documents, preserve each occurrence with its source context and assign a separate canonical key. Never silently rename or merge source IDs.

Known collisions requiring crosswalk:
- `M3` occurs in L5 as S-Sim and elsewhere in the source catalogue.
- `M5`, `M7`, and `M9` occur in more than one context.
- Data architecture identifiers differ between older batches and the repository atlas.

## Reconciliation rules

1. Keep source record and canonical model element linked.
2. Record conflicts explicitly with both source references.
3. Do not infer missing content from a diagram title alone.
4. Preserve all 69 module records and all 133 diagram identifiers when importing the catalogue.
5. Keep source capability preservation separate from implementation authorization.
