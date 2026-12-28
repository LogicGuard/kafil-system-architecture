# KAFIL JSON Schemas

Draft JSON Schema Draft 2020-12 contracts for the KAFIL logical data, event and governance model.

## Current schema set (58)

The repository contains 58 JSON Schema Draft 2020-12 files. The list below is generated from the current directory inventory and validated structurally by the static architecture baseline workflow.

- `analysis-package.schema.json`
- `analytical-claim.schema.json`
- `approval-record.schema.json`
- `audit-record.schema.json`
- `authorization-decision.schema.json`
- `authorization-request.schema.json`
- `data-classification-marking.schema.json`
- `data-processing-purpose.schema.json`
- `decision-case.schema.json`
- `decision-record.schema.json`
- `edge-inference-result.schema.json`
- `edge-model-release-manifest.schema.json`
- `edge-node-status.schema.json`
- `edge-policy-bundle.schema.json`
- `edge-site-profile.schema.json`
- `edge-sync-batch.schema.json`
- `edge-workload-deployment-manifest.schema.json`
- `entity-record.schema.json`
- `entity-state-snapshot.schema.json`
- `event-envelope.schema.json`
- `evidence-package.schema.json`
- `governance-approval.schema.json`
- `hypothesis.schema.json`
- `knw-analysis-case.schema.json`
- `knw-analysis-event.schema.json`
- `knw-analysis-package.schema.json`
- `knw-causal-model-assessment.schema.json`
- `knw-causal-validation-report.schema.json`
- `knw-counterfactual-assessment.schema.json`
- `knw-counterfactual-identification-report.schema.json`
- `knw-dataset-readiness.schema.json`
- `knw-hypothesis-candidate.schema.json`
- `knw-method-profile.schema.json`
- `l2-domain-event.schema.json`
- `model-build-provenance.schema.json`
- `model-card.schema.json`
- `model-deployment-approval.schema.json`
- `model-drift-assessment.schema.json`
- `model-evaluation-report.schema.json`
- `model-registration.schema.json`
- `model-release-manifest.schema.json`
- `model-release-request.schema.json`
- `operational-alert.schema.json`
- `operational-incident.schema.json`
- `plan-alternative.schema.json`
- `policy-bundle-manifest.schema.json`
- `policy-bundle-release-request.schema.json`
- `principal-context.schema.json`
- `retention-decision.schema.json`
- `scenario-set.schema.json`
- `service-catalog-entry.schema.json`
- `service-relationship.schema.json`
- `service-slo-profile.schema.json`
- `simulation-result.schema.json`
- `simulation-run.schema.json`
- `source-record.schema.json`
- `temporal-relation.schema.json`
- `workflow-instance.schema.json`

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
