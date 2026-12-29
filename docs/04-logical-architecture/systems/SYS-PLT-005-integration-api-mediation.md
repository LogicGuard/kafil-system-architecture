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


## Internal mediation orchestration — proposed realization

### Request and callback path

1. **INT-C02** registers a provider connector only after accountable endpoint ownership, purpose, source/destination rights, contract version, allowed operations and credential reference are approved.
2. **INT-C01** authenticates service/workload context and mediates the versioned API request; it records correlation and idempotency metadata without becoming a domain data owner.
3. **INT-C03** resolves the schema reference against F0, validates compatibility, units and required security/data markings, and rejects unknown or incompatible payloads.
4. **INT-C04** applies scoped quotas, concurrency limits and backpressure. Throttle/reject outcomes are explicit and cannot be bypassed by privileged caller identity.
5. **INT-C05** obtains/validates current egress authorization for the exact destination, purpose, classification and data obligations. Default is deny.
6. **INT-C06** delivers callbacks only for registered authorized subscribers using a stable event/delivery ID, signed envelope, bounded retry and receiver acknowledgement.
7. **INT-C07** publishes minimized route, contract, health and compatibility metadata to SYS-PLT-006/F0; secrets and raw payload are not captured by default.

### Proposed connector lifecycle

`PROPOSED → OWNER_VERIFIED → PURPOSE_APPROVED → CONTRACT_REGISTERED → CREDENTIAL_BOUND → CONNECTOR_ENABLED → HEALTH_MONITORED`

Exception states: `SUSPENDED`, `CREDENTIAL_EXPIRED`, `SCHEMA_INCOMPATIBLE`, `EGRESS_HELD`, `QUARANTINED`, `RETIRED`. Enablement requires all authority references current; connector health alone does not grant authorization.

### Integration invariants

- No arbitrary destination, unmanaged connector, generic tunneling or egress bypass.
- Every request binds client identity, route, resource, action, purpose, schema version, classification, correlation and idempotency.
- Credentials remain referenced through a secret authority and are never stored in connector metadata or logs.
- Retry is bounded; non-idempotent external operations require provider idempotency or reconciliation.
- Callback delivery is at-least-once only with stable event IDs and idempotent receivers.
- Schema mismatch fails closed; no silent lossy conversion or implicit privilege inheritance.

### Interface realization map

- `INT-IF-001..002`: connector registration and mediated API request.
- `INT-IF-003..004`: schema resolution and validated downstream payload.
- `INT-IF-005`: destination/egress authorization.
- `INT-IF-006..007`: inbound callback event and signed callback delivery.
- `INT-IF-008`: integration health, compatibility and audit telemetry.

All eight interface records remain logical drafts; API gateway, adapter runtime, secrets integration, callback transport and quota implementation are not selected.

### Verification focus

Test destination allow-list, SSRF/egress rejection, secret redaction, expired credential, policy expiry, idempotency, retry storm protection, quota/backpressure, schema incompatibility, signed callback verification, subscriber revocation and callback replay.
