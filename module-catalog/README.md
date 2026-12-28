# Source Module Catalogue — 69 Modules

- Catalogue ID: `KAFIL-CAT-MODULES-0001`
- Version: `1.0.0`
- Status: `SOURCE_IMPORT_BASELINE`
- Source: `LogicGuard/kafil.arch@main:src/engine/deliveryDocumentData.ts`
- Source blob: `a75c1095aa0749667ed08dca7eec02b35791686a`

## Integrity summary

| Layer | Imported records | Source declared count |
|---|---:|---:|
| L1 | 12 | 12 |
| L2 | 10 | 10 |
| L3 | 10 | 10 |
| L4 | 9 | 9 |
| L5 | 8 | 8 |
| L6 | 10 | 10 |
| L7 | 10 | 10 |
| **Total** | **69** | **69** |

All 69 source records were imported. Each record has a unique canonical ID while preserving its original source ID. Reused source IDs are not silently changed.

## Canonical identifier pattern

`KAFIL-MOD-{LAYER}-{SEQUENCE}`

The canonical ID provides unique repository identity. The source ID remains a provenance key and must always be retained in cross-references.

## Source-data semantics

The JSON file is the authoritative machine-readable import and preserves:
- source module identifier, layer, name, mission, algorithm/stack label and target;
- source repository, path, ref, symbol and blob SHA;
- engineering implementation classification and boundary note;
- import status and interpretation caveats.

The source technology and target fields are source statements, not implementation specifications, verified performance, or evidence that a technology has been selected.

## Important distinction

**69 modules ≠ 69 microservices.** Service decomposition will be performed separately using bounded-context ownership, transactional consistency, independent change cadence, scaling characteristics, security boundary, and operational ownership.

## Files

- `69-module-source-catalog.json` — complete source-preserving catalogue.
- `module-traceability.csv` — canonical/source ID and layer cross-reference.
- `implementation-boundary-matrix.md` — implementation gates and safe abstraction boundaries.


## Internal design status

The following guarded L1, L2 and L3 records have proposed internal design sheets under `internal-designs/`:
- M1-E — Sales Channel Aggregate Monitor;
- M1-F — Technology Market & Patent Trend Monitor;
- M1-G — Economic Infrastructure Dependency Resilience Monitor;
- M1-I — Global Standards & Regulatory Change Monitor.

All 14 drafts carry source gate `ALLOWED_WITH_GUARDS`: four L1, seven L2 and three L3 (M3-A, M3-B and M3-J). The remaining 55 module records remain `NOT_DESIGNED` in the internal-design register. Restricted modules remain source-trace only; M3-H retains its separate authorized-defensive-only gate.


## L2 guarded module drafts

See [internal-designs/l2-README.md](internal-designs/l2-README.md) for seven proposed L2 internal design sheets. M2-A, M2-D and M2-F remain restricted and without operational internal designs. M2-A/M2-F are retained under restricted FUS-02; M2-D remains under restricted FUS-01. The guarded M2/M2-E candidate mapping is separated to FUS-06, and M2-C to FUS-07. These are proposed boundaries only; no service or deployment is approved.


## L3 guarded module drafts

See [internal-designs/l3-README.md](internal-designs/l3-README.md) for proposed designs of M3-A Hypothesis Generator, M3-B Causal Engine and M3-J Counterfactual Reasoner. These are engineering drafts; M3-J detailed legacy I/O was not recovered. M3-D/M3-E/M3-F/M3-G remain restricted source trace only; M3-H remains authorized defensive-only; M3-C/M3-I have not been designed in this increment.

## L3 system architecture

[SYS-DOM-003 — Knowledge & Analytical Products](../docs/04-logical-architecture/systems/SYS-DOM-003-knowledge-analysis.md) defines a proposed 12-component / 12-interface system and KNW-01 service boundary. All service ownership, API/event contracts, technology and deployment remain pending review.

## KNW analytical method catalogue

- [KNW method catalogue](knw-method-catalog.json) defines six proposed method profiles across M3-A, M3-B and M3-J.
- Each profile declares intended aggregate scope, input/output contracts, assumptions, preconditions, validation controls, stop conditions and output semantics.
- Every profile remains `PROPOSED_NOT_APPROVED`; model approval is delegated to SYS-PLT-004 and intended-use/privacy authority to SYS-PLT-003.


## Architecture completion coverage

- 48 gate-eligible modules have proposed internal design sheets across L1–L7.
- 20 restricted modules plus one excluded module have boundary-only dispositions; all remain NOT_DESIGNED for operational implementation.
- See [the full module design index](internal-designs/README.md) and [restricted boundary index](restricted-boundaries/README.md).
