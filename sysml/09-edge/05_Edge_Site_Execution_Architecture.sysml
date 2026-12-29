package KAFIL_Edge_Site_Execution_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_EDG_002.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Edge_Site_Component;
    part def SITE_C01 :> KAFIL_Edge_Site_Component; // Hardware Root of Trust and Boot Evidence Adapter
    part def SITE_C02 :> KAFIL_Edge_Site_Component; // Hardened Host and Workload Supervisor
    part def SITE_C03 :> KAFIL_Edge_Site_Component; // Approved Local Source Gateway
    part def SITE_C04 :> KAFIL_Edge_Site_Component; // Schema Integrity and Provenance Validator
    part def SITE_C05 :> KAFIL_Edge_Site_Component; // Minimization and Aggregate Processing
    part def SITE_C06 :> KAFIL_Edge_Site_Component; // Encrypted Local Data Store
    part def SITE_C07 :> KAFIL_Edge_Site_Component; // Durable Store and Forward Queue
    part def SITE_C08 :> KAFIL_Edge_Site_Component; // Approved Model Inference Runtime
    part def SITE_C09 :> KAFIL_Edge_Site_Component; // Local Policy and Release Verifier
    part def SITE_C10 :> KAFIL_Edge_Site_Component; // Secure Synchronization Client
    part def SITE_C11 :> KAFIL_Edge_Site_Component; // Local Observability and Audit Buffer
    part def SITE_C12 :> KAFIL_Edge_Site_Component; // Update Recovery and Safe-Degraded Controller

    part def KAFIL_SYS_EDG_002_Internal_Architecture :> KAFIL_SYS_EDG_002 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port bootAttestationIn : KAFIL_EvidenceInputPort;
        port signedHostBaselineIn : KAFIL_DataProductInputPort;
        port approvedLocalSourceIn : KAFIL_DataProductInputPort;
        port sourceAuthorizationIn : KAFIL_SourceAuthorizationEvidenceConsumerPort;
        port policyObligationsIn : KAFIL_DataProductInputPort;
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port signedSiteControlIn : KAFIL_DataProductInputPort;
        port syncReceiptIn : KAFIL_DataProductInputPort;
        port syncBatchOut : KAFIL_DataProductOutputPort;
        port minimizedLocalProductOut : KAFIL_DataProductOutputPort;
        port inferenceResultOut : KAFIL_DataProductOutputPort;
        port nodeStatusOut : KAFIL_OperationalTelemetryPublisherPort;
        port safeStateReceiptOut : KAFIL_EvidenceOutputPort;
        port identityApiRequired : ~KAFIL_SynchronousApiPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        part site_c01 : SITE_C01;
        part site_c02 : SITE_C02;
        part site_c03 : SITE_C03;
        part site_c04 : SITE_C04;
        part site_c05 : SITE_C05;
        part site_c06 : SITE_C06;
        part site_c07 : SITE_C07;
        part site_c08 : SITE_C08;
        part site_c09 : SITE_C09;
        part site_c10 : SITE_C10;
        part site_c11 : SITE_C11;
        part site_c12 : SITE_C12;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}
