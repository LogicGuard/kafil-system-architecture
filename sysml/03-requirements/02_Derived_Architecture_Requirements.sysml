package KAFIL_Derived_Architecture_Requirements {
    public import KAFIL_Functional_Architecture::*;

    // ENGINEERING_DERIVED requirements. These do not replace source requirement IDs.
    requirement def <'KAFIL-DREQ-DEP-001'> EnvironmentIsolation {
        doc /* Production and non-production environments shall use separate identity clients,
           secrets, network boundaries and data stores or independently enforced isolation controls. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-002'> ControlledExternalConnectivity {
        doc /* External ingress and egress shall traverse approved gateways or relays;
           data-plane endpoints shall not be directly exposed to untrusted external networks. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-003'> WorkloadResourceAndOwnershipDeclaration {
        doc /* Every production workload shall declare owner, runtime class, resource requests/limits,
           isolation policy and scaling boundary. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-004'> ImmutableArtifactPromotion {
        doc /* Production shall promote the same immutable signed artifact digest that passed
           build, security, integration and staging gates. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-005'> RecoveryEvidence {
        doc /* Each critical data store and service shall have an approved backup, restore and
           recovery procedure with recorded restore-test evidence. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-006'> NPlusOneCapacityEvidence {
        doc /* Critical workload pools shall demonstrate surviving capacity for the declared
           failure unit and approved degraded-service workload. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-001'> ContextWriteOwnership {
        doc /* Each bounded context shall be the sole authoritative writer for its aggregate roots;
           cross-context mutation shall occur only through owner-controlled commands. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-002'> DataProductGovernanceMetadata {
        doc /* Every published data product shall declare owner, context, schema version,
           classification, purpose, lineage, quality, freshness and retention metadata. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-003'> DomainEventEnvelopeCompleteness {
        doc /* Every domain event shall include event identity/type, schema version, producer,
           correlation, timestamps, classification and purpose. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-004'> IdempotentEventConsumption {
        doc /* At-least-once event consumers shall be idempotent and use correlation/causation
           references to support replay and reconciliation. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-005'> GovernedProjectionLifecycle {
        doc /* Derived graph, vector, search and cache projections shall retain source version
           and lineage and support governed rebuild and deletion propagation. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-006'> ExplicitTemporalSemantics {
        doc /* Time-dependent records shall distinguish valid time, transaction time,
           source observation time and platform processing/publication time. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-001'> FailClosedPolicyDependency {
        doc /* Protected workflow transitions shall fail closed when identity, authorization
           or policy validation is unavailable or inconclusive. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-002'> HumanOnlyHoldResumeAndTerminalStop {
        doc /* HOLD resumes only after separate human authentication, delegated authority,
           cleared hold condition and fresh policy evaluation; STOPPED is terminal. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-AI-001'> GovernedModelRelease {
        doc /* A model version shall not be promoted without a model card, data lineage,
           evaluation evidence, privacy/security review and human approval. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-OPS-001'> ProductionServiceReadiness {
        doc /* A service shall not enter production until ownership, on-call route, runbook,
           SLI/SLO profile, recovery profile and audit requirements are approved. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-001'> IDT_001 {
        doc /* All human identities used by KAFIL shall be federated from an approved enterprise identity provider; KAFIL shall not independently perform human identity proofing or become the authoritative employment/contractor identity source. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-002'> IDT_002 {
        doc /* Federated authentication assertions shall validate issuer, audience, signature, nonce/state, expiry, authentication time and required assurance before a KAFIL session is established. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-003'> IDT_003 {
        doc /* Human browser authentication shall use an approved secure federation flow with PKCE, audience-bound access credentials, session expiry and revocation; exact token/session lifetimes shall be measured and approved before release. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-004'> IDT_004 {
        doc /* An identity token shall not be accepted as a resource API authorization token; API access requires a separately validated access credential bound to the target resource and audience. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-005'> IDT_005 {
        doc /* On-prem service and workload identities shall be cryptographically bound to approved workload registration and attestation, use short-lived credentials and mutual authentication, and prohibit static shared secrets as the sole workload identity. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-006'> IDT_006 {
        doc /* Network location, IP address, DNS name or payload-supplied identity shall not be sufficient to authenticate a user, service, workload or device. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-007'> IDT_007 {
        doc /* Every protected authorization request shall bind an authenticated principal and actor/delegation context to a requested action, resource scope, environment, processing purpose, legal-authority reference and current classification marking. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-008'> IDT_008 {
        doc /* A protected request shall be denied or held when a required identity, authority, attribute, purpose, classification, signed policy or enforcement obligation is missing, stale, contradictory, expired or unverifiable. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-009'> IDT_009 {
        doc /* Every authorization decision shall include a unique decision reference, exact policy bundle version and digest, permit/deny/hold outcome, validity, reason codes and mandatory obligations; a PEP shall deny or hold if it cannot enforce any obligation. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-010'> IDT_010 {
        doc /* Authorization shall be enforced at API, service, database, event publish/subscribe/replay, data-product read/export and Edge synchronization boundaries, with markings and obligations propagated to derived products and downstream exports. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-011'> IDT_011 {
        doc /* Principal, session, workload and device suspension/revocation shall be propagated to enforcement points; cached authority shall be bounded by the shortest credential, policy, purpose and attribute validity window. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-IDT-012'> IDT_012 {
        doc /* An Edge node identity shall be centrally enrolled, bound to an approved site and attestation profile, and constrained by a signed time-bounded trust/policy lease; offline operation shall not expand authority and expiry shall cause HOLD or approved safe degraded mode. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-001'> GOV_001 {
        doc /* SYS-PLT-003 shall own the authoritative governance policy catalogue and immutable PolicyBundle lifecycle; OPS-02 and other PDP/PEP components shall consume and evaluate signed versions but shall not author, sign, broaden or revoke policy content. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-002'> GOV_002 {
        doc /* A policy bundle shall move through DRAFT, OWNER_REVIEW, PRIVACY_SECURITY_REVIEW, APPROVED, SIGNED and PUBLISHED states; suspension/revocation/retirement shall be explicit, and published versions shall be immutable. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-003'> GOV_003 {
        doc /* High-impact policy publication and changes shall require independent human approvals bound to the exact content digest; requester, author, approver and signer separation-of-duties rules shall be enforced. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-004'> GOV_004 {
        doc /* Every data-processing purpose shall identify an accountable owner, precise purpose statement, source/product scope, permitted operations, approved consumers, jurisdiction/authority references and validity period; generic blanket analytics purposes shall not authorize processing. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-005'> GOV_005 {
        doc /* Data classification shall use an approved versioned taxonomy with sensitivity and orthogonal handling markers; unknown or conflicting classification shall not be interpreted as public and shall cause HOLD/DENY for protected processing and export. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-006'> GOV_006 {
        doc /* Every production data product shall declare accountable owner, schema/version, provenance/lineage, processing purpose, classification/handling marks, approved consumer scope, quality/freshness and retention/disposition references. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-007'> GOV_007 {
        doc /* Object, relationship and property-level restrictions shall be enforced at read time and propagated through transformations, derived products, search/index/cache, export, event replay and Edge replication; read-time filtering alone shall not authorize downstream release. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-008'> GOV_008 {
        doc /* New or materially changed processing shall undergo a documented necessity, proportionality, data-minimization and privacy-impact review where required; aggregation thresholds and re-identification risk shall be explicit for aggregate products. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-009'> GOV_009 {
        doc /* Every record class and data product shall reference an approved retention policy and disposition rule; an active legal hold shall block destructive disposition without granting additional read or export permission. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-010'> GOV_010 {
        doc /* Deletion or restriction decisions shall propagate to derived products, indexes, caches, exports and Edge replicas through lineage; each disposition shall retain a verifiable evidence reference or documented permitted alternative. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-011'> GOV_011 {
        doc /* A risk exception shall be bound to an accountable owner, exact scope, compensating controls, expiry and review date; it shall not waive law, source-contract restrictions, legal holds, restricted module gates or non-overridable safety controls. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-012'> GOV_012 {
        doc /* Every mapped security, privacy and AI governance control shall identify an owner, test method, evidence reference, version, reviewer, result and residual gap; missing or stale evidence shall remain NOT_VERIFIED and shall not be presented as compliance. */
        subject platform : KAFIL_Platform;
    }
}
