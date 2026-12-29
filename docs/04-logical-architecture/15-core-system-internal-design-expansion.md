# KAFIL Core Domain and Platform System Internal Design Expansion

- Document ID: `KAFIL-ARCH-SYS-CORE-EXP-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `PROPOSED_INTERNAL_REALIZATION_PENDING_COMPONENT_REGISTER_RECONCILIATION_AND_OWNER_REVIEW`
- Systems: SYS-DOM-001, SYS-DOM-003, SYS-PLT-001/F0, SYS-PLT-002, SYS-PLT-003, SYS-PLT-004
- Source registers: the six system component and interface registers linked in `system-catalog/system-design-realization-matrix.csv`
- Control rule: the component IDs and source register remain authoritative. The role allocations below are proposed responsibility descriptions for review, not renaming or accepted component ownership.

## 1. Design method

This increment deepens six existing logical system definitions. It does not create new systems, services or deployment units. For each system, the internal realization is described as:

`Authority → Inputs → Control gates → Processing → Owned output → Publication → Failure/HOLD → Verification`

The proposed role mapping is bounded by the existing component counts. Before review acceptance, each proposed role must be reconciled to the exact component title, responsibility, input/output and interface record in its source register. Any mismatch remains an explicit discrepancy; no source field is silently overwritten.

## 2. SYS-DOM-001 — Source Acquisition & Registration

**Logical inventory:** 11 components; 12 interface classes.

### Mission and boundary

Accept approved source references and acquisition jobs, establish a traceable source registration, retain original source evidence and make validated, minimized acquisition outputs available to downstream systems. It does not own the analytical meaning of data and cannot grant itself new collection authority.

### Proposed internal responsibility groups

| Proposed role group | Responsibilities | Owned state / output |
|---|---|---|
| Source identity and registry | Source/provider identity, namespace, source reference, revision, owner, licence/rights reference and registration status | Versioned SourceRegistryRecord |
| Authorization and scope gate | Validate source permission, declared purpose, allowed operation, classification, destination and validity | Authorization receipt or DENY/HOLD |
| Connector and acquisition orchestration | Connector profile, allow-listed operations, job scheduling, correlation, bounded retries and cancellation | AcquisitionJob and immutable run receipt |
| Schema and format inspection | Detect declared format/schema, validate structure, units and temporal coverage; do not infer missing semantics | SchemaValidationReport |
| Immutable source landing | Preserve source bytes or approved source reference, digest, retrieval time and source revision | Immutable SourceSnapshot reference |
| Normalization and canonical mapping | Apply versioned transformations and field mappings, preserving source values and transformation lineage | NormalizedSourceRecord |
| Quality and exception handling | Detect incompleteness, duplicate natural keys, malformed values, source conflict and prohibited fields | QualityReport / QuarantineCase |
| Registration and publication | Commit idempotent source registration and publish acquisition/registration facts through a transactional outbox | SourceRecord and post-commit event intent |

These are responsibility groupings against the existing 11-component allocation. The exact component-to-role mapping must be confirmed from the component register; the table does not alter its IDs.

### Main processing sequence

1. Receive an approved SourceIntakeRequest with provider, source namespace/reference, source revision, declared purpose and acquisition window.
2. Authenticate the connector workload and provider; resolve current source permission and purpose using SYS-PLT-002/003.
3. Reject or HOLD any connector, destination, operation or field outside the approved source scope.
4. Create an idempotent acquisition job; persist the request receipt before performing external acquisition.
5. Acquire only the approved source reference and preserve the original artifact or immutable reference with digest and retrieval metadata.
6. Inspect schema and format. Unknown schema, unsupported units, inconsistent time semantics or unexpected sensitive fields are quarantined.
7. Apply a versioned normalization mapping. Store source value, normalized value, unit, time basis, transform version and provenance link.
8. Evaluate quality, duplication and source conflict. Do not silently overwrite a different source revision or impute missing facts.
9. Commit the SourceRecord and outbox event atomically. Downstream publication occurs after commit.
10. On downstream delivery failure, retry the outbox independently; do not repeat external acquisition or duplicate SourceRecord creation.

### State model

`REQUESTED → AUTHORITY_CHECKED → QUEUED → ACQUIRING → RAW_SEALED → SCHEMA_VALIDATED → NORMALIZED → QUALITY_REVIEWED → REGISTERED → PUBLICATION_PENDING → PUBLISHED`

Exception states: `DENIED`, `HOLD`, `QUARANTINED`, `FAILED_RETRYABLE`, `FAILED_TERMINAL`, `CANCELLED`, `EXPIRED`. A quarantined case cannot return directly to acquisition. It requires a reviewed disposition and a new processing attempt identifier.

### Invariants

- Source identity key and revision are stable; corrections append a new revision.
- Source permission, purpose, destination and retention are checked before payload persistence.
- Raw/source bytes are immutable; normalization is reproducible and versioned.
- Source acquisition success and downstream processing success are separate states.
- Connector credentials are referenced through an approved secret authority and never stored in source metadata.
- No unrestricted crawling, covert collection, person-level profiling or collection beyond source rights and declared purpose is implemented.

### Verification focus

Test expired permissions, unauthorized provider, connector allow-list bypass, malformed schema, unknown units, temporal ambiguity, duplicate natural keys, changed source revision, digest tampering, partial acquisition, quarantine release, idempotent retry, outbox crash recovery and deletion/legal-hold propagation.

## 3. SYS-DOM-003 — Knowledge & Analytical Products

**Logical inventory:** 12 components; 12 interface classes.

### Mission and boundary

Transform authorized, provenance-bearing, aggregate and domain-approved evidence into versioned knowledge products, retrieval projections and analytical indicators. The system is not the source of truth for underlying facts and does not become an unrestricted universal graph of people or entities.

### Proposed internal responsibility groups

| Proposed role group | Responsibilities | Owned state / output |
|---|---|---|
| Ontology and vocabulary management | Versioned domain concepts, semantic mappings, units, code lists and controlled vocabularies | OntologyVersion |
| Aggregate entity and reference resolution | Resolve duplicate/related organization, commodity, service, infrastructure and jurisdiction references at approved aggregate scope | EntityResolutionSet with confidence and provenance |
| Temporal knowledge management | Model valid-time, observed-time, transaction-time and effective-time separately | TemporalRelationSet |
| Graph and relation projection | Build read-only graph projections from approved source/domain facts | GraphProjectionVersion |
| Evidence binding and provenance | Link every assertion/relation to evidence references, transformations, quality and source owner | EvidenceLink / ProvenanceGraph |
| Search and retrieval | Full-text, structured, graph and semantic retrieval with purpose/classification filtering before ranking | RetrievalIndexVersion |
| Analytical feature and indicator computation | Compute approved aggregate features and descriptive indicators with definitions, units and uncertainty | IndicatorProduct |
| Quality, contradiction and uncertainty | Detect conflict, freshness, missingness, coverage and unresolved hypotheses | KnowledgeQualityReport |
| Data product assembly and publication | Package versioned, read-only products and publish availability facts to F0/authorized consumers | KnowledgeDataProduct |

### Main processing sequence

1. Receive authorized evidence/data-product references from F0 and owning domain systems.
2. Resolve caller identity, purpose, classification and data-product consumer permissions before retrieval or projection.
3. Validate source lineage, schema version, time basis, unit definitions and product freshness.
4. Map input concepts to versioned ontology terms; retain source terms and rejected mappings.
5. Resolve aggregate entity/reference candidates with confidence and source evidence. Ambiguous matches remain separate or unresolved.
6. Generate temporal relation and graph projections with provenance on each node/edge and explicit validity intervals.
7. Build search/retrieval projections. Authorization and data-class filters are applied before semantic ranking and before snippets are exposed.
8. Compute only approved aggregate indicators. The output preserves units, formula version, source window, assumptions and uncertainty.
9. Run quality and contradiction checks. Unresolved conflict is a first-class status, not silently averaged away.
10. Seal and publish an immutable DataProductVersion through F0. Consumers receive a read-only reference, not direct storage access.

### State model

`INGEST_REFERENCE → AUTHORITY_VALIDATED → SCHEMA_AND_LINEAGE_VALIDATED → SEMANTICALLY_MAPPED → TEMPORALIZED → PROJECTED → QUALITY_CHECKED → SEALED → PUBLISHED`

Exception states: `HOLD`, `INSUFFICIENT_PROVENANCE`, `AMBIGUOUS_REFERENCE`, `CONFLICTED`, `STALE`, `QUARANTINED`, `REJECTED`. Rebuilding a projection creates a new version and never silently mutates a previously published product.

### Invariants

- Domain owners remain authoritative for facts and write models.
- Every relation, feature and indicator retains evidence, transformation, source, time and quality metadata.
- Valid-time and observed-time are not conflated.
- Retrieval filters must be enforced before ranking, not merely after result generation.
- Aggregate entity resolution is limited to authorized institutional/economic/infrastructure entities; no person-level profiling or identity graph is created.
- Low confidence, missing evidence or conflicting source claims are represented explicitly.
- Knowledge products are read-only and versioned; F0 does not assume domain ownership.

### Verification focus

Test ontology version migration, unit conversion, temporal overlap, ambiguous aggregate matching, stale source revocation, evidence-lineage completeness, graph rebuild, contradictory sources, retrieval authorization before ranking, deletion propagation, index restore and indicator reproducibility.

## 4. SYS-PLT-001 — Common Data Fabric (F0)

**Logical inventory:** 6 components; 12 interface classes. F0 is horizontal and is not an eighth functional layer.

### Mission and boundary

Provide shared data and integration capabilities across L1–L7 without owning domain facts or absorbing bounded-context write models. F0 is the governed fabric for catalogues, contracts, routing, lineage, policy-aware distribution and cross-system data products.

### Proposed internal capability groups

| Capability group | Responsibility | Authority limit |
|---|---|---|
| Data and source catalogue | Register data assets, owners, classifications, purpose, schema, freshness and lifecycle | Catalogue metadata only; does not become source-of-record |
| Contract and schema governance | Store versioned schemas/API/event contracts, compatibility metadata and consumer obligations | Cannot invent domain semantics or approve contracts on behalf of owners |
| Event mediation and delivery | Route approved post-commit facts, durable receipts, deduplication/replay controls and consumer subscriptions | Does not create domain facts or bypass consumer authorization |
| Data-product catalogue and access | Register read models, snapshots, product owners, freshness and permitted consumers | Read-only cross-context exchange |
| Provenance and lineage | Maintain source-to-transformation-to-product-to-consumer lineage and immutable references | Integrity/provenance evidence is not proof of truth or legal admissibility |
| Policy-aware distribution and ESV projection | Enforce purpose/classification/consumer restrictions and produce explicitly governed cross-domain read products | No policy-authoring authority and no domain write authority |

### Main data path

`DomainOwnerCommit → TransactionalOutbox → F0 Contract/Policy Check → Durable Delivery → Consumer Inbox/Dedup → Read Model or Governed Product`

### Main control path

`AssetRegistration → OwnerValidation → Purpose/Class Registration → ContractReview → ConsumerApproval → DistributionEnablement → Freshness/Lineage Monitoring`

### Invariants

- A domain service is the single write authority for its aggregate/data product.
- F0 data products are versioned, owner-attributed and read-only.
- Every consumer subscription is purpose- and classification-bound.
- Event replay re-evaluates current authorization; historical permission is not revived by replay.
- Data freshness, lineage completeness and quality are visible to consumers.
- F0 cannot silently merge conflicting source variants or turn a candidate product into authoritative truth.
- ESV remains a separate read-only governed product; its ownership and snapshot semantics require explicit owner acceptance.

### Failure and recovery

Schema incompatibility, unauthorized consumer, expired purpose, missing provenance, invalid event signature/digest or unavailable owner authority yields HOLD/rejection. Outbox/inbox, durable receipts and idempotent replay prevent message duplication from becoming duplicate domain side effects. Catalogue outage must not silently permit access. Rebuild of a projection requires exact source/product snapshots and a retained run manifest.

### Verification focus

Test cross-context write prohibition, schema compatibility, owner revocation, purpose expiry, classification propagation, duplicate delivery, replay authorization, partition ordering, lineage completeness, freshness signaling, ESV snapshot reproducibility and data deletion/legal-hold propagation.

## 5. SYS-PLT-002 — Identity, Access & Trust

**Logical inventory:** 10 components; 12 interface classes.

### Mission and boundary

Provide trusted identity and authentication context for human users, workloads, services, devices and Edge nodes. It establishes who or what is acting and the trust properties of that principal; policy eligibility and business-purpose authorization remain owned by SYS-PLT-003.

### Proposed internal capability groups

| Capability group | Responsibility | Security property |
|---|---|---|
| Human identity federation | Federate approved enterprise IdPs, lifecycle and MFA | Issuer and assurance level are validated |
| Authentication/session service | Authenticate, issue, renew and terminate sessions | Audience, expiry, nonce and replay controls |
| Workload identity | Issue short-lived service/workload identity and service-to-service trust context | Workload-bound credentials, not shared static secrets |
| Device and Edge enrollment | Bind node identity to authorized site and hardware-attestation reference | Enrollment is not equivalent to site qualification |
| Attestation evaluation | Validate trusted boot/device posture against approved profile | Unknown/failed posture becomes HOLD/quarantine |
| Credential and key lifecycle | Rotate, revoke and bind certificate/key references | Keys are non-exportable where required and rotation is auditable |
| Principal and attribute resolution | Resolve roles, groups, delegation, workload attributes and issuer context | Attributes are time-bound and source-attributed |
| Trust context and decision receipt | Provide authenticated context to policy and service PEPs | Authentication result is distinct from authorization result |
| Revocation and trust status | Propagate issuer, user, workload and device revocation | Revoked identities cannot continue under stale trust |
| Identity audit and administration | Record minimized auth and lifecycle events, recertification and privileged changes | Audit data does not contain secrets or raw credentials |

### Authentication and authorization separation

1. PEP receives a request with subject/workload, action, resource and purpose.
2. SYS-PLT-002 authenticates principal, issuer, audience, session, workload/device identity and trust state.
3. SYS-PLT-003 evaluates the requested action, resource, purpose, classification, destination and obligations.
4. PEP enforces the returned permit/deny/HOLD and its obligations.
5. A signed/time-bounded authorization receipt is attached to protected operation evidence.

No service may treat a valid OIDC token or SPIFFE identity as a blanket business permission.

### Invariants and degraded operation

- No shared human/workload principal across unrelated services.
- Short-lived credentials are preferred; secrets are leased and revocable.
- Authentication and authorization are separate authorities and decisions.
- Expired, revoked, unknown issuer, invalid audience or failed attestation is DENY/HOLD.
- Offline trust is bounded by signed, centrally issued leases; Edge cannot extend a lease locally.
- Device attestation does not imply data access or policy permission.
- Privileged role changes require separation of duties and audit.

### Verification focus

Test wrong issuer/audience, MFA bypass, expired session, token replay, workload impersonation, credential rotation, signing-key revocation, compromised node quarantine, stale cached trust, delegation expiry and identity-provider outage.

## 6. SYS-PLT-003 — Governance, Privacy & Assurance

**Logical inventory:** 10 components; 12 interface classes.

### Mission and boundary

Own policy authoring, purpose governance, classification, privacy obligations, retention/legal hold and accountable assurance decisions. It produces versioned policy and governance receipts. Runtime enforcement components evaluate and enforce those policies but do not become policy authors.

### Proposed internal capability groups

| Capability group | Responsibility | Authority boundary |
|---|---|---|
| Purpose and processing registry | Define purpose, sponsor, lawful/authorized basis reference, processing operation and review interval | No access permission is implied by registration alone |
| Classification taxonomy | Define classification, handling and derived-product propagation | Unknown class becomes HOLD |
| Privacy and minimization assessment | Record minimization, re-identification and privacy review obligations | Does not replace independent legal review |
| Policy authoring and version control | Author rule sets and immutable policy versions | Runtime PEP cannot author or alter a rule |
| Policy validation and testing | Validate rule syntax, conflicts, scope and negative cases | Invalid or ambiguous policy cannot be published |
| Accountable approval workflow | Enforce independent approvals, separation of duties and change rationale | No self-approval |
| Policy signing and distribution authority | Bind policy digest, version, signer, approvers, validity and revocation | Signing key custody is separate and protected |
| Retention and deletion governance | Define retention, legal hold, archival/deletion and propagation obligations | Legal hold blocks deletion |
| Assurance and risk register | Control assessments, exceptions, residual risk and review evidence | Risk acceptance requires accountable human owner |
| Audit and policy lifecycle | Record publication, supersession, revocation, exception and review events | Audit is immutable/minimized and not a policy bypass |

### Policy lifecycle

`DRAFT → VALIDATED → REVIEW_PENDING → APPROVED → SIGNED → PUBLISHED → EFFECTIVE → SUPERSEDED/REVOKED`

A policy version is immutable. Amendments create a new version; revoked or expired bundles cannot be used for new operations. Existing offline leases cannot outlive their centrally approved expiry.

### Enforcement contract

A policy decision binds principal/workload, action, resource, purpose, classification, destination, environment, policy version/digest, obligations, reason code and validity interval. A PEP unable to enforce an obligation must deny/hold rather than report success.

### Invariants

- Policy authoring/approval/revocation remains central.
- OPS-02 and other PEPs are enforcement/evaluation runtimes, not governance authorities.
- Unknown purpose, data classification, legal basis, destination or retention results in HOLD/DENY.
- Independent approval and immutable version/digest are mandatory for high-impact policy changes.
- Legal hold blocks deletion and must propagate to indexes, caches, exports and Edge replicas.
- A policy bundle does not automatically authorize downstream decisions or actions.
- Audit trails preserve who approved which exact policy digest and when.

### Verification focus

Test missing purpose, expired basis, invalid classification, contradictory policy, policy-signing key compromise, missing second approver, invalid digest, expired bundle, revocation propagation, stale Edge policy, legal-hold conflict, deletion propagation and PDP outage fail-closed behavior.

## 7. SYS-PLT-004 — AI/ML Enablement & Model Governance

**Logical inventory:** 10 components; 12 interface classes.

### Mission and boundary

Provide governed model inventory, model lifecycle, evaluation, reproducibility, approval, signing and release controls. Domain systems own their domain model semantics and analytical results; SYS-PLT-004 owns whether a model release is eligible for deployment under a declared intended use.

### Proposed internal capability groups

| Capability group | Responsibility | Authority boundary |
|---|---|---|
| Model and method registry | Stable model/method IDs, versions, owners, intended use and prohibited use | Registry presence is not approval |
| Model card and risk profile | Limitations, evaluation population, known failure, uncertainty and risk class | Claims require supporting evidence |
| Dataset/feature lineage | Approved dataset snapshot, transformations, feature definitions and provenance | Dataset quality/legal admissibility is separately governed |
| Build and artifact provenance | Reproducible build references, dependency lock, SBOM, artifact digest and signature | Artifact digest alone is not model quality |
| Evaluation and benchmark | Accuracy/calibration/robustness/fairness where applicable, domain-fit and abstention evaluation | Benchmark only valid for declared intended use |
| Safety/security assurance | Prompt injection, data leakage, tool permissions, model extraction and unsafe output tests | Agent tools remain allow-listed and bounded |
| Approval and release workflow | Human approval bound to exact model, card, evaluation and intended-use digest | No autonomous model promotion |
| Release signing and distribution | Signed immutable manifest, runtime compatibility, policy/site scope and expiry | Edge cannot self-sign or broaden scope |
| Runtime and drift monitoring | Version-bound metrics, quality drift, data freshness, abstention and resource health | Drift may cause HOLD/review; not automatic promotion |
| Revocation, rollback and retirement | Signed revocation, rollback to approved version, retirement and evidence retention | Revoked model cannot be restored by local cache |

### Model lifecycle

`REGISTERED → DATASET_QUALIFIED → BUILT → EVALUATED → ASSURANCE_REVIEW → HUMAN_APPROVED → SIGNED_RELEASE → STAGED → DEPLOYMENT_ELIGIBLE → MONITORED → SUPERSEDED/REVOKED/RETIRED`

Any missing dataset lineage, evaluation evidence, intended-use fit, approval, signature, runtime compatibility or current policy places the candidate in HOLD.

### Invariants

- Model registry and model approval are separate states.
- Every release binds artifact, model card, evaluation, data lineage, build provenance, runtime image and approval digests.
- The model cannot select or approve its own intended use, release, policy or deployment.
- No model output constitutes a human decision or an operational command.
- Agents use explicit tool allow-lists, purpose scope, resource quotas and human interrupts.
- Causal/counterfactual outputs are withheld when identification, support, calibration or sensitivity requirements fail.
- Revocation/rollback is centrally governed and applies to Edge nodes and caches.

### Verification focus

Test missing model card, invalid dataset lineage, artifact/SBOM mismatch, model evaluation failure, approval digest mismatch, invalid signature, prohibited purpose, unsupported runtime, model rollback, revocation while offline, prompt/tool boundary bypass, data leakage, drift alarm and abstention when evaluation gates fail.

## 8. Cross-system authority and data-flow matrix

| Interaction | Authoritative producer | Consumer behavior | Prohibited interpretation |
|---|---|---|---|
| Source registration | SYS-DOM-001 | F0 and SYS-DOM-002 consume versioned source references | Registration does not prove semantic truth or authorize unrestricted collection |
| Knowledge product | SYS-DOM-003 | F0 and downstream domain systems consume read-only products | Projection is not source-of-record |
| Schema/event/data-product catalogue | SYS-PLT-001/F0 | All systems resolve contracts and governed references | F0 does not own domain data writes |
| Identity/trust context | SYS-PLT-002 | PEPs validate principal and trust state | Authenticated does not mean authorized |
| Policy/purpose/retention | SYS-PLT-003 | PEPs evaluate and enforce current decision | PEPs cannot author policy or extend scope |
| Model release | SYS-PLT-004 | Runtime and domain workers use exact signed release | Model registry presence does not mean approved |
| Runtime health | SYS-PLT-006 | Owners observe, remediate and qualify service operations | Telemetry does not grant domain or governance authority |

## 9. Required source-register reconciliation

For each of the six systems, the System Architect and system owner must complete a component-by-component mapping:
- source component ID and exact name;
- source responsibility and authoritative data;
- proposed responsibility group above;
- accepted inputs/outputs and their schema/reference;
- provided/required interface IDs;
- requirement allocations and verification cases;
- discrepancies or unknown source semantics;
- owner decision and review evidence.

No component is renamed or reallocated by this expansion. Any change to a component's identity, count, owner, interface or authoritative data requires a controlled change request and impact analysis.

## 10. Acceptance state

All six system expansions remain proposed. The 11/12/6/10/10/10 component counts and 12/12/12/12/12/12 interface counts remain governed by their source registers and the 15-system realization matrix. No technology is selected, no endpoint is provisioned and no system is declared implemented or verified by this design.
