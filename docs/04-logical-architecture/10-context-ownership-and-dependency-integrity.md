# Bounded-Context Ownership and Dependency Integrity

- Document ID: `KAFIL-ARCH-CTX-0002`
- Version: 0.1.0
- Status: Proposed engineering control; no context, service or aggregate owner is accepted by this document
- Baseline: 38 candidate services; seven functional layers L1–L7; F0 horizontal foundation

## 1. Purpose

This document converts the existing candidate service profiles into a reviewable ownership and dependency model. It does not redefine source capabilities or authorize operational use. It separates five concepts that must not be conflated:

1. Functional layer: where a capability sits in L1–L7.
2. Bounded context: where a domain language, invariants and authoritative records are governed.
3. Module: source-preserving capability identity.
4. Service: a candidate deployable application boundary.
5. Deployment unit: a runtime packaging and scaling decision, not inferred from a module or context.

The 38 service records remain candidate profiles. Their current `CANDIDATE_PROFILE_NOT_APPROVED` status is preserved.

## 2. Context map — proposed responsibility boundaries

| Context candidate | Primary layer(s) | Responsibility | Owns (candidate only) | Must not own |
|---|---|---|---|---|
| BC-COL | L1 | Authorized source registration and aggregate public/contracted data acquisition products | Source authorization reference, connector run metadata, guarded aggregate products | Restricted source-trace operations; person-level surveillance; downstream entity truth |
| BC-FUS | L2 | Approved data normalization, fusion, aggregate projection and evidence lineage | TradeFlowBalance, MultimodalObservation, EvidencePackage; approved read-model products | Canonical identity authority inferred from restricted sources; ESV without ADR-003 |
| BC-KNW | L3 | Evidence-grounded knowledge products, hypotheses and analysis packages | AnalysisCase, Hypothesis; guarded theory/trend products | Unverified claims presented as facts; unauthorized vulnerability exploitation |
| BC-DEC | L4 | Human-governed decision cases, explanations, advisory evaluation and decision records | DecisionCase, DecisionRecord; review and explanation products | Autonomous consequential decisions, operational actuation, prohibited option classes |
| BC-PLN | L5 | High-level aggregate scenario and resource planning | ScenarioSet, ResourcePlan; PlanAlternative and DependencySchedule | Sanctions evasion, concealment, coercive action planning or direct execution |
| BC-SIM | L6 | Bounded aggregate simulation, calibration and counterfactual evaluation | SimulationRun, EconomicModelRun, NetworkScenario, CalibrationRun | Operational targeting, adversarial optimization, uncontrolled agent policy release |
| BC-OPS | L7 | Human workspace, policy enforcement integration, operational review and authorized exercise workflow | Decision/operational review records, workspace state and exercise session | Policy authority duplication, bypass of access controls, restricted alert/incident functions without approved redesign |
| F0 (horizontal) | Cross-cutting | Common data fabric, trust, schema/catalogue, evidence integrity primitives, model governance and platform observability | Technical platform metadata and shared capability state only | Domain aggregate ownership or implicit permission widening |

Context ownership above is a proposed semantic allocation, not an accepted organization assignment. BC-OPS policy authority must be reconciled with SYS-PLT-002/003; F0 is not a domain super-context.

## 3. Aggregate ownership register — current candidate interpretation

| Aggregate root | Candidate owner | Candidate service | Ownership rule / unresolved condition |
|---|---|---|---|
| TradeFlowBalance | BC-FUS | FUS-03 | Own aggregate reconciliation invariants; source rights and aggregate granularity TBD |
| MultimodalObservation | BC-FUS | FUS-04 | Own normalized observation lifecycle only for authorized, purpose-bound inputs |
| EvidencePackage | BC-FUS | FUS-05 | Domain evidence lifecycle; technical hash/signature primitives remain F0 |
| AnalysisCase | BC-KNW | KNW-01 | Own hypothesis/analysis lifecycle and evidence references |
| DecisionCase | BC-DEC | DEC-01 | Human-governed case and review state; no autonomous approval |
| DecisionRecord | BC-DEC | DEC-04 | Authoritative decision record and correction history; append-only audit policy TBD |
| ScenarioSet | BC-PLN | PLN-01 | Own aggregate scenario set and assumptions; outputs remain high-level and non-actuating |
| ResourcePlan | BC-PLN | PLN-02 | Own resource/timeline plan; no direct execution |
| CalibrationRun | BC-SIM | SIM-01 | Own calibration run and evidence; does not own authoritative platform ModelVersion |
| SimulationRun | BC-SIM | SIM-02 | Own simulation execution record and result provenance |
| EconomicModelRun | BC-SIM | SIM-03 | Own aggregate economic simulation run and state series |
| NetworkScenario | BC-SIM | SIM-04 | Own aggregate network scenario and resilience metrics |
| SimulationExperiment | BC-SIM | SIM-05 | Restricted redesign candidate; no operational agent-policy release |
| Alert | BC-OPS | OPS-05 | Restricted source-trace candidate; no active alert producer or consumer authority |
| OperationalRecord | BC-OPS | OPS-04 | Own operational review/audit record; append semantics and retention TBD |
| TeamExerciseSession | BC-OPS | OPS-06 | Human-authorized tabletop/team exercise lifecycle only |

No aggregate ownership is accepted until domain owner, security/privacy reviewer and System Owner approve the invariants, command authority, persistence, lifecycle and traceability. Products such as GraphProjection, TemporalRelation, OptionEvaluationScorecard and StandardsDeltaProduct are read-model/data-product candidates, not automatically aggregate roots.

## 4. F0 ownership boundary

F0 is a horizontal platform fabric. Its responsibilities are capability-oriented:

- Identity and workload trust integration; policy decision and enforcement plumbing.
- Event transport, schema registry/catalogue, compatibility and lineage metadata.
- Canonicalization, hashing, signature verification and integrity primitives.
- Platform model registry, model cards, evaluation evidence and signed release metadata.
- Observability, service health and platform-level audit plumbing.

F0 does not own TradeFlowBalance, EvidencePackage, DecisionRecord, ScenarioSet or domain facts. A technical evidence hash is not an EvidencePackage. A model artifact digest is not a domain CalibrationRun. A schema catalogue entry is not a business aggregate.

ESV remains unresolved under OPEN-043 / ADR-003. The ESV producer, canonical model, immutability and F0 serving conditions must be decided independently.

## 5. Typed relationship model

Every service relationship must use one of the following typed edges:

| Relation | Direction | Runtime meaning | Cycle rule |
|---|---|---|---|
| SYNCHRONOUS_RUNTIME | caller → provider | Direct request/response contract | Prohibited in full graph |
| ASYNCHRONOUS_EVENT | producer → consumer | Versioned event, outbox, broker and subscription | Event workflow may be cyclic; no synchronous cycle implied |
| DATA_PRODUCT_READ | product owner → consumer | Versioned read contract, freshness and classification | No shared write or database coupling |
| WORKFLOW_PARTICIPATION | process manager ↔ participant | Long-running state machine / saga with explicit compensation and human gates | Business process may loop; participant service calls must not |
| GOVERNANCE_CONTROL | authority → policy enforcement point | Signed policy, decision receipt and enforcement | Authority chain must be explicit and non-bypassable |

The legacy `candidateDependencies` field must not be treated as any one of these without a typed mapping.

## 6. Reciprocal-pair audit and disposition

The source profile register has eight reciprocal service pairs. Each requires typed-edge adjudication:

| Pair | Likely semantic issue | Proposed disposition for review |
|---|---|---|
| FUS-03 ↔ FUS-05 | FUS-05 consumes TradeFlowReconciled, while FUS-03 lists FUS-05 as a dependency | Keep producer→evidence event/data-product direction; remove reverse runtime dependency unless separately justified |
| FUS-04 ↔ FUS-05 | FUS-05 consumes FusionResultPublished, while FUS-04 lists FUS-05 as a dependency | Same; evidence capture should not be a synchronous producer prerequisite |
| DEC-04 ↔ OPS-04 | Decision record and audit record cross-reference each other | DEC-04 publishes decision fact; OPS-04 subscribes asynchronously; no synchronous DEC-04→OPS-04 requirement |
| PLN-01 ↔ SIM-01 | ScenarioSetPublished and calibration/simulation lifecycle | Process-manager workflow; no direct synchronous mutual calls |
| PLN-01 ↔ SIM-02 | Planner consumes simulation output; simulator consumes requests/model | Asynchronous request/result workflow with explicit correlation and human gate |
| PLN-01 ↔ SIM-03 | Aggregate economic simulation feedback loop | Same; simulation result is a product, not an execution command |
| PLN-01 ↔ SIM-04 | Network/resilience simulation feedback loop | Same; aggregate-only scope and approved inputs |
| OPS-04 ↔ OPS-05 | Audit/incident lifecycle cross-reference | OPS-05 is restricted source-trace only; keep all event paths held pending redesign/approval |

These are candidate findings, not permission to edit service boundaries. The eight pairs must be resolved with domain and security owners and reflected consistently in service profiles, event contracts, SysML and tests.

## 7. Event authority and unresolved producers

The current profile register contains consumer event references without an assigned producer, including:

- DecisionContextApproved
- SimulationRequested
- ModelVersionPublished (platform model-governance authority is proposed in SYS-PLT-004, not yet accepted)
- PolicyBundlePublished (policy authority must be reconciled with SYS-PLT-003/F0 and OPS-02)
- ServiceHealthSignal, SecurityTelemetrySignal and DataQualitySignal
- Existing alert/incident events whose candidate producer OPS-05 is restricted source-trace only

No event is live merely because a name appears in a profile or AsyncAPI file. Each event needs producer authority, source and purpose authorization, schema, identity, aggregate version, idempotency, partition/order, replay authorization, classification, retention, consumer obligations and failure semantics. OPEN-045–048 remain relevant.

## 8. Runtime and data consistency rules

1. No cross-service shared database writes.
2. Each aggregate has one write authority; consumers use APIs or published read models.
3. Domain transaction plus event publication uses transactional outbox/inbox or an equivalent proven atomicity pattern.
4. Consumers are idempotent and maintain deduplication state with a bounded retention policy.
5. Event envelopes carry event ID, event type/version, producer identity, aggregate ID/version where applicable, occurrence time, correlation/causation IDs, classification, purpose/authorization reference, schema reference and replay constraints.
6. Ordering is guaranteed only within a declared partition/aggregate key; global ordering is not assumed.
7. Schema evolution is backward compatible by default; breaking changes require a new major contract and consumer migration plan.
8. Long-running workflows use explicit state machines, timeout, retry, compensation, escalation and human HOLD/STOP transitions.
9. Observability is correlation-based across trace, event, workflow, model and evidence IDs; logs never become the authoritative business record.
10. AI-generated classifications, extracted fields and analytical outputs retain confidence, provenance, uncertainty and review state.

## 9. Next design gates

- CTX-01: assign bounded-context accountable owner and operational owner.
- AGG-02: approve aggregate invariants, commands, lifecycle and persistence authority.
- EDGE-03: type all 49 dependency edges and prove synchronous subgraph acyclic.
- EVT-04: resolve every consumer event to an approved producer or `UNASSIGNED_HELD`.
- SEC-05: verify source permission, purpose, data class, privacy, retention and human-oversight controls.
- SYSML-06: align context map, aggregate ownership and relationship types in SysML v2 and run a conformant parser.
- CONTRACT-07: generate provider/consumer contract tests and compatibility gates.
- DEPLOY-08: only then derive deployable service boundaries, runtime placement and capacity.

## 10. Explicit non-claims

This document does not assert that services are deployed, owners assigned, contracts accepted, parser validation passed, performance measured, Edge sites qualified or operations approved. All candidate service statuses remain unchanged.


## 11. Proposed edge typing register — current working increment

A separate machine-readable recommendation register now covers each of the 49 original candidate relationship IDs:

- Register: `validation/service-dependency-recommendations.json`
- Coverage: 49/49 source edge IDs; original `module-catalog/service-relationship-register.json` remains unchanged and all 49 rows remain `UNCLASSIFIED / REVIEW_REQUIRED`.
- Proposed interpretation: 6 asynchronous event relationships, 21 data-product reads, 12 workflow-participation relationships, 5 governance-control paths and 5 unclassified/held relationships.
- Three relationships touching restricted OPS-05 remain explicitly held and have no operational producer/consumer path.
- Two reverse candidate references are proposed for retirement in favor of their corresponding producer-to-evidence event direction; they are not silently deleted from the source register.
- No synchronous runtime edge is proposed from the untyped candidate field. Therefore synchronous acyclicity is still `NOT_PROVABLE_PENDING_OWNER_ACCEPTANCE`.

Every recommendation remains `PENDING_DOMAIN_OWNER_AND_SECURITY_REVIEW`, has no accepted contract reference, and is `NOT_AUTHORIZED` for implementation. The register is a review aid, not a modified runtime graph. Domain owners must accept, reject or revise every edge and attach an authoritative API/event/data-product/workflow/policy contract before the source relation register can be updated.

The current proposal deliberately preserves the central authority split: SYS-PLT-002 supplies identity/trust; SYS-PLT-003 authors policy and purpose; SYS-PLT-004 approves model releases; domain services own domain facts; F0 carries governed references but does not take domain ownership.
