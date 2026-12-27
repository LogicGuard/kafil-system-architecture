# KAFIL Requirements Engineering Package

## Controlled requirement sets

| Set | Artifact | Count | Provenance / status |
|---|---|---:|---|
| System requirements | [00-requirements-baseline.md](00-requirements-baseline.md) | 17 | Derived top-level system requirements; baseline |
| Legacy source requirement inventory | [source-requirements-catalog.json](source-requirements-catalog.json) | 90 claimed; 8 explicit statements recovered | Source claim not independently verified; full text recovery required |
| Derived architecture requirements | [02-derived-architecture-requirements.md](02-derived-architecture-requirements.md) | 16 | Engineering-derived; proposed |
| Derived requirement machine register | [derived-architecture-requirements.csv](derived-architecture-requirements.csv) | 16 | Source-separated structured register |

## Rules

1. Source requirement identifiers and statements remain immutable provenance.
2. Missing source requirement text is not invented from category titles.
3. System requirements use `KAFIL-SYS-NNN`.
4. Architecture-derived requirements use `KAFIL-DREQ-DOM-NNN` and remain explicitly labeled `ENGINEERING_DERIVED`.
5. Every derived requirement has parent system requirements, architecture allocation and verification method.
6. Requirement approval and verification are separate states.
7. A parser pass does not prove requirement satisfaction.
8. No requirement is marked verified without committed test/evidence references and review.

## Current completeness

- 17 top-level system requirement definitions are present in SysML.
- 16 proposed derived architecture requirements are present in a separate SysML package and CSV.
- The legacy source code claims 90 requirement statements (50 IR + 40 OR), but only group ranges and eight explicit examples have been recovered in the inspected model file.
- Full original requirement packs must be recovered before claiming source-level requirement completeness.
