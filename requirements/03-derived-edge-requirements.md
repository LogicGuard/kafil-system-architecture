# Derived Edge Architecture Requirements

- Document ID: `KAFIL-REQ-DERIVED-EDGE-0001`
- Version: 0.1.0
- Status: Proposed engineering-derived requirements
- Count: 16

## 1. Scope

These requirements define the Edge subsystem's identity, trust, policy, offline, model, data, synchronization, observability, quarantine, human-authority and site-capacity obligations.

They are engineering-derived and are not source-verbatim. They do not alter the legacy source claim of 90 IR/OR requirements or the separate 16 general architecture-derived requirements.

## 2. Requirement catalogue

| ID | Domain | Requirement (summary) | Parent SYS IDs | Status |
|---|---|---|---|---|
| KAFIL-DREQ-EDGE-001 | Identity | Every operational Edge node shall have a globally unique node identity bound to an approved site, owner, deployment profile and credential lifecycle. | KAFIL-SYS-001;KAFIL-SYS-030 | PROPOSED |
| KAFIL-DREQ-EDGE-002 | HardwareTrust | An Edge node shall not enter ACTIVE unless its required platform posture and attestation evidence satisfy the central acceptance policy. | KAFIL-SYS-030;KAFIL-SYS-031 | PROPOSED |
| KAFIL-DREQ-EDGE-003 | ConnectivitySecurity | All central-to-Edge management and data synchronization channels shall use mutually authenticated, encrypted communication with independent node and workload identities. | KAFIL-SYS-030;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-EDGE-004 | PolicyLease | An Edge node shall execute only workloads, data sources and outputs covered by a valid, signed, centrally issued policy bundle bound to its node/site scope and validity interval. | KAFIL-SYS-030;KAFIL-SYS-033;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-EDGE-005 | OfflineBoundedMode | During disconnection an Edge node shall not broaden its authorization, issue new authority, change policy, promote models or continue protected processing after policy/model validity expires. | KAFIL-SYS-033;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-EDGE-006 | ModelIntegrity | An Edge model shall be activated only when its artifact digest, signature, model card, central approval, input/output schemas and hardware/runtime compatibility are verified. | KAFIL-SYS-032;KAFIL-SYS-034;KAFIL-SYS-042 | PROPOSED |
| KAFIL-DREQ-EDGE-007 | ModelRollback | Every Edge model rollout shall identify a previously approved rollback version and demonstrate rollback or safe suspension under declared release guardrails. | KAFIL-SYS-040;KAFIL-SYS-041;KAFIL-SYS-042 | PROPOSED |
| KAFIL-DREQ-EDGE-008 | DataMinimization | Edge data processing shall enforce declared source authorization, purpose, classification and minimization rules before data enters an inference or export pipeline. | KAFIL-SYS-022;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-EDGE-009 | EncryptedLocalBuffer | Edge queues and local retained data shall be encrypted at rest, quota-bounded and governed by explicit TTL, retention and legal-hold policy references. | KAFIL-SYS-031;KAFIL-SYS-034;KAFIL-SYS-041 | PROPOSED |
| KAFIL-DREQ-EDGE-010 | ReplaySafeSynchronization | Edge synchronization shall be idempotent and replay-safe using node-scoped monotonic sequence, unique event IDs, durable receipts and conflict quarantine. | KAFIL-SYS-021;KAFIL-SYS-022;KAFIL-SYS-031 | PROPOSED |
| KAFIL-DREQ-EDGE-011 | TrustedTimeSemantics | Edge records shall distinguish source, capture, processing and central receipt times; time uncertainty shall not extend credential, policy or model validity. | KAFIL-SYS-021;KAFIL-SYS-022;KAFIL-SYS-031 | PROPOSED |
| KAFIL-DREQ-EDGE-012 | EdgeObservability | Each Edge node shall expose authenticated health, resource, attestation, policy/model age, queue, sync and security telemetry without exposing credentials or unnecessary payload data. | KAFIL-SYS-031;KAFIL-SYS-040;KAFIL-SYS-042 | PROPOSED |
| KAFIL-DREQ-EDGE-013 | QuarantineContainment | A node with invalid identity, attestation, policy, integrity or security state shall enter QUARANTINED and block normal workload activation and data export. | KAFIL-SYS-030;KAFIL-SYS-031;KAFIL-SYS-033 | PROPOSED |
| KAFIL-DREQ-EDGE-014 | AdvisoryOutputHumanAuthority | Edge inference outputs shall be marked advisory, include provenance and uncertainty, and shall not grant approval or authority for consequential decisions. | KAFIL-SYS-032;KAFIL-SYS-033 | PROPOSED |
| KAFIL-DREQ-EDGE-015 | DeletionPropagation | Approved deletion/retention actions shall propagate to Edge raw data, derived products, caches, vector/search projections and queued exports within the approved retention policy. | KAFIL-SYS-022;KAFIL-SYS-034 | PROPOSED |
| KAFIL-DREQ-EDGE-016 | SiteCapacityEvidence | Each Edge site shall have a measured workload/capacity profile and demonstrate its declared offline queue, resource headroom and failure recovery profile before operational acceptance. | KAFIL-SYS-040;KAFIL-SYS-041;KAFIL-SYS-042 | PROPOSED |

## 3. Verification allocation

All 16 requirements have a dedicated verification allocation in `traceability/edge-requirements-verification.csv`. No test is marked PASS until it is executed against a named Edge hardware/software profile and its evidence is reviewed.

## 4. Acceptance policy

- An Edge node is not accepted solely because it can connect to the central platform.
- Offline capability is valid only inside a bounded signed policy envelope.
- A successful inference is not proof of model correctness or decision authority.
- Site sizing and recovery are proven using representative workload and outage scenarios.
