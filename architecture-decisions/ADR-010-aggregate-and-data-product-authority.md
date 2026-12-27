# ADR-010 — Aggregate Ownership and Domain Data-Product Separation

- Status: Proposed — pending domain-owner and System Owner review
- Date: 2026-12-27
- Decision class: Domain / logical application / data architecture
- Supersedes: None

## Context

KAFIL contains three distinct models that must remain traceable: a legacy conceptual aggregate catalogue with 15 proposed domain roots, a candidate operating-profile catalogue with 26 service-level write-boundary objects, and a separate set of cross-cutting governance concepts. These counts describe different abstraction levels and must not be conflated.

The service profiles classify some projections or products as aggregate roots and assign PolicyBundle to OPS-02. The federated Edge baseline, however, requires policy authoring, signing, approval and revocation to remain centrally authoritative. ESV is described as a shared read-only product, while audit facts originate in multiple domain contexts.

## Proposed decision

1. Preserve all 15 legacy context-level aggregate candidates and their source names.
2. Maintain a separate reconciliation for the 26 candidate service-level write-boundary objects; do not assume all are valid DDD aggregate roots.
3. Require an aggregate-root classification review based on independent lifecycle, invariants, transactional consistency and authoritative write ownership.
4. Treat GraphProjection, ExplanationPackage and WorkspaceView as read-model/data-product candidates until an independent write lifecycle is demonstrated.
5. Separate central policy-bundle authoring/signing/approval/revocation from OPS-02 runtime evaluation and enforcement. OPS-02 must not become the authoritative policy authoring service.
6. Keep AccessPolicy and ClassificationPolicy in central governance ownership candidates. Keep AuditRecord distinct from domain OperationalRecord; central audit infrastructure provides protected append-only capture while domain producers remain accountable for originating facts.
7. Keep ESV as a versioned, immutable, governed read-only product; Fusion remains the proposed producer pending ADR-003 acceptance.
8. Do not equate aggregate boundaries with microservice boundaries, physical database instances or deployment units.
9. Continue to prohibit cross-context direct database writes and global distributed transactions.

## Alternatives considered

- Treat one aggregate root as one microservice: rejected; it confuses domain consistency with deployment topology.
- Promote every profile's named object to an aggregate root: rejected; projections and immutable data products may not have independent write invariants.
- Put all governance data inside F0: rejected; F0 is horizontal technical fabric and must not become an ownerless domain database.
- Allow OPS-02 to author policy because it evaluates policy: rejected; evaluation authority is not policy authorship authority.
- Treat ESV as a shared writable kernel: rejected; consumers require immutable, versioned projections.

## Consequences

- The 15 legacy candidates remain source-traceable while service-level candidates are reconciled independently.
- Three candidate service objects are reviewed as projections/products and one policy ownership conflict remains explicit.
- Central governance, domain producers and F0 technical transport have separate authority boundaries.
- Service profiles and SysML domain/application models require synchronization after owner decisions.
- No service, policy authority, data store or interface is claimed as deployed by this ADR.

## Acceptance criteria

This ADR may be accepted only after:
- domain owners adjudicate the legacy-to-service mapping and independent aggregate lifecycles;
- policy authority ownership and its central interface are defined;
- audit record authority and retention responsibilities are assigned;
- ESV ownership is resolved through ADR-003;
- aggregate invariants have command/event definitions and verification evidence;
- all affected JSON, documentation, contracts and SysML models pass repository validation.
