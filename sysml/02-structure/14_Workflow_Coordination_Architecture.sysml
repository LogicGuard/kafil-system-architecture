package KAFIL_Workflow_Coordination_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_DOM_007.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Workflow_Component;
    part def OPS_C01 :> KAFIL_Workflow_Component; // Workflow Definition and Version Registry
    part def OPS_C02 :> KAFIL_Workflow_Component; // Work Item and Human Review Router
    part def OPS_C03 :> KAFIL_Workflow_Component; // Authority and Approval Handoff Adapter
    part def OPS_C04 :> KAFIL_Workflow_Component; // Safety Governance and Service Alert Lifecycle
    part def OPS_C05 :> KAFIL_Workflow_Component; // Incident Coordination and Recovery Tracking
    part def OPS_C06 :> KAFIL_Workflow_Component; // Authorized Defensive Exercise Boundary Manager
    part def OPS_C07 :> KAFIL_Workflow_Component; // After-Action Review and Remediation Tracker
    part def OPS_C08 :> KAFIL_Workflow_Component; // Workflow State and Audit Publisher

    part def KAFIL_SYS_DOM_007_Internal_Architecture :> KAFIL_SYS_DOM_007 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port workflowContextIn : KAFIL_DataProductInputPort;
        port identityApiRequired : ~KAFIL_SynchronousApiPort;
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port workflowApiProvided : KAFIL_SynchronousApiPort;
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        part ops_c01 : OPS_C01;
        part ops_c02 : OPS_C02;
        part ops_c03 : OPS_C03;
        part ops_c04 : OPS_C04;
        part ops_c05 : OPS_C05;
        part ops_c06 : OPS_C06;
        part ops_c07 : OPS_C07;
        part ops_c08 : OPS_C08;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}

