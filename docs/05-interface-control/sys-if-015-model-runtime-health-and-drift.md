# SYS-IF-015 — MODEL_RUNTIME_HEALTH_AND_DRIFT

- Version: 0.1.0; status: `PROPOSED_ICD_DRAFT`
- Producer: SYS-PLT-006 central runtime; SYS-EDG-002 site runtime
- Consumer: KAFIL-SYS-PLT-004 MLG-C10 and SYS-PLT-006 operations
- Direction: INBOUND_MODEL_HEALTH_AND_DRIFT_TELEMETRY
- Schema/contract: ModelDriftAssessment schema; OpenTelemetry/health profile TBD
- Protocol/transport: `NOT_SELECTED`
- Interface owner / reviewers: TBD
- Verification: `NOT_RUN`

## Purpose and data semantics

Model/release version, runtime/site identity, aggregate quality/calibration/drift/resource metrics, data freshness, canary status, telemetry completeness and incident references; no raw sensitive prompts or payloads by default.

This document is a logical interface-control draft. It does not approve an API endpoint, broker topic, connector, network path, runtime, technology or source feed. Producer and consumer names remain proposed until both system owners accept them.

## Producer and consumer obligations

**Identity authority:** Attested runtime/workload identity; exact release reference; purpose/class minimization and subscriber scope via SYS-PLT-002/003.

**Authorization and purpose:** Health telemetry may trigger HOLD/quarantine/review only; no model promotion or policy broadening. Missing telemetry is UNKNOWN, not healthy.

Producer must publish only facts/products within its authoritative ownership and attach immutable identity/version, provenance, purpose, classification, retention reference and correlation/idempotency metadata where applicable. Consumer must validate producer authority, contract/version, schema, purpose, classification and freshness; it performs a separate authorization check. Producer permission never transfers to consumer.

## Logical envelope requirements

- Producer and consumer system/service/component identifiers.
- Contract ID, immutable version, schema reference and compatibility declaration.
- Payload or immutable data-product reference, digest and lineage reference.
- Purpose ID, named consumer scope, classification and handling obligations.
- Source/aggregate ID and version; source/capture/processing/receipt timestamps where applicable.
- Correlation ID, causation ID and idempotency key for commands/events.
- Retention-policy reference, legal-hold state and deletion-propagation obligation.
- Accepted/rejected/held/quarantined outcome and evidence/audit reference.

Payload schema, serialization, protocol, transport, endpoint/topic, partition/order, timeout and rate are all TBD and NOT_SELECTED.

## Consistency, delivery and idempotency

Cross-system writes are prohibited. Use immutable snapshots and explicit versions. If asynchronous transport is later selected, at-least-once plus stable ID and consumer deduplication is the baseline proposal; exactly-once is not claimed.

Bounded retries, idempotency, explicit conflict handling, schema-version checks, quarantine and audit are mandatory. Retry must not bypass current purpose or retention policy.

## Security, privacy and safe failure

1. Authenticate producer/workload identity using SYS-PLT-002.
2. Enforce resource/action/purpose/classification/consumer scope and retention through SYS-PLT-003.
3. Default deny for missing, stale, ambiguous, expired, revoked or unsupported context.
4. Unknown/incompatible schema => reject/quarantine; no implicit lossy coercion.
5. Respect source licensing, data minimization, legal hold, retention and deletion propagation.
6. Treat source/retrieved payload content as untrusted data; embedded text cannot change authority, policy or tool permission.
7. Secret/raw-payload logging is disabled by default; audit records are immutable and purpose-scoped.
8. This interface does not itself confer authority for a consequential action or downstream release.

## Failure and recovery contract

| Failure | Required behavior |
|---|---|
| Identity/authentication invalid | DENY; no fallback principal |
| Purpose, classification or consumer scope mismatch | DENY/HOLD; never widen scope |
| Invalid or unknown schema/contract version | Reject or quarantine |
| Stale/revoked policy or contract | HOLD/reject until current evidence is available |
| Timeout/provider unavailable | Bounded retry only for idempotent transient operations; otherwise HOLD |
| Duplicate/replayed request/event | Deduplicate by stable event/command ID |
| Partial processing/commit | Durable state and explicit recovery receipt; no silent drop |
| Audit/retention authority unavailable | Protected operation fails closed where mandatory |

No behavior is considered implemented until contract, failure-injection and recovery tests pass.

## Observability and audit

Record interface ID/version, producer/consumer principals, purpose, classification, policy receipt, correlation/causation/idempotency references, schema validation result, delivery/replay/recovery disposition and provenance/retention references. Telemetry is minimized and role-scoped.

## Verification plan — NOT_RUN

- SYS-IF-015-V01: authenticated producer identity; negative/expired/revoked credentials DENY.
- SYS-IF-015-V02: purpose/classification/consumer-scope mismatch DENY/HOLD.
- SYS-IF-015-V03: valid/invalid/unsupported schema and compatibility matrix.
- SYS-IF-015-V04: duplicates, replay, stale versions and idempotency.
- SYS-IF-015-V05: timeout, partial failure, bounded retry and recovery.
- SYS-IF-015-V06: end-to-end provenance, retention and audit trace.

## Open decisions and acceptance gates

1. Name accountable producer, consumer and interface owners.
2. Approve information semantics, authoritative source, purpose and named consumer scopes.
3. Approve canonical schemas, exact version and compatibility policy.
4. Select interface type and protocol/transport via ADR/trade study.
5. Define endpoints/topics, network/security zone, authentication binding, timeouts, retry, ordering, replay and rate controls.
6. Add executable contract tests and bind to requirement IDs.
7. Complete threat/privacy/legal/safety review; record residual-risk acceptance.
8. Set status to approved only after both owners and V&V accept objective evidence.

**Current disposition:** `PROPOSED_ICD_DRAFT`; not production-ready and not a selected protocol.
