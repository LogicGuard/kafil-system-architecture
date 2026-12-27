# API and Event Interface Contracts

This directory contains initial logical contract descriptions.

- `openapi/kafil-platform.openapi.yaml` — proposed synchronous REST API.
- `asyncapi/kafil-events.asyncapi.yaml` — proposed asynchronous domain-event interface.
- `json-schema/` — versioned payload and data-product schemas.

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

## Deferred implementation details

- API gateway hostname and TLS profile.
- Identity issuer, audiences, claims, scopes and delegated authority model.
- Actual service-to-service authentication and authorization.
- Event broker and schema registry selection.
- Physical topic names, partition keys, retention and consumer groups.
- API rate limits, pagination profile, idempotency storage and concurrency headers.
- Full AsyncAPI payload-specific schema mapping and contract test fixtures.

## Validation

YAML syntax is checked in CI. OpenAPI and AsyncAPI structural compatibility are not yet checked by a dedicated specification validator. SysML parser validation remains a separate stage.
