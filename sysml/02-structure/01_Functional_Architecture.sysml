package KAFIL_Functional_Architecture {
    public import ScalarValues::*;
    // Source-preserving functional model imported from KAFIL-CAT-MODULES-0001.
    // Canonical part names are unique. Original source IDs are retained in comments.
    // Layer/module composition is functional decomposition, not microservice deployment.

    part def KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-001 | sourceId=M1 | S-Watch (نگهبان تحریم)
    part def KAFIL_MOD_L1_001 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-002 | sourceId=M1-A | رادار تعیین (Designation Radar)
    part def KAFIL_MOD_L1_002 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-003 | sourceId=M1-B | رصد فشار سیاسی
    part def KAFIL_MOD_L1_003 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-004 | sourceId=M1-C | ردیاب انطباق کشور ثالث
    part def KAFIL_MOD_L1_004 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-005 | sourceId=M1-D | رصد ناوگان (Maritime Tracker)
    part def KAFIL_MOD_L1_005 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-006 | sourceId=M1-E | رصد کانال فروش
    part def KAFIL_MOD_L1_006 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-007 | sourceId=M1-F | ردیاب کسب فناوری
    part def KAFIL_MOD_L1_007 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-008 | sourceId=M1-G | رصد اهرم‌ها
    part def KAFIL_MOD_L1_008 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-009 | sourceId=M1-H | رصد کریپتو
    part def KAFIL_MOD_L1_009 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-010 | sourceId=M1-I | رصد استانداردها
    part def KAFIL_MOD_L1_010 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-011 | sourceId=M1-J | رصد رسانه و روایت
    part def KAFIL_MOD_L1_011 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L1-012 | sourceId=M1-K | رصد منطقه‌ای
    part def KAFIL_MOD_L1_012 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-001 | sourceId=M2 | S-Net (شبکه‌نگار اقتصادی)
    part def KAFIL_MOD_L2_001 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-002 | sourceId=M4 | S-Fusion (موتور همجوشی)
    part def KAFIL_MOD_L2_002 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-003 | sourceId=M2-A | ممیزی مواجهه
    part def KAFIL_MOD_L2_003 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-004 | sourceId=M2-B | ردیاب تبادل
    part def KAFIL_MOD_L2_004 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-005 | sourceId=M2-C | ردیاب ریل
    part def KAFIL_MOD_L2_005 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-006 | sourceId=M2-D | حل موجودیت (Entity Resolution)
    part def KAFIL_MOD_L2_006 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-007 | sourceId=M2-E | گراف زمان‌مند (Temporal KG)
    part def KAFIL_MOD_L2_007 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-008 | sourceId=M2-F | شبکه مرتبه بالاتر
    part def KAFIL_MOD_L2_008 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-009 | sourceId=M2-G | همجوشی چندوجهی
    part def KAFIL_MOD_L2_009 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L2-010 | sourceId=M2-H | مدیر زنجیره شواهد
    part def KAFIL_MOD_L2_010 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-001 | sourceId=M3-A | Hypothesis Generator
    part def KAFIL_MOD_L3_001 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-002 | sourceId=M3-B | Causal Engine
    part def KAFIL_MOD_L3_002 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-003 | sourceId=M3-C | Theory Extractor
    part def KAFIL_MOD_L3_003 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-004 | sourceId=M3-D | Pattern Library
    part def KAFIL_MOD_L3_004 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-005 | sourceId=M3-E | Adversary Mirror
    part def KAFIL_MOD_L3_005 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-006 | sourceId=M3-F | Doctrine Extractor
    part def KAFIL_MOD_L3_006 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-007 | sourceId=M3-G | Threat Assessment
    part def KAFIL_MOD_L3_007 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-008 | sourceId=M3-H | Vulnerability Analyzer
    part def KAFIL_MOD_L3_008 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-009 | sourceId=M3-I | Trend Analyzer
    part def KAFIL_MOD_L3_009 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L3-010 | sourceId=M3-J | Counterfactual Reasoner
    part def KAFIL_MOD_L3_010 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-001 | sourceId=M5 | S-Counter
    part def KAFIL_MOD_L4_001 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-002 | sourceId=M7 | S-C2
    part def KAFIL_MOD_L4_002 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-003 | sourceId=M4-A | COA Generator
    part def KAFIL_MOD_L4_003 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-004 | sourceId=M4-B | MCDM Engine
    part def KAFIL_MOD_L4_004 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-005 | sourceId=M4-C | DSI Calculator
    part def KAFIL_MOD_L4_005 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-006 | sourceId=M4-D | Explainability Engine
    part def KAFIL_MOD_L4_006 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-007 | sourceId=M4-E | Risk Assessment
    part def KAFIL_MOD_L4_007 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-008 | sourceId=M4-F | Decision Recording
    part def KAFIL_MOD_L4_008 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L4-009 | sourceId=M4-G | Human-Machine Interface
    part def KAFIL_MOD_L4_009 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-001 | sourceId=M3 | S-Sim
    part def KAFIL_MOD_L5_001 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-002 | sourceId=M5-A | Scenario Generator
    part def KAFIL_MOD_L5_002 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-003 | sourceId=M5-B | Backcasting Engine
    part def KAFIL_MOD_L5_003 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-004 | sourceId=M5-C | Wild Card Generator
    part def KAFIL_MOD_L5_004 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-005 | sourceId=M5-D | Robustness Analyzer
    part def KAFIL_MOD_L5_005 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-006 | sourceId=M5-E | DMDU Engine
    part def KAFIL_MOD_L5_006 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-007 | sourceId=M5-F | Resource Allocation
    part def KAFIL_MOD_L5_007 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L5-008 | sourceId=M5-G | Timeline Planner
    part def KAFIL_MOD_L5_008 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-001 | sourceId=M6-A | Digital Twin
    part def KAFIL_MOD_L6_001 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-002 | sourceId=M6-B | Impact Simulator
    part def KAFIL_MOD_L6_002 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-003 | sourceId=M6-C | Counterfactual Engine
    part def KAFIL_MOD_L6_003 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-004 | sourceId=M6-D | Mean-Field Engine
    part def KAFIL_MOD_L6_004 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-005 | sourceId=M6-E | MARL Engine
    part def KAFIL_MOD_L6_005 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-006 | sourceId=M6-F | Economic ABM
    part def KAFIL_MOD_L6_006 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-007 | sourceId=M6-G | System Dynamics
    part def KAFIL_MOD_L6_007 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-008 | sourceId=M6-H | Network Simulation
    part def KAFIL_MOD_L6_008 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-009 | sourceId=M6-I | Game Theory Engine
    part def KAFIL_MOD_L6_009 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L6-010 | sourceId=M6-J | Calibration Engine
    part def KAFIL_MOD_L6_010 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-001 | sourceId=M9 | S-Red
    part def KAFIL_MOD_L7_001 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-002 | sourceId=M7-A | Mosaic C2 Engine
    part def KAFIL_MOD_L7_002 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-003 | sourceId=M7-B | Doctrine Runtime
    part def KAFIL_MOD_L7_003 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-004 | sourceId=M7-C | Second-Order Engine
    part def KAFIL_MOD_L7_004 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-005 | sourceId=M7-D | Kill Web Engine
    part def KAFIL_MOD_L7_005 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-006 | sourceId=M7-E | War Room UI
    part def KAFIL_MOD_L7_006 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-007 | sourceId=M7-F | Team Coordination
    part def KAFIL_MOD_L7_007 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-008 | sourceId=M7-G | Operational Log
    part def KAFIL_MOD_L7_008 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-009 | sourceId=M7-H | Alert & Escalation
    part def KAFIL_MOD_L7_009 :> KAFIL_Functional_Layer;

    // KAFIL-MOD-L7-010 | sourceId=M7-I | After-Action Review
    part def KAFIL_MOD_L7_010 :> KAFIL_Functional_Layer;

    part def L1_Collection :> KAFIL_Functional_Layer {
        part module_001 : KAFIL_MOD_L1_001; // source M1
        part module_002 : KAFIL_MOD_L1_002; // source M1-A
        part module_003 : KAFIL_MOD_L1_003; // source M1-B
        part module_004 : KAFIL_MOD_L1_004; // source M1-C
        part module_005 : KAFIL_MOD_L1_005; // source M1-D
        part module_006 : KAFIL_MOD_L1_006; // source M1-E
        part module_007 : KAFIL_MOD_L1_007; // source M1-F
        part module_008 : KAFIL_MOD_L1_008; // source M1-G
        part module_009 : KAFIL_MOD_L1_009; // source M1-H
        part module_010 : KAFIL_MOD_L1_010; // source M1-I
        part module_011 : KAFIL_MOD_L1_011; // source M1-J
        part module_012 : KAFIL_MOD_L1_012; // source M1-K
    }

    part def L2_Fusion :> KAFIL_Functional_Layer {
        part module_001 : KAFIL_MOD_L2_001; // source M2
        part module_002 : KAFIL_MOD_L2_002; // source M4
        part module_003 : KAFIL_MOD_L2_003; // source M2-A
        part module_004 : KAFIL_MOD_L2_004; // source M2-B
        part module_005 : KAFIL_MOD_L2_005; // source M2-C
        part module_006 : KAFIL_MOD_L2_006; // source M2-D
        part module_007 : KAFIL_MOD_L2_007; // source M2-E
        part module_008 : KAFIL_MOD_L2_008; // source M2-F
        part module_009 : KAFIL_MOD_L2_009; // source M2-G
        part module_010 : KAFIL_MOD_L2_010; // source M2-H
    }

    part def L3_Knowledge :> KAFIL_Functional_Layer {
        part module_001 : KAFIL_MOD_L3_001; // source M3-A
        part module_002 : KAFIL_MOD_L3_002; // source M3-B
        part module_003 : KAFIL_MOD_L3_003; // source M3-C
        part module_004 : KAFIL_MOD_L3_004; // source M3-D
        part module_005 : KAFIL_MOD_L3_005; // source M3-E
        part module_006 : KAFIL_MOD_L3_006; // source M3-F
        part module_007 : KAFIL_MOD_L3_007; // source M3-G
        part module_008 : KAFIL_MOD_L3_008; // source M3-H
        part module_009 : KAFIL_MOD_L3_009; // source M3-I
        part module_010 : KAFIL_MOD_L3_010; // source M3-J
    }

    part def L4_Decision :> KAFIL_Functional_Layer {
        part module_001 : KAFIL_MOD_L4_001; // source M5
        part module_002 : KAFIL_MOD_L4_002; // source M7
        part module_003 : KAFIL_MOD_L4_003; // source M4-A
        part module_004 : KAFIL_MOD_L4_004; // source M4-B
        part module_005 : KAFIL_MOD_L4_005; // source M4-C
        part module_006 : KAFIL_MOD_L4_006; // source M4-D
        part module_007 : KAFIL_MOD_L4_007; // source M4-E
        part module_008 : KAFIL_MOD_L4_008; // source M4-F
        part module_009 : KAFIL_MOD_L4_009; // source M4-G
    }

    part def L5_Planning :> KAFIL_Functional_Layer {
        part module_001 : KAFIL_MOD_L5_001; // source M3
        part module_002 : KAFIL_MOD_L5_002; // source M5-A
        part module_003 : KAFIL_MOD_L5_003; // source M5-B
        part module_004 : KAFIL_MOD_L5_004; // source M5-C
        part module_005 : KAFIL_MOD_L5_005; // source M5-D
        part module_006 : KAFIL_MOD_L5_006; // source M5-E
        part module_007 : KAFIL_MOD_L5_007; // source M5-F
        part module_008 : KAFIL_MOD_L5_008; // source M5-G
    }

    part def L6_Simulation :> KAFIL_Functional_Layer {
        part module_001 : KAFIL_MOD_L6_001; // source M6-A
        part module_002 : KAFIL_MOD_L6_002; // source M6-B
        part module_003 : KAFIL_MOD_L6_003; // source M6-C
        part module_004 : KAFIL_MOD_L6_004; // source M6-D
        part module_005 : KAFIL_MOD_L6_005; // source M6-E
        part module_006 : KAFIL_MOD_L6_006; // source M6-F
        part module_007 : KAFIL_MOD_L6_007; // source M6-G
        part module_008 : KAFIL_MOD_L6_008; // source M6-H
        part module_009 : KAFIL_MOD_L6_009; // source M6-I
        part module_010 : KAFIL_MOD_L6_010; // source M6-J
    }

    part def L7_Command_Control :> KAFIL_Functional_Layer {
        part module_001 : KAFIL_MOD_L7_001; // source M9
        part module_002 : KAFIL_MOD_L7_002; // source M7-A
        part module_003 : KAFIL_MOD_L7_003; // source M7-B
        part module_004 : KAFIL_MOD_L7_004; // source M7-C
        part module_005 : KAFIL_MOD_L7_005; // source M7-D
        part module_006 : KAFIL_MOD_L7_006; // source M7-E
        part module_007 : KAFIL_MOD_L7_007; // source M7-F
        part module_008 : KAFIL_MOD_L7_008; // source M7-G
        part module_009 : KAFIL_MOD_L7_009; // source M7-H
        part module_010 : KAFIL_MOD_L7_010; // source M7-I
    }

    // F0 is a cross-cutting platform part, never an eighth layer.
    part def F0_Common_Data_Fabric;


    // Typed relationships between the functional layers.
    connection def InformationProgression {
        end part source : KAFIL_Functional_Layer;
        end part target : KAFIL_Functional_Layer;
    }

    connection def GovernedCommandFeedback {
        end part authority : L7_Command_Control;
        end part recipient : KAFIL_Functional_Layer;
    }

    connection def CommonFabricAccess {
        end part layer : KAFIL_Functional_Layer;
        end part fabric : F0_Common_Data_Fabric;
    }

    part def KAFIL_Platform {
        part l1 : L1_Collection;
        part l2 : L2_Fusion;
        part l3 : L3_Knowledge;
        part l4 : L4_Decision;
        part l5 : L5_Planning;
        part l6 : L6_Simulation;
        part l7 : L7_Command_Control;
        part f0 : F0_Common_Data_Fabric;

    }

    part kafil : KAFIL_Platform {
        connection flow_l1_l2 : InformationProgression
            connect source references kafil.l1 to target references kafil.l2;
                connection flow_l2_l3 : InformationProgression
            connect source references kafil.l2 to target references kafil.l3;
                connection flow_l3_l4 : InformationProgression
            connect source references kafil.l3 to target references kafil.l4;
                connection flow_l4_l5 : InformationProgression
            connect source references kafil.l4 to target references kafil.l5;
                connection flow_l5_l6 : InformationProgression
            connect source references kafil.l5 to target references kafil.l6;
                connection flow_l6_l7 : InformationProgression
            connect source references kafil.l6 to target references kafil.l7;
        
                connection feedback_l7_l1 : GovernedCommandFeedback
            connect authority references kafil.l7 to recipient references kafil.l1;
                connection feedback_l7_l2 : GovernedCommandFeedback
            connect authority references kafil.l7 to recipient references kafil.l2;
                connection feedback_l7_l3 : GovernedCommandFeedback
            connect authority references kafil.l7 to recipient references kafil.l3;
                connection feedback_l7_l4 : GovernedCommandFeedback
            connect authority references kafil.l7 to recipient references kafil.l4;
                connection feedback_l7_l5 : GovernedCommandFeedback
            connect authority references kafil.l7 to recipient references kafil.l5;
                connection feedback_l7_l6 : GovernedCommandFeedback
            connect authority references kafil.l7 to recipient references kafil.l6;
        
                connection fabric_l1 : CommonFabricAccess
            connect layer references kafil.l1 to fabric references kafil.f0;
                connection fabric_l2 : CommonFabricAccess
            connect layer references kafil.l2 to fabric references kafil.f0;
                connection fabric_l3 : CommonFabricAccess
            connect layer references kafil.l3 to fabric references kafil.f0;
                connection fabric_l4 : CommonFabricAccess
            connect layer references kafil.l4 to fabric references kafil.f0;
                connection fabric_l5 : CommonFabricAccess
            connect layer references kafil.l5 to fabric references kafil.f0;
                connection fabric_l6 : CommonFabricAccess
            connect layer references kafil.l6 to fabric references kafil.f0;
                connection fabric_l7 : CommonFabricAccess
            connect layer references kafil.l7 to fabric references kafil.f0;
    }
}
