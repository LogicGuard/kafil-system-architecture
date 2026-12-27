# ADR-012 — Collection Service Boundary and Guarded L1 Product Separation

- Status: Proposed — pending BC-COL domain-owner, security/privacy and System Owner acceptance
- Date: 2026-12-27
- Decision class: Domain / application / data acquisition

## Context

The previous COL-01 and COL-02 candidate services each grouped restricted and guarded source modules. That mixed-gate arrangement made guarded L1 module design drafts appear to be deployable through restricted service boundaries. The source catalogue distinguishes:
- Restricted: M1, M1-A, M1-B, M1-C, M1-J, M1-K; M1-D and M1-H.
- Guarded: M1-I, M1-E, M1-F and M1-G.

## Proposed decision

1. Retain COL-01 as a restricted source-trace placeholder for M1, M1-A, M1-B, M1-C, M1-J and M1-K. It has no endpoint, data model, event producer, consumer, runtime or Edge allocation.
2. Retain COL-02 as a restricted source-trace placeholder for M1-D and M1-H. It has no endpoint, data model, event producer, consumer, runtime or Edge allocation.
3. Create COL-03 for M1-I, Global Standards & Regulatory Change Monitor. Its candidate output is an aggregate StandardsDeltaProduct; sources must be public or explicitly contracted. It does not predict or rank persons or make legal determinations.
4. Create COL-04 for M1-E, Sales Channel Aggregate Analytics. Its candidate outputs are SalesChannelAggregate and ChannelHealthIndicator. Customer/person/account identifiers and shipment/vessel tracking are excluded.
5. Create COL-05 for M1-F, Technology Market & Patent Trend Monitor. Its candidate outputs are TechnologyTrendAggregate and SectorDependencyIndicator. No person/owner tracing, target ranking, exploitability ranking, covert collection or procurement/bypass instruction is in scope.
6. Create COL-06 for M1-G, Economic Infrastructure Resilience Indicators. Its candidate output is InfrastructureResilienceIndicator with coarse geography and sector-level aggregation only. Precise vulnerable locations, operational timing and disruption optimization are excluded.
7. Do not assign new event names or active publisher paths to COL-03..COL-06 in this ADR. Product schemas, interfaces, source authorization and downstream consumers remain TBD.
8. Mark SourceRecordRegistered, IngestionCompleted and ObservationBatchPublished as held candidate event names for restricted COL-01/COL-02 traceability only. No service may consume them as live feeds.
9. Remove COL-01/COL-02 as candidate upstream dependencies of FUS-03 and FUS-04 until a separately approved source producer boundary and contract exist.

## Consequences

- The service catalogue grows from 28 to 32 candidates; 68 source modules remain mapped and L7/M7-D remains excluded from operational service decomposition.
- The four guarded COL services remain candidate-only, with data-product review status, no owner, no SLO, no deployed runtime and no Edge placement.
- COL-01/COL-02 no longer define active ingestion or observation services in the microservice decomposition. The existing Source Intake prototype remains a separately labelled prototype and must not be inferred to implement these restricted source modules.
- FUS-03/FUS-04 retain no live input feed from COL-01/COL-02; their source contract gaps remain open.
- No source module gate is relaxed or reinterpreted by this ADR.

## Acceptance criteria

Acceptance requires:
- BC-COL and security/privacy review of every source and product boundary;
- source licences, permitted purpose, classification, minimum aggregation thresholds, retention and deletion/hold behavior;
- schemas, lineage, freshness, quality, uncertainty and compatibility rules;
- downstream consumer, error, replay and failure behavior;
- ownership, SLO, backup/recovery, tests and site/Edge qualification;
- agreement across crosswalk, DDD, event, Edge, SysML and verification artefacts.
