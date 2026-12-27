# ADR-008 — Central Model Authority with Edge Inference-Only Execution

- Status: Proposed
- Date: 2026-12-27

## Decision proposal

Central KAFIL is authoritative for model registration, evaluation, approval, signing, release, revocation and retirement.

Edge nodes may:
- stage signed releases;
- verify digest/signature/model card/compatibility;
- run approved smoke and shadow checks;
- activate only approved release packages under site policy;
- execute inference and emit advisory results;
- suspend or roll back to an earlier approved artifact according to a signed rollout procedure.

Edge nodes may not:
- train/promote a model into production approval;
- modify intended/prohibited use;
- extend model validity;
- bypass model/policy revocation;
- approve consequential decisions.

## Rationale

Model approval requires global data lineage, independent evaluation and governance. Local execution is useful for data locality and bounded latency but does not require local model authority.

## Consequences

- Central model registry and signed manifests are required.
- Edge rollout rings and rollback evidence are required.
- Hardware/runtime compatibility matrices become release artefacts.
- Shadow/canary and monitoring evidence are required before promotion.
- Local inference outputs must include model digest, policy version and uncertainty.
