# KAFIL Interface Control and Contract Design Standard

- Document ID: KAFIL-ICD-ARCH-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED INTERFACE STANDARD — PRODUCER/CONSUMER REVIEW REQUIRED

## 1. Interface classes

| Class | Semantics | Typical use | Authority |
|---|---|---|---|
| Synchronous query | Read/validate a current authoritative fact | Human UI, immediate eligibility check | Data owner remains authoritative; reader needs access grant |
| Command | Request a future state transition | Start run, open review, submit product | Requester identity, purpose, idempotency, deadline and authorization |
| Event | Immutable accepted fact | Decision approved, run completed, product published | Only aggregate owner publishes fact |
| Data product | Versioned governed analytical/read product | Trend, forecast, simulation output | Producing domain owns semantics; F0 catalogues and distributes references |
| Batch/file | Bounded transfer with manifest and receipt | Source import/export, large artifact | SYS-PLT-005 mediates external transfer; source/destination obligations checked |
| Human interface | Human review, approval, reject, defer, hold | Decision cases, governance workflow | Explicit authority, exact-version binding and separation of duties |

## 2. Contract minimum fields

Every interface contract specifies:
- canonical interface ID and owning system/context;
- producer, consumer and accountable contract owners;
- direction and interface class (query/command/event/product/batch/human);
- purpose, data classification, minimization and retention;
- schema reference and semantic version;
- identity/audience/operation and policy enforcement;
- payload/data product references and content integrity;
- time semantics, correlation, causation and idempotency;
- timeout, retry, backpressure, rate/quota and cancellation;
- ordering, replay and reconciliation where applicable;
- error taxonomy, partial/unknown semantics and recovery;
- compatibility/deprecation and consumer migration;
- observability/audit fields, test evidence and approval status.

## 3. Normative distinctions

- Events report past accepted facts; commands request future work.
- A 202 response/acknowledgement only confirms receipt/acceptance, not completion.
- At-least-once delivery is assumed unless a specific reviewed contract proves otherwise; consumers must be idempotent.
- Exactly-once end-to-end effects are not assumed.
- Ordering is limited to an explicit aggregate/partition key; no global order is implied.
- Producer outbox and consumer inbox are local transaction patterns, not distributed transactions.
- Timeouts after dispatch produce UNKNOWN until receipt reconciliation.
- Retry is bounded and policy-aware. Retry must not create duplicate business effects.
- Replay is an explicit privileged operation with purpose, time range and audit.
- Partial, stale, quarantined and invalid data states must remain distinct.

## 4. Contract lifecycle

DRAFT → PRODUCER_REVIEW → CONSUMER_REVIEW → SECURITY/GOVERNANCE_REVIEW → SCHEMA_VALIDATED → TESTED → APPROVED_FOR_ACTIVATION → DEPRECATED → RETIRED.

A schema registry entry or generated document does not activate an interface. Activation requires producer/consumer tests and policy approval. Breaking changes require a new major version and migration plan.

## 5. Failure semantics

| Condition | Required state | Retry rule |
|---|---|---|
| Identity/policy unavailable | DENY/HOLD | No automatic fail-open retry |
| Schema/digest mismatch | QUARANTINED | No blind retry; reconcile producer |
| Rate/queue limit | BACKPRESSURED | Bounded exponential retry with idempotency |
| Timeout after send | UNKNOWN | Reconcile receipt before retry |
| Duplicate delivery | DUPLICATE_DETECTED | Return previous result; no repeated effect |
| Sequence gap | HOLD/RECONCILIATION_REQUIRED | Resume after owner reconciliation |
| Downstream unavailable | DEGRADED / PENDING | Durable queue and bounded retry |
| Consumer contract breaking | REJECTED | New contract version + migration review |

## 6. Activation checklist

Interface cannot move to APPROVED_FOR_ACTIVATION until producer/consumer, owner, exact schema, data classification, purpose, policy decision, identity, error/timeout, idempotency, sequence/replay, operational owner, test evidence and version compatibility are accepted.


## 7. AsyncAPI server security and contract lint

The logical AsyncAPI 3.0.0 document declares the on-prem event broker's server-level `WorkloadX509` security reference. AsyncAPI 3.0 server security applies to operations using that server unless an operation explicitly modifies the requirement. This expresses a workload-certificate trust boundary without selecting a PKI/HSM product or establishing a live broker. Every producer/consumer still requires authorization and policy enforcement at runtime.

The pinned Redocly CLI 2.99.0 CI job lints both OpenAPI 3.1.0 and AsyncAPI 3.0.0. Lint is specification-structure evidence only; it does not prove producer ownership, schema semantics, broker configuration, authentication runtime, contract compatibility or interface activation.
