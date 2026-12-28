# SYS-PLT-003 — Governance, Privacy & Assurance

- System ID: KAFIL-SYS-PLT-003
- Document ID: KAFIL-SYS-PLT-003-SDD-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED SYSTEM DEFINITION DRAFT — OWNER / PRIVACY / SECURITY REVIEW REQUIRED
- System of Interest: KAFIL Platform
- Component register: system-catalog/SYS-PLT-003-component-register.csv
- Interface register: system-catalog/SYS-PLT-003-interface-register.csv
- Companion SysML package: sysml/02-structure/08_Governance_Privacy_Assurance_Architecture.sysml

## 1. Mission and authority boundary

SYS-PLT-003 defines and evidences the rules under which KAFIL may process data, publish products, retain or delete records, accept residual risk and exercise human authority. It is a governance system supporting accountable human authorities; it does not replace legal, privacy, security, data-owner or executive decision-makers.

The core separation is:

1. SYS-PLT-003 authors, versions, reviews and publishes governance policy and purpose/classification/retention rules.
2. SYS-PLT-002 establishes identities, resolves attributes and evaluates signed policy in a central PDP.
3. Trusted PEPs apply the decision and every required obligation at API, service, F0, data product, event, integration and Edge boundaries.
4. Domain owners remain authoritative for their business facts and product meaning.
5. SYS-PLT-006 operates observability and protected audit pipelines; SYS-PLT-003 defines audit, privacy, assurance and retention requirements.

Policy authority, policy decision, policy enforcement and domain workflow authorization are distinct. OPS-02 evaluates bounded L7 workflow rules only; it is not the owner or publisher of PolicyBundle.

## 2. Internal logical components

| ID | Component | Responsibility | Primary authoritative data |
|---|---|---|---|
| GOV-C01 | Accountable Authority & Delegation Registry | Record delegated roles, authority scopes, validity and revocation | AuthorityDelegationRecord |
| GOV-C02 | Policy & Control Catalogue | Maintain immutable policy/control versions and review history | PolicyDefinition; ControlDefinition |
| GOV-C03 | Processing Purpose & Legal-Basis Registry | Record explicit processing purpose and authority references | ProcessingPurpose; LegalBasisReference |
| GOV-C04 | Data Classification & Handling Marking Registry | Define multi-dimensional labels and handling marks | ClassificationTaxonomyVersion; HandlingMark |
| GOV-C05 | Privacy Impact & Minimization Review | Review necessity, proportionality, aggregation and re-identification risk | PrivacyImpactAssessment; MinimizationDecision |
| GOV-C06 | Retention, Deletion & Legal-Hold Governance | Define record lifecycle, legal hold and verifiable disposition | RetentionPolicy; LegalHoldReference |
| GOV-C07 | Human Authority & Separation-of-Duties Workflow | Orchestrate independent approval and exact-version binding | GovernanceApproval; ApprovalChain |
| GOV-C08 | Risk, Exception & Residual-Risk Register | Record bounded risks/exceptions, owner, expiry and treatment | RiskRecord; ExceptionRecord |
| GOV-C09 | Control Assurance & Evidence Mapper | Map controls and requirements to tests and evidence | ControlMapping; AssessmentRecord |
| GOV-C10 | Signed Policy Release & Distribution | Compile, sign and publish immutable policy bundle manifests | PolicyBundleManifest; PolicyPublicationReceipt |

These are ten logical components; they may be consolidated or deployed separately only after transaction, scaling, ownership and security-boundary analysis.

## 3. Governance control planes

### 3.1 Policy and control catalogue

Every policy has a stable ID, accountable owner, version, intended scope, purpose, resource/action conditions, classification/handling requirements, obligations, engine-compatibility constraints, review date, status and predecessor/supersession references.

Published versions are immutable. Changes create new versions. A policy cannot be published merely because it compiles or passes a syntax test.

### 3.2 Processing purpose and authority

A purpose record must bind:

- unique purpose ID and precise non-generic statement;
- accountable sponsor and product/source owner;
- exact source/product and processing scope;
- permitted operations (e.g. analyze, aggregate, read, export, replay, retain, delete);
- jurisdiction and contract/legal-basis references;
- approved recipients/consumers and onward-transfer limits;
- applicable classification and minimization obligations;
- start/end validity and review/revocation conditions.

The system records authority references; it does not automatically interpret law or manufacture a legal basis. A purpose of “analytics” or “general platform use” is not an adequate blanket permission.

### 3.3 Classification and marking model

A single numeric label is inadequate. The proposed marking model uses a sensitivity tier plus orthogonal handling attributes:

| Dimension | Candidate values / purpose |
|---|---|
| Sensitivity | PUBLIC, INTERNAL, CONFIDENTIAL, RESTRICTED, UNKNOWN |
| Personal-data marker | NOT_ASSESSED, NO_PERSONAL_DATA, PERSONAL_DATA, SPECIAL_CATEGORY_REVIEW_REQUIRED, PSEUDONYMISED |
| Commercial marker | NONE, COMMERCIAL_SENSITIVE, TRADE_SECRET_REVIEW |
| Security marker | NONE, SECURITY_SENSITIVE, VULNERABILITY_DETAIL, CREDENTIAL_OR_SECRET |
| Contract/source marker | LICENSE_RESTRICTED, CONTRACT_RESTRICTED, SOURCE_ATTRIBUTION_REQUIRED |
| Jurisdiction/transfer marker | JURISDICTION_RESTRICTED, CROSS_BORDER_REVIEW_REQUIRED, EXPORT_CONTROL_REVIEW |
| Handling constraints | NO_EXPORT, NO_REPLAY, AGGREGATE_ONLY, FIELD_MASKING, MINIMUM_COHORT, HUMAN_REVIEW_REQUIRED |
| Retention class | Explicit reference to a versioned retention policy; no invented global duration |

This taxonomy is a KAFIL proposal, not an accepted enterprise classification scheme. Existing source labels (including MLS-4) remain source claims until reconciled.

Unknown or conflicting classification is not public. It produces HOLD/DENY for protected processing and export until an accountable data owner and governance reviewer resolve it. A payload-supplied label is data, not authority.

### 3.4 Privacy impact and minimization

Before a new or materially changed processing purpose is approved, the review records:

- data map and provenance/lineage;
- necessity and purpose alignment;
- minimum fields and resolution required;
- personal/sensitive data categories and re-identification/linkability risk;
- aggregation threshold and cohort methodology where applicable;
- output/recipient/export scope;
- retention and deletion propagation;
- access obligations, reviewer and decision evidence.

A privacy review does not itself create lawful authority. Where review is required and not complete, publication or processing remains blocked.

### 3.5 Retention, deletion and legal hold

Every record class and data product must reference a policy that defines retention start trigger, duration or event-based condition, archive/disposition path, deletion evidence and downstream propagation. Duration values remain TBD until the accountable owner and applicable jurisdiction/contracts establish them.

Rules:
- Legal hold blocks deletion or destructive transformation of held records.
- Legal hold does not grant additional read, export or processing permission.
- Derived products, indexes, caches, replicas and exports must be discoverable through lineage and addressed by retention/disposition workflows.
- Where physical erasure is prohibited or technically infeasible, the system must record the permitted alternative (e.g. cryptographic erasure, tombstone, access restriction) and its evidence; it must never silently claim deletion.
- Retention expiry is not a reason to bypass policy; it triggers a governed disposition decision.

## 4. Human authority and separation of duties

The authority model distinguishes requester, data/product owner, policy author, privacy reviewer, security reviewer, legal/compliance reviewer, policy approver, signer, operator and auditor. Roles are assigned to authenticated principals by SYS-PLT-002 and approved authority records.

Baseline constraints:
- Requester cannot approve their own request.
- Policy author cannot be the sole approver of the same policy.
- High-impact bundle publication and changes require independent two-person approval.
- Signing is performed by an HSM-backed service only after the required human approval set is validated; the service is not the approver.
- Operator and auditor roles are distinct for high-risk actions.
- Break-glass is time-bounded, dual-controlled, reason-bound and subject to post-event review. It cannot waive legal holds, source restrictions, restricted module gates or non-overridable safety controls.
- An exception has owner, exact scope, compensating controls, expiry and review date; it cannot broaden source permissions.

## 5. Policy bundle lifecycle

DRAFT → OWNER_REVIEW → PRIVACY_SECURITY_REVIEW → APPROVED → SIGNED → PUBLISHED → SUSPENDED / REVOKED → RETIRED

A bundle manifest must contain:

- bundle ID, immutable version and content digest;
- policy/control catalogue references and policy engine compatibility;
- resource/action scope, purpose and classification/handling scope;
- required obligations and validity window;
- issuer and signing-key reference, not private key;
- independent approval IDs bound to the exact digest;
- supersedes/superseded-by reference and revocation status;
- publication and verification evidence.

No in-place edits to a published bundle. A change creates a new digest/version and reruns the review/approval chain. PEPs reject invalid signatures, unsupported policy syntax, expired bundles, rollback attempts and revoked versions.

## 6. Data product governance and enforcement propagation

A product registration binds producer owner, source/context, schema/version, classification, processing purpose, legal/contract authority references, minimization review, allowed consumers, lineage, freshness/quality, retention and export conditions.

Authorization must be enforced at object and property level where required, but that is only the first point. The same classification and purpose constraints propagate to:
- linked objects and relationships;
- analytical projections, search/vector indexes and caches;
- reports, files, downloads and exports;
- derived data products and model features;
- event publication, subscription and replay;
- Edge synchronization and offline replicas.

If a transformation changes granularity, joins datasets or creates new inferences, its output marking and purpose must be re-evaluated. Downstream export is not automatically authorized merely because read access was previously allowed.

## 7. Policy and assurance ownership map

| Concern | Owner / authority | Executor / consumer |
|---|---|---|
| Human identity proofing and upstream employee status | Enterprise IdP / organization | SYS-PLT-002 federation |
| Human/workload/device identity and trust | SYS-PLT-002 | Domain, F0, PLT-005, Edge PEPs |
| Policy/control authoring and approval | SYS-PLT-003 with accountable humans | SYS-PLT-002 PDP and PEPs |
| Purpose/legal-basis reference | Accountable organizational/legal authority | SYS-PLT-003 records; SYS-PLT-002 evaluates |
| Classification and marking | Accountable data governance authority | F0-C03 catalog; PEPs enforce |
| Privacy/minimization review | Privacy authority | Product owner and processing pipeline |
| Retention/legal hold | Records/legal authority | Domain owners, F0 and SYS-PLT-006 lifecycle controls |
| Workflow-specific L7 guardrails | Domain authority, reviewed under governance policy | OPS-02 |
| Event/data product enforcement | Central policy authority | F0-C06 and service PEPs |
| Runtime observability and protected log pipeline | SYS-PLT-006 | All services; SYS-PLT-003 defines requirements |
| Business facts and domain audit facts | Owning domain | Domain event and data-product pipeline |

## 8. Control assurance framework

The current reference mapping includes:
- NIST Cybersecurity Framework 2.0 (including GOVERN outcomes for organizational context, roles, responsibilities, policy and oversight);
- NIST Privacy Framework 1.1, published December 2026;
- NIST SP 800-53 Rev. 5.2.0 security/privacy controls;
- NIST SP 800-63-4 for identity federation and authentication assurance;
- NIST AI Risk Management Framework for governance over model lifecycle and data use.

These are control design references, not legal certification. The assurance mapper records control ID, architecture/requirement mapping, implementation owner, test procedure, evidence reference/digest, test environment, reviewer, result, residual gap and re-test date. A control without evidence remains NOT_VERIFIED.

## 9. Logical data model

| Entity | Core attributes | Owner |
|---|---|---|
| AuthorityDelegationRecord | principal, role, scope, authority ref, approver, validity, revocation | SYS-PLT-003 |
| PolicyDefinition | policy ID, owner, version, rules, applicability, status, review cycle | SYS-PLT-003 |
| ControlDefinition | control ID, source framework ref, statement, test/evidence requirement | SYS-PLT-003 |
| ProcessingPurpose | purpose ID, sponsor, authority ref, scope, operations, recipients, jurisdiction, expiry | SYS-PLT-003 |
| ClassificationTaxonomyVersion | version, sensitivity tiers, orthogonal tags, handling semantics | SYS-PLT-003 |
| HandlingMark | resource/product/property, taxonomy version, classification, tags, source, reviewer | Domain owner + SYS-PLT-003 |
| PrivacyImpactAssessment | product/process, data map, necessity, minimization, risk, conditions, reviewer | SYS-PLT-003 |
| RetentionPolicy | record class, start trigger, duration/event, disposal, hold semantics | SYS-PLT-003 |
| GovernanceApproval | exact subject/version/digest, requester, approvers, decision, timestamp, signature ref | SYS-PLT-003 |
| RiskRecord / ExceptionRecord | owner, scope, controls, expiry, residual risk, acceptance ref | SYS-PLT-003 |
| PolicyBundleManifest | immutable version/digest, signature ref, approvals, scope, validity, supersession/revocation | SYS-PLT-003 |
| ControlAssessmentEvidence | requirement/control, procedure, version/commit, result, evidence ref, reviewer | SYS-PLT-003 |

## 10. Failure and recovery semantics

| Failure | Required behaviour |
|---|---|
| Missing policy owner or approval | No publication; remain in review/hold |
| Signature or digest invalid | Reject bundle; keep last valid version only within its validity |
| Purpose absent/expired | Deny new processing and subscription; trigger owner review |
| Classification UNKNOWN/conflicting | Quarantine or hold protected read/export |
| Privacy review incomplete | No production publication or expanded processing |
| Retention policy missing | No production publication; do not invent duration |
| Legal hold active | Block destructive disposition; record evidence |
| Exception expired | Return to DENY/HOLD pending fresh approval |
| Risk assessment stale | No claim of accepted residual risk; require reassessment |
| Assurance evidence missing | NOT_VERIFIED; no compliance claim |
| Downstream derivative not marked | Block release/export until marking and retention propagation are reviewed |

## 11. Verification strategy

1. Policy lifecycle: no illegal transition, immutable published version, digest and approval binding.
2. Separation of duties: requester/author/approver/signer conflicts are rejected.
3. Policy release: invalid signature, revoked key, expiry, rollback and engine incompatibility tests.
4. Purpose: missing, broad, expired, wrong-jurisdiction and wrong-consumer purpose tests.
5. Classification: unknown, conflicting, relabeling and source-contract handling tests.
6. Object/property enforcement: permitted and denied object/field/relationship access matrix.
7. Derived data: classification, purpose and retention propagate through transformations, exports and indexes.
8. Privacy/minimization: aggregation floor, linkability and re-identification review; blocked outputs remain blocked.
9. Retention: expiry, legal hold, delete, downstream cache and lineage deletion propagation.
10. Exceptions: exact scope, expiry, compensating control and non-overridable restrictions.
11. Assurance: evidence version/digest, stale test and independent reviewer checks.
12. Audit: immutable approvals, policy bundle transitions, exceptions and PEP decision correlation.

All tests are NOT_RUN until evidence and owner review are present.

## 12. Standards and competitive architecture references

- NIST Privacy Framework 1.1 (December 2026): https://www.nist.gov/privacy-framework/privacy-framework
- NIST Cybersecurity Framework 2.0: https://www.nist.gov/publications/nist-cybersecurity-framework-csf-20
- NIST SP 800-53 Rev. 5.2.0: https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final
- NIST AI Risk Management Framework: https://www.nist.gov/itl/ai-risk-management-framework
- Palantir Foundry publicly documents object/property-level security and warns that read-time policies do not automatically protect downstream exports. KAFIL therefore requires marking, purpose and retention propagation across transformations and exports: https://www.palantir.com/docs/foundry/object-permissioning/object-security-policies
- Anduril Lattice SDK publicly describes open data models and industry-standard REST/gRPC APIs for integration. KAFIL adopts portable, versioned contract patterns while separating analytical outputs from authorization and external actuation authority: https://www.anduril.com/lattice/lattice-sdk

## 13. Open decisions

- Accountable governance policy owner, classification authority, privacy authority and records authority.
- Purpose taxonomy and jurisdiction/legal reference model.
- Classification taxonomy acceptance and mapping from historical MLS-4/source labels.
- Retention classes, schedule values, legal-hold source and deletion evidence.
- Policy authoring/review workflow, dual-control thresholds and signer separation.
- Policy-as-code engine, bundle artifact distribution and rollback design.
- PEP coverage and object/property/derived/export enforcement completeness.
- Control mapping baseline, assessment cadence and evidence storage.
- Owners, on-call, SLO/recovery, backup, operational runbooks and implementation plan.

## 14. Decision status

This is a proposed logical system definition. It does not assign legal authority, approve a policy owner, claim regulatory compliance, select a product or authorize processing. All operational decisions remain pending accountable human review.
