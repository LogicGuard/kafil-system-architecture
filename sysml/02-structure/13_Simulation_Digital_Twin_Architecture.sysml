package KAFIL_Simulation_Digital_Twin_Architecture {
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_DOM_006.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Simulation_Component;
    part def SIM_C01 :> KAFIL_Simulation_Component; // Simulation Model Contract Adapter
    part def SIM_C02 :> KAFIL_Simulation_Component; // Experiment and Run Definition Manager
    part def SIM_C03 :> KAFIL_Simulation_Component; // Scenario and Parameter Space Manager
    part def SIM_C04 :> KAFIL_Simulation_Component; // Simulation Orchestrator
    part def SIM_C05 :> KAFIL_Simulation_Component; // Simulation Engine Adapter Layer
    part def SIM_C06 :> KAFIL_Simulation_Component; // Calibration and Parameter Estimation
    part def SIM_C07 :> KAFIL_Simulation_Component; // Uncertainty Sensitivity and Outcome Analyzer
    part def SIM_C08 :> KAFIL_Simulation_Component; // Model Validation and Verification Harness
    part def SIM_C09 :> KAFIL_Simulation_Component; // Simulation Result and Provenance Publisher
    part def SIM_C10 :> KAFIL_Simulation_Component; // Execution Safety and Resource Guard

    part def KAFIL_SYS_DOM_006_Internal_Architecture :> KAFIL_SYS_DOM_006 {
        part sim_c01 : SIM_C01;
        part sim_c02 : SIM_C02;
        part sim_c03 : SIM_C03;
        part sim_c04 : SIM_C04;
        part sim_c05 : SIM_C05;
        part sim_c06 : SIM_C06;
        part sim_c07 : SIM_C07;
        part sim_c08 : SIM_C08;
        part sim_c09 : SIM_C09;
        part sim_c10 : SIM_C10;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}
