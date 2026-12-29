# SysML v2 Model Validation

The repository's 46 textual SysML package files are registered in `model-manifest.json`. CI builds a pinned independent MontiCore SysML v2 parser and invokes it once over the complete SysML source tree. This creates a shared symbol-table context and checks parser-supported cross-package references and default context conditions. It proves acceptance by that implementation only; it is not a claim of complete normative semantic conformance.

Toolchain pins:
- Official SysML v2 release baseline: `Systems-Modeling/SysML-v2-Release@2026-10`.
- OMG pilot implementation: `Systems-Modeling/SysML-v2-Pilot-Implementation@2026-10` (Eclipse integration 0.64.0).
- Independent parser: `MontiCore/sysmlv2@00d13755facef44d63921312efc0c9c3609d73bd`, Java 21.
- Parser compatibility adapter: `tooling/patch_monticore_sysmlv2.py`. It preserves the standard `ScalarValues::Boolean` model and adapts a deprecated guard check in this pinned parser revision; the problematic TC3 guard CoCo is omitted while the remaining default CoCos stay enabled.
- Mermaid CLI: `12.2.0`, Node `22.13.1`, Puppeteer `25.12.0`.
- OpenAPI/AsyncAPI lint: Redocly CLI `2.99.0`.
- JSON Schema validation: Ajv `8.21.0` and ajv-formats `3.0.1`, Draft 2020-12.

The parser job is separate from the static baseline job. The render job generates SVG artifacts for all source diagrams; source presence alone is not rendered-view acceptance. The parser report and SVG atlas are retained as GitHub Actions artifacts for 30 days. Their success is a CI test result, not System Owner acceptance.
