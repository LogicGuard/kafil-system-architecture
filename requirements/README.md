# KAFIL Requirements Engineering Package

## Controlled requirement sets

| Set | Artifact | Count | Provenance / status |
|---|---|---:|---|
| Top-level system requirements | [00-requirements-baseline.md](00-requirements-baseline.md) | 17 | System baseline; verification pending |
| Legacy source requirement inventory | [source-requirements-catalog.json](source-requirements-catalog.json) | 90 claimed; 8 explicit statements recovered | Source claim not independently verified; full text recovery required |
| General derived architecture requirements | [02-derived-architecture-requirements.md](02-derived-architecture-requirements.md) | 16 | Engineering-derived; proposed |
| Edge-derived architecture requirements | [03-derived-edge-requirements.md](03-derived-edge-requirements.md) | 16 | Engineering-derived; proposed |

## Machine-readable registers

- [General derived architecture requirements](derived-architecture-requirements.csv)
- [Edge-derived requirements](derived-edge-requirements.csv)
- [Unified requirement digital thread (49 rows)](../traceability/requirement-digital-thread.csv)
- [Stakeholder needs to requirements](../traceability/stakeholder-needs-to-requirements.csv)

## Engineering rules

1. Source requirement identifiers and statements remain immutable provenance.
2. Missing source requirement text is not invented from category titles.
3. System requirements use `KAFIL-SYS-NNN`.
4. Architecture-derived requirements use `KAFIL-DREQ-*` and remain explicitly labeled `ENGINEERING_DERIVED`.
5. Every derived requirement has parent system requirements, architecture allocation and verification method.
6. Requirement approval, design allocation, verification and stakeholder validation are distinct states.
7. A parser pass does not prove requirement satisfaction.
8. No requirement is marked verified without committed test/evidence references and review.

## Current completeness

- 17 top-level system requirement definitions are present in SysML.
- 16 general architecture-derived requirements are present in a separate SysML package and CSV.
- 16 Edge-derived requirements are present in a separate SysML package and CSV.
- The unified requirement digital thread contains 49 rows (17 system + 16 general derived + 16 Edge derived).
- The legacy source code claims 90 requirement statements (50 IR + 40 OR), but only group ranges and eight explicit examples have been recovered in the inspected model file.
- Full original requirement packs must be recovered before claiming source-level requirement completeness.
