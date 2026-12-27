# Verification Cases and Traceability Baseline

- Document ID: `KAFIL-VV-CASES-0001`
- Version: 0.1.0
- Status: Verification cases defined; no execution evidence yet

## 1. Verification case inventory

| Verification case | Requirements | Method family | Current state |
|---|---|---|---|
| Architecture Boundary Verification | SYS-001, SYS-002, SYS-003 | Inspection / analysis | NOT_RUN |
| Functional Architecture Verification | SYS-010, SYS-011, SYS-012 | Inspection / model consistency | NOT_RUN |
| Data Ownership and Lineage Verification | SYS-020, SYS-021, SYS-022 | Inspection / contract and lineage tests | NOT_RUN |
| Security and Privacy Verification | SYS-030, SYS-031, SYS-034 | Inspection / security and privacy tests | NOT_RUN |
| Human Governance Verification | SYS-032, SYS-033 | Demonstration / behavioral tests | NOT_RUN |
| Reliability and Performance Evidence Verification | SYS-040, SYS-041, SYS-042 | Analysis / performance and recovery tests | NOT_RUN |

## 2. Verification semantics

The SysML v2 verification case definitions specify requirement verification objectives and verdict type. A case definition is not a test execution. Results must be recorded only after the subject, environment, test procedure, expected result, observed evidence, deviations and reviewer are known.

Allowed verdicts follow SysML v2 `VerdictKind`:
- PASS
- FAIL
- INCONCLUSIVE
- ERROR

Until the test procedure is executed, no PASS/FAIL verdict is assigned.

## 3. Evidence acceptance

Evidence must be reproducible and identify:
- requirement and verification case IDs;
- exact source/model/build commit;
- toolchain and environment version;
- configuration and approved test dataset;
- procedure and acceptance threshold;
- raw result, logs and measurements;
- test operator and independent reviewer;
- defect IDs and corrective actions.

## 4. Parser validation is separate

A SysML parser pass only establishes syntactic/model consistency under a particular tool version. It does not demonstrate that a KAFIL requirement is satisfied. Parser validation, engineering review, integration test, security test and operational acceptance are distinct evidence types.
