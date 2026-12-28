package KAFIL_Central_Edge_Fleet_Release_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Edge_Intelligence_Architecture::*;
    public import KAFIL_Edge_Site_Qualification::*;
    public import KAFIL_Identity_Governance_Contracts::*;
    public import KAFIL_AI_Model_Lifecycle_Contracts::*;

    // Central Edge control plane; policy/model authority remains in SYS-PLT-003/004.

    part def KAFIL_ECF_Component;
    part def KAFIL_ECF_FleetSiteInventory :> KAFIL_ECF_Component;
    part def KAFIL_ECF_NodeEnrollmentLifecycle :> KAFIL_ECF_Component;
    part def KAFIL_ECF_AttestationEvidenceGateway :> KAFIL_ECF_Component;
    part def KAFIL_ECF_PolicyConfigurationDistribution :> KAFIL_ECF_Component;
    part def KAFIL_ECF_ModelWorkloadReleaseOrchestrator :> KAFIL_ECF_Component;
    part def KAFIL_ECF_SynchronizationGateway :> KAFIL_ECF_Component;
    part def KAFIL_ECF_FleetTelemetryCollector :> KAFIL_ECF_Component;
    part def KAFIL_ECF_QuarantineRecoveryCoordinator :> KAFIL_ECF_Component;

    part def KAFIL_SYS_EDG_001_Logical_Design :> KAFIL_SYS_EDG_001 {
        part fleetInventory : KAFIL_ECF_FleetSiteInventory;
        part nodeLifecycle : KAFIL_ECF_NodeEnrollmentLifecycle;
        part attestationGateway : KAFIL_ECF_AttestationEvidenceGateway;
        part policyDistribution : KAFIL_ECF_PolicyConfigurationDistribution;
        part releaseOrchestrator : KAFIL_ECF_ModelWorkloadReleaseOrchestrator;
        part synchronizationGateway : KAFIL_ECF_SynchronizationGateway;
        part fleetTelemetry : KAFIL_ECF_FleetTelemetryCollector;
        part quarantineCoordinator : KAFIL_ECF_QuarantineRecoveryCoordinator;
    }

    // The central system distributes approved policy and model artifacts; it does not author them.
    // Quarantine release requires independent human authority and renewed attestation.
}
