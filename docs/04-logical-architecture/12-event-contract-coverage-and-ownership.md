# KAFIL Event Contract Coverage & Ownership Control

- Document ID: `KAFIL-IF-EVENT-OWN-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `PROPOSED_GAP_DISPOSITION_PENDING_OWNER_REVIEW`
- Contract authority: AsyncAPI 3.0 source at `interfaces/asyncapi/kafil-events.asyncapi.yaml`
- Coverage authority: `interfaces/event-contract-gap-register.json` v0.9.0
- Detailed recommendations: `validation/event-contract-recommendations.json` v0.1.0
- Service authority reference: `module-catalog/candidate-service-operating-profiles.json`
- Implementation boundary: no schema/channel/topic/runtime activation is authorized by this document.

## 1. Baseline

| Measure | Current value |
|---|---:|
| Candidate service profiles | 38 |
| Distinct service-produced event names | 30 |
| Mapped service-produced names | 8 |
| Unmapped service-produced names | 22 |
| AsyncAPI domain messages | 15 |
| AsyncAPI Edge messages | 7 |
| AsyncAPI total channels | 22 |
| Domain message producer-profile gaps | 5 |
| Additional system-level producer candidates | 2 |
| Additional process-event name candidates | 6 |
| Detailed gap recommendation records | 35 |
| Accepted owner decisions | 0 |
| New channels authorized | 0 |

The 35 recommendation rows consist of 22 unmapped service-produced names, five AsyncAPI messages with no candidate service-profile producer, two system-level producer candidates and six additional process-event candidates. These are different classes of gap and must not be collapsed into a single “missing channel” count.

## 2. Contract semantics

### 2.1 Domain fact

A domain event represents a fact that has already occurred and has been committed by the authoritative aggregate owner. The producer emits an immutable event reference only after its local transaction commits. A downstream consumer cannot use event receipt to mutate the producer's aggregate.

### 2.2 Command or request

A command asks an authority to attempt a state transition. A request may initiate a long-running process, but neither is a fact that the requested work has completed. Commands need an explicit response/receipt contract; completion facts are emitted separately by the system that owns the completed work.

**Decision still open:** `SimulationRequested` must be classified as a command/request or as a deliberately defined domain event only after the Planning and Simulation owners decide its semantics. The current recommendation is not to treat it as a completed fact and not to create a channel merely to close a coverage gap.

### 2.3 Data-product publication

A published data product is a versioned, read-only view or reference controlled by its domain owner. Its event announces availability; it does not transfer write authority or erase lineage, uncertainty, classification or purpose restrictions.

### 2.4 Governance and platform events

Policy and model release events are issued only by their authoritative platform systems. Consumers must resolve the signed, immutable release and validate digest, signature, approval, purpose, scope, validity and revocation. An event body alone is not a trusted policy/model artifact.

## 3. Event recommendation dispositions

The machine-readable recommendation register provides the authoritative 35-row list. Its current disposition counts are:

| Disposition | Count |
|---|---:|
| Held — restricted producer; no runtime | 5 |
| Pending consumer assignment and contract | 10 |
| Pending schema, consumer and owner review | 7 |
| Pending boundary-owner and security review | 3 |
| Unassigned pending domain-owner decision | 1 |
| Command-vs-event semantic decision required | 1 |
| System-level producer candidate; no runtime | 2 |
| Review as decision outcome or state field | 2 |
| Held pending workflow authority redesign | 2 |
| Held pending incident-domain authority | 2 |
| **Total** | **35** |

The disposition register is intentionally conservative. A candidate consumer reference does not prove that the consumer is permitted to receive the event. Restricted consumers remain explicitly separated/held in the recommendation record.

## 4. Explicit non-operational boundaries

The following source-trace candidates must not become operational publishers or consumer paths through event-contract work:

- `SourceRecordRegistered` and `IngestionCompleted` from restricted COL-01.
- `WorkflowStateChanged` from restricted OPS-01; it does not establish a generic workflow event stream.
- `AgentExperimentCompleted` from restricted SIM-05.
- `IncidentClosed` from restricted OPS-05.

The fact that a name exists in a legacy service profile, diagram or AsyncAPI file does not create implementation permission. These names remain held until a separate, lawful redesign and explicit scope/security approval; they may ultimately be retired instead of implemented.

## 5. Candidate producer/consumer authority rules

- A producer must be one named system/service with a bounded context and a write-side aggregate or platform authority.
- A consumer is a declared, purpose-authorized reader. The service profile's `consumedLogicalEvents` field is only a candidate, not an authorization grant.
- A system-level platform release event must identify the owning platform component, e.g. SYS-PLT-003/GOV-C10 for policy-bundle publication or SYS-PLT-004/MLG-C09 for model-version publication. It is not to be misattributed to OPS-02 or a domain service.
- Domain fact events must be emitted from the owning aggregate's transactional outbox after commit. A failed downstream delivery does not reverse or duplicate the aggregate commit.
- Cross-context reads are versioned and read-only; no consumer may write into another service's persistence store.

## 6. Proposed canonical event envelope

The following is a logical field proposal, not an approved JSON Schema:

| Field | Requirement |
|---|---|
| `eventId` | Globally unique immutable ID; consumer deduplication key |
| `eventType` | Stable canonical event type |
| `schemaVersion` | Explicit contract version |
| `occurredAt` | Time the domain fact occurred |
| `recordedAt` | Time the producer persisted/emitted the outbox record |
| `producerId` | Authoritative producer system/service |
| `aggregateId` | Owner aggregate identity |
| `aggregateVersion` | Monotonic version of the aggregate |
| `correlationId` | End-to-end process correlation |
| `causationId` | Command/event that caused the change, where available |
| `purposeRef` | Approved processing purpose reference |
| `classification` | Data classification/handling label |
| `provenanceRef` | Source and transformation lineage reference |
| `payloadRef` | Immutable versioned data-product reference, where payload should not be embedded |

The exact payload, PII minimization, retention, legal hold and classification fields must be reviewed by the owner and governance authority. No private credentials, secrets or unrestricted source payloads belong in a general event envelope.

## 7. Delivery, ordering and replay policy proposals

- Transactional outbox is the preferred producer consistency pattern for domain facts; consumers use idempotent inbox/deduplication.
- At-least-once delivery is acceptable only if event identity, retry bounds, durable receipts and duplicate handling are specified.
- Ordering is per aggregate or explicitly defined business key; global ordering is not assumed.
- Replay requires a current policy/purpose check and an authorized consumer scope. Replaying a historical message must not revive expired authority.
- Schema compatibility is checked before deployment. Breaking changes require a new major contract version and consumer migration plan.
- Poison messages go to a held/quarantined state with a reason, owner and recovery disposition; manual redrive requires authorization.
- Unknown delivery outcome is not proof of receipt or processing success.
- Event retention and deletion/legal-hold behavior must be consistent with the originating product's retention policy.

## 8. Required owner decisions for each recommendation

Each event row must obtain all of the following before schema/channel implementation:

1. Producer owner accepts, rejects or revises the proposed event semantics.
2. Consumer owner independently accepts the subscription and exact purpose.
3. System Architect confirms the relationship is consistent with the system boundary and service decomposition.
4. Security/privacy/governance confirms classification, minimization, retention and destination scope.
5. The event is linked to a source aggregate, command/response contract or system-level release authority.
6. AsyncAPI message/channel and JSON Schema references are versioned and pass conformance/compatibility checks.
7. Provider/consumer contract tests, replay, idempotency, ordering and failure/recovery tests are executed.
8. The implementation and deployment status is recorded against an identified commit and runtime environment.

Until those decisions exist, `ownerDecision`, `schemaReference` and `contractReference` remain null, `channelActivation` remains `NOT_AUTHORIZED`, and `implementationStatus` remains `NOT_AUTHORIZED`.

## 9. Acceptance matrix

| Gate | Current state |
|---|---|
| Source gap reconciliation | Draft complete for 35/35 entries |
| Producer semantics | Pending owner review |
| Consumer authorization | Pending owner review |
| Schema references | 0/35 accepted |
| Contract references | 0/35 accepted |
| Channel activation | 0/35 authorized |
| Contract tests | Not run for these gaps |
| Runtime implementation | Not authorized |
| Operational verification | Not run |

## 10. Decision required

The System Owner and affected domain/platform owners must adjudicate the 35 records. The recommendation register must remain separate from the source event register until decisions are made. The source register must not be rewritten merely to make coverage metrics appear complete.
