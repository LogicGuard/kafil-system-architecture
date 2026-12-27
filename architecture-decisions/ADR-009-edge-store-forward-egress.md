# ADR-009 — Edge Store-and-Forward and Data Egress Minimization

- Status: Proposed
- Date: 2026-12-27

## Decision proposal

1. Edge-to-central synchronization is at-least-once with durable receipt, node-scoped monotonic sequence, unique event IDs and idempotent application.
2. No raw-data export is permitted by default.
3. Each synchronization batch is bound to an approved data class, purpose, destination, policy version and validity.
4. Batch manifests and payloads are integrity-checked and encrypted.
5. Transport receipt and domain acceptance are separate lifecycle states.
6. Out-of-order, duplicate, expired or conflicting records are detected and handled explicitly.
7. Domain conflicts are resolved by the authoritative domain owner; no silent last-write-wins.
8. Local queues are bounded by signed quota and retention/TTL policy.

## Rationale

This design preserves local continuity and traceability under unreliable networks while preventing silent data-loss, duplicate effects and uncontrolled raw-data replication.

## Open choices

- Broker/transport technology.
- Message framing and chunk sizes.
- Signing and encryption algorithms/keystores.
- Sequence persistence method.
- Queue engine and local storage.
- Transfer QoS and scheduling.

Those choices remain open until the Edge site technology trade study is completed.
