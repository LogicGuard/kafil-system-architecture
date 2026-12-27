# ADR-011 — FUS Service Boundary and Module-Gate Reconciliation

- Status: Proposed — pending domain-owner, security and System Owner acceptance
- Date: 2026-12-27
- Decision class: Domain / application / data / Edge allocation
- Supersedes: None

## Context

The previous FUS-02 candidate grouped source modules M2, M2-A, M2-C, M2-E and M2-F under a service-level gate of `RESTRICTED_REDESIGN`. The module crosswalk classifies M2, M2-C and M2-E as `ALLOWED_WITH_GUARDS`, while M2-A and M2-F are `RESTRICTED_REDESIGN`. A module-level design draft cannot override the gate of its enclosing service.

FUS-01 maps only M2-D, which remains `RESTRICTED_REDESIGN`. It is not a mixed-gate service, but its candidate `EntitySnapshotPublished` event had been referenced by allowed consumer profiles and FUS-01 had been suggested as the ESV producer in ADR-003. Neither use is currently authorized.

## Proposed decision

1. Preserve FUS-01 as a restricted source-trace placeholder for M2-D. Do not assign an operational endpoint, Edge placement, authorized consumer or ESV producer status.
2. Redefine FUS-02 as a restricted source-trace placeholder containing only M2-A and M2-F. It has no operational data model, endpoint, event producer/consumer, deployment profile or Edge allocation.
3. Create candidate FUS-06 — Aggregate Network & Temporal Projection — for M2 and M2-E. Its scope is aggregate, non-personal institutional/economic projections only. `GraphProjection` and `TemporalRelation` remain read-model/data-product candidates, not authoritative aggregate roots.
4. Create candidate FUS-07 — Payment Rail Capacity & Resilience Analytics — for M2-C. Its scope is high-level aggregate capacity, availability and service-continuity analytics using approved public/contracted datasets only. Transaction-level/person-level data, payment routing control, bypass, evasion and concealment are excluded.
5. Reassign the existing candidate logical event name `GraphProjectionPublished` to FUS-06. Do not invent a new FUS-07 event. The FUS-06 event is not added to AsyncAPI until producer/consumer ownership, payload, classification and compatibility are reviewed.
6. Remove `EntitySnapshotPublished` from the proposed allowed consumer profiles FUS-05 and KNW-01 and remove their FUS-01 dependency. Preserve the existing event/channel as source traceability only; it has no authorized consumer profile.
7. Update service, module, system, Edge, SLO, DDD, SysML and dependency registers together. Every affected service remains `CANDIDATE_NOT_APPROVED`; owner, physical deployment, technology, SLO and capacity remain TBD.

## Data ownership and contract consequences

- FUS-06 publishes a reproducible read model; it does not own authoritative entity identity or source relations.
- FUS-07 publishes aggregate analysis products only; its metric ontology, units, period, provenance, quality and freshness require contract review.
- FUS-05 may consume the proposed FUS-06 graph projection for evidence lineage, but this remains a logical dependency, not an integrated runtime contract.
- FUS-01's entity snapshot event remains held. No allowed service consumes it until a lawful, independently approved producer boundary exists.
- FUS-06 has no upstream event dependency assigned in this proposal because the present COL-01/COL-02 source producer candidates are themselves unresolved mixed-gate boundaries.
- ESV ownership and its producer are not decided by this ADR. ADR-003 remains open.

## Edge consequences

FUS-01 and FUS-02 are `CENTRAL_ONLY / NOT_ALLOCATED`. FUS-06 and FUS-07 are also central-only and not Edge-allocated in this baseline. Any future Edge placement requires independent data classification, site qualification, authority and retention review.

## Alternatives considered

- Keep the former FUS-02 boundary unchanged: rejected because the whole mixed-gate service would remain restricted and the module drafts could be misread as deployment permission.
- Lower FUS-02 service gate to `ALLOWED_WITH_GUARDS`: rejected because that would widen the gate of M2-A and M2-F.
- Put M2-C into FUS-06: rejected at this stage because payment-rail data, operational boundaries and resilience metrics require a separate owner, data classification and failure/availability analysis.
- Treat FUS-06 GraphProjection as ESV: rejected because a graph read model is not equivalent to a canonical Entity-State Vector and no ESV owner decision exists.

## Acceptance criteria

This ADR may be accepted only after:
- source-module and service boundaries are reviewed by the BC-FUS domain owner and security/privacy reviewer;
- approved source producers and their purpose/authorization contracts are defined;
- read-model/data-product ownership and non-personal scope are accepted;
- event payloads, schemas, compatibility, retention, replay and consumer failure behavior are reviewed;
- service owners, deployment isolation, SLO/recovery objectives and tests are defined;
- affected registers, diagrams, SysML and automated validation agree;
- ADR-003 is adjudicated independently for ESV.
