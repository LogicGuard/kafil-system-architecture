package KAFIL_Knowledge_Analysis_Architecture {
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_KNW_Analysis_Contracts::*;

    // Proposed logical components for SYS-DOM-003. They are not deployable service units.
    part def KAFIL_KNA_Component;
    part def KAFIL_KNA_EvidenceIntake :> KAFIL_KNA_Component;
    part def KAFIL_KNA_EvidenceNormalizer :> KAFIL_KNA_Component;
    part def KAFIL_KNA_SemanticContextBuilder :> KAFIL_KNA_Component;
    part def KAFIL_KNA_HypothesisGenerator :> KAFIL_KNA_Component;
    part def KAFIL_KNA_EvidenceGrounding :> KAFIL_KNA_Component;
    part def KAFIL_KNA_CausalOrchestrator :> KAFIL_KNA_Component;
    part def KAFIL_KNA_CausalValidator :> KAFIL_KNA_Component;
    part def KAFIL_KNA_CounterfactualEngine :> KAFIL_KNA_Component;
    part def KAFIL_KNA_UncertaintyEvaluator :> KAFIL_KNA_Component;
    part def KAFIL_KNA_AnalysisCaseManager :> KAFIL_KNA_Component;
    part def KAFIL_KNA_HumanReviewAdapter :> KAFIL_KNA_Component;
    part def KAFIL_KNA_AnalysisPublisher :> KAFIL_KNA_Component;

    // Guarded module structures: M3-A, M3-B and M3-J only.
    part def KAFIL_M3A_Component;
    part def KAFIL_M3A_CaseScopeGate :> KAFIL_M3A_Component;
    part def KAFIL_M3A_EvidenceAssembler :> KAFIL_M3A_Component;
    part def KAFIL_M3A_SemanticGrounding :> KAFIL_M3A_Component;
    part def KAFIL_M3A_AbductiveGenerator :> KAFIL_M3A_Component;
    part def KAFIL_M3A_CitationVerifier :> KAFIL_M3A_Component;
    part def KAFIL_M3A_ContradictionFinder :> KAFIL_M3A_Component;
    part def KAFIL_M3A_QualityEvaluator :> KAFIL_M3A_Component;
    part def KAFIL_M3A_HypothesisVersionStore :> KAFIL_M3A_Component;

    part def KAFIL_M3B_Component;
    part def KAFIL_M3B_VariableRegistry :> KAFIL_M3B_Component;
    part def KAFIL_M3B_DatasetReadiness :> KAFIL_M3B_Component;
    part def KAFIL_M3B_MethodSelector :> KAFIL_M3B_Component;
    part def KAFIL_M3B_IndependenceTestAdapter :> KAFIL_M3B_Component;
    part def KAFIL_M3B_GraphEstimator :> KAFIL_M3B_Component;
    part def KAFIL_M3B_ConfounderTemporalEvaluator :> KAFIL_M3B_Component;
    part def KAFIL_M3B_StabilityEvaluator :> KAFIL_M3B_Component;
    part def KAFIL_M3B_IdentifiabilityAssessor :> KAFIL_M3B_Component;
    part def KAFIL_M3B_ModelVersionManager :> KAFIL_M3B_Component;

    part def KAFIL_M3J_Component;
    part def KAFIL_M3J_ModelValidator :> KAFIL_M3J_Component;
    part def KAFIL_M3J_EstimandBuilder :> KAFIL_M3J_Component;
    part def KAFIL_M3J_IdentificationChecker :> KAFIL_M3J_Component;
    part def KAFIL_M3J_StructuralEquationExecutor :> KAFIL_M3J_Component;
    part def KAFIL_M3J_UncertaintyPropagator :> KAFIL_M3J_Component;
    part def KAFIL_M3J_SensitivityEvaluator :> KAFIL_M3J_Component;
    part def KAFIL_M3J_ResultValidator :> KAFIL_M3J_Component;

    part def KAFIL_MOD_L3_001_M3A_Design :> KAFIL_MOD_L3_001 {
        part scopeGate : KAFIL_M3A_CaseScopeGate;
        part evidenceAssembler : KAFIL_M3A_EvidenceAssembler;
        part semanticGrounding : KAFIL_M3A_SemanticGrounding;
        part abductiveGenerator : KAFIL_M3A_AbductiveGenerator;
        part citationVerifier : KAFIL_M3A_CitationVerifier;
        part contradictionFinder : KAFIL_M3A_ContradictionFinder;
        part qualityEvaluator : KAFIL_M3A_QualityEvaluator;
        part hypothesisVersionStore : KAFIL_M3A_HypothesisVersionStore;
    }

    part def KAFIL_MOD_L3_002_M3B_Design :> KAFIL_MOD_L3_002 {
        part variableRegistry : KAFIL_M3B_VariableRegistry;
        part datasetReadiness : KAFIL_M3B_DatasetReadiness;
        part methodSelector : KAFIL_M3B_MethodSelector;
        part independenceTestAdapter : KAFIL_M3B_IndependenceTestAdapter;
        part graphEstimator : KAFIL_M3B_GraphEstimator;
        part confounderTemporalEvaluator : KAFIL_M3B_ConfounderTemporalEvaluator;
        part stabilityEvaluator : KAFIL_M3B_StabilityEvaluator;
        part identifiabilityAssessor : KAFIL_M3B_IdentifiabilityAssessor;
        part modelVersionManager : KAFIL_M3B_ModelVersionManager;
    }

    part def KAFIL_MOD_L3_010_M3J_Design :> KAFIL_MOD_L3_010 {
        part modelValidator : KAFIL_M3J_ModelValidator;
        part estimandBuilder : KAFIL_M3J_EstimandBuilder;
        part identificationChecker : KAFIL_M3J_IdentificationChecker;
        part equationExecutor : KAFIL_M3J_StructuralEquationExecutor;
        part uncertaintyPropagator : KAFIL_M3J_UncertaintyPropagator;
        part sensitivityEvaluator : KAFIL_M3J_SensitivityEvaluator;
        part resultValidator : KAFIL_M3J_ResultValidator;
    }

    part def KAFIL_SYS_DOM_003_Knowledge_Analysis :> KAFIL_SYS_DOM_003 {
        part evidenceIntake : KAFIL_KNA_EvidenceIntake;
        part evidenceNormalizer : KAFIL_KNA_EvidenceNormalizer;
        part semanticContextBuilder : KAFIL_KNA_SemanticContextBuilder;
        part hypothesisGenerator : KAFIL_KNA_HypothesisGenerator;
        part evidenceGrounding : KAFIL_KNA_EvidenceGrounding;
        part causalOrchestrator : KAFIL_KNA_CausalOrchestrator;
        part causalValidator : KAFIL_KNA_CausalValidator;
        part counterfactualEngine : KAFIL_KNA_CounterfactualEngine;
        part uncertaintyEvaluator : KAFIL_KNA_UncertaintyEvaluator;
        part analysisCaseManager : KAFIL_KNA_AnalysisCaseManager;
        part humanReviewAdapter : KAFIL_KNA_HumanReviewAdapter;
        part analysisPublisher : KAFIL_KNA_AnalysisPublisher;

        part m3a : KAFIL_MOD_L3_001_M3A_Design;
        part m3b : KAFIL_MOD_L3_002_M3B_Design;
        part m3j : KAFIL_MOD_L3_010_M3J_Design;
    }

    // M3-C/M3-I are not designed in this increment.
    // M3-D/M3-E/M3-F/M3-G remain restricted source-trace only.
    // M3-H remains a separate authorized-defensive-only capability.
    // No technology, physical interface, deployment or parser validation is implied.
}
