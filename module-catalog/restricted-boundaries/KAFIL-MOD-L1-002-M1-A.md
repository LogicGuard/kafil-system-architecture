# KAFIL-MOD-L1-002 — رادار تعیین (Designation Radar): Restricted Boundary Disposition

- Source module: `M1-A`
- Layer: L1
- Parent system candidate: `KAFIL-SYS-DOM-001`
- Candidate service reference: `KAFIL-SVC-COL-01`
- Gate: `RESTRICTED_REDESIGN`
- Disposition: `SOURCE_TRACE_ONLY_NOT_DEPLOYABLE`
- Operational internal design: `NOT_DESIGNED` (intentionally)
- Technology / deployment: `NOT_APPLICABLE`

## 1. Source provenance

Source name: رادار تعیین (Designation Radar)

Source mission (as preserved in catalogue): پیش‌بینی تعیین‌های جدید OFAC/EU/UK

Source algorithm/stack statement (unverified source text): Gradient Boosted Survival Model

Source conflicts: name, mission, target

## 2. Binding gate and reason for non-operational disposition

Aggregate regulatory and policy-change forecasting only; no prediction or ranking of people or targets.

This record preserves traceability and explicitly states why an operational internal design is not produced. It does not reinterpret or waive the source implementation gate.

## 3. Permitted architecture treatment

- Preserve the canonical/source module crosswalk and provenance reference.
- Mark any referenced data, capability or event as restricted and non-consumable by operational workflows unless a future, independently reviewed gate change is approved.
- Keep the candidate service as a source-trace placeholder only where the service catalogue explicitly records that status.
- Prevent allocation to deployment, active event producers, API routes, Edge workloads, orchestration, runtime permissions or operational model execution.
- Preserve the source statement as unverified. Missing source I/O, algorithm, purpose or authority is not inferred.

## 4. Explicit non-design boundary

No component decomposition, operational input/output contract, algorithm, API/topic, persistence model, deployment unit, runtime, capacity profile, task flow or execution state machine is defined by this record.

No new source feed, collection endpoint, person/entity profiling, target ranking, maritime/crypto observation, restricted graph/threat operationalization, covert monitoring, action optimization or bypass workflow is authorized by this record.

## 5. Required future change control

A future change requires a new source/legal/security review, an explicit ADR or gate disposition from the accountable System Owner, approved purpose and data scope, named domain owner, privacy/security/safety assessment, revised service/interface allocation and independent V&V. A document-only edit cannot lift the gate.

## 6. Traceability

- Canonical ID: `KAFIL-MOD-L1-002`
- Source ID: `M1-A`
- System candidate: `KAFIL-SYS-DOM-001`
- Service reference: `KAFIL-SVC-COL-01`
- Source gate: `RESTRICTED_REDESIGN`
- Status: `SOURCE_TRACE_ONLY_NOT_DEPLOYABLE`
