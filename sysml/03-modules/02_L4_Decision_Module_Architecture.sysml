package KAFIL_L4_Decision_Module_Architecture {
    public import KAFIL_Module_Design_Core::*;
    public import KAFIL_Decision_Human_Review_Architecture::*;
    doc /* L4 module/component structure derived from registered design drafts.
       Component identifiers are canonicalized structural references. Parser validation pending. */
    part def KAFIL_MOD_L4_002 :> KAFIL_Decision_Component; // Decision Workbench
    part def C2_C01 :> KAFIL_Logical_Component; // Review Case Loader
    part def C2_C02 :> KAFIL_Logical_Component; // Pareto View Composer
    part def C2_C03 :> KAFIL_Logical_Component; // Evidence Limitation Panel
    part def C2_C04 :> KAFIL_Logical_Component; // Human Disposition Capture
    part def C2_C05 :> KAFIL_Logical_Component; // Audit Workflow Adapter
    part def KAFIL_MOD_L4_002_Internal_Architecture :> KAFIL_MOD_L4_002 {
        part c01 : C2_C01;
        part c02 : C2_C02;
        part c03 : C2_C03;
        part c04 : C2_C04;
        part c05 : C2_C05;
    }

    part def KAFIL_MOD_L4_004 :> KAFIL_Decision_Component; // MCDM Engine
    part def MCDM_C01 :> KAFIL_Logical_Component; // Criteria Weight Registry
    part def MCDM_C02 :> KAFIL_Logical_Component; // Option Metric Normalizer
    part def MCDM_C03 :> KAFIL_Logical_Component; // MCDM Method Runner
    part def MCDM_C04 :> KAFIL_Logical_Component; // Sensitivity Rank Stability
    part def MCDM_C05 :> KAFIL_Logical_Component; // Comparison Publisher
    part def KAFIL_MOD_L4_004_Internal_Architecture :> KAFIL_MOD_L4_004 {
        part c01 : MCDM_C01;
        part c02 : MCDM_C02;
        part c03 : MCDM_C03;
        part c04 : MCDM_C04;
        part c05 : MCDM_C05;
    }

    part def KAFIL_MOD_L4_005 :> KAFIL_Decision_Component; // Decision Superiority Index
    part def DSI_C01 :> KAFIL_Logical_Component; // Metric Definition Registry
    part def DSI_C02 :> KAFIL_Logical_Component; // Telemetry Window Binder
    part def DSI_C03 :> KAFIL_Logical_Component; // Formula Evaluator
    part def DSI_C04 :> KAFIL_Logical_Component; // Construct Sensitivity Validation
    part def DSI_C05 :> KAFIL_Logical_Component; // Metric Publisher
    part def KAFIL_MOD_L4_005_Internal_Architecture :> KAFIL_MOD_L4_005 {
        part c01 : DSI_C01;
        part c02 : DSI_C02;
        part c03 : DSI_C03;
        part c04 : DSI_C04;
        part c05 : DSI_C05;
    }

    part def KAFIL_MOD_L4_006 :> KAFIL_Decision_Component; // Explainability Engine
    part def EXP_C01 :> KAFIL_Logical_Component; // Explanation Request Binder
    part def EXP_C02 :> KAFIL_Logical_Component; // Attribution Adapter
    part def EXP_C03 :> KAFIL_Logical_Component; // Conformal Calibration Adapter
    part def EXP_C04 :> KAFIL_Logical_Component; // Evidence Chain Resolver
    part def EXP_C05 :> KAFIL_Logical_Component; // Explanation Composer
    part def KAFIL_MOD_L4_006_Internal_Architecture :> KAFIL_MOD_L4_006 {
        part c01 : EXP_C01;
        part c02 : EXP_C02;
        part c03 : EXP_C03;
        part c04 : EXP_C04;
        part c05 : EXP_C05;
    }

    part def KAFIL_MOD_L4_007 :> KAFIL_Decision_Component; // Risk Assessment
    part def RSK_C01 :> KAFIL_Logical_Component; // Risk Taxonomy Adapter
    part def RSK_C02 :> KAFIL_Logical_Component; // Exposure Binder
    part def RSK_C03 :> KAFIL_Logical_Component; // Probabilistic Aggregator
    part def RSK_C04 :> KAFIL_Logical_Component; // Residual Risk Mapper
    part def RSK_C05 :> KAFIL_Logical_Component; // Risk Review Publisher
    part def KAFIL_MOD_L4_007_Internal_Architecture :> KAFIL_MOD_L4_007 {
        part c01 : RSK_C01;
        part c02 : RSK_C02;
        part c03 : RSK_C03;
        part c04 : RSK_C04;
        part c05 : RSK_C05;
    }

    part def KAFIL_MOD_L4_008 :> KAFIL_Decision_Component; // Decision Recording
    part def DREC_C01 :> KAFIL_Logical_Component; // Decision Record Intake
    part def DREC_C02 :> KAFIL_Logical_Component; // Canonical Serializer
    part def DREC_C03 :> KAFIL_Logical_Component; // Append Only Persistence
    part def DREC_C04 :> KAFIL_Logical_Component; // Integrity Timestamp Verifier
    part def DREC_C05 :> KAFIL_Logical_Component; // Controlled Retrieval Export
    part def KAFIL_MOD_L4_008_Internal_Architecture :> KAFIL_MOD_L4_008 {
        part c01 : DREC_C01;
        part c02 : DREC_C02;
        part c03 : DREC_C03;
        part c04 : DREC_C04;
        part c05 : DREC_C05;
    }

    part def KAFIL_MOD_L4_009 :> KAFIL_Decision_Component; // Human Machine Interface
    part def HMI_C01 :> KAFIL_Logical_Component; // Role Aware Workspace
    part def HMI_C02 :> KAFIL_Logical_Component; // Evidence Explanation Viewer
    part def HMI_C03 :> KAFIL_Logical_Component; // Option Comparison Workspace
    part def HMI_C04 :> KAFIL_Logical_Component; // Human Sign Off Capture
    part def HMI_C05 :> KAFIL_Logical_Component; // Workflow Audit Client
    part def KAFIL_MOD_L4_009_Internal_Architecture :> KAFIL_MOD_L4_009 {
        part c01 : HMI_C01;
        part c02 : HMI_C02;
        part c03 : HMI_C03;
        part c04 : HMI_C04;
        part c05 : HMI_C05;
    }

}
