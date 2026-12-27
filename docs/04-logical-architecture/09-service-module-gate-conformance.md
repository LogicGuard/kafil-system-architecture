# Service / Module Gate Conformance Audit

- Document ID: `KAFIL-ARCH-GATE-0001`
- Version: 0.1.0
- Status: Engineering audit; proposed boundaries only; no service approval
- Machine-readable result: [`service-module-gate-conformance.csv`](../../module-catalog/service-module-gate-conformance.csv)

## 1. Governing rule

The effective scope of a candidate service is the intersection of its service-level gate and the gates of every mapped source module. A service-level label must never widen a source-module restriction. Where a single candidate service groups modules with different gates, the whole candidate remains non-deployable until its boundary is split or its complete scope is re-reviewed. An `ALLOWED_WITH_GUARDS` module draft does not authorize deployment through a `RESTRICTED_REDESIGN` service.

## 2. Current audit result

The 38 candidate service records currently classify as follows:

| Conformance class | Count | Meaning |
|---|---:|---|
| Mixed module gates | 0 | Service contains two or more distinct module gates; entire service remains non-deployable |
| Service/module label mismatch | 5 | Module gate set is homogeneous, but service gate differs; semantic reconciliation required |
| Restricted source-trace placeholders | 8 | FUS-01 and FUS-02 have no operational service boundary, ports or runtime |
| Homogeneous gate match | 25 | Gate labels are consistent, but service approval is not implied |

There are no remaining mixed-gate candidate services after the DEC/OPS boundary split.

| Service | Restricted modules | Other module gate | Service gate | Disposition |
|---|---|---|---|---|

Five homogeneous gate-label mismatches require separate semantic review: DEC-01, SIM-05, OPS-02, OPS-03 and OPS-04. This audit does not rank distinct gate categories into a single numeric severity scale; the relevant owners must confirm meaning and precedence.

## 3. Collection and Knowledge boundary reconciliation

Collection now has six source-bound candidate families: COL-01/COL-02 are restricted source trace only; COL-03..COL-06 carry M1-I/M1-E/M1-F/M1-G as separate guarded products. Their source events remain held and they have no live event/runtime contracts.

Knowledge now has six source-bound candidate families: KNW-02 retains only M3-D, KNW-03 retains M3-E/F/G, both as restricted trace-only placeholders. KNW-04 (M3-C) and KNW-05 (M3-I) are guarded aggregate product candidates; KNW-06 (M3-H) is authorized defensive assessment only. RiskAssessmentPublished and KnowledgeProductPublished remain held, and DEC-01/DEC-02 do not have authorized consumers for those candidate outputs.

## 4. Decision and Operations boundary reconciliation

DEC-02 is restricted source trace only for M5/M4-A; DEC-05 carries the M4-B/M4-C/M4-E guarded scope as a candidate advisory multi-criteria scorecard. It has no approval or execution authority. OptionsEvaluated is now a DEC-05 candidate event and DEC-03 references DEC-05; no event channel or live integration is approved.

OPS-01 is restricted source trace only for M7-A/M7-C. OPS-06 coordinates human-authorized team/tabletop exercises for M7-F, with HOLD/STOP and separation-of-duties constraints. OPS-07 validates authorized defensive exercises for M9 and produces remediation-oriented findings only. WorkflowStateChanged remains held with no authorized producer/consumer path; ExerciseCompleted is only a candidate OPS-06 event. OPS-03/OPS-04 may consume the proposed ExerciseCompleted event for display/audit, but this remains a logical draft dependency.

## 5. FUS boundary reconciliation

The former mixed FUS-02 has been replaced in the candidate registers by three traceable records:

- FUS-02 retains only M2-A and M2-F as a restricted source-trace placeholder. It has no endpoint, event, data product, runtime, or Edge placement.
- FUS-06 maps M2 and M2-E to a proposed aggregate, non-personal network/temporal read-model boundary.
- FUS-07 maps M2-C to a separate aggregate payment-rail capacity/resilience analytics boundary.

FUS-06 and FUS-07 remain `CANDIDATE_NOT_APPROVED`. Their module designs are drafts, not service approvals. FUS-06 reuses the already-named logical event `GraphProjectionPublished`; it is not yet a mapped AsyncAPI channel or live feed. FUS-07 has no logical event assigned. Neither service is an ESV producer by this proposal.

Collection boundary update: COL-01 retains M1/M1-A/M1-B/M1-C/M1-J/M1-K as restricted source trace only; COL-02 retains M1-D/M1-H as restricted source trace only. M1-I, M1-E, M1-F and M1-G are separated into guarded COL-03..COL-06 candidates. The corresponding source events remain held and FUS-03/FUS-04 have no authorized feed from COL-01/COL-02.

FUS-01 remains a restricted trace placeholder for M2-D. The legacy `EntityRecord` aggregate claim is preserved in the DDD source crosswalk but explicitly not reconciled as an operational aggregate under FUS-01. `EntitySnapshotPublished` remains a held candidate event/channel name for source traceability only; it has no authorized consumer profile, operational producer or ESV authority.

## 6. Restricted upstream dependency gaps

The candidate dependency graph contains additional blocked paths that this change does not authorize:

- COL-01 and COL-02 are mixed/restricted candidates. Their candidate events `SourceRecordRegistered` and `ObservationBatchPublished` must not be treated as live, authorized feeds.
- FUS-03 and FUS-04 currently declare dependencies on those Collection candidates; their event inputs remain blocked pending source/service boundary review.
- FUS-05 and KNW-01 previously referenced `EntitySnapshotPublished` from restricted FUS-01. Those consumer references have been removed from the proposed profiles.
- FUS-05 now references the proposed `GraphProjectionPublished` output of FUS-06. This remains a logical draft dependency, not an integrated runtime contract.

No direct database coupling, live broker connectivity or producer authorization is implied by these profiles.

## 7. Edge allocation consequence

COL-01, COL-02, FUS-01, FUS-02 and KNW-02 are marked `CENTRAL_ONLY / NOT_ALLOCATED` while their present boundaries contain restricted modules. FUS-06 and FUS-07 are also central-only and not Edge-allocated pending data and site qualification. Other Edge allocation records remain design proposals and do not authorize deployment.

## 8. Required follow-on work

1. Reconcile the six remaining mixed-gate boundaries without widening any module gate.
2. Resolve the five single-gate label mismatches and define a typed gate-combination rule.
3. Approve source/service boundaries for COL-01/COL-02 before enabling FUS-03/FUS-04 input paths.
4. Adjudicate ADR-003; do not infer ESV ownership from the FUS bounded-context label.
5. Assign owners, contracts, classification, retention, SLO/recovery profiles, tests and failure semantics for FUS-06/FUS-07 before approval.
6. Reconcile Edge and SysML artifacts after domain/security review; SysML parser validation remains a separate gate.
