# Modeling Rules, Identifiers and Configuration Control

- Document ID: `KAFIL-GOV-MODEL-0001`
- Version: 0.1.0
- Status: Controlled engineering convention

## 1. Modeling language baseline

The textual modeling baseline is OMG SysML v2.0. Use the normative OMG language specification for package, part, connection, port, interface and requirement notation. The official OMG record identifies SysML 2.0 as a formal version adopted in September 2025.

Reference: https://www.omg.org/spec/SysML/2.0/

Textual syntax is not considered parser-validated until it has been imported into a conformant SysML v2 toolchain and a validation report has been committed.

## 2. Repository identity scheme

| Element | Pattern | Example |
|---|---|---|
| System requirement | `KAFIL-SYS-NNN` | `KAFIL-SYS-001` |
| Architecture document | `KAFIL-ARCH-{VIEW}-NNNN` | `KAFIL-ARCH-DATA-0001` |
| Canonical module | `KAFIL-MOD-{LAYER}-{NNN}` | `KAFIL-MOD-L1-001` |
| Original module ID | Preserve source text | `M3`, `M4-A` |
| Candidate service | `KAFIL-SVC-{DOMAIN}-{NN}` | `KAFIL-SVC-FUS-01` |
| F0 service capability | `KAFIL-F0-SVC-NN` | `KAFIL-F0-SVC-01` |
| Architecture decision | `ADR-NNN` | `ADR-002` |
| Verification activity | `VV-{DOMAIN}-NNN` | `VV-ARCH-001` |
| Interface catalogue | `KAFIL-IF-{DOMAIN}-NNNN` | `KAFIL-IF-DATA-0001` |

## 3. Source identity versus canonical identity

- Source IDs are immutable provenance values.
- Canonical IDs provide uniqueness across the new engineering repository.
- When a source ID is repeated in another layer/document, preserve both occurrences and key the crosswalk by canonical ID.
- Never alter an original source identifier to resolve a collision.
- Every imported data record includes source repository, ref, path, source symbol and source blob SHA.

## 4. Model element metadata

Every major model element should include:
- stable ID;
- name and concise definition;
- element type and owning package;
- source/provenance label;
- lifecycle status;
- owner or accountable role (when known);
- relationships and interface references;
- requirements satisfied (only when justified);
- verification method and evidence state;
- security/privacy/implementation gate.

Do not claim ownership where it has not been decided; use `TBD` or `PROPOSED`.

## 5. Provenance vocabulary

- `SOURCE_VERBATIM`
- `SOURCE_NORMALIZED`
- `ENGINEERING_DERIVED`
- `PROPOSED`
- `ACCEPTED_DECISION`
- `MISSING_SOURCE`
- `CONFLICT`
- `RESTRICTED_IMPLEMENTATION`

## 6. Status vocabulary

- `PROPOSED`
- `ACCEPTED`
- `IMPLEMENTED`
- `VERIFIED`
- `DEFERRED`
- `RESTRICTED`
- `CONFLICT`
- `SOURCE_RECOVERY_NEEDED`

A model can be syntactically valid but semantically incomplete. A requirement can be modeled but not verified. These statuses must never be conflated.

## 7. Configuration management

- Main branch contains controlled baseline artifacts.
- Each material architecture change is accompanied by an ADR or revision record.
- Avoid multi-purpose commits; use scoped messages.
- Model source and rendered diagrams must be traceable to the same commit.
- Baseline release tags are created only after model validation and architecture review.
- Changes to accepted decisions require explicit decision-owner approval.

## 8. Model validation stages

1. Lexical and syntax parsing.
2. Package/import and reference resolution.
3. Type conformance and structural consistency.
4. Relationship multiplicity and interface consistency.
5. Requirements traceability and verification-case consistency.
6. Semantic/engineering review.
7. Approved baseline publication.

## 9. Current toolchain state

No SysML v2 parser is available in the active execution environment at this stage. Model files are written against OMG SysML v2.0 textual notation examples but remain `NOT_PARSER_VALIDATED`. This is a declared limitation, not a pass result.
