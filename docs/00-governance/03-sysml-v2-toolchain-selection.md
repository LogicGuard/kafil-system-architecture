# SysML v2 Toolchain Selection and Validation Plan

- Document ID: `KAFIL-GOV-SYSML-TOOLCHAIN-0001`
- Version: 0.1.0
- Status: Pinned headless CI pilot kernel installed and executed successfully; formal conformance and engineering acceptance are not claimed

## 1. Language authority

The normative language baseline is OMG SysML v2.0. The official OMG specification is the source of truth for language semantics, syntax, standard library and conformance.

- OMG SysML 2.0: https://www.omg.org/spec/SysML/2.0
- Official release and pilot implementation: https://github.com/Systems-Modeling/SysML-v2-Release
- Pilot implementation installation guidance: https://github.com/Systems-Modeling/SysML-v2-Release/blob/master/INSTALL.md

## 2. Recommended parser/tool candidate

The pinned official pilot implementation is **2026-10**, tag commit `82d26f18a72569263f1971e1156c0f5f100e0b05`, published 2026-12-02. Its bundled Jupyter SysML kernel is **0.64.0**. The matching SysML v2 release tag resolves to `15e8a465123a86a928d0021febdcaddcd8294679`. The kernel release asset `jupyter-sysml-kernel-0.64.0.zip` is pinned by SHA-256 `f6d1a50d1446396c8a1c060d84a448fbb498f178ceea99d7e232a50354afa7ac`. The official kernel installation guide specifies Java 21 or later; the Eclipse plugin installer specifies Eclipse 2025-12 (4.38) with a JDK. The headless CI flow uses Java 21 and the prebuilt Jupyter kernel rather than a GUI IDE.

Recommended initial validation toolchain:
- SysML v2 Pilot Implementation release: 2026-10, commit `82d26f18a72569263f1971e1156c0f5f100e0b05`.
- SysML v2 Release repository tag commit: `15e8a465123a86a928d0021febdcaddcd8294679`.
- Jupyter SysML kernel: 0.64.0; release asset SHA-256 is pinned in the validation workflow.
- Eclipse IDE integration: 0.64.0; Eclipse IDE baseline: 2025-12 (4.38).
- Java: JDK 21 for the headless Jupyter parser workflow.
- Standard library: packaged with the matching pilot kernel/release; do not mix libraries from another monthly release.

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
- Parse every `.sysml` source file.
- Record diagnostics by file and source span.
- Reject unresolved syntax errors.

### Stage B — Resolution
- Resolve package imports and standard library dependencies.
- Resolve every referenced definition, usage, feature and type.
- Check qualified names and duplicate definitions.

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

Phase 2 (current controlled CI implementation):
- download the pinned Jupyter SysML kernel 0.64.0 from the official 2026-10 pilot release and verify its SHA-256;
- load every manifest package in topological dependency order through the SysML kernel;
- capture parser/resolution diagnostics and upload an immutable JSON report tied to the exact commit SHA.

Phase 3:
- add model-diff checks, qualified-name/type checks, generated diagram comparison and review gates.
- Do not silently auto-rewrite model source to satisfy a parser; propose a model correction and preserve review history.

## 7. Current validation status

- Static repository checks: enabled in GitHub Actions.
- JSON Schema checks: enabled.
- OpenAPI/AsyncAPI YAML parsing and structural checks: enabled.
- Dedicated OpenAPI/AsyncAPI conformance validators: not configured.
- SysML v2 parser: **PASSED** for 39/39 manifest v0.5.10 packages on PR head `206872020980ac1b5b1444e806784e166c165651`; parser report commit `86d0ae074bc90f75728216d5838c4396d2c44fb2`; workflow run `52408939564`; artifact `18098350122`; SHA-256 `4550cf1f817b667c4202524142e6664d53f2df494e7aa7e75e57753e9f9d5792`. This is a pilot parse/load result, not formal OMG conformance certification.
- SysML semantic engineering review: **IN PROGRESS**.
- Requirement verification execution: **NOT RUN**.

The model manifest records `PARSER_PASSED_NOT_ENGINEERING_ACCEPTED` with the exact branch head, validation commit, workflow run, pinned parser/kernel, package counts and immutable report artifact. Engineering acceptance remains pending.


## 8. Recorded pilot parser evidence — 2026-12-29

- Result: `PARSER_PASSED_NOT_ENGINEERING_ACCEPTED`.
- Manifest v0.5.7: 39 packages loaded and resolved; 39 parsed; 0 failed.
- PR head: `206872020980ac1b5b1444e806784e166c165651`; parser validation commit: `86d0ae074bc90f75728216d5838c4396d2c44fb2`.
- Workflow: https://github.com/LogicGuard/kafil-system-architecture/actions/runs/52408939564
- Kernel: Jupyter SysML 0.64.0 from official 2026-10 pilot implementation; JDK 21. Kernel archive SHA-256 remains pinned in `.github/workflows/sysml-v2-parser-validation.yml`.
- Artifact: `sysml-v2-parser-report-86d0ae074bc90f75728216d5838c4396d2c44fb2.zip`, artifact ID `18098350122`, SHA-256 `4550cf1f817b667c4202524142e6664d53f2df494e7aa7e75e57753e9f9d5792`.
- This confirms syntax parsing and package/type resolution only. It does not establish formal OMG conformance, semantic design correctness, requirement satisfaction or stakeholder approval.
