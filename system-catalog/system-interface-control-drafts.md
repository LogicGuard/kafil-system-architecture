# KAFIL — System Interface Control Drafts (15 Logical Interfaces)

- Document ID: `KAFIL-ICD-SYS-0001`
- Version: 0.1.0
- Date: 2026-12-29
- Status: `ENGINEERING_DRAFT_PENDING_SYSTEM_OWNER_AND_INTERFACE_OWNER_REVIEW`
- Source register: `system-catalog/system-interface-register.csv`
- System decomposition: `system-catalog/system-decomposition.json` v0.6.1
- Architecture constraints: platform boundary; on-premises deployment baseline; microservices; L1–L7; F0 horizontal; bounded federated Edge.
- Non-claim: these are logical ICD drafts. No protocol, transport, product, endpoint, broker topic, deployment, provider or technology is approved by this document.

## 1. Control rules applying to all interfaces

### 1.1 Interface identity and versioning

Every interface instance must be identified by the stable interface ID below, a contract name, a major/minor contract version, a schema digest, and the source/consumer release baseline. A payload must never be interpreted solely from a display name or an unversioned event name. Breaking changes require a new major contract version, compatibility review, consumer impact analysis and a controlled migration window. The concrete serialization and transport remain unselected.

For asynchronous facts, the logical envelope should carry at minimum: `eventId`, `eventType`, `schemaVersion`, `occurredAt`, `producerId`, `aggregateId`, `aggregateVersion`, `correlationId`, `causationId`, `purposeRef`, `classification`, `provenanceRef` and an immutable payload reference or bounded payload. These are proposed envelope fields pending schema-owner review, not a deployed schema.

For commands and requests, distinguish requested intent from completed domain fact. A request requires an idempotency key and explicit outcome receipt. A fact is emitted only after the owning aggregate has committed. An event or data product never grants permission to mutate the producer's aggregate.

### 1.2 Trust, authority and purpose

- SYS-PLT-002 is the proposed authority for verified human, workload and device identity/trust context.
- SYS-PLT-003 is the proposed authority for policy, purpose, classification, privacy, retention, legal hold and accountable approvals.
- SYS-PLT-004 is the proposed authority for model inventory, model approval and signed model releases.
- SYS-PLT-006 owns runtime operations and telemetry collection, not domain or policy authority.
- Domain systems remain authoritative for their own facts and aggregates. F0 transports/indexes governed references; it does not absorb domain ownership.
- Every protected operation must bind subject/workload, action, resource, purpose, classification, destination and validity. Unknown, stale, expired, revoked or ambiguous authority means DENY/HOLD.
- Human approval must be bound to the exact aggregate version and evidence digest. A later change invalidates the prior approval and requires review again.

### 1.3 Reliability and error semantics

Every interface implementation must document timeout class, bounded retry budget, idempotency scope, deduplication key, ordering requirement, replay authorization, dead-letter/hold state, recovery owner and audit receipt. Retries must not repeat a non-idempotent side effect. At-least-once delivery is acceptable only where the consumer deduplicates and the producer retains an immutable outbox/receipt. Unknown delivery outcome is not proof of success.

### 1.4 Security and privacy

No raw secrets, credentials, private signing keys, unnecessary personal data or unrestricted source payloads may cross an interface. Minimize payloads, preserve lineage and apply classification/purpose markings to derived products. Logs and traces must redact secrets and sensitive payloads by default. Edge export is bounded by the approved data class, destination and current policy lease.

## 2. Interface Control Specifications

### SYS-IF-001 — Approved source ingress

**Boundary.** Approved external/source providers → SYS-DOM-001 Source Acquisition & Registration. Inbound only.

**Purpose and exchange.** Register an explicitly approved source reference, source/provider identity, acquisition batch/job reference, schema/version reference, declared time window, provenance, source quality metadata and acquisition status. The interface does not authorize arbitrary crawling, covert collection, person-level profiling or collection beyond the source licence and declared purpose.

**Contract.** Exact source schema and connector envelope are TBD. The contract owner must identify provider-specific schema, field mapping, units, temporal coverage, licence/rights reference, correction semantics and source-record natural key. Unrecoverable legacy I/O stays UNKNOWN; no field may be inferred from a module label.

**Trust and policy.** Provider identity is authenticated through an approved enterprise/provider trust integration. SYS-PLT-002 supplies workload trust; SYS-PLT-003 validates legal basis/rights, purpose, source scope, classification, destination and retention. Missing rights or purpose blocks acquisition before any payload is persisted.

**Failure and recovery.** Invalid signature/identity, schema mismatch, expired source approval, prohibited field, digest mismatch or out-of-scope record is rejected or quarantined with a reason receipt. Retry is bounded and source-specific. Replays require the same source scope and idempotency key; corrections create a new revision, never silent overwrite.

**Verification.** Positive and negative tests for expired provider authorization, licence/purpose mismatch, malformed schema, duplicate natural key, changed revision, digest tampering, partial batch, source unavailability and safe quarantine. Verify that held/restricted source paths cannot be activated by connector configuration.

**Open decisions.** Provider onboarding authority; canonical source-record key; connector contract format; source quality thresholds; retention schedule; operational owner. Transport and technology remain NOT_SELECTED.

### SYS-IF-002 — Governed domain data exchange through F0

**Boundary.** Domain system → authorized domain consumer through SYS-PLT-001/F0. Bidirectional at the platform level; each individual contract remains one-way and owner-specific.

**Purpose and exchange.** Versioned domain APIs, immutable domain events and governed read-only data products. Producer systems own write models; consumers receive projections or references and must not write into another context's persistence.

**Contract.** Each exchange must name the aggregate/data-product owner, producer, consumer, schema ID/version, field semantics, units, temporal meaning, freshness expectation, classification, purpose, provenance and compatibility policy. The F0 catalogue is a registry/mediation capability, not a universal domain schema or domain-of-record.

**Trust and policy.** SYS-PLT-002 authenticates caller/workload. SYS-PLT-003 evaluates resource/action/purpose/classification/retention. F0 enforces the decision and publishes only authorized references. A consumer's identity does not override source-owner policy.

**Failure and recovery.** Schema incompatibility, authorization denial, stale purpose or unavailable owner service must produce explicit failure/hold state. State-changing commands use the owner API and version/ETag preconditions. Event publication uses transactional outbox/inbox or equivalent; consumers deduplicate by event ID. Data-product readers must expose freshness and staleness state.

**Verification.** Prove no cross-context write access, consumer authorization, contract compatibility, idempotent replay, event ordering where required, source lineage, stale data behavior, deletion/legal-hold propagation and revocation enforcement.

**Open decisions.** Per-context API/event/data-product inventory; schema registry and transport; ordering/partition keys; retention and replay rules; compatibility windows; F0 service deployment boundaries. All remain TBD/NOT_SELECTED.

### SYS-IF-003 — Identity and trust context distribution

**Boundary.** SYS-PLT-002 → central domain/platform systems and Edge management. Outbound trust context; authorization remains resource/action/purpose-specific.

**Purpose and exchange.** Provide authenticated human/service/device/workload principal context, authentication assurance, issuer and credential reference, session status, expiry, revocation state, authorization decision receipt, policy-bundle reference/digest and enforcement obligations.

**Contract.** Proposed logical objects: PrincipalContext, WorkloadIdentity, DeviceAttestationReference, TrustStatus, AuthorizationDecisionReference and RevocationNotice. Credential material itself is not distributed as general context. Schema IDs and claims profile remain TBD.

**Trust and policy.** Identity authentication and trust evaluation are separate from authorization. SYS-PLT-003 owns policy and purpose decisions. PEPs must validate audience, subject, action, resource, purpose, classification, expiry and obligations. No local component may mint identities or expand scope.

**Failure and recovery.** Expired/revoked/unknown issuer, failed attestation, audience mismatch or unavailable trust decision means DENY/HOLD for protected actions. Cached trust is bounded by a short policy-defined TTL. Revocation propagation is measured and reconciled; offline mode cannot extend the authority lease.

**Verification.** Test issuer/key rotation, credential expiry, revocation propagation, wrong audience, wrong workload, compromised node quarantine, replay, stale authorization receipt and outage behavior. Demonstrate that authentication alone never grants access.

**Open decisions.** Federated IdP and workload identity provider, device attestation mechanism, credential format, trust anchors/HSM integration, revocation propagation target and offline trust lease. Technology remains NOT_SELECTED.

### SYS-IF-004 — Governance, privacy and assurance exchange

**Boundary.** SYS-PLT-003 ↔ domain/platform systems and Edge management. Governance authority is central; enforcement is distributed only to approved PEPs.

**Purpose and exchange.** Distribute immutable signed policy bundles and processing-purpose decisions; classification/handling taxonomy; minimization and privacy assessment references; retention, deletion and legal-hold rules; human authority/separation-of-duties approvals; control evidence and residual-risk decisions.

**Contract.** PolicyBundleManifest must bind policy ID/version/digest, issuer, approver set, purpose, jurisdiction, subject/resource/action scope, consumer allow-list, obligations, effective interval, supersession/revocation state and signature reference. Data-processing registration binds product/source, owner, purpose/legal basis, class, permitted consumers, retention and review references.

**Trust and policy.** Accountable human policy owners are authenticated by SYS-PLT-002. SYS-PLT-003 authors, evaluates and approves policy. PEPs evaluate; OPS-02 is runtime policy enforcement only. Four-eyes approval is required for policy publication/high-impact changes. No autonomous legal or authority creation.

**Failure and recovery.** Invalid signature/digest, missing approver, expired purpose, unknown classification, unsupported policy engine, legal-hold conflict or unresolved retention means HOLD/DENY. Rollback is only to a previously approved, non-revoked version. Legal hold blocks deletion. Revocation must propagate within a bounded and measured interval.

**Verification.** Negative tests for invalid signature, missing second approver, expired policy, scope mismatch, stale bundle, unknown class, retention conflict, legal hold, deletion propagation and revoked bundle on Edge. Prove PEPs fail closed when SYS-PLT-003 is unavailable.

**Open decisions.** Policy language/profile, signing service/HSM, policy distribution format, policy evaluation cache TTL, propagation SLO, jurisdiction/legal review, retention schedules and PEP inventory. No policy transport or engine is selected.

### SYS-IF-005 — AI/ML model lifecycle governance

**Boundary.** SYS-PLT-004 ↔ SYS-DOM-003, SYS-DOM-006 and SYS-EDG-001. Central model governance is authoritative.

**Purpose and exchange.** Exchange immutable model registration/version references; model card and intended/prohibited use; source dataset/feature/retrieval lineage; reproducible build and SBOM provenance; evaluation and safety/security evidence; human approval set; signed release manifest; runtime/site compatibility; rollout, drift, revocation and retirement signals.

**Contract.** The model release object must bind model ID/version, artifact digest, model card digest, training/evaluation dataset snapshots, source commit, dependency/build provenance, benchmark and assurance receipts, approver identities, purpose/classification, target site/runtime, policy bundle digest, validity lease, rollback reference and revocation state. A model event payload is a reference, never a trusted artifact.

**Trust and policy.** SYS-PLT-004 approves/releases models; SYS-PLT-003 controls purpose, classification and data admissibility; SYS-PLT-002 provides workload/device trust. Domain systems own calibration/simulation facts, not platform ModelVersion release authority. Edge cannot self-approve, self-promote or extend leases.

**Failure and recovery.** Unapproved profile, invalid digest/signature/SBOM, incomplete evaluation, incompatible runtime, revoked policy or invalid site lease => reject/HOLD/quarantine. Rollback only to a previously approved, signed and non-revoked release. Drift or missing telemetry may cause HOLD, not automatic promotion.

**Verification.** Test provenance completeness, artifact tampering, approval digest binding, prohibited-purpose mismatch, site/runtime mismatch, anti-rollback, revocation, canary HOLD, rollback authorization, model retirement and Edge lease expiry.

**Open decisions.** Model registry, artifact store, signing/HSM provider, evaluation catalog, release format, telemetry profile, Edge inference runtime and model lifecycle SLOs.

### SYS-IF-006 — External API mediation

**Boundary.** Approved enterprise/source systems ↔ SYS-PLT-005 Integration & API Mediation; SYS-DOM-001 consumes only the approved and purpose-bound ingress path.

**Purpose and exchange.** Mediate allow-listed API operations, provider/consumer adapter envelopes, contract/schema version, provider health, request correlation and acquisition receipts. No direct unmanaged system-to-system egress is authorized.

**Contract.** Every connector contract names owner, destination, operation allow-list, auth method, request/response schema, purpose/class, rate quota, data residency/retention, idempotency behavior, error mapping and health probe. Exact OpenAPI/AsyncAPI contract reference remains TBD per provider.

**Trust and policy.** SYS-PLT-002 authenticates the workload and provider; SYS-PLT-003 authorizes source, destination, action, purpose and class; SYS-PLT-005 enforces allow-list, quota and egress rules. Secrets are injected from an approved secret authority and never returned in connector metadata.

**Failure and recovery.** Use bounded timeout/retry, circuit-breaker state, rate-limit backoff, dead-letter/quarantine for poison responses, and explicit connector health. Non-idempotent external calls require provider idempotency or reconciliation before retry. Failures must not create fabricated acquisition success.

**Verification.** Test SSRF/egress allow-list denial, expired credentials, rate quota, retry storm protection, timeouts, malformed provider response, idempotency, circuit recovery, secret redaction and connector disablement.

**Open decisions.** Connector catalog ownership, API gateway/adapter runtime, secrets integration, quota model, permitted egress gateways, provider conformance suite and connector operations owner. No API gateway or transport product is selected.

### SYS-IF-007 — Platform runtime and operations telemetry

**Boundary.** SYS-PLT-006 → central systems and Edge management. Observability outputs are minimized and role-scoped.

**Purpose and exchange.** Provide service health, logs, metrics, traces, deployment/release status, backup/restore evidence, capacity, incident telemetry and recovery state. Operational telemetry does not carry business authority.

**Contract.** Logical telemetry envelope includes service/workload identity, release digest, environment/site, timestamp, severity, metric name/unit, trace/correlation ID, health state, data sensitivity tag and retention class. Raw prompts, source payloads, credentials and keys are excluded by default.

**Trust and policy.** Runtime agents authenticate through SYS-PLT-002. SYS-PLT-003 determines telemetry purpose/classification/retention. SYS-PLT-006 owns operational collection, alert routing and service health evidence, not domain decision facts or model approval.

**Failure and recovery.** Local buffer is bounded; telemetry loss is surfaced as UNKNOWN rather than healthy. Retry must respect retention quota. If observability is unavailable, operational controls continue in safe mode but privileged changes and unobservable releases may be held by policy.

**Verification.** Test secret redaction, telemetry access controls, dropped spans, duplicate metrics, clock skew, local buffer saturation, Edge disconnect, stale health and backup/restore evidence integrity.

**Open decisions.** OpenTelemetry profile, metrics/log/trace backends, retention classes, redaction rules, alert thresholds, service ownership and operational on-call. All product/transport selections remain open.

### SYS-IF-008 — Central Edge control plane to site execution

**Boundary.** SYS-EDG-001 central fleet/release management ↔ SYS-EDG-002 federated site execution. Control plane sends signed, scoped configuration; site reports state/receipts.

**Purpose and exchange.** Signed site configuration, node enrollment and attestation challenges, policy/model/workload packages, bounded offline lease, health/lifecycle state, rollout disposition, quarantine and recovery instructions.

**Contract.** SiteProfile, NodeAttestationReceipt, SignedConfigurationBundle, PolicyBundleReference, ModelReleaseManifest, WorkloadDeploymentManifest, LeaseReceipt and NodeLifecycleStatus are candidate objects. Every package is bound to site ID, node identity, digest, sequence, validity interval, target runtime and rollback reference.

**Trust and policy.** SYS-EDG-001 is central coordinator; SYS-PLT-002/003 provide trust/policy authority; SYS-PLT-004 approves model releases. Site nodes verify signatures and scope locally. Edge cannot mint policy, promote models or extend its own lease.

**Failure and recovery.** Invalid signature, wrong site/node, stale sequence, expired lease or revoked package leads to HOLD/quarantine or safe degraded mode. Rollback is only to a previously approved signed version. Rejoin requires fresh attestation and reconciliation; offline node cannot claim current policy after lease expiry.

**Verification.** Test enrollment replay, wrong site, tampered bundle, stale sequence, expired lease, revocation while offline, partial rollout, safe rollback, quarantine, re-attestation and rejoin conflict.

**Open decisions.** Hardware root of trust, attestation provider, certificate lifecycle, policy lease duration, update/signing mechanism, central-site connectivity and site qualification criteria. Hardware, OS, transport and runtime remain NOT_SELECTED.

### SYS-IF-009 — Edge data synchronization to central acceptance

**Boundary.** SYS-EDG-002 → SYS-EDG-001 → authorized central F0/domain ingestion. Outbound site data only.

**Purpose and exchange.** Transfer approved aggregate output batches, digest, monotonic sequence, provenance, schema reference, local health and durable transfer receipt. No arbitrary raw-source or unrestricted prompt payload export.

**Contract.** Proposed SyncBatch envelope binds site/node, batch ID, monotonic sequence, schema version, product ID, exact content digest, classification, purpose, destination, lease reference, provenance and prior receipt/sequence. Payload size and retention limits are bounded by site policy.

**Trust and policy.** Node/workload identity is unique and centrally enrolled. SYS-PLT-003 authorizes export class, purpose and destination. SYS-EDG-001 verifies node trust, signed lease, sequence, digest and destination allow-list before accepting a batch.

**Failure and recovery.** At-least-once transfer is acceptable only with immutable batch ID/digest and idempotent central receipts. Sequence gaps, duplicate batch, digest mismatch, expired lease or conflicting revision enter reconciliation/quarantine. Replay is authorized and bounded. No missing receipt is interpreted as accepted delivery.

**Verification.** Test duplicate delivery, sequence gaps, out-of-order batches, altered digest, disconnected period, lease expiry, disk quota, replay, central rejection and deletion propagation across replicas.

**Open decisions.** Sync schema finalization, max payload/batch quota, offline duration, bandwidth assumptions, retry window, receipt retention, conflict owner and transfer transport. No concrete transport is selected.

### SYS-IF-010 — Human review and workflow interaction

**Boundary.** Authorized human roles ↔ SYS-DOM-004 Decision Support and SYS-DOM-007 Workflow & Accountable Coordination, via approved workspace.

**Purpose and exchange.** Display evidence-linked analysis and decision cases, assign review tasks, capture approve/reject/defer/HOLD, comments, rationale, workflow state and review receipt. A user-interface session is not an authority grant.

**Contract.** Human command binds principal, role, delegation, purpose, case ID/version, evidence digest, exact option/criteria version, decision, rationale, timestamp, expiry and idempotency token. Workflow state is owned by SYS-DOM-007; DecisionCase by SYS-DOM-004. Approval receipt must be immutable and independently verifiable.

**Trust and policy.** Enterprise identity is authenticated through SYS-PLT-002; SYS-PLT-003 checks authority, purpose and separation of duties. Author cannot be sole approver where independent review is required. AI-generated explanations remain advisory and must visibly distinguish fact, inference and uncertainty.

**Failure and recovery.** Session expiry, stale case version, missing authority, reviewer conflict, duplicate command or policy expiry yields rejection/HOLD and explicit refresh. No approve action is accepted on a stale evidence/version digest. STOP is terminal for that workflow instance.

**Verification.** Test author/approver separation, delegated role expiry, stale case, altered evidence digest, replay, double-submit, HOLD/resume revalidation, terminal STOP, inaccessible evidence and audit receipt.

**Open decisions.** IdP, UI/API schemas, delegation model, review SLA, workflow notification service and accessibility requirements.

### SYS-IF-011 — Signed governance policy distribution

**Boundary.** SYS-PLT-003 accountable policy owners → SYS-PLT-002, SYS-PLT-001/F0-C06 and OPS-02 policy enforcement runtime.

**Purpose and exchange.** Publish an immutable policy bundle manifest and digest with purpose, classification, resource/action scope, validity interval, obligations, approval evidence, signer reference, supersession and revocation state.

**Contract.** PolicyBundleManifest references an immutable policy artifact and rule-set digest; version is immutable. It includes policy owner, required approvers, applicability scope, effective/expiry time, policy-engine compatibility, signer key ID, signature and revocation/supersession references. PolicyBundlePublished remains a system-level producer candidate, not an active channel.

**Trust and policy.** Accountable human policy owners are authenticated by SYS-PLT-002; signing service/HSM integrated centrally. Four-eyes approval for policy publication/high-impact changes. OPS-02 evaluates/enforces but does not author, approve or revoke policy.

**Failure and recovery.** Invalid signature/digest, missing approver, expired/revoked bundle, incompatible engine or unknown scope => reject/HOLD. Rollback only to explicitly approved, non-revoked bundle. Key compromise requires revocation and controlled re-issuance.

**Verification.** Verify signature chains, approval count, policy scope, expiry, replay, supersession, key revocation, engine compatibility and fail-closed PEP behavior. Ensure policy publication never implies automatic approval of downstream actions.

**Open decisions.** Policy artifact format, signing/HSM service, distribution transport, engine compatibility contract, revocation propagation bounds and accountable policy roles.

### SYS-IF-012 — Zero Trust authorization request and decision

**Boundary.** SYS-PLT-002 trust context + SYS-PLT-003 policy authority ↔ domain PEPs, F0-C06, SYS-PLT-005 and Edge enforcement points.

**Purpose and exchange.** PEP sends subject/actor/workload/device context, action, resource, environment, purpose and classification. PDP returns permit/deny/HOLD with decision ID, policy digest/version, obligations and expiry. This interface is not a substitute for identity authentication.

**Contract.** AuthorizationRequest binds request ID, principal/workload, resource, action, purpose, classification, destination, environment and current evidence references. AuthorizationDecision binds decision, policy version/digest, reason code, obligations, validity, correlation and replay protection.

**Trust and policy.** RBAC/ABAC rules are owned by SYS-PLT-003; identity/trust evidence by SYS-PLT-002. PEP must enforce all returned obligations. No PEP may reinterpret missing policy attributes as permit. Offline PEP decisions are limited to signed, unexpired lease scope.

**Failure and recovery.** PDP unavailable, ambiguous attributes, stale subject, expired policy, unsupported obligation or PEP unable to enforce => DENY/HOLD. A stale permit cache cannot outlive its policy TTL. Every decision is auditable with minimized context and reason.

**Verification.** Test permit/deny/HOLD matrix, policy expiry, revocation, attribute changes, wrong purpose, wrong resource, obligation failure, PDP outage, PEP bypass attempt and offline lease expiry.

**Open decisions.** PDP/PEP contract, policy expression language, decision cache TTL, reason taxonomy, high-availability behavior and Edge authorization cache policy.

### SYS-IF-013 — Processing purpose, classification, retention and privacy registration

**Boundary.** Data/product owners and processing sponsors → SYS-PLT-003; registration metadata is catalogued through SYS-PLT-001/F0-C03 and referenced by domain product owners.

**Purpose and exchange.** Register the lawful/authorized purpose reference, source/product owner, legal-basis reference, data class/handling tags, allowed operations/consumers, minimization assessment, retention schedule and legal-hold reference. This is governance metadata, not permission by itself.

**Contract.** Proposed registration binds ProductID/SourceID, owner principal, purpose and legal-basis references, classification taxonomy version, permitted consumer scope, operations, minimization/privacy review, retention schedule, deletion disposition, legal-hold state and approval references. Each change creates a new immutable version with impact analysis.

**Trust and policy.** Product owner/sponsor authenticated by SYS-PLT-002; independent privacy/legal/security reviewers required when applicable. SYS-PLT-003 decides policy eligibility; F0-C03 catalogues references and lineage. Unknown data attributes are not interpreted as permission.

**Failure and recovery.** Missing owner, purpose, classification, retention, privacy assessment or authority => registration HOLD. Expired purpose or legal-basis change triggers revalidation and may block downstream access. Legal hold blocks deletion; removal propagates to indexes, caches, exports and Edge replicas according to approved rules.

**Verification.** Test missing purpose, expired basis, unknown classification, prohibited consumer, retention expiry, legal hold, version supersession, derived-product inheritance and deletion propagation.

**Open decisions.** Classification taxonomy, legal-purpose vocabulary, privacy review thresholds, retention schedules, approval workflow, deletion propagation policy and accountable reviewer roles.

### SYS-IF-014 — Signed model release and deployment control

**Boundary.** SYS-PLT-004 MLG-C09 → SYS-PLT-006 central runtime and SYS-EDG-001/002. Model release authority remains central.

**Purpose and exchange.** Send immutable signed model release manifest with exact artifact/runtime digests, model card, evaluation/SBOM/provenance references, human approvals, policy bundle digest, site/runtime scope, anti-rollback sequence, validity lease and staged rollout disposition.

**Contract.** Manifest binds model ID/version, artifact digest, runtime image digest, model card and evaluation evidence, approver set, signing key reference, release scope, target sites/workloads, policy digest, validity interval, sequence, canary stage, rollback reference and revocation endpoint/reference.

**Trust and policy.** SYS-PLT-004 approves and signs release; SYS-PLT-002 verifies workload/device identity and signing trust; SYS-PLT-003 validates purpose/classification and policy; SYS-PLT-006/Edge execute only approved release instructions. No local promotion or site-local lease extension.

**Failure and recovery.** Invalid digest/signature, revoked model/policy, wrong site, unsupported runtime, stale sequence or expired lease => reject/HOLD/quarantine. Rollback only to an approved signed non-revoked release. Partial rollout remains staged/HOLD until an accountable operator resolves it.

**Verification.** Test signature/digest tampering, target allow-list, stale release, anti-rollback, revocation, runtime mismatch, canary failure, operator override denial, offline lease expiry and authorized rollback.

**Open decisions.** Release manifest schema, registry/artifact distribution, runtime compatibility matrix, canary criteria, rollout state model, site eligibility and staged deployment transport.

### SYS-IF-015 — Model runtime health and drift telemetry

**Boundary.** SYS-PLT-006 central runtime and SYS-EDG-002 site runtime → SYS-PLT-004 MLG-C10 and SYS-PLT-006 operations.

**Purpose and exchange.** Send model/release version, runtime/site identity, aggregate quality/calibration/drift/resource metrics, data freshness, canary status, telemetry completeness and incident references. Raw sensitive prompts or payloads are excluded by default.

**Contract.** Telemetry record binds model/release digest, runtime identity, site/environment, metric definition/version/unit, sample window, baseline reference, data freshness, quality/calibration/drift values, resource signals, completeness flag, timestamp and incident correlation. Missing observations must be represented explicitly.

**Trust and policy.** Attested workload identity through SYS-PLT-002; purpose/classification/minimization through SYS-PLT-003. MLG-C10 may recommend HOLD/quarantine/review or retirement. It cannot approve/promote models or broaden policy. SYS-PLT-006 owns runtime observability.

**Failure and recovery.** Telemetry loss, invalid correlation, stale sample or data-quality failure => health UNKNOWN and HOLD/review as policy dictates; never healthy by default. Buffer/retry within approved quota/retention; no raw payload fallback to “improve observability”.

**Verification.** Test spoofed runtime identity, missing telemetry, stale sample, metric drift, baseline mismatch, raw prompt leakage, Edge disconnect, queue quota, retention expiry and automated HOLD without automatic promotion.

**Open decisions.** Metric catalogue, drift thresholds, sample windows, telemetry transport/backend, Edge buffering limit, alert policy and model-risk owner.

## 3. Interface-level completion matrix

| Interface | Logical draft | Schema/contract approved | Protocol selected | Provider/consumer approved | Verification executed |
|---|---|---|---|---|---|
| SYS-IF-001…015 | 15/15 | 0/15 evidenced | 0/15 | 0/15 evidenced | 0/15 evidenced |

The matrix is deliberately conservative: the source register contains logical records, not signed contract approvals. Any later evidence must reference a specific schema/API/event version, system owner decision and CI/test run.

## 4. Required artifacts before interface design acceptance

For each interface, the accountable owner must attach:
1. exact schema/contract path, version and compatibility policy;
2. producer/consumer component IDs and bounded-context owner;
3. identity, authorization, purpose and classification decision;
4. protocol/transport ADR and threat-boundary review;
5. timeout/retry/idempotency/order/replay/dead-letter behavior;
6. capacity/freshness/availability targets with measurement plan;
7. provider/consumer contract tests and negative security/privacy tests;
8. operational owner, runbook, recovery objective and evidence retention.

## 5. Acceptance gates

- **ICD-DRAFT:** content and boundaries described; schema/protocol may be TBD.
- **ICD-REVIEWED:** system/interface owners, security/privacy and V&V review recorded.
- **ICD-APPROVED:** owner decisions, contract, protocol ADR, threats and test plan accepted.
- **ICD-IMPLEMENTED:** actual provider/consumer code and deployment artifacts reference the approved contract.
- **ICD-VERIFIED:** contract/integration/security tests pass against an identified build and environment.

No interface may skip a gate. The 15 source register rows remain `LOGICAL_ONLY_NOT_DESIGNED` until the owners approve the register status transition; this document is a design draft, not that transition.
