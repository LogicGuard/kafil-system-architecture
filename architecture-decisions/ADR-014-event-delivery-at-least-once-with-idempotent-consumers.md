# ADR-014 — Event Delivery Semantics: At-Least-Once with Idempotent Consumers

- Status: PROPOSED — F0 / PLATFORM OPERATIONS / DOMAIN OWNER REVIEW REQUIRED
- Date: 2026-12-29
- Context: Cross-system event delivery must tolerate retries, process restarts, consumer outages and uncertain acknowledgements without duplicate business effects.
- Decision proposal: Use producer-local transactional outbox and consumer-local inbox/idempotency records. Delivery is at-least-once by default. Consumers are idempotent. Ordering is guaranteed only within an explicitly specified aggregate/partition sequence where required. No global total ordering or exactly-once end-to-end effect is assumed.
- Failure handling: Timeout after dispatch is UNKNOWN until receipt reconciliation. Schema/digest/authentication failure is quarantined. Sequence gap causes HOLD/reconciliation. Replay is explicit, authorized, time-bounded and audited.
- Consequences: Business fact is published only by the aggregate's owning context after state transition acceptance. A command requests work and is never represented as a completed event.
- Alternatives considered: Exactly-once transport claim; rejected because transport guarantees do not establish exactly-once business side effects across distributed contexts. Global order; rejected as unnecessary and expensive without a domain requirement.
- Verification: Duplicate/replay, reorder/gap, consumer restart, outbox recovery, authorization-negative and schema-compatibility tests.
- Approval: TBD. Protocol/broker remains NOT_SELECTED.