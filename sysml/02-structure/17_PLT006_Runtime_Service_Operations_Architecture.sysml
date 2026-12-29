package KAFIL_Runtime_Service_Operations_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Deployment_Architecture::*;
    public import KAFIL_Identity_Governance_Contracts::*;
    public import KAFIL_AI_Model_Lifecycle_Contracts::*;

    // On-prem runtime/operations architecture; no vendor or hardware selection.

    part def KAFIL_RTO_Component;
    part def KAFIL_RTO_WorkloadOrchestrator :> KAFIL_RTO_Component;
    part def KAFIL_RTO_ConfigurationSecretsAdapter :> KAFIL_RTO_Component;
    part def KAFIL_RTO_BuildReleaseAttestation :> KAFIL_RTO_Component;
    part def KAFIL_RTO_ObservabilityAuditPipeline :> KAFIL_RTO_Component;
    part def KAFIL_RTO_ServiceHealthSLOEvidence :> KAFIL_RTO_Component;
    part def KAFIL_RTO_IncidentProblemManagement :> KAFIL_RTO_Component;
    part def KAFIL_RTO_BackupRestoreDR :> KAFIL_RTO_Component;
    part def KAFIL_RTO_CapacityResilienceQualification :> KAFIL_RTO_Component;

    part def KAFIL_SYS_PLT_006_Logical_Design :> KAFIL_SYS_PLT_006 {
        part workloadOrchestrator : KAFIL_RTO_WorkloadOrchestrator;
        part configurationSecrets : KAFIL_RTO_ConfigurationSecretsAdapter;
        part releaseAttestation : KAFIL_RTO_BuildReleaseAttestation;
        part observabilityAudit : KAFIL_RTO_ObservabilityAuditPipeline;
        part serviceHealth : KAFIL_RTO_ServiceHealthSLOEvidence;
        part incidentManagement : KAFIL_RTO_IncidentProblemManagement;
        part backupRestore : KAFIL_RTO_BackupRestoreDR;
        part capacityQualification : KAFIL_RTO_CapacityResilienceQualification;
    }

    // Only signed and policy-approved workloads may run.
    // SLO/RTO/RPO remain unmeasured until environment-specific evidence exists.
}
