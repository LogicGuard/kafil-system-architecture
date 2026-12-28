package KAFIL_Edge_Technology_Architecture {
    public import KAFIL_Edge_Intelligence_Architecture::*;
    public import KAFIL_Edge_Site_Qualification::*;

    // PROPOSED technology reference for KAFIL-SYS-EDG-002.
    // Candidate technologies are not selected and this package is not parser validated.
    // A site-qualified technology decision must reference workload, hardware, security and V&V evidence.

    part def KAFIL_Edge_Hardware_Trust_Stack;
    part def KAFIL_Edge_Host_OS_And_Runtime;
    part def KAFIL_Edge_Workload_Isolation;
    part def KAFIL_Edge_Local_Data_Plane;
    part def KAFIL_Edge_Model_Runtime;
    part def KAFIL_Edge_Network_And_Federation;
    part def KAFIL_Edge_Supply_Chain_And_Lifecycle;
    part def KAFIL_Edge_Observability_And_Operations;

    // This is a composite technology view, not a specialization of an undefined site-execution classifier.
    part def KAFIL_Edge_Technology_Architecture {
        part hardwareTrust : KAFIL_Edge_Hardware_Trust_Stack;
        part hostPlatform : KAFIL_Edge_Host_OS_And_Runtime;
        part workloadIsolation : KAFIL_Edge_Workload_Isolation;
        part localDataPlane : KAFIL_Edge_Local_Data_Plane;
        part modelRuntime : KAFIL_Edge_Model_Runtime;
        part networkFederation : KAFIL_Edge_Network_And_Federation;
        part supplyChainLifecycle : KAFIL_Edge_Supply_Chain_And_Lifecycle;
        part observabilityOperations : KAFIL_Edge_Observability_And_Operations;
    }

    // Technology candidate register is the controlled trade study input.
    // Device/OS/runtime/store/broker/model engine/network/key products remain NOT_SELECTED.
    // Central authority owns device trust decisions, policy/model approval and release signatures.
    // Offline behavior is bounded by the signed lease; no local lease extension.
    // Inference output remains advisoryOnly=true, consequentialDecisionAllowed=false,
    // humanReviewRequired=true.
    // Static repository checks do not replace SysML v2 parser validation or site qualification.
}
