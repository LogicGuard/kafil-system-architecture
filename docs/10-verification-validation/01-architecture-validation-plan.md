# Architecture Baseline Verification Plan

- Plan ID: `KAFIL-VV-PLAN-0001`
- Version: 0.1.0
- Status: Active; repository static checks and KNW-01 software CI have execution evidence; system/requirement verification remains NOT_RUN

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
| VV-ARCH-001 | Module catalogue integrity | 69 records; counts L1=12, L2=10, L3=10, L4=9, L5=8, L6=10, L7=10; 48 gated design drafts plus 21 non-operational boundary dispositions | Automated CSV/source crosswalk and file checks | PENDING_CURRENT_CI |
| VV-ARCH-002 | Canonical module identity | 69 unique canonical IDs; original source IDs retained | Automated uniqueness/crosswalk validation | NOT_RUN |
| VV-ARCH-003 | Module-to-service coverage | 68 candidate mappings; one explicit operational exclusion; no silent orphan | Automated crosswalk check | NOT_RUN |
| VV-ARCH-004 | F0 placement | F0 is horizontal and not L8 | SysML/model review | NOT_RUN |
| VV-ARCH-005 | Layer flow | L1→L7 progression and governed L7 feedback edges exist | SysML/model review | NOT_RUN |
| VV-ARCH-006 | Requirements completeness | All 101 tracked system/derived/Edge/KNW requirements have source, owner, fit criterion, allocated design element, verification method and evidence state | Bidirectional traceability audit | NOT_RUN |
| VV-ARCH-007 | Context ownership | Every authoritative data concept has one proposed write owner | DDD/data review | NOT_RUN |
| VV-ARCH-008 | Restricted capability gates | Restricted/excluded modules are not allocated to unrestricted operational workflows | Design and policy review | NOT_RUN |

## 3. SysML validation

Current model status (2026-12-29): manifest v0.5.10 parsed/resolved 39/39 packages with the pinned 2026-10 pilot kernel (0.64.0). Manifest v0.6.0 now contains 48 packages after nine cross-layer logical architecture additions and is pending a fresh parser run. The old 39-package result is historical and does not apply to v0.6.0.

Required activities:
1. Pin the official SysML language release and selected tool/parser version.
2. Parse every `.sysml` file.
3. Resolve package imports and element references.
4. Validate unique qualified names and type compatibility.
5. Generate model diagnostics and machine-readable validation report.
6. Generate graphical views from the parsed model.
7. Keep parse success separate from semantic completeness.

Current status: expanded 48-package manifest is NOT_PARSER_VALIDATED. Parse success will still not prove semantic architecture correctness, requirement satisfaction, operational suitability, formal OMG conformance or stakeholder acceptance.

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


## 8. Architecture completion verification gates

| Gate | Objective | Current state | Required evidence |
|---|---|---|---|
| System decomposition | 15/15 systems have component and interface registers | PROPOSED_LOGICAL_ONLY | Owner-approved 134 component and 152 interface allocations |
| Module design | 48 gate-eligible designs + 21 restricted/excluded dispositions | DRAFT_REVIEW_REQUIRED | Domain/source review, owner disposition, traceability and acceptance |
| System interface control | 15 system-level logical interfaces have detailed ICDs | NOT_DESIGNED | Producer/consumer, schema, authority, failure/recovery, version and verification contract |
| Service dependency graph | 49 relationships typed and owner-reviewed | UNCLASSIFIED_REVIEW_REQUIRED | Relation type, owner decision, contract reference, sync DAG proof |
| Event/schema coverage | 31 produced events mapped or explicitly held | PARTIAL | Producer authority, consumer scope, schema/AsyncAPI and idempotency evidence |
| SysML v2 | 48 packages parsed and resolved | PENDING | Pinned parser report tied to exact v0.6.0 commit |
| Requirements verification | 101 requirements traced bidirectionally and verified where testable | NOT_RUN | Objective test/evidence, reviewer, configuration and verdict |
| Operational readiness | On-prem runtime, integration, recovery and Edge qualification | NOT_READY | Deployment qualification, threat/privacy review, measured SLO/RTO/RPO and ORR |
