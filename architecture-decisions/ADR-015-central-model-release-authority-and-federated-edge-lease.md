# ADR-015 — Central Model Release Authority and Bounded Federated Edge Execution

- Status: PROPOSED — PLT-004 / EDGE / SECURITY OWNER REVIEW REQUIRED
- Date: 2026-12-29
- Context: KAFIL requires on-prem model and simulation workloads and a federated Edge environment with disconnected operation.
- Decision proposal: SYS-PLT-004 is the only model-version release/sign/revoke/retire authority. SYS-EDG-001 qualifies sites and creates exact site-bound workload/model/policy release envelopes. SYS-EDG-002 verifies signature, site audience, version, sequence, anti-rollback, expiry and local scope before execution.
- Offline rule: Edge may continue only already-authorized bounded workloads while a valid signed lease and trusted time remain. Edge cannot extend lease, edit policy, widen data/export scope or promote a model. Lease expiry, revocation or trusted-time uncertainty stops protected processing.
- Consequences: Model calibration and candidate generation remain separate from release. Site sync is signed, sequenced and idempotent; gaps/conflicts quarantine or HOLD.
- Alternatives considered: Local Edge policy/model authority; rejected as conflicting with central trust and revocation. Unlimited offline lease; rejected due to stale authority risk.
- Verification: Signed audience binding, anti-rollback, time-skew, lease-expiry, revocation, offline queue/replay and rejoin qualification tests.
- Approval: TBD. Hardware root-of-trust and exact offline window remain unselected.