# Source Register and Provenance Rules

## Purpose

This register protects the integrity of project inputs. Source statements, derived engineering interpretations, and newly proposed design decisions must remain distinguishable.

## Source inventory

| Source | Known content | Status |
|---|---|---|
| Existing repository `LogicGuard/kafil.arch` | Architecture atlas, 69-module catalogue, 133 diagram identifiers, initial SysML-like data, ontology and delivery-document data | Available; requires controlled extraction and crosswalk |
| Conversation source `4.5.6.md` | Earlier architecture batches including L3/L4 and other system design material | Available |
| Conversation source `7, 8.md` | Data architecture, data models, data flows and governance | Available |
| Batch 11–12 | Security, deployment, network, Kubernetes, CI/CD, HA, DR and federation | Partially consolidated |
| Batch 13 | AI/ML architecture | Partially consolidated |
| Batch 14 | Operational architecture | Partially consolidated |
| Batch 15 | Behavioral architecture and state models | Partially consolidated |
| Batch 16 | DevOps and governance | Partially consolidated |
| Batch 17 | QA, business and DDD material | Partial; BR5 and DM1–DM4 missing |
| Batch 03, 05, 09, 10 | Source batches referenced by project history | Recovery required |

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
