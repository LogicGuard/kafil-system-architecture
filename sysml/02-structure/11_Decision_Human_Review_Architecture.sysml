package KAFIL_Decision_Human_Review_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_DOM_004.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Decision_Component;
    part def DEC_C01 :> KAFIL_Decision_Component; // Decision Case Intake and Scope Gate
    part def DEC_C02 :> KAFIL_Decision_Component; // Objective Criteria and Constraint Registry
    part def DEC_C03 :> KAFIL_Decision_Component; // Option Set and Alternative Registry
    part def DEC_C04 :> KAFIL_Decision_Component; // Multi-Criteria Evaluation Engine
    part def DEC_C05 :> KAFIL_Decision_Component; // Sensitivity and Uncertainty Analyzer
    part def DEC_C06 :> KAFIL_Decision_Component; // Evidence and Explanation Binder
    part def DEC_C07 :> KAFIL_Decision_Component; // Human Review and Approval Workflow
    part def DEC_C08 :> KAFIL_Decision_Component; // Decision Record and Audit Publisher

    part def KAFIL_SYS_DOM_004_Internal_Architecture :> KAFIL_SYS_DOM_004 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port evidenceIn : KAFIL_EvidenceInputPort;
        port analyticalProductIn : KAFIL_DataProductInputPort;
        port identityApiRequired : ~KAFIL_SynchronousApiPort;
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port workflowApiRequired : ~KAFIL_SynchronousApiPort;
        port decisionProductOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        part dec_c01 : DEC_C01;
        part dec_c02 : DEC_C02;
        part dec_c03 : DEC_C03;
        part dec_c04 : DEC_C04;
        part dec_c05 : DEC_C05;
        part dec_c06 : DEC_C06;
        part dec_c07 : DEC_C07;
        part dec_c08 : DEC_C08;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}

