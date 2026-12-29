package KAFIL_Decision_Support_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Application_Architecture::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Decision_Support_Contracts::*;

    // SYS-DOM-004 reuses the authoritative 12-component structure from
    // KAFIL_Decision_Support_Contracts. The system register contains 14
    // logical interface classes. This package provides the layer-aligned
    // realization; human approval remains external to the software service.
    // Evaluation outputs are advisory; no automated approval or actuation exists.

    part def KAFIL_SYS_DOM_004_Logical_Design :> KAFIL_SYS_DOM_004_Decision_Support {
    }
}
