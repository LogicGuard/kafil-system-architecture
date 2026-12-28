# ADR-018 — Bounded-Context Ownership and Dependency-Direction Integrity

- Status: Proposed — engineering recommendation; pending domain-owner, security/privacy and System Owner acceptance
- Date: 2026-12-29
- Decision class: Domain / application / integration / architecture governance
- Supersedes: None
- Baseline: KAFIL 38 candidate service operating profiles, 69 source modules, seven functional layers and horizontal F0

## Context

The candidate operating-profile register is useful as a traceability baseline, but its `candidateDependencies` field currently combines different relationship types: runtime dependency, event subscription, workflow participation and likely governance dependency. A mechanical audit of the 38 service profiles found 49 service-to-service dependency edges and eight reciprocal service pairs. Reciprocal references are not automatically defects when they describe a long-running business process, but they are invalid as an unqualified synchronous runtime dependency graph because they create deployment coupling, startup ordering ambiguity and failure propagation.

The current profile also contains event inputs without an assigned producer and event consumers of a source-trace-only restricted service. Candidate profiles and event names are not runtime authorization.

## Proposed decision

1. Preserve all source module IDs, source gates, functional-layer allocations, existing candidate service identities and prior ADRs. This ADR does not approve, deploy, rename or broaden any candidate service.
2. Replace the untyped meaning of `candidateDependencies` in future revisions with explicit relation kinds:
   - `SYNCHRONOUS_RUNTIME`: a direct request/response dependency; cycles are prohibited.
   - `ASYNCHRONOUS_EVENT`: a consumer subscribes to a versioned event/data product; no provider call is implied.
   - `WORKFLOW_PARTICIPATION`: a process manager or saga coordinates a multi-step workflow; participant services do not call each other cyclically.
   - `GOVERNANCE_CONTROL`: policy/identity/assurance relationship; authority and enforcement direction must be explicit.
   - `DATA_PRODUCT_READ`: consumer reads a published, versioned product under an approved access contract.
3. Treat the eight reciprocal pairs in the audit as unresolved until each edge is typed and reviewed. Do not silently delete a relationship merely to make a graph acyclic.
4. For FUS-03 and FUS-04, preserve the proposed product-to-evidence flow into FUS-05, but remove any future direct runtime dependency from FUS-03/FUS-04 back to FUS-05 unless a separately justified API is documented. Evidence packaging may subscribe to authorized published product events; producers must not call the evidence service to complete their own transaction.
5. For PLN-01 and SIM-01..04, represent scenario creation and simulation feedback as an asynchronous, human-governed workflow. Use a workflow/process-manager boundary only after ownership is assigned. Do not create synchronous planner↔simulator calls. The cycle in the business process is permitted; a cycle in the synchronous service call graph is not.
6. For DEC-04 and OPS-04, treat DecisionRecorded and related audit facts as a one-way publication/subscription candidate. DEC-04 must not depend on OPS-04 to commit a decision record. Audit unavailability must not silently erase the decision; the event/outbox and reconciliation policy must be explicitly designed and verified.
7. For OPS-04 and OPS-05, do not operationalize the reciprocal dependency. OPS-05 is currently a restricted source-trace candidate. Any future alert/incident capability requires a separately approved lawful scope and boundary; existing consumers must not treat OPS-05 events as active.
8. Keep all unassigned event producers unassigned until the authoritative owner, event semantics, source authority, schema, classification, retention and consumer contract are approved. Do not infer a producer from a service name.
9. Preserve the module-gate no-weakening rule. A service, process manager, F0 component or platform capability cannot confer permissions that its source modules do not have.
10. Keep consequential decisions, option evaluation, policy exceptions, workflow release and external actions under explicit human authority. AI components may assist with extraction, retrieval, consistency checking, simulation of benign aggregate scenarios and advisory analysis; they may not independently authorize or execute consequential actions.

## Aggregate and data-product ownership rules

- An aggregate root is owned by exactly one bounded context and one authoritative service at a time.
- A service may publish read models/data products but does not thereby own the source aggregate.
- Cross-context consumers use versioned contracts or read models, never shared database tables or direct writes into another context.
- F0 provides horizontal technical capabilities (identity integration, event/data fabric, schema/catalogue, evidence integrity primitives, model governance and platform observability) but does not absorb domain ownership.
- EvidencePackage and IntegrityReceipt domain lifecycle remains distinct from F0 hash, signature, canonicalization and integrity primitives.
- ModelVersion release authority belongs to the proposed platform model-governance context; simulation/calibration services own CalibrationRun and CalibratedModelCandidate, not the platform's authoritative release record.
- ESV ownership remains undecided under OPEN-043 / ADR-003; no graph projection or source-trace service is implicitly its producer.

## Required acceptance gates

- Every service has one accountable bounded-context owner and one operational owner.
- Every aggregate root has one authoritative owner, command boundary, invariant set and persistence authority.
- Every event has one producer authority, schema owner, version policy, idempotency key, ordering/partition semantics, replay authorization and retention policy.
- Every edge in the service graph is typed; the synchronous subgraph is acyclic.
- All consumer events resolve to an approved producer or are explicitly marked `UNASSIGNED_HELD`.
- Restricted source-trace services have no active endpoint, event feed, runtime, Edge allocation or operational consumer.
- Security, privacy, lawful-purpose, human oversight and data-retention controls are mapped to test evidence.
- SysML v2 parser and semantic validation are completed before model baseline release.

## Consequences

- CandidateDependencies cannot be interpreted as a deployable service graph until typed.
- Event-driven process cycles may remain in the domain workflow while direct synchronous dependency cycles are eliminated.
- Service profiles, context maps, event catalogue, SysML, interface contracts and tests must be updated atomically after owner decisions.
- No production readiness or runtime verification is claimed by this ADR.

## Evidence

- `docs/04-logical-architecture/10-context-ownership-and-dependency-integrity.md`
- `validation/context-dependency-audit.json`
- `validation/architecture-issue-register.md` OPEN-032 through OPEN-059 (existing issue baseline)
