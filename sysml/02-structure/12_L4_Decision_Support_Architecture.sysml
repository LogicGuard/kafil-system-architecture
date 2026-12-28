package KAFIL_Decision_Support_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Application_Architecture::*;
    public import KAFIL_Data_Contracts::*;

    // Proposed logical component decomposition for SYS-DOM-004.
    // Human decision authority remains outside the software service.

    part def KAFIL_DEC_Component;
    part def KAFIL_DEC_CaseManager :> KAFIL_DEC_Component;
    part def KAFIL_DEC_EvidenceBinder :> KAFIL_DEC_Component;
    part def KAFIL_DEC_OptionCriteriaRegistry :> KAFIL_DEC_Component;
    part def KAFIL_DEC_MultiCriteriaEvaluator :> KAFIL_DEC_Component;
    part def KAFIL_DEC_RiskSensitivityReviewer :> KAFIL_DEC_Component;
    part def KAFIL_DEC_ExplanationComposer :> KAFIL_DEC_Component;
    part def KAFIL_DEC_HumanDecisionLedger :> KAFIL_DEC_Component;

    part def KAFIL_SYS_DOM_004_Logical_Design :> KAFIL_SYS_DOM_004 {
        part caseManager : KAFIL_DEC_CaseManager;
        part evidenceBinder : KAFIL_DEC_EvidenceBinder;
        part optionCriteriaRegistry : KAFIL_DEC_OptionCriteriaRegistry;
        part multiCriteriaEvaluator : KAFIL_DEC_MultiCriteriaEvaluator;
        part riskSensitivityReviewer : KAFIL_DEC_RiskSensitivityReviewer;
        part explanationComposer : KAFIL_DEC_ExplanationComposer;
        part humanDecisionLedger : KAFIL_DEC_HumanDecisionLedger;
    }

    // Outputs are advisory; approval is a separate authenticated human decision.
    // No direct actuation or automatic option selection is modelled.
}
