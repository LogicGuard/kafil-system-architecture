package KAFIL_Simulation_Digital_Twin_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Knowledge_Analysis_Architecture::*;
    public import KAFIL_Planning_Resilience_Architecture::*;
    public import KAFIL_AI_Model_Lifecycle_Contracts::*;

    // Aggregate system simulation for nonviolent economic, enterprise,
    // infrastructure and service-continuity resilience analysis.

    part def KAFIL_SIM_Component;
    part def KAFIL_SIM_TwinRegistry :> KAFIL_SIM_Component;
    part def KAFIL_SIM_CalibrationEngine :> KAFIL_SIM_Component;
    part def KAFIL_SIM_SystemDynamicsEngine :> KAFIL_SIM_Component;
    part def KAFIL_SIM_EconomicABMEngine :> KAFIL_SIM_Component;
    part def KAFIL_SIM_NetworkResilienceSimulator :> KAFIL_SIM_Component;
    part def KAFIL_SIM_ImpactCounterfactualSandbox :> KAFIL_SIM_Component;
    part def KAFIL_SIM_BatchOrchestrator :> KAFIL_SIM_Component;
    part def KAFIL_SIM_ResultAssurance :> KAFIL_SIM_Component;
    part def KAFIL_SIM_AbstractAgentExperimentSandbox :> KAFIL_SIM_Component;

    part def KAFIL_SYS_DOM_006_Logical_Design :> KAFIL_SYS_DOM_006 {
        part twinRegistry : KAFIL_SIM_TwinRegistry;
        part calibrationEngine : KAFIL_SIM_CalibrationEngine;
        part systemDynamicsEngine : KAFIL_SIM_SystemDynamicsEngine;
        part economicABMEngine : KAFIL_SIM_EconomicABMEngine;
        part networkResilienceSimulator : KAFIL_SIM_NetworkResilienceSimulator;
        part impactCounterfactualSandbox : KAFIL_SIM_ImpactCounterfactualSandbox;
        part batchOrchestrator : KAFIL_SIM_BatchOrchestrator;
        part resultAssurance : KAFIL_SIM_ResultAssurance;
        part abstractAgentSandbox : KAFIL_SIM_AbstractAgentExperimentSandbox;
    }

    // All actors are synthetic or aggregate classes; no person/target ranking.
    // No live actuation, disruption optimization or sanctions-evasion planning.
    // Numeric estimates require exact identification, support and validation evidence.
}
