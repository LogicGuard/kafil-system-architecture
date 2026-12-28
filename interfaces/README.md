# KAFIL API, Event and Data Interface Contracts

This directory contains logical interface contracts for the central KAFIL platform and federated Edge subsystem.

## Contract artefacts

- `openapi/kafil-platform.openapi.yaml` — proposed OpenAPI 3.1 synchronous REST API (31 logical paths).
- `asyncapi/kafil-events.asyncapi.yaml` — proposed AsyncAPI 3.0 event catalogue (20 logical channels).
- `json-schema/` — 58 versioned payload, data-product, governance, model, Edge and KNW-01 schemas.

## Edge interface coverage

OpenAPI includes interfaces for Edge site profiles, node status and quarantine, signed policy bundle retrieval, model-release registration, signed sync-batch receipt/disposition, advisory inference results and workload deployment manifests.

AsyncAPI includes events for node status, attestation, policy bundle publication, approved model release, inference result, sync batch receipt and node quarantine.

## Design rules

1. API paths and AsyncAPI channel addresses are proposal identifiers only; no endpoint or broker topic is provisioned.
2. Authentication scheme is a placeholder until the identity architecture and token profile are approved.
3. Authorization is enforced by service policy and domain ownership; possession of a bearer token does not imply business authority.
4. State-changing commands use idempotency keys and optimistic concurrency.
5. Domain events publish completed facts; the event bus is not a generic RPC channel.
6. Delivery defaults to at-least-once. Consumers are idempotent and replay-safe.
7. No cross-context direct database writes.
8. ESV is read-only for consumers.
9. Approval records are distinct, human-authenticated and bound to the exact subject version.
10. Workflow HOLD cannot be exited by automation; a separately authenticated human approval and fresh policy check are required.
11. Edge policy and model packages are signed, scoped and time-bounded.
12. Edge inference outputs are advisory-only and cannot approve consequential decisions.
13. Edge raw-data export is denied by default; each data-product export requires explicit purpose and destination policy.
14. Edge batch transport receipt and domain acceptance are separate states.

## Deferred implementation details

- API gateway hostname and TLS profile.
- Identity issuer, audiences, claims, scopes and delegated authority model.
- Actual service-to-service authentication and authorization.
- Event broker and schema registry selection.
- Physical topic names, partition keys, retention and consumer groups.
- API rate limits, pagination profile, idempotency storage and concurrency headers.
- Edge transport QoS, offline lease durations, queue technology and key-management product.
- Dedicated OpenAPI/AsyncAPI specification conformance validators and provider/consumer contract fixtures.

## Validation

CI checks YAML syntax, basic OpenAPI/AsyncAPI structure and local JSON Schema references. Dedicated OpenAPI/AsyncAPI specification conformance is not yet configured. SysML parser validation remains a separate stage.


## Event coverage reconciliation

- [Event contract gap register](event-contract-gap-register.json) compares the 26 candidate service profiles with the current AsyncAPI 3.0 message catalogue.
- Current baseline: 13 domain messages + 7 Edge messages = 20 channels.
- The 26 service profiles publish 37 distinct logical event names: 11 are currently represented in AsyncAPI and 26 are not yet represented.
- Two existing domain messages (`DecisionContextApproved`, `SimulationRequested`) have no producer mapping in the candidate service profiles.
- These are coverage/ownership gaps only. No broker topics, schemas or production endpoints are implied.

## KNW-01 logical interface package

- `openapi/knw-01-analysis.openapi.yaml` — proposed OpenAPI 3.1 contract for AnalysisCase creation/binding, explicit method-run requests, human review and read-only AnalysisPackage access (nine logical paths; no host is provisioned).
- `knw-01-event-contracts.json` — EvidencePackagePublished is an input notification only; AnalysisPackagePublished requires human approval for the exact aggregate version and named purpose.
- `json-schema/knw-*.schema.json` — six KNW-01 contracts for AnalysisCase, HypothesisCandidate, CausalModelAssessment, CounterfactualAssessment, AnalysisPackage and event envelope.

The KNW-01 API and event definitions remain logical drafts. Evidence notification does not autonomously start analysis. The event broker, channel names, identity claims, retention and consumer obligations remain unselected/unapproved.

- `json-schema/knw-method-profile.schema.json`, `knw-dataset-readiness.schema.json`, `knw-causal-validation-report.schema.json`, and `knw-counterfactual-identification-report.schema.json` define proposed method governance and statistical validity contracts.
