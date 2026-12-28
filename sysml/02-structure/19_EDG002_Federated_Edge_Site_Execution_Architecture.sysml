package KAFIL_Federated_Edge_Site_Execution_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Edge_Intelligence_Architecture::*;
    public import KAFIL_Edge_Site_Qualification::*;
    public import KAFIL_Edge_Technology_Architecture::*;
    public import KAFIL_AI_Model_Lifecycle_Contracts::*;
    public import KAFIL_Identity_Governance_Contracts::*;
    public import KAFIL_Data_Contracts::*;

    // Federated site data plane. It cannot broaden central authority.

    part def KAFIL_ESE_Component;
    part def KAFIL_ESE_HardwareRootOfTrust :> KAFIL_ESE_Component;
    part def KAFIL_ESE_HostRuntimeIsolation :> KAFIL_ESE_Component;
    part def KAFIL_ESE_ApprovedSourceGateway :> KAFIL_ESE_Component;
    part def KAFIL_ESE_DataMinimizationQualityGate :> KAFIL_ESE_Component;
    part def KAFIL_ESE_BoundedAggregatePreprocessor :> KAFIL_ESE_Component;
    part def KAFIL_ESE_AdvisoryLocalModelRuntime :> KAFIL_ESE_Component;
    part def KAFIL_ESE_EncryptedBoundedStore :> KAFIL_ESE_Component;
    part def KAFIL_ESE_ReplaySafeSyncAgent :> KAFIL_ESE_Component;
    part def KAFIL_ESE_LocalPolicyEnforcementPoint :> KAFIL_ESE_Component;
    part def KAFIL_ESE_LocalObservabilityUpdateRecovery :> KAFIL_ESE_Component;

    part def KAFIL_SYS_EDG_002_Logical_Design :> KAFIL_SYS_EDG_002 {
        part rootOfTrust : KAFIL_ESE_HardwareRootOfTrust;
        part hostRuntime : KAFIL_ESE_HostRuntimeIsolation;
        part sourceGateway : KAFIL_ESE_ApprovedSourceGateway;
        part minimizationGate : KAFIL_ESE_DataMinimizationQualityGate;
        part aggregateProcessor : KAFIL_ESE_BoundedAggregatePreprocessor;
        part advisoryModelRuntime : KAFIL_ESE_AdvisoryLocalModelRuntime;
        part encryptedStore : KAFIL_ESE_EncryptedBoundedStore;
        part synchronizationAgent : KAFIL_ESE_ReplaySafeSyncAgent;
        part localPep : KAFIL_ESE_LocalPolicyEnforcementPoint;
        part updateRecovery : KAFIL_ESE_LocalObservabilityUpdateRecovery;
    }

    // No policy authoring, lease extension, model promotion, personal profiling or action authority.
    // Expired lease or uncertain trust/time => HOLD or approved safe degraded mode.
}
