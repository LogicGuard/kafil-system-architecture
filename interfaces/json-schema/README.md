# KAFIL JSON Schemas

Draft JSON Schema Draft 2020-12 contracts for the KAFIL logical data, event and governance model.

## Current schema set

The repository currently contains 54 JSON Schema Draft 2020-12 files. The count is enforced by `tooling/validate_baseline.py`; schema validity is structural only and does not establish semantic, legal or production approval.

- `event-envelope.schema.json`
- `source-record.schema.json`
- `entity-record.schema.json`
- `temporal-relation.schema.json`
- `evidence-package.schema.json`
- `analytical-claim.schema.json`
- `hypothesis.schema.json`
- `entity-state-snapshot.schema.json`
- `decision-record.schema.json`
- `scenario-set.schema.json`
- `plan-alternative.schema.json`
- `simulation-run.schema.json`
- `simulation-result.schema.json`
- `analysis-package.schema.json`
- `decision-case.schema.json`
- `approval-record.schema.json`
- `operational-alert.schema.json`
- `operational-incident.schema.json`
- `workflow-instance.schema.json`
- `audit-record.schema.json`
- `service-catalog-entry.schema.json`
- `model-card.schema.json`
- `service-slo-profile.schema.json`
- `edge-policy-bundle.schema.json`
- `edge-sync-batch.schema.json`
- `edge-model-release-manifest.schema.json`
- `edge-inference-result.schema.json`
- `edge-node-status.schema.json`

## Contract rules

1. Schema version uses `major.minor.patch`.
2. Contract evolution follows the compatibility policy in the event contract catalogue.
3. Event delivery is assumed at-least-once; consumers must be idempotent.
4. Source records require authorization reference, purpose tag and provenance.
5. Evidence packages require integrity and lineage references.
6. Approved decisions require a human approver, approval reference and timestamp.
7. Scenario and simulation artifacts require versioned assumptions and reproducibility metadata.
8. Workflow HOLD requires a hold condition; STOPPED requires a human authority reference and stop reason.
9. Model approval requires human approval, date, artifact digest and evaluation evidence.
10. Entity and temporal relation schemas exclude natural-person identification from the operational baseline.
11. Approval records are bound to an exact subject version, authority scope, authentication event and policy decision.
12. Analysis packages carry supporting evidence, assumptions, limitations, confidence and uncertainty.
13. Service SLO profiles distinguish proposed objectives from measured evidence and formal approval.

## Important limits

- These are draft schemas; they are not registered in a running Schema Registry.
- OpenAPI and AsyncAPI documents reference some of these schemas but are separate proposed interface artifacts.
- No production Kafka topic, REST route, authentication claim or database schema is provisioned.
- Classification values and retention policy identifiers are placeholders for governed vocabularies; approved enumerations remain open.
- Date-time fields use JSON Schema `date-time` format.
- JSON Schema validation does not validate legal basis, source truth, analytical validity, or human authorization.

## Change control

Breaking field or semantic changes require a major version and migration plan. Additive fields require compatibility testing against consumers. Contract owner and producer/consumer obligations must be approved before production use.

- `policy-bundle-release-request.schema.json` — governance release request; only GOV-C10 may publish after approvals.


## KNW-01 schemas

- `knw-analysis-case.schema.json` — AnalysisCase aggregate and lifecycle metadata.
- `knw-hypothesis-candidate.schema.json` — falsifiable proposition with separate supporting/contradicting evidence and uncertainty.
- `knw-causal-model-assessment.schema.json` — graph representation, assumptions, confounder limitations and identifiability status.
- `knw-counterfactual-assessment.schema.json` — explicit aggregate estimand and guarded estimate / NOT_IDENTIFIED contract.
- `knw-analysis-package.schema.json` — immutable human-reviewed analytical product.
- `knw-analysis-event.schema.json` — FUS-05 evidence notification and KNW-01 human-approved publication envelope.

The six KNW schemas are proposals. They do not authorize a producer, event channel, model, method or consumer.
