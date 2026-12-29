# SysML v2 Model Validation

The repository's 44 textual SysML package files are registered in `model-manifest.json`. The CI pipeline builds a pinned independent MontiCore SysML v2 parser and invokes it for each registered package. This proves parser acceptance by that implementation only; it is not a claim of complete normative semantic conformance.

Toolchain pins:
- Official SysML v2 release baseline: `Systems-Modeling/SysML-v2-Release@2026-10`.
- OMG pilot implementation: `Systems-Modeling/SysML-v2-Pilot-Implementation@2026-10` (Eclipse integration 0.64.0).
- Independent parser: `MontiCore/sysmlv2@00d13755facef44d63921312efc0c9c3609d73bd`, Java 21.
- Mermaid CLI: `12.2.0`, Node `22.13.1`, Puppeteer `25.12.0`.

The parser job is separate from the static baseline job. The render job generates SVG artifacts for all source diagrams; source presence alone is not rendered-view acceptance. The parser report and SVG atlas are retained as GitHub Actions artifacts for 30 days. Their success is a CI test result, not System Owner acceptance.
