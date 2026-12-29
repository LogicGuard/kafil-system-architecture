package KAFIL_Knowledge_Analytical_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_DOM_003.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Knowledge_Component;
    part def KNW_C01 :> KAFIL_Knowledge_Component; // Governed Evidence Intake and Scope Validator
    part def KNW_C02 :> KAFIL_Knowledge_Component; // Hypothesis and Claim Registry
    part def KNW_C03 :> KAFIL_Knowledge_Component; // Analytical Method and Assumption Catalogue
    part def KNW_C04 :> KAFIL_Knowledge_Component; // Causal Analysis and Confounder Assessment
    part def KNW_C05 :> KAFIL_Knowledge_Component; // Temporal and Aggregate Trend Analytics
    part def KNW_C06 :> KAFIL_Knowledge_Component; // Economic and Infrastructure Resilience Analytics
    part def KNW_C07 :> KAFIL_Knowledge_Component; // Explanation and Uncertainty Composer
    part def KNW_C08 :> KAFIL_Knowledge_Component; // Analytical Product Publisher and Lineage Adapter
    part def KNW_C09 :> KAFIL_Knowledge_Component; // Research Reproducibility Workspace

    part def KAFIL_SYS_DOM_003_Internal_Architecture :> KAFIL_SYS_DOM_003 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port evidenceIn : KAFIL_EvidenceInputPort;
        port modelApiRequired : ~KAFIL_SynchronousApiPort;
        port dataProductOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part knw_c01 : KNW_C01;
        part knw_c02 : KNW_C02;
        part knw_c03 : KNW_C03;
        part knw_c04 : KNW_C04;
        part knw_c05 : KNW_C05;
        part knw_c06 : KNW_C06;
        part knw_c07 : KNW_C07;
        part knw_c08 : KNW_C08;
        part knw_c09 : KNW_C09;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}

