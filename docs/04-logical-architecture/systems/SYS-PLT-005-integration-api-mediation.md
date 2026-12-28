# KAFIL-SYS-PLT-005 — Integration & API Mediation

- Status: `PROPOSED_SYSTEM_DEFINITION_DRAFT`; version 0.1.0
- Functional alignment: CROSS_CUTTING; partition: PLATFORM_FOUNDATION_SUBSYSTEM
- Component/interface registers: `system-catalog/SYS-PLT-005-component-register.csv`, `system-catalog/SYS-PLT-005-interface-register.csv`
- Proposed logical elements: 7 components / 8 interfaces
- Technology: `NOT_SELECTED`; verification: `NOT_VERIFIED`

## Mission and system boundary

Provide controlled interfaces to approved external/enterprise systems and mediate versioned API contracts, ingress, egress and protocol adaptation.

### Included responsibilities

- API gateway and service mediation
- Approved enterprise/source adapters
- Schema validation and version routing
- Rate/volume controls and egress policy enforcement integration
- Integration observability and contract discovery

### Explicit exclusions

- Arbitrary crawling or unrestricted egress
- Direct external database coupling
- Bypassing identity, purpose or data-class controls

## Logical component decomposition

| ID | Name | Responsibility | Authority data | Inputs | Outputs | Dependencies | Trust boundary |
|---|---|---|---|---|---|---|---|
| INT-C01 | API Gateway & Service Mediation | Expose versioned, authenticated APIs for approved services and enterprise integrations. | RouteAndPolicyMetadata; AccessReceipt | API requests, service identity, contract and policy decision refs | Mediated request/response and access receipt | SYS-PLT-002; SYS-PLT-003; SYS-PLT-006 | No direct service data ownership; enforce identity and policy on every route. |
| INT-C02 | Connector Registry & Adapter Lifecycle | Register approved source/enterprise adapters, endpoints, owner, scope, credentials reference and lifecycle. | ConnectorDefinition; ConnectorVersion; HealthStatus | Approved integration request, endpoint owner, API contract and authority | Versioned connector manifest | SYS-DOM-001; SYS-PLT-002; SYS-PLT-003 | Allow-list only; no unmanaged connector or secret in application metadata. |
| INT-C03 | Schema Validation & Version Router | Validate request/event schemas and route only compatible versions to approved consumers. | SchemaValidationReceipt; RouteDecision | Payload envelope, schema reference, consumer contract | Validated versioned route or reject result | F0 schema registry; SYS-PLT-003 | Unknown or incompatible schema fails closed; no implicit lossy coercion. |
| INT-C04 | Rate, Quota & Backpressure Controller | Apply per-identity, purpose and route quotas, bounded queueing and overload protection. | QuotaPolicyRef; ThrottleReceipt | Request rate, identity, route, approved quota policy | Allow/throttle/reject disposition | SYS-PLT-003; SYS-PLT-006 | No quota bypass for privileged identity; preserve service isolation. |
| INT-C05 | Egress & External Destination Guard | Enforce approved destination allow-lists, data class, purpose and export obligations. | EgressDecision; DestinationApprovalRef | Destination, payload classification, purpose and policy decision | Permit/deny/hold and audit receipt | SYS-PLT-002; SYS-PLT-003; SYS-PLT-006 | Default deny; prevent unapproved export, tunneling and data exfiltration. |
| INT-C06 | Webhook & Callback Delivery Adapter | Deliver approved callbacks with signed envelopes, idempotency and bounded retries. | CallbackReceipt; DeliveryAttempt | Approved callback registration, event reference and consumer scope | Delivery receipt and retry state | F0 event backbone; SYS-PLT-003 | At-least-once delivery; stable event ID; no callback outside approved egress scope. |
| INT-C07 | Integration Health & Contract Discovery | Publish endpoint health, contract inventory, compatibility and integration diagnostics. | IntegrationHealth; ContractInventory | Gateway and adapter telemetry; schema registry refs | Health and discovery metadata | SYS-PLT-006; F0-C02 | Minimize telemetry, redact secrets and avoid payload capture by default. |

All component rows remain `PROPOSED_LOGICAL_COMPONENT`; technology `NOT_SELECTED`; verification `NOT_VERIFIED`.

## Logical interface decomposition

| ID | Producer | Consumer | Direction | Contract | Schema | Transport | Authorization | Failure |
|---|---|---|---|---|---|---|---|---|
| INT-IF-001 | Approved external/enterprise provider | INT-C02 / INT-C01 | INBOUND_ADAPTER_REGISTRATION | ConnectorRegistration | TBD | NOT_SELECTED | Owner approval, source authorization, purpose and destination allow-list. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| INT-IF-002 | SYS-DOM-001 / approved service producer | INT-C01 | INBOUND_API_REQUEST | MediatedApiRequest | TBD | NOT_SELECTED | Verified service and end-user context; route/resource/purpose authorization. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| INT-IF-003 | INT-C01 / INT-C06 | F0-C02 Schema Registry | CONTROL_SCHEMA_RESOLUTION | ApiEventSchemaResolution | TBD | NOT_SELECTED | Authenticated producer/consumer and contract owner; read-only schema access. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| INT-IF-004 | INT-C03 | Domain service or authorized consumer | OUTBOUND_VALIDATED_REQUEST | ValidatedVersionedPayload | TBD | NOT_SELECTED | Consumer scope and purpose must match; no implicit privilege inheritance. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| INT-IF-005 | INT-C05 | SYS-PLT-002 / SYS-PLT-003 | CONTROL_EGRESS_DECISION | ExternalEgressAuthorization | TBD | NOT_SELECTED | Central PDP and governance policy; default deny. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| INT-IF-006 | F0 event backbone / domain producers | INT-C06 | INBOUND_CALLBACK_EVENT | ApprovedCallbackEvent | TBD | NOT_SELECTED | Named callback subscriber, purpose and destination authorization. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| INT-IF-007 | INT-C06 | Approved enterprise consumer | OUTBOUND_CALLBACK | SignedCallbackDelivery | TBD | NOT_SELECTED | Destination allow-list, receiver authentication and scoped subscription. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |
| INT-IF-008 | INT-C01..C07 | SYS-PLT-006 / SYS-PLT-003 | OUTBOUND_INTEGRATION_TELEMETRY | IntegrationAuditAndHealth | TBD | NOT_SELECTED | Minimized logs and role-scoped access. | Fail closed on missing/invalid identity, purpose, classification, schema or authoritative decision; use versioned idempotency/recovery; no unbounded retry. |

All interface rows remain `LOGICAL_ONLY_NOT_DESIGNED`; no transport, endpoint or concrete API/event contract is approved.

## Authority and cross-system constraints

- SYS-PLT-002 is authoritative for verified human/workload/device identity and authorization context.
- SYS-PLT-003 is authoritative for purpose, classification, privacy, retention, legal hold and governance approvals.
- SYS-PLT-004 is authoritative for model intended-use and release approval.
- SYS-PLT-006 is authoritative for central runtime, release operations, telemetry and recovery.
- F0 transports/indexes governed references; it does not take ownership of domain facts.
- Missing, stale, contradictory or unverifiable context produces DENY/HOLD.
- Human approval and separation of duties remain mandatory for consequential transitions.

## System-specific design constraints

The integration mediation plane is a gateway/adapter authority only. It validates contract versions, routes approved APIs, enforces quota and egress decisions, and mediates callbacks. It does not own domain data or bypass central PDP/purpose policy. Default-deny destination policy and bounded retries apply.

## Requirements and V&V

Trace every included responsibility and component to system/derived requirements, interfaces and verification cases. Verify ownership, payload semantics, source authority, purpose/classification, provenance, idempotency, failure/recovery, privacy, safety and human authority. All verification remains `NOT_RUN / NOT_VERIFIED`; no requirement is marked PASS by this architecture draft.

## Open decisions and acceptance gates

1. Appoint named System Owner and component/interface owners.
2. Accept system boundary, responsibilities and exclusions.
3. Accept component data authority and interface producer/consumer ownership.
4. Type cross-system dependencies and establish an owner-approved contract reference.
5. Approve API/event/schema versions and producer/consumer responsibilities.
6. Complete security/privacy/safety and requirements allocation reviews.
7. Select technology only through ADR/trade study.
8. Execute independent verification and record objective evidence.

This document closes the initial logical decomposition artifact only, not semantic acceptance, service approval, production implementation or operational readiness.
