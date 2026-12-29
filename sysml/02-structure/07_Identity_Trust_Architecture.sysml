package KAFIL_Identity_Trust_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Identity_Governance_Contracts::*;

    // PROPOSED logical internal decomposition of SYS-PLT-002.
    // No identity provider, PDP product, workload issuer, HSM or runtime is selected.
    // Authentication, authorization, policy authoring and enforcement are distinct roles.

    part def KAFIL_IDT_Component;
    part def KAFIL_IDT_C01 :> KAFIL_IDT_Component; // Human Identity Federation Adapter
    part def KAFIL_IDT_C02 :> KAFIL_IDT_Component; // Identity Lifecycle & Provisioning
    part def KAFIL_IDT_C03 :> KAFIL_IDT_Component; // Human Authentication & Session Assurance
    part def KAFIL_IDT_C04 :> KAFIL_IDT_Component; // Workload Identity Authority Integration
    part def KAFIL_IDT_C05 :> KAFIL_IDT_Component; // Device & Edge Attestation / Posture
    part def KAFIL_IDT_C06 :> KAFIL_IDT_Component; // Attribute & Entitlement Resolver
    part def KAFIL_IDT_C07 :> KAFIL_IDT_Component; // Authorization Context Resolver
    part def KAFIL_IDT_C08 :> KAFIL_IDT_Component; // Central Authorization Decision Point
    part def KAFIL_IDT_C09 :> KAFIL_IDT_Component; // Credential, Certificate & Key Lifecycle Adapter
    part def KAFIL_IDT_C10 :> KAFIL_IDT_Component; // Trust State, Revocation & Audit Adapter

    part def KAFIL_SYS_PLT_002_Internal_Architecture :> KAFIL_SYS_PLT_002 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port identityFederationApiRequired : ~KAFIL_SynchronousApiPort;
        port identityApiProvided : KAFIL_SynchronousApiPort;
        port authorizationApiProvided : KAFIL_SynchronousApiPort;
        port credentialLifecycleApiRequired : ~KAFIL_SynchronousApiPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part humanFederation : KAFIL_IDT_C01;
        part lifecycleProvisioning : KAFIL_IDT_C02;
        part humanSessionAssurance : KAFIL_IDT_C03;
        part workloadIdentity : KAFIL_IDT_C04;
        part deviceAttestation : KAFIL_IDT_C05;
        part attributeResolver : KAFIL_IDT_C06;
        part authorizationContext : KAFIL_IDT_C07;
        part policyDecisionPoint : KAFIL_IDT_C08;
        part credentialKeyAdapter : KAFIL_IDT_C09;
        part trustRevocationAdapter : KAFIL_IDT_C10;
    }

    // Human identity proofing is delegated to the enterprise IdP.
    // Workload identity uses short-lived cryptographic credentials and attestation.
    // PDP evaluates signed policies from SYS-PLT-003; it never authors or signs them.
    // PEPs enforce decisions and all obligations at APIs, services, F0, data products and Edge.
    // Missing/stale identity, purpose, classification, policy or obligation => DENY/HOLD.
    // The logical decision does not imply a deployed PDP, IdP or service mesh.
}

