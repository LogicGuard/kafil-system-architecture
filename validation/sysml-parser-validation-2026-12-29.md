# SysML v2 Parser Validation Record — 2026-12-29

**Current status:** `PARSER_PASSED_NOT_ENGINEERING_ACCEPTED`

## Current manifest validation — v0.6.2

- Manifest version: `0.6.2`
- Registered packages: **51**
- SysML source files: **51**
- Parsed packages: **51**
- Failed packages: **0**
- Parser implementation: `Systems-Modeling/SysML-v2-Pilot-Implementation`
- Release: `2026-10`
- Jupyter kernel: `0.64.0`
- Java: Temurin JDK 21
- Kernel package SHA-256: `f6d1a50d1446396c8a1c060d84a448fbb498f178ceea99d7e232a50354afa7ac`
- Branch head parsed: `5bedcfc3b06c8a75236369dc923c2fd044e67e4d`
- Workflow run: [KAFIL SysML v2 Parser Validation — run 52416166752](https://github.com/LogicGuard/kafil-system-architecture/actions/runs/52416166752)
- Immutable parser report artifact: [sysml-v2-parser-report-dd9755e2d5f5a4170e5a3058ff8f823b158bf557](https://github.com/LogicGuard/kafil-system-architecture/actions/runs/52416166752/artifacts/18100142372)
- Artifact ID: `18100142372`
- Artifact SHA-256: `d7877e1c74de56878b7284018b8be8f5d5a7f0e8c738bf06ecc85403fae532cb`
- Result: **51 passed, 0 failed**
- Parser run started: `2026-12-29T00:21:38Z`

The parser workflow output identifies manifest `0.6.2`, a package count of 51, 51 passed packages and zero failures. The result is tied to the exact branch head and immutable artifact above. Later static-validator-only commits did not change SysML sources or the package/dependency set.

## Latest parser execution on the visualization-ready baseline

- Branch: `work/arch-016-context-dependency-integrity`
- Commit: `af9ba44d23f8e036c6e9468997ff37013c8a786b`
- Manifest: `0.6.2`
- Packages: **51 passed, 0 failed**
- Workflow run: [52426531982](https://github.com/LogicGuard/kafil-system-architecture/actions/runs/52426531982)
- Immutable artifact: [18105071524](https://github.com/LogicGuard/kafil-system-architecture/actions/runs/52426531982/artifacts/18105071524)
- Artifact SHA-256: `c3f9290198c6d34e57fdc174ee88a56fe22a7db6e8f18313b22c6878b9f75e93`

This run validates the same 51-package manifest v0.6.2 against the visualization-ready baseline. Parser success remains distinct from semantic architecture acceptance and requirement verification.
## Historical parser validations

- Manifest v0.6.1: 51/51 packages parsed successfully (run `52414054843`). Retained for audit trail only; superseded by v0.6.2.
- Manifest v0.5.10: 39/39 packages parsed successfully. Retained for audit trail only.

## Interpretation and limitations

This result proves package parse/load and package/type resolution under the pinned pilot implementation for the recorded source/dependency set. It does **not** establish formal OMG certification, semantic correctness of every system interaction, architecture acceptance, satisfaction of stakeholder requirements, execution of verification cases, physical deployment, security accreditation, production readiness or operational acceptance.

The model is **parser-passed, not engineering-accepted**. The next gates are semantic review of all packages, owner decisions on domain/system boundaries, interface acceptance, requirements verification, threat/privacy review and configuration-control approval.

## Next acceptance gates

1. Conduct System Owner/domain-owner review of all 51 package semantics, model ownership, ports/connections, allocations and behavior.
2. Resolve remaining source and architecture conflicts and record accepted ADRs.
3. Approve system/API/event/schema contracts and transport/protocol decisions.
4. Execute the system and analytical verification campaigns; planned cases that remain `NOT_RUN` are not passes.
5. Promote the manifest to an accepted model baseline only after formal engineering review and configuration-control approval.
