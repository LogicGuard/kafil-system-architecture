package KAFIL_KNW_01_Service_Realization {
    public import KAFIL_Application_Architecture::*;
    public import KAFIL_Knowledge_Analysis_Architecture::*;
    public import KAFIL_KNW_Analysis_Contracts::*;

    // Proposed service composition from only M3-A, M3-B and M3-J.
    part def KAFIL_SVC_KNW_01_Realization :> KAFIL_SVC_KNW_01 {
        part hypothesisModule : KAFIL_MOD_L3_001_M3A_Design;
        part causalModule : KAFIL_MOD_L3_002_M3B_Design;
        part counterfactualModule : KAFIL_MOD_L3_010_M3J_Design;
    }

    // Proposed integration: FUS-05 publishes read-only evidence; KNW-01 publishes
    // AnalysisPackage only after explicit human approval for the exact aggregate version.
    part def KAFIL_KNW_01_Integration {
        part evidenceService : KAFIL_SVC_FUS_05;
        part knowledgeService : KAFIL_SVC_KNW_01_Realization;
        part commonFabric : KAFIL_F0_SVC_01;

        interface evidencePackageExchange : KAFIL_EventExchange
            connect evidenceService.eventOut to knowledgeService.eventIn;

        interface analysisPackageExchange : KAFIL_EventExchange
            connect knowledgeService.eventOut to commonFabric.eventIn;
    }

    // The EvidencePackagePublished event is a discoverable input only.
    // It does not automatically launch analysis; a human analyst creates an AnalysisCase
    // and explicitly requests each method run.
    // AnalysisPackagePublished is prohibited without reviewer decision, fresh policy
    // evaluation, exact aggregate-version match and approved destination purpose.
    // No direct writes into FUS, DEC, PLN, or F0 data stores.
    // No external action or actuation interface is defined.
}
