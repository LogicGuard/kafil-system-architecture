# Domain Model Realization and Aggregate Ownership Reconciliation

- Document ID: `KAFIL-ARCH-DDD-REAL-0001`
- Version: 0.1.0
- Status: Proposed engineering reconciliation; not approved as final DDD baseline
- Primary machine-readable source: [ddd-ownership-reconciliation.json](../../module-catalog/ddd-ownership-reconciliation.json)

## 1. Purpose and model separation

This package reconciles three different architecture views without treating them as interchangeable:

1. **Source DDD concepts:** the 15 proposed aggregate roots in the earlier domain aggregate model, plus three separate cross-cutting governance candidates.
2. **Candidate microservice operating profiles:** 26 service boundaries, each currently naming one candidate write-boundary object.
3. **Runtime ownership:** a future approved authority, persistence boundary, transaction model and operational owner. None of these are implied by a candidate profile.

A service may own multiple aggregates; an aggregate does not automatically require a separate microservice. Conversely, an object called an aggregate root in a service table may in fact be a read projection or immutable data product. Aggregate status must be justified by lifecycle and invariants, not by naming.

## 2. Source and engineering provenance

| Model | Count | Status | Treatment |
|---|---:|---|---|
| DA1 source context variant | 6 contexts | Source-preserved | Keep unchanged |
| DM1 source context variant | 6 contexts | Source-preserved | Keep unchanged |
| L1–L7 context crosswalk | 7 candidates | Engineering-derived proposal | Do not call source-approved |
| Legacy conceptual aggregate catalogue | 15 roots | Proposed | Preserve all names and reconcile each |
| Cross-cutting governance concepts | 3 candidates | Proposed | Keep outside the 15 domain-root count |
| Service operating profiles | 26 candidates | Proposed | Reconcile each service-level state boundary |
| ESV | 1 product | Proposed | Read-only product, not an aggregate root |

The DA1/DM1 conflict is preserved. Causal, DMDU, Digital Twin and Mosaic C2 are not silently renamed into Knowledge, Planning, Simulation or Operations. No ninth functional layer is introduced by this reconciliation.

## 3. Service-level boundary disposition

The machine-readable catalogue contains all 26 service profile IDs and their current candidate objects. The current review classifies them as follows:

| Disposition | Count | Meaning |
|---|---:|---|
| Aggregate-root candidate | 22 | Plausible transactional root; still requires owner/invariant approval |
| Read model or data-product review | 3 | GraphProjection, ExplanationPackage and WorkspaceView should not be assumed to own authoritative writes |
| Ownership conflict | 1 | PolicyBundle is assigned to OPS-02 in the profile, but its authoring/signing/revocation authority must remain central |

This is a classification of *candidate semantics*, not a claim that the 22 roots are implemented or approved.

## 4. Legacy 15-root crosswalk

The 15 legacy candidates are retained in the JSON register and mapped to the 26 service profiles. Seven mappings are broadly aligned with the candidate service profiles; five require lifecycle/type reconciliation; three are aligned on service ownership but still proposed. The exact status for each item is recorded in `legacyContextAggregateCrosswalk`.

Important cases:

- **IngestionJob:** the legacy aggregate document treats it as an aggregate root, while the service profile lists it as a product owned by COL-01. Its job state machine may justify a root, but this must be explicit.
- **CausalModel:** retained as a domain concept and legacy root candidate. Whether it is a separate root or a versioned object inside AnalysisCase depends on the final causal-model lifecycle and the DA1/DM1 decision.
- **PlanAlternative:** the legacy aggregate document calls it a root, while PLN-01 currently lists it as a product. Determine whether it has independent lifecycle, approval and version invariants.
- **Incident:** the legacy aggregate document lists it separately; OPS-05 currently lists it as a product under Alert. Incident declaration and closure may warrant an independent root.
- **ESV:** remains an immutable read-only product proposed to be produced by Fusion; it is not a writable aggregate shared by all contexts.

## 5. Policy, identity and audit authority

The current profile assigns `PolicyBundle` to `KAFIL-SVC-OPS-02`. That is inconsistent with the Edge control-plane rule that policy authoring, signing, approval and revocation remain central. The proposed separation is:

- Central governance authority owns the authoritative policy-bundle lifecycle.
- OPS-02 evaluates and enforces the currently authorized bundle and records policy outcomes.
- Edge receives only a centrally signed, time-bounded policy package; Edge cannot author, broaden, promote or revoke policy.
- AccessPolicy and ClassificationPolicy remain central governance ownership candidates; technical distribution/enforcement is separated from policy authorship.
- Domain producers remain accountable for source business facts. Central audit infrastructure provides protected append-only capture and governed access; it does not rewrite domain facts.

This is a control-plane responsibility, not an eighth functional layer, and does not imply a new deployable service has already been selected.

## 6. Aggregate invariant rules

Each approved aggregate must document:

1. A single authoritative write owner and bounded transaction.
2. A stable identity and explicit aggregate version.
3. Invariants enforced atomically by the owning context.
4. Commands and permitted state transitions.
5. Domain events emitted only after commit, using outbox or equivalent reliable publication.
6. Cross-context references by ID and immutable version, never shared database writes.
7. Idempotency, concurrency and correction semantics.
8. Classification, purpose limitation, provenance and retention metadata.
9. Human approval and audit for consequential decision transitions.
10. A verification method and evidence artefact for each invariant.

The JSON register provides an initial invariant summary for every service-level candidate. It is a starting point for refinement, not a complete formal specification.

## 7. Required synchronization

A change to the aggregate owner or root classification must be reflected in:

- `module-catalog/ddd-ownership-reconciliation.json`
- `module-catalog/ddd-aggregate-catalog.json`
- `module-catalog/candidate-service-operating-profiles.json`
- `docs/04-logical-architecture/02-ddd-context-map.md`
- `docs/04-logical-architecture/05-service-dependency-and-data-ownership.md`
- `docs/05-data-architecture/06-aggregate-boundaries-and-invariants.md`
- `sysml/05-interfaces/02_Domain_Model.sysml`
- API/event schemas and requirement traceability, where affected

No status is advanced to accepted until domain owner review, architecture review and verification evidence are recorded.
