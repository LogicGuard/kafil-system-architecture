# Architecture Baseline Verification Plan

- Plan ID: `KAFIL-VV-PLAN-0001`
- Version: 0.1.0
- Status: Planned; no execution evidence yet

## 1. Verification status vocabulary

- `NOT_RUN`
- `PASS`
- `FAIL`
- `BLOCKED`
- `NOT_APPLICABLE`

A requirement, design claim or performance target must not be labeled verified without evidence from the named method, test configuration and result record.

## 2. Structural and traceability checks

| ID | Verification activity | Acceptance criterion | Method | Status |
|---|---|---|---|---|
| VV-ARCH-001 | Module catalogue integrity | 69 records; counts L1=12, L2=10, L3=10, L4=9, L5=8, L6=10, L7=10 | Automated JSON validation | NOT_RUN |
| VV-ARCH-002 | Canonical module identity | 69 unique canonical IDs; original source IDs retained | Automated uniqueness/crosswalk validation | NOT_RUN |
| VV-ARCH-003 | Module-to-service coverage | 68 candidate mappings; one explicit operational exclusion; no silent orphan | Automated crosswalk check | NOT_RUN |
| VV-ARCH-004 | F0 placement | F0 is horizontal and not L8 | SysML/model review | NOT_RUN |
| VV-ARCH-005 | Layer flow | L1→L7 progression and governed L7 feedback edges exist | SysML/model review | NOT_RUN |
| VV-ARCH-006 | Requirements completeness | Every top-level requirement has source, owner, verification method and model trace | Traceability review | NOT_RUN |
| VV-ARCH-007 | Context ownership | Every authoritative data concept has one proposed write owner | DDD/data review | NOT_RUN |
| VV-ARCH-008 | Restricted capability gates | Restricted/excluded modules are not allocated to unrestricted operational workflows | Design and policy review | NOT_RUN |

## 3. SysML validation

Required activities:
1. Pin the official SysML language release and selected tool/parser version.
2. Parse every `.sysml` file.
3. Resolve package imports and element references.
4. Validate unique qualified names and type compatibility.
5. Generate model diagnostics and machine-readable validation report.
6. Generate graphical views from the parsed model.
7. Keep parse success separate from semantic completeness.

Current status: not yet run. The textual files are authored against OMG SysML v2.0 notation examples but have not been parser-validated.

## 4. Interface verification

- Schema compatibility tests for every event and API contract.
- Provider/consumer contract tests.
- Idempotency and replay tests.
- Authorization and policy enforcement tests.
- Negative tests for denied, expired, malformed and unsupported operations.
- Data lineage and provenance completeness tests.

## 5. Data and security verification

- Access-control and separation-of-duties tests.
- Privacy minimization and retention/deletion tests.
- Encryption and secrets-management verification.
- Audit integrity and privileged-access review.
- Model governance, prompt-injection, data-poisoning and privacy-leakage tests within an authorized lab.

## 6. Reliability and deployment verification

- Restore and failover tests.
- Dependency outage and graceful degradation.
- Controlled chaos tests with bounded blast radius and rollback.
- Performance tests using representative, approved and non-sensitive datasets.
- Load test results must include environment, hardware, software versions, workload profile, percentile latency, errors, resource use and test duration.

## 7. Evidence record template

Each test execution must record:
- verification ID and requirement IDs;
- build/model commit SHA;
- environment and configuration;
- data fixture and authorization;
- procedure and expected result;
- actual result and logs;
- defects/deviations;
- reviewer and execution date.
