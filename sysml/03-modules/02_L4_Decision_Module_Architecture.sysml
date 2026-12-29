package KAFIL_L4_Decision_Module_Architecture {
    public import KAFIL_Module_Design_Core::*;
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_Decision_Human_Review_Architecture::*;
    doc /* L4 module/component structure derived from registered design drafts.
       Component identifiers are canonicalized structural references. Parser validation pending. */
    part def KAFIL_MOD_L4_002 :> KAFIL_Decision_Component; // Decision Workbench
    part def C2_C01 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Review Case Loader
    part def C2_C02 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Pareto View Composer
    part def C2_C03 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Evidence Limitation Panel
    part def C2_C04 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Human Disposition Capture
    part def C2_C05 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Audit Workflow Adapter
    part def KAFIL_MOD_L4_002_Internal_Architecture :> KAFIL_MOD_L4_002 {

        part c01 : C2_C01;
        part c02 : C2_C02;
        part c03 : C2_C03;
        part c04 : C2_C04;
        part c05 : C2_C05;

        // Explicit typed internal data-product hand-offs.
        connect c01.moduleOutput to c02.moduleInput;
        connect c02.moduleOutput to c03.moduleInput;
        connect c03.moduleOutput to c04.moduleInput;
        connect c04.moduleOutput to c05.moduleInput;
    }

    part def KAFIL_MOD_L4_004 :> KAFIL_Decision_Component; // MCDM Engine
    part def MCDM_C01 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Criteria Weight Registry
    part def MCDM_C02 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Option Metric Normalizer
    part def MCDM_C03 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // MCDM Method Runner
    part def MCDM_C04 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Sensitivity Rank Stability
    part def MCDM_C05 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Comparison Publisher
    part def KAFIL_MOD_L4_004_Internal_Architecture :> KAFIL_MOD_L4_004 {

        part c01 : MCDM_C01;
        part c02 : MCDM_C02;
        part c03 : MCDM_C03;
        part c04 : MCDM_C04;
        part c05 : MCDM_C05;

        // Explicit typed internal data-product hand-offs.
        connect c01.moduleOutput to c02.moduleInput;
        connect c02.moduleOutput to c03.moduleInput;
        connect c03.moduleOutput to c04.moduleInput;
        connect c04.moduleOutput to c05.moduleInput;
    }

    part def KAFIL_MOD_L4_005 :> KAFIL_Decision_Component; // Decision Superiority Index
    part def DSI_C01 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Metric Definition Registry
    part def DSI_C02 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Telemetry Window Binder
    part def DSI_C03 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Formula Evaluator
    part def DSI_C04 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Construct Sensitivity Validation
    part def DSI_C05 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Metric Publisher
    part def KAFIL_MOD_L4_005_Internal_Architecture :> KAFIL_MOD_L4_005 {

        part c01 : DSI_C01;
        part c02 : DSI_C02;
        part c03 : DSI_C03;
        part c04 : DSI_C04;
        part c05 : DSI_C05;

        // Explicit typed internal data-product hand-offs.
        connect c01.moduleOutput to c02.moduleInput;
        connect c02.moduleOutput to c03.moduleInput;
        connect c03.moduleOutput to c04.moduleInput;
        connect c04.moduleOutput to c05.moduleInput;
    }

    part def KAFIL_MOD_L4_006 :> KAFIL_Decision_Component; // Explainability Engine
    part def EXP_C01 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Explanation Request Binder
    part def EXP_C02 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Attribution Adapter
    part def EXP_C03 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Conformal Calibration Adapter
    part def EXP_C04 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Evidence Chain Resolver
    part def EXP_C05 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Explanation Composer
    part def KAFIL_MOD_L4_006_Internal_Architecture :> KAFIL_MOD_L4_006 {

        part c01 : EXP_C01;
        part c02 : EXP_C02;
        part c03 : EXP_C03;
        part c04 : EXP_C04;
        part c05 : EXP_C05;

        // Explicit typed internal data-product hand-offs.
        connect c01.moduleOutput to c02.moduleInput;
        connect c02.moduleOutput to c03.moduleInput;
        connect c03.moduleOutput to c04.moduleInput;
        connect c04.moduleOutput to c05.moduleInput;
    }

    part def KAFIL_MOD_L4_007 :> KAFIL_Decision_Component; // Risk Assessment
    part def RSK_C01 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Risk Taxonomy Adapter
    part def RSK_C02 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Exposure Binder
    part def RSK_C03 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Probabilistic Aggregator
    part def RSK_C04 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Residual Risk Mapper
    part def RSK_C05 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Risk Review Publisher
    part def KAFIL_MOD_L4_007_Internal_Architecture :> KAFIL_MOD_L4_007 {

        part c01 : RSK_C01;
        part c02 : RSK_C02;
        part c03 : RSK_C03;
        part c04 : RSK_C04;
        part c05 : RSK_C05;

        // Explicit typed internal data-product hand-offs.
        connect c01.moduleOutput to c02.moduleInput;
        connect c02.moduleOutput to c03.moduleInput;
        connect c03.moduleOutput to c04.moduleInput;
        connect c04.moduleOutput to c05.moduleInput;
    }

    part def KAFIL_MOD_L4_008 :> KAFIL_Decision_Component; // Decision Recording
    part def DREC_C01 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Decision Record Intake
    part def DREC_C02 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Canonical Serializer
    part def DREC_C03 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Append Only Persistence
    part def DREC_C04 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Integrity Timestamp Verifier
    part def DREC_C05 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Controlled Retrieval Export
    part def KAFIL_MOD_L4_008_Internal_Architecture :> KAFIL_MOD_L4_008 {

        part c01 : DREC_C01;
        part c02 : DREC_C02;
        part c03 : DREC_C03;
        part c04 : DREC_C04;
        part c05 : DREC_C05;

        // Explicit typed internal data-product hand-offs.
        connect c01.moduleOutput to c02.moduleInput;
        connect c02.moduleOutput to c03.moduleInput;
        connect c03.moduleOutput to c04.moduleInput;
        connect c04.moduleOutput to c05.moduleInput;
    }

    part def KAFIL_MOD_L4_009 :> KAFIL_Decision_Component; // Human Machine Interface
    part def HMI_C01 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Role Aware Workspace
    part def HMI_C02 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Evidence Explanation Viewer
    part def HMI_C03 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Option Comparison Workspace
    part def HMI_C04 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Human Sign Off Capture
    part def HMI_C05 :> KAFIL_Logical_Component {
        port moduleInput : KAFIL_DataProductInputPort;
        port moduleOutput : KAFIL_DataProductOutputPort;
    } // Workflow Audit Client
    part def KAFIL_MOD_L4_009_Internal_Architecture :> KAFIL_MOD_L4_009 {

        part c01 : HMI_C01;
        part c02 : HMI_C02;
        part c03 : HMI_C03;
        part c04 : HMI_C04;
        part c05 : HMI_C05;

        // Explicit typed internal data-product hand-offs.
        connect c01.moduleOutput to c02.moduleInput;
        connect c02.moduleOutput to c03.moduleInput;
        connect c03.moduleOutput to c04.moduleInput;
        connect c04.moduleOutput to c05.moduleInput;
    }

}
