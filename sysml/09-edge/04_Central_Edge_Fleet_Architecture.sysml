package KAFIL_Central_Edge_Fleet_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_EDG_001.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Fleet_Component;
    part def FLE_C01 :> KAFIL_Fleet_Component; // Fleet and Site Inventory Registry
    part def FLE_C02 :> KAFIL_Fleet_Component; // Node Enrollment and Attestation Verifier
    part def FLE_C03 :> KAFIL_Fleet_Component; // Site Qualification and Acceptance Manager
    part def FLE_C04 :> KAFIL_Fleet_Component; // Site Profile and Policy Distribution
    part def FLE_C05 :> KAFIL_Fleet_Component; // Workload Release Orchestrator
    part def FLE_C06 :> KAFIL_Fleet_Component; // Model Release and Runtime Compatibility Coordinator
    part def FLE_C07 :> KAFIL_Fleet_Component; // Central Synchronization Gateway
    part def FLE_C08 :> KAFIL_Fleet_Component; // Fleet Telemetry and Health Aggregator
    part def FLE_C09 :> KAFIL_Fleet_Component; // Quarantine Revocation and Rejoin Controller
    part def FLE_C10 :> KAFIL_Fleet_Component; // Fleet Lifecycle Audit and Evidence

    part def KAFIL_SYS_EDG_001_Internal_Architecture :> KAFIL_SYS_EDG_001 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port siteEnrollmentApi : KAFIL_SynchronousApiPort;
        port attestationEvidenceIn : KAFIL_EvidenceInputPort;
        port siteQualificationIn : KAFIL_DataProductInputPort;
        port policyScopeIn : KAFIL_DataProductInputPort;
        port workloadReleaseIn : KAFIL_DataProductInputPort;
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port syncBatchIn : KAFIL_DataProductInputPort;
        port fleetHealthOut : KAFIL_OperationalTelemetryPublisherPort;
        port nodeControlOut : KAFIL_DataProductOutputPort;
        port authorizationApiRequired : ~KAFIL_SynchronousApiPort;
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part fle_c01 : FLE_C01;
        part fle_c02 : FLE_C02;
        part fle_c03 : FLE_C03;
        part fle_c04 : FLE_C04;
        part fle_c05 : FLE_C05;
        part fle_c06 : FLE_C06;
        part fle_c07 : FLE_C07;
        part fle_c08 : FLE_C08;
        part fle_c09 : FLE_C09;
        part fle_c10 : FLE_C10;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}
