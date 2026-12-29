# KAFIL Requirement-to-System Allocation Review

- Document ID: `KAFIL-VV-REQ-ALLOC-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `ENGINEERING_CROSSWALK_PENDING_SYSTEM_OWNER_AND_REQUIREMENT_OWNER_REVIEW`
- Machine-readable source: `traceability/requirement-system-allocation-review.csv`
- Source requirements: the five controlled requirement families identified below.
- Verification authorities: the family-specific verification registers listed in Section 3.

## 1. Purpose and interpretation

This review provides one cross-family view of all currently registered KAFIL requirements and their current system-allocation evidence. It is a traceability and review artifact, not an accepted allocation baseline. Its purpose is to expose missing allocations and multi-system candidates without inventing ownership.

Three concepts are kept separate:

1. **Explicit allocation:** a requirement source explicitly names a system or names a system and service.
2. **Candidate allocation:** a component reference or controlled module/system crosswalk suggests a system; the System Owner and system owner must approve or revise it.
3. **Unallocated:** no sufficient source evidence exists to identify a single owning system. The item stays open rather than being assigned by guess.

Candidate mappings do not authorize deployment, service calls, data access, implementation scope or a change to an approved system boundary.

## 2. Inventory and uniqueness

| Requirement family | Rows | Source register |
|---|---:|---|
| SYSTEM | 17 | `traceability/requirement-digital-thread.csv` |
| DERIVED_GENERAL | 52 | `requirements/derived-architecture-requirements.csv` |
| EDGE | 16 | `requirements/derived-edge-requirements.csv` |
| KNW-01 | 16 | `requirements/knw-01-derived-requirements.csv` |
| DECISION_SUPPORT | 12 | `requirements/sys-dom-004-derived-requirements.csv` |
| **Total** | **113** | Five controlled source families |

The consolidated matrix contains 113 rows and 113 unique requirement IDs. The source registers remain the authorities for requirement text, provenance and source status; the matrix is a derived crosswalk and must be regenerated/reconciled when those sources change.

### Requirement identifier correction

Two distinct legacy workflow requirements previously reused the identifiers `KAFIL-DREQ-GOV-001` and `KAFIL-DREQ-GOV-002`, which are now also used by separate Governance policy requirements. No requirement was deleted or merged. The workflow requirements were renumbered to `KAFIL-DREQ-GOV-013` (fail-closed protected transitions) and `KAFIL-DREQ-GOV-014` (human-authorized HOLD resume and terminal STOP). The newer Governance policy requirements retain GOV-001 and GOV-002. The source CSV, Markdown catalogue, verification trace, digital thread, SysML requirement package and SysML verification allocation were updated together.

## 3. Verification trace coverage

Every one of the 113 requirements has at least one planned verification reference in the corresponding family-specific verification register. The matrix contains 131 verification-reference links across the 113 requirements. This is planning/traceability evidence only.

| Family | Verification register | Current execution state |
|---|---|---|
| SYSTEM | `traceability/verification-requirements.csv` | `NOT_RUN` in this review matrix |
| DERIVED_GENERAL | `traceability/derived-requirements-verification.csv` | `NOT_RUN` |
| EDGE | `traceability/edge-requirements-verification.csv` | `NOT_RUN` |
| KNW-01 | `traceability/knw-01-requirements-verification.csv` | `NOT_RUN` |
| DECISION_SUPPORT | `traceability/sys-dom-004-requirements-verification.csv` | `NOT_RUN` |

**Execution count: 0/113 requirements verified in this matrix.** A named test case or verification method is not a test result. A test passes only when an identified build/model, fixture, environment, procedure, expected result, actual result and retained evidence reference exist and are reviewed.

## 4. Allocation findings

| Allocation state | Count | Interpretation and required action |
|---|---:|---|
| `CROSS_SYSTEM_BASELINE_ALLOCATION_REQUIRED` | 17 | Top-level platform/system requirements need explicit allocations to one or more systems and acceptance by the System Owner. |
| `NO_EXPLICIT_SYSTEM_ALLOCATION_REQUIRES_REVIEW` | 16 | General derived requirements have no sufficient explicit system/component allocation; requirement owner and System Architect must resolve them. |
| `COMPONENT_DERIVED_CANDIDATES_PENDING_OWNER_REVIEW` | 37 | One or more system candidates are derived from component-register ownership; confirm the component's responsibility and requirement ownership. |
| `EXPLICIT_SYSTEM_ALLOCATION` | 15 | Source explicitly identifies a system; confirm the named system owner, interfaces and verification allocation. |
| `EXPLICIT_SYSTEM_AND_SERVICE_ALLOCATION` | 28 | KNW-01 and Decision Support source requirements explicitly identify system and service allocations; owners must still accept them. |
| **Total** | **113** | No row is marked as system-owner accepted by this crosswalk. |

Additional observations:

- 39 requirements carry more than one candidate system ID. This is not automatically an error: cross-cutting identity, governance, model and Edge requirements span multiple system responsibilities. Each multi-system allocation needs a lead owner, contributing systems and an explicit verification split.
- 33 requirements currently have no candidate system ID in the matrix: the 17 system-level baseline requirements and 16 general derived requirements above. These remain open by design.
- The 16 Edge requirements are cross-allocated to central Edge fleet/release management (`KAFIL-SYS-EDG-001`) and federated site execution (`KAFIL-SYS-EDG-002`) because the Edge requirement package spans both sides of the central/site boundary. Edge-specific allocation still requires component-level ownership confirmation.
- Component-prefix mappings are derived from the controlled component registers (for example `GOV-Cxx` to SYS-PLT-003 and `ECF-Cxx` to SYS-EDG-001). They are candidate evidence, not a substitute for reviewing the actual component definition and its requirement responsibility.

## 5. Required owner adjudication

For each row, the requirement owner and affected system owner must:

1. Confirm whether the requirement is a platform-level cross-cutting obligation or belongs to one accountable system.
2. Confirm the lead system, contributing systems, component IDs and service/API/event interfaces, where relevant.
3. Resolve multi-system allocations into a lead owner and explicit supporting responsibilities; avoid duplicate accountability.
4. Confirm the parent requirement, source/provenance, fit criterion, assumptions and whether the statement is normative or engineering-derived.
5. Confirm that each verification case tests the allocated requirement and that system, integration, security/privacy and operational verification levels are represented as needed.
6. Record an explicit accepted/rejected/revised decision with reviewer, date, rationale and change reference in the controlled allocation register.

Until this review is complete, the matrix retains `PENDING_OWNER_REVIEW` semantics for candidate allocations. Do not copy candidate system IDs into an accepted baseline as if they were approved.

## 6. Verification evidence acceptance

Each executed verification item must retain:

- requirement ID and verification case ID;
- exact architecture/SysML baseline and implementation commit;
- test procedure/version, fixture or dataset digest, environment and tool version;
- expected and actual results, pass/fail/inconclusive disposition;
- logs/report/evidence reference and evidence integrity digest;
- anomaly/waiver reference where applicable, plus accountable reviewer approval.

Verification that depends on a production-like environment must not be marked passed based only on static validation or a mocked unit test. Model parser success proves parse/load and package resolution only; it does not verify system behavior or requirement satisfaction.

## 7. CI and configuration-control gates

The architecture baseline validator checks that:

- the matrix has exactly 113 rows and 113 unique requirement IDs;
- the family counts equal 17 / 52 / 16 / 16 / 12 and the requirement-ID set matches the five source authorities;
- every row has at least one verification reference;
- all execution states remain `NOT_RUN` until evidence is explicitly recorded;
- the 17 cross-system baseline and 16 unallocated derived requirements remain visibly open;
- no candidate mapping is silently promoted to an accepted implementation or deployment decision.

A successful static CI check proves register consistency only. System Owner acceptance, independent verification, stakeholder validation and operational qualification are separate gates.

## 8. Exit criteria for this review

This work package can be marked **allocation-reviewed** only when:

1. 113/113 source requirements are confirmed unique and source-consistent.
2. 17/17 platform/system requirements have accepted system allocations.
3. 16/16 general derived requirements have an accepted allocation or an explicit documented rationale for remaining platform-wide.
4. All 37 component-derived candidate allocations and 39 multi-system cases have owner adjudication.
5. Verification ownership and fit criteria are accepted for every requirement.
6. The review register, source catalogues, SysML allocations and verification registers are synchronized under one versioned baseline.

Even after allocation review, this work package does not claim the 113 requirements are verified. Test execution and evidence closure are subsequent tasks.


## 9. Configuration baseline references

- Current SysML manifest: `sysml/model-manifest.json`, version `0.6.2`.
- Current parser receipt: `validation/sysml-parser-validation-2026-12-29.md` (51/51 packages, 0 parser failures; semantic acceptance remains open).
- Governance requirement ID reconciliation: workflow-only fail-closed and HOLD-resume requirements are `KAFIL-DREQ-GOV-013/014`; current policy authority and policy lifecycle requirements retain `KAFIL-DREQ-GOV-001/002`.
- Current requirement allocation matrix: `traceability/requirement-system-allocation-review.csv`; regenerate or reconcile it whenever a source requirement or verification register changes.
