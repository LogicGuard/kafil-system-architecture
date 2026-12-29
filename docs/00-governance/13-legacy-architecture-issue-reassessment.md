# Legacy Architecture Issue Reassessment — Evidence-Based Status

- Document ID: KAFIL-GOV-ISSUE-REASSESS-0002
- Version: 0.2.0
- Date: 2026-12-29
- Status: REASSESSMENT ONLY — NO LEGACY ISSUE CLOSED
- Baseline: 680db842436d023c741ef7c47372d61c3a22621e

All 59 source issues remain OPEN in the legacy issue register. This document separates evidence added since the source register was created from the authority/source/verification work still required. A detailed machine-readable row for every issue is in `validation/architecture-issue-reassessment-register.csv`.

## Reassessment totals

| Reassessment class | Count | Meaning |
|---|---:|---|
| Partially addressed / candidate evidence added | 31 | Architecture material exists but acceptance or V&V remains |
| Open source recovery | 6 | Source pack or exact source evidence unavailable |
| Open owner / legal / policy decision | 20 | Requires accountable decision or legal/governance approval |
| Open technical validation / qualification / selection | 11 | Requires test, benchmark or approved selection |
| Legacy OPEN issues | 59 | All remain open; no closure inferred |

## Important unresolved clusters

1. **Source provenance:** missing batches, ESV, unnamed F0 engines, DA1-DA16 crosswalk and the 90 claimed source requirements.
2. **Ownership:** seven bounded contexts, 24 aggregate root candidates, 38 service owner appointments, site support, model governance and policy authority.
3. **Contracts:** event inventory conflict, producer coverage, SimulationRequested semantics, schema/product owners and exact source input/output.
4. **Edge qualification:** pilot sites, hardware, trusted time, offline leases, root of trust, supply chain, FMEA and benchmarks.
5. **Validation:** SysML parser and Mermaid renderer CI, OpenAPI/AsyncAPI conformance, provider/consumer tests, model validation, load and recovery tests.
6. **Approval:** System Owner, domain, security/privacy/legal and operations decisions remain unrecorded.

## Closure rule

An issue may move to RESOLVED only when its exact original statement is met, evidence is linked, an accountable owner signs the disposition, dependent architecture artefacts are reconciled, and the System Owner accepts residual risk. Partial technical progress is not a closure.
