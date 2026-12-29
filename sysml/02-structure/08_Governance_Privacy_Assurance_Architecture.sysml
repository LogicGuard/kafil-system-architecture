package KAFIL_Governance_Privacy_Assurance_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Identity_Governance_Contracts::*;

    // PROPOSED logical internal decomposition of SYS-PLT-003.
    // Accountable organizational humans retain legal, privacy, security and risk authority.

    part def KAFIL_GOV_Component;
    part def KAFIL_GOV_C01 :> KAFIL_GOV_Component; // Accountable Authority & Delegation Registry
    part def KAFIL_GOV_C02 :> KAFIL_GOV_Component; // Policy & Control Catalogue
    part def KAFIL_GOV_C03 :> KAFIL_GOV_Component; // Processing Purpose & Legal-Basis Registry
    part def KAFIL_GOV_C04 :> KAFIL_GOV_Component; // Data Classification & Handling Marking Registry
    part def KAFIL_GOV_C05 :> KAFIL_GOV_Component; // Privacy Impact & Minimization Review
    part def KAFIL_GOV_C06 :> KAFIL_GOV_Component; // Retention, Deletion & Legal-Hold Governance
    part def KAFIL_GOV_C07 :> KAFIL_GOV_Component; // Human Authority & Separation-of-Duties Workflow
    part def KAFIL_GOV_C08 :> KAFIL_GOV_Component; // Risk, Exception & Residual-Risk Register
    part def KAFIL_GOV_C09 :> KAFIL_GOV_Component; // Control Assurance & Evidence Mapper
    part def KAFIL_GOV_C10 :> KAFIL_GOV_Component; // Signed Policy Release & Distribution

    part def KAFIL_SYS_PLT_003_Internal_Architecture :> KAFIL_SYS_PLT_003 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port authorityRegistryApiProvided : KAFIL_SynchronousApiPort;
        port policyDecisionApiProvided : KAFIL_SynchronousApiPort;
        port purposeClassificationApiProvided : KAFIL_SynchronousApiPort;
        port retentionDecisionApiProvided : KAFIL_SynchronousApiPort;
        port policyBundleOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part authorityDelegation : KAFIL_GOV_C01;
        part policyCatalogue : KAFIL_GOV_C02;
        part purposeRegistry : KAFIL_GOV_C03;
        part classificationRegistry : KAFIL_GOV_C04;
        part privacyReview : KAFIL_GOV_C05;
        part retentionGovernance : KAFIL_GOV_C06;
        part humanApprovalWorkflow : KAFIL_GOV_C07;
        part riskExceptionRegister : KAFIL_GOV_C08;
        part controlAssurance : KAFIL_GOV_C09;
        part signedPolicyRelease : KAFIL_GOV_C10;
    }

    // Human authorities approve; GOV-C10 packages and publishes the exact approved digest.
    // Private signing keys remain in the central PKI/HSM boundary integrated by SYS-PLT-002.
    // PolicyBundle is a central governance product, not an OPS-02 aggregate.
    // Classification and purpose markings propagate through object, property, event, export and derived-product paths.
    // Legal hold blocks destructive disposition; it does not grant read or export permission.
    // SYS-PLT-006 operates the audit/telemetry pipeline; SYS-PLT-003 defines audit policy and evidence requirements.
}

