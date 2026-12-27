# KAFIL System Definition Sheet — Template

- Template ID: `KAFIL-TPL-SYSDEF-0001`
- Version: `0.1.0`
- Status: Controlled template; not a system definition
- Applies to: Logical systems, subsystems and major system elements

> Duplicate this template for each system candidate. Do not mark a system accepted, implemented or qualified without the evidence required by the governance baseline.

## 1. Identification and maturity

| Field | Value |
|---|---|
| System ID | `TBD` |
| System name | `TBD` |
| Parent system / subsystem | `TBD` |
| Architecture partition | `TBD` |
| Primary functional alignment | `TBD` |
| Source module IDs | `TBD` |
| Candidate service references | `TBD` |
| Document version | `0.1.0` |
| Status | `NOT_DESIGNED` |
| Accountable system owner | `TBD` |
| Review / acceptance record | `TBD` |

## 2. Mission, purpose and system boundary

- Mission:
- Purpose:
- System-of-interest boundary:
- Included responsibilities:
- Explicit exclusions:
- External actors and systems:
- Trust boundaries:
- Assumptions and constraints:

## 3. Requirements and stakeholder traceability

| Requirement ID | Source / provenance | Requirement statement | Allocation rationale | Verification method | Status |
|---|---|---|---|---|---|
| TBD | TBD | TBD | TBD | TBD | NOT_ALLOCATED |

Do not create source requirements from a paraphrase or a diagram title. Engineering-derived requirements must use separate identifiers and provenance.

## 4. Functions and operating modes

| Function ID | Function | Trigger / input | Output | Operating mode | Source / derived | Status |
|---|---|---|---|---|---|---|
| TBD | TBD | TBD | TBD | TBD | TBD | NOT_DESIGNED |

Define at least: normal, degraded, disconnected (where applicable), maintenance, recovery, quarantine/safe-stop and shutdown modes.

## 5. Internal structural decomposition

| Element ID | Component / subsystem | Responsibility | Parent | Interfaces | State ownership | Status |
|---|---|---|---|---|---|---|
| TBD | TBD | TBD | TBD | TBD | TBD | NOT_DESIGNED |

Every component must have one clear responsibility, explicit inputs/outputs, and an identified owner. Do not use implementation package names as a substitute for system architecture.

## 6. Data and information architecture

- Authoritative data owned by this system:
- Read-only data products consumed:
- Data contracts and schemas:
- Classification and purpose:
- Provenance and lineage:
- Retention and deletion:
- Data quality and uncertainty:
- Consistency and concurrency model:
- Backup, restore and recovery:

## 7. Interfaces and dependencies

| Interface ID | Producer | Consumer | Direction | Payload / contract | AuthN/AuthZ | Versioning | Error/recovery | Status |
|---|---|---|---|---|---|---|---|---|
| TBD | TBD | TBD | TBD | TBD | TBD | TBD | TBD | NOT_DESIGNED |

For each interface specify protocol/transport, schema, version compatibility, timeout, retry, idempotency, ordering, rate/QoS, failure semantics and audit correlation before implementation.

## 8. Behaviour and state model

- Entity/state definitions:
- State transition table:
- Commands and events:
- Preconditions and invariants:
- Concurrency and duplicate handling:
- Timeout/cancellation:
- Human approval gates:
- HOLD/STOP and fail-closed behaviour:

## 9. Security, privacy, safety and governance

- Identity / trust assumptions:
- Authentication and authorization:
- Separation of duties:
- Data minimization and purpose limitation:
- Threat model:
- Misuse / abuse cases:
- Safe operating boundary:
- Human oversight and contestability:
- Audit and evidence integrity:
- Residual risk owner and approval:

## 10. Quality attributes and resources

| Attribute | Scenario / workload | Metric | Target source | Proposed target | Test method | Evidence |
|---|---|---|---|---|---|---|
| Performance | TBD | TBD | TBD | TBD | TBD | NOT_MEASURED |
| Availability | TBD | TBD | TBD | TBD | TBD | NOT_MEASURED |
| Capacity | TBD | TBD | TBD | TBD | TBD | NOT_MEASURED |
| Security | TBD | TBD | TBD | TBD | TBD | NOT_VERIFIED |
| Recovery | TBD | TBD | TBD | TBD | TBD | NOT_VERIFIED |

Include CPU, memory, storage, network, accelerator, energy/power and environmental requirements where relevant. Do not copy source targets into approved SLOs without workload definition and evidence.

## 11. Technology options and decisions

| Concern | Candidate option | Alternatives | Constraints | Trade-off / evidence | Decision status |
|---|---|---|---|---|---|
| Compute/runtime | TBD | TBD | TBD | TBD | NOT_SELECTED |
| Persistence | TBD | TBD | TBD | TBD | NOT_SELECTED |
| Messaging | TBD | TBD | TBD | TBD | NOT_SELECTED |
| Security/trust | TBD | TBD | TBD | TBD | NOT_SELECTED |
| Observability | TBD | TBD | TBD | TBD | NOT_SELECTED |

A technology becomes selected only through an approved ADR or equivalent decision record.

## 12. Failure modes and recovery

| Failure ID | Failure condition | Detection | Local response | System response | Recovery / safe state | Verification case |
|---|---|---|---|---|---|---|
| TBD | TBD | TBD | TBD | TBD | TBD | TBD |

## 13. Verification and validation

| Test ID | Requirement / function | Method | Preconditions / data | Acceptance criteria | Result | Evidence link |
|---|---|---|---|---|---|---|
| TBD | TBD | TBD | TBD | TBD | NOT_RUN | TBD |

## 14. Decisions, issues and change history

- Related ADRs:
- Open issues:
- Unresolved source conflicts:
- Change impact:
- Reviewers:
- Acceptance decision:
- Change history:

## 15. Evidence and release gate

The system definition is ready for baseline acceptance only when:
- scope and interfaces are complete and reviewed;
- all source and derived requirements have traceable allocations;
- internal decomposition and data ownership are coherent;
- security/privacy/safety constraints are allocated;
- technology decisions are justified or explicitly deferred;
- verification methods and acceptance criteria are defined;
- all unresolved conflicts have a disposition;
- the System Owner records approval.
