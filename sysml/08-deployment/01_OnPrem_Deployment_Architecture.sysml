package KAFIL_Deployment_Architecture {
    private import ScalarValues::String;
    public import KAFIL_Application_Architecture::*;

    // Logical deployment model. Hardware vendors, node counts and products are not selected.
    part def KAFIL_DeploymentZone;
    part def ExternalIntegrationZone :> KAFIL_DeploymentZone;
    part def EdgeDmzZone :> KAFIL_DeploymentZone;
    part def ManagementZone :> KAFIL_DeploymentZone;
    part def ApplicationZone :> KAFIL_DeploymentZone;
    part def DataZone :> KAFIL_DeploymentZone;
    part def AiMlComputeZone :> KAFIL_DeploymentZone;
    part def ObservabilityZone :> KAFIL_DeploymentZone;
    part def BackupRecoveryZone :> KAFIL_DeploymentZone;

    enum def KAFIL_EnvironmentKind {
        enum Development;
        enum Test;
        enum Staging;
        enum Production;
        enum DisasterRecovery;
    }

    enum def KAFIL_WorkerPoolKind {
        enum GeneralApplication;
        enum StatefulData;
        enum MemoryOptimized;
        enum CpuCompute;
        enum GpuCompute;
        enum PlatformServices;
    }

    part def KAFIL_WorkerPool {
        attribute poolKind : KAFIL_WorkerPoolKind;
        attribute resourceRequestPolicy : String;
        attribute isolationPolicy : String;
        attribute autoscalingPolicy : String;
    }

    part def KAFIL_KubernetesControlPlane {
        attribute distributionSelection : String;
        attribute highAvailabilityProfile : String;
        attribute apiAccessPolicy : String;
        attribute backupPolicy : String;
    }

    part def KAFIL_Environment {
        attribute environmentKind : KAFIL_EnvironmentKind;
        attribute identityBoundary : String;
        attribute networkBoundary : String;
        attribute dataBoundary : String;
        attribute artifactPromotionPolicy : String;
    }

    part def KAFIL_OnPremisesSite {
        part externalIntegration : ExternalIntegrationZone;
        part edgeDmz : EdgeDmzZone;
        part management : ManagementZone;
        part application : ApplicationZone;
        part data : DataZone;
        part aiMlCompute : AiMlComputeZone;
        part observability : ObservabilityZone;
        part backupRecovery : BackupRecoveryZone;

        part controlPlane : KAFIL_KubernetesControlPlane;
        part generalPool : KAFIL_WorkerPool;
        part statefulDataPool : KAFIL_WorkerPool;
        part memoryPool : KAFIL_WorkerPool;
        part cpuComputePool : KAFIL_WorkerPool;
        part gpuComputePool : KAFIL_WorkerPool;
        part platformPool : KAFIL_WorkerPool;

        part development : KAFIL_Environment;
        part test : KAFIL_Environment;
        part staging : KAFIL_Environment;
        part production : KAFIL_Environment;
        part disasterRecovery : KAFIL_Environment;
    }

    part kafilOnPremises : KAFIL_OnPremisesSite;
}
