# SysML v2 Toolchain Selection and Validation Plan

- Document ID: `KAFIL-GOV-SYSML-TOOLCHAIN-0001`
- Version: 0.1.0
- Status: Recommended candidate toolchain; installation and repository parse not yet executed

## 1. Language authority

The normative language baseline is OMG SysML v2.0. The official OMG specification is the source of truth for language semantics, syntax, standard library and conformance.

- OMG SysML 2.0: https://www.omg.org/spec/SysML/2.0
- Official release and pilot implementation: https://github.com/Systems-Modeling/SysML-v2-Release
- Pilot implementation installation guidance: https://github.com/Systems-Modeling/SysML-v2-Release/blob/master/INSTALL.md

## 2. Recommended parser/tool candidate

The latest official pilot implementation release observed during this architecture baseline review is **2026-10**. Its release notes identify the associated Eclipse integration version as **0.64.0** and the supported Eclipse IDE baseline as **2025-12**. The official installation guide must be consulted for the exact JDK and installation prerequisites.

Recommended initial validation toolchain:
- SysML v2 Pilot Implementation release: 2026-10.
- Eclipse IDE integration: 0.64.0.
- Eclipse IDE baseline: 2025-12.
- Java/JDK: exact supported version from the pinned release's installation guide.
- Standard library: the library shipped with the same pinned release.

This is a pilot/reference implementation used for engineering validation. It must not be described as a formal conformance certification of KAFIL or as proof of requirement satisfaction.

## 3. Pinning policy

Before enabling parser validation in CI, pin:
- release tag and commit SHA;
- Eclipse/plugin distribution checksum;
- JDK vendor and version;
- SysML standard library release and checksum;
- parser configuration and command/API invocation;
- validation runner image and dependency lock.

Do not use a floating `master`, `latest` or unpinned update site in a controlled baseline.

## 4. Model loading order

Use `sysml/model-manifest.json` as the package manifest. The intended dependency order is:
1. KAFIL_Core
2. KAFIL_Functional_Architecture
3. KAFIL_Data_Contracts
4. KAFIL_Domain_Model
5. KAFIL_System_Requirements
6. KAFIL_System_Context
7. KAFIL_Application_Architecture
8. KAFIL_Behavior_Architecture
9. KAFIL_Verification_Architecture
10. KAFIL_Deployment_Architecture

The standard library package `VerificationCases` is imported from the selected SysML v2 implementation; it is not copied into the KAFIL source tree.

## 5. Required parser validation sequence

### Stage A — Syntax
- Invoke the pinned MontiCore CLI once against the complete `sysml/` directory using `-i <directory>`.
- Let the CLI create artifact symbol tables for all parsed SysML files before reference completion and CoCo execution.
- Retain the full CLI log and summary against the exact repository commit.
- Reject parser errors; do not treat independent single-file parsing as a global model pass.

### Stage B — Resolution
- Resolve package imports and standard-library dependencies in the single global artifact scope.
- Resolve referenced definitions, usages, features, ports, parts and types across package boundaries.
- Check qualified names and duplicate definitions; preserve any allowed external library dependency as a distinct dependency, not a fabricated local package.

### Stage C — Structural / semantic consistency
- Check part typing, connection typing, port direction and interface conformance.
- Check state transition source/target and trigger typing.
- Check requirement definition and verification objective links.
- Check deployment package dependency resolution.
- Report all unresolved or weakly typed relationships.

### Stage D — Engineering review
- Review whether the model expresses the intended system and not only valid syntax.
- Confirm source provenance, implementation gates and human-authorization semantics.
- Confirm F0 remains horizontal and L1–L7 remain the approved functional decomposition.
- Confirm no service candidate has been elevated to approved implementation without an ADR.

### Stage E — Reproducible evidence
For every run, archive:
- exact commit SHA;
- toolchain release and commit;
- Java/Eclipse/plugin versions;
- command or API invocation;
- validation timestamp;
- diagnostics report;
- model export or diagram generation output;
- reviewer and disposition of warnings.

## 6. CI integration strategy

Phase 1 (current):
- static repository integrity checks;
- JSON Schema Draft 2020-12 validation;
- YAML syntax and baseline structure checks for OpenAPI/AsyncAPI;
- package manifest, identifier, traceability and diagram inventory checks.

Phase 2:
- install the pinned MontiCore SysML v2 CLI in a dedicated runner;
- parse the entire `sysml/` directory in one global symbol context (not one CLI invocation per file);
- validate package loading and cross-package symbol completion;
- upload an immutable global-model log and summary bound to the exact commit SHA.

Phase 3:
- add model-diff checks, qualified-name/type checks, generated diagram comparison and review gates.
- Do not silently auto-rewrite model source to satisfy a parser; propose a model correction and preserve review history.

## 7. Current validation status

- Static repository checks: enabled in GitHub Actions.
- JSON Schema checks: enabled.
- OpenAPI/AsyncAPI YAML parsing and structural checks: enabled.
- Dedicated OpenAPI/AsyncAPI conformance validators: not configured.
- SysML v2 parser: **GLOBAL MODEL RUN PENDING**. An earlier diagnostic run parsed each package independently and produced false cross-package unresolved-reference failures; it is not accepted as a global model pass.
- SysML semantic engineering review: **IN PROGRESS**, separate from parser acceptance.
- Requirement verification execution: **NOT RUN**.

The model manifest deliberately preserves `parserValidationStatus = PENDING_CI_GLOBAL_MODEL_VALIDATION` until the global-directory parser run succeeds and its immutable report is committed. A parser pass remains distinct from engineering semantic review, formal OMG conformance, requirement verification and owner acceptance.
