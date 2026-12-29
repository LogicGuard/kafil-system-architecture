package KAFIL_Integration_API_Mediation_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_PLT_005.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Integration_Component;
    part def INT_C01 :> KAFIL_Integration_Component; // Integration Catalogue and Contract Registry Adapter
    part def INT_C02 :> KAFIL_Integration_Component; // API Mediation and Routing Gateway
    part def INT_C03 :> KAFIL_Integration_Component; // Approved Connector Adapter Runtime
    part def INT_C04 :> KAFIL_Integration_Component; // Schema and Contract Validation
    part def INT_C05 :> KAFIL_Integration_Component; // Ingress Authentication and Threat Filtering
    part def INT_C06 :> KAFIL_Integration_Component; // Egress Policy and Data Release Gate
    part def INT_C07 :> KAFIL_Integration_Component; // Rate Quota and Backpressure Controller
    part def INT_C08 :> KAFIL_Integration_Component; // Integration Observability Adapter
    part def INT_C09 :> KAFIL_Integration_Component; // Version and Compatibility Router

    part def KAFIL_SYS_PLT_005_Internal_Architecture :> KAFIL_SYS_PLT_005 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port registrationApi : KAFIL_SynchronousApiPort;
        port connectorExecutionIn : KAFIL_DataProductInputPort;
        port contractVersionIn : KAFIL_DataProductInputPort;
        port sourceAuthorizationIn : KAFIL_SourceAuthorizationEvidenceConsumerPort;
        port identityApiRequired : ~KAFIL_SynchronousApiPort;
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port approvedTransferOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        part int_c01 : INT_C01;
        part int_c02 : INT_C02;
        part int_c03 : INT_C03;
        part int_c04 : INT_C04;
        part int_c05 : INT_C05;
        part int_c06 : INT_C06;
        part int_c07 : INT_C07;
        part int_c08 : INT_C08;
        part int_c09 : INT_C09;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}
