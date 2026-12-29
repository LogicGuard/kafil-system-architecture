package KAFIL_AI_ML_Model_Governance_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Identity_Governance_Contracts::*;

    // PROPOSED logical internal decomposition of SYS-PLT-004.
    // Model registry/release control is separated from domain model meaning and inference execution.
    // No model runtime, registry product, orchestration platform or signing product is selected.

    part def KAFIL_MLG_Component;
    part def KAFIL_MLG_C01 :> KAFIL_MLG_Component; // Model Catalog & Registration
    part def KAFIL_MLG_C02 :> KAFIL_MLG_Component; // Model Card & Intended-Use Governance
    part def KAFIL_MLG_C03 :> KAFIL_MLG_Component; // Dataset, Feature & Retrieval Lineage Adapter
    part def KAFIL_MLG_C04 :> KAFIL_MLG_Component; // Reproducible Build & Training Orchestration Adapter
    part def KAFIL_MLG_C05 :> KAFIL_MLG_Component; // Evaluation & Benchmark Framework
    part def KAFIL_MLG_C06 :> KAFIL_MLG_Component; // Model Safety, Robustness & Security Testing
    part def KAFIL_MLG_C07 :> KAFIL_MLG_Component; // Human Model-Risk Approval Workflow
    part def KAFIL_MLG_C08 :> KAFIL_MLG_Component; // Artifact Supply Chain, SBOM & Signing Adapter
    part def KAFIL_MLG_C09 :> KAFIL_MLG_Component; // Model Release & Deployment Coordinator
    part def KAFIL_MLG_C10 :> KAFIL_MLG_Component; // Model Observability, Drift, Rollback & Retirement

    part def KAFIL_SYS_PLT_004_Internal_Architecture :> KAFIL_SYS_PLT_004 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port modelRegistrationApiProvided : KAFIL_SynchronousApiPort;
        port evaluationApiProvided : KAFIL_SynchronousApiPort;
        port modelReleaseOut : KAFIL_DataProductOutputPort;
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part modelCatalogue : KAFIL_MLG_C01;
        part modelCardGovernance : KAFIL_MLG_C02;
        part datasetFeatureLineage : KAFIL_MLG_C03;
        part reproducibleBuild : KAFIL_MLG_C04;
        part evaluationFramework : KAFIL_MLG_C05;
        part modelSecurityTesting : KAFIL_MLG_C06;
        part humanRiskApproval : KAFIL_MLG_C07;
        part artifactSigning : KAFIL_MLG_C08;
        part releaseCoordinator : KAFIL_MLG_C09;
        part modelMonitoring : KAFIL_MLG_C10;
    }

    // Domain services own model semantics, calibration evidence and simulation results.
    // SYS-PLT-004 owns immutable registry identity, model card, evaluation, approval and release manifest.
    // SYS-PLT-006 and approved Edge runtimes execute inference under signed site-bound releases.
    // No autonomous model training/promotion/release; health signals may HOLD or quarantine only.
    // ModelVersionPublished is a system-level candidate event from MLG-C09, not a SIM service event.
    // Restricted module/service gates cannot be overridden by registry entries or model-release approval.
}

