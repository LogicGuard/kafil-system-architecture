package KAFIL_Planning_Resilience_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Decision_Support_Architecture::*;

    // High-level civilian/economic resilience, continuity and lawful policy analysis only.

    part def KAFIL_PLN_Component;
    part def KAFIL_PLN_ScenarioRegistry :> KAFIL_PLN_Component;
    part def KAFIL_PLN_AssumptionConstraintManager :> KAFIL_PLN_Component;
    part def KAFIL_PLN_HorizonBackcastingAnalyzer :> KAFIL_PLN_Component;
    part def KAFIL_PLN_RobustnessSensitivityEvaluator :> KAFIL_PLN_Component;
    part def KAFIL_PLN_ResourceEnvelopeComparator :> KAFIL_PLN_Component;
    part def KAFIL_PLN_TimelineDependencyAnalyzer :> KAFIL_PLN_Component;
    part def KAFIL_PLN_ResiliencePlanBuilder :> KAFIL_PLN_Component;

    part def KAFIL_SYS_DOM_005_Logical_Design :> KAFIL_SYS_DOM_005 {
        part scenarioRegistry : KAFIL_PLN_ScenarioRegistry;
        part assumptionManager : KAFIL_PLN_AssumptionConstraintManager;
        part horizonAnalyzer : KAFIL_PLN_HorizonBackcastingAnalyzer;
        part robustnessEvaluator : KAFIL_PLN_RobustnessSensitivityEvaluator;
        part resourceComparator : KAFIL_PLN_ResourceEnvelopeComparator;
        part timelineAnalyzer : KAFIL_PLN_TimelineDependencyAnalyzer;
        part planBuilder : KAFIL_PLN_ResiliencePlanBuilder;
    }

    // No operational target sequencing, coercive optimization or sanctions-evasion workflow.
    // Every plan output is subject to human review and purpose/consumer-scope checks.
}
