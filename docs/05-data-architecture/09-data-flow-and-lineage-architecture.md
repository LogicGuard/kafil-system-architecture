# KAFIL Data Flow and Lineage Architecture

- Document ID: `KAFIL-ARCH-DATA-0009`
- Version: 0.1.0
- Status: Logical data-flow baseline; source-specific integration details pending

## 1. Level 0 — Platform data context

External approved sources and enterprise systems provide data to KAFIL through controlled integration boundaries. KAFIL publishes governed analytical and operational data products to authorized users and enterprise systems. Identity, policy, audit and data governance controls apply to all flows.

## 2. Level 1 — Context data flow

| Producer context | Data product / event | Consumer context | Access semantics |
|---|---|---|---|
| BC-COL | SourceRecordRegistered | BC-FUS | Authorized source reference and provenance |
| BC-COL | IngestionCompleted | BC-FUS / Operations | Job outcome and validation metadata |
| BC-FUS | EvidencePackagePublished | BC-KNW | Immutable evidence references |
| BC-FUS | EntitySnapshotPublished | BC-KNW / authorized readers | Versioned read-only ESV data product |
| BC-KNW | AnalysisPackagePublished | BC-DEC | Evidence-grounded claims and uncertainty |
| BC-DEC | DecisionContextApproved / DecisionRecorded | BC-PLN / Operations | Human-approved version and audit reference |
| BC-PLN | SimulationRequested | BC-SIM | Bounded scenario and parameter references |
| BC-SIM | SimulationResultPublished | BC-PLN / BC-DEC | Reproducible result package, limitations and uncertainty |
| BC-OPS | WorkflowStateChanged / AlertRaised / IncidentDeclared | Authorized platform consumers | Governed operational state and notification |

## 3. Level 2 — Evidence lineage

1. Source authorization is evaluated.
2. SourceRecord is registered with a namespace, source reference, content digest and schema version.
3. IngestionJob records validation and normalization steps.
4. Normalized Observation or EntityRecord references the originating SourceRecord.
5. EvidenceReference binds source location, integrity digest, temporal semantics and quality.
6. EvidencePackage groups immutable references and lineage.
7. AnalyticalClaim identifies supporting and contradicting evidence separately.
8. AnalysisPackage includes method version, assumptions, limitations, confidence and uncertainty.
9. DecisionCase captures analysis/evidence versions and constraints.
10. ApprovalRecord captures the human authority and exact case version.
11. DecisionRecord records the approved or rejected disposition.
12. ScenarioSet and PlanAlternative reference the decision context and assumptions.
13. SimulationRun binds model version, seed, parameters, dataset and execution environment.
14. SimulationResult carries output references, calibration and uncertainty.
15. AuditRecord captures policy, actor, authority and transition evidence.

## 4. Data flow controls

- Each flow declares producer, consumer, schema version and classification.
- Consumer access is evaluated before data is returned or delivered.
- Event payloads reference immutable IDs/versions rather than copying entire restricted objects.
- Cross-context projections include source version and last-updated timestamp.
- Reconciliation jobs detect missing, duplicate or out-of-order events.
- Deletion requests propagate to raw data, derived data, graph/search/vector indexes, caches, exports and backup expiry as legally required.
- Replay requires authorization, scope, rate limit and audit record.
- Data products expose freshness, quality and lineage metadata.

## 5. Data ownership

A published event announces a fact owned by the producer context. It does not transfer write ownership. Consumers may maintain local read projections but must preserve producer context, record ID, version and lineage.

## 6. Failure behavior

- Invalid schema: quarantine and alert.
- Missing provenance: reject/quarantine according to product policy.
- Duplicate event: idempotent no-op with trace record.
- Out-of-order event: version/sequence validation and reconciliation.
- Consumer unavailable: bounded backlog and dead-letter policy.
- Authorization service unavailable: fail closed for restricted data access and protected state transitions.
- Lineage store unavailable: do not publish products that require complete lineage.
