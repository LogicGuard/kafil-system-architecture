package KAFIL_L3_Governed_Module_Designs {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Knowledge_Analysis_Architecture::*;

    // Additional gate-eligible L3 design candidates:
    // M3-C and M3-I are ALLOWED_WITH_GUARDS; M3-H is AUTHORIZED_DEFENSIVE_ONLY.
    // These are logical drafts, not deployable services or approvals.

    part def KAFIL_M3C_Component;
    part def KAFIL_M3C_HistoricalCaseBinder :> KAFIL_M3C_Component;
    part def KAFIL_M3C_CaseNormalizer :> KAFIL_M3C_Component;
    part def KAFIL_M3C_InvariantCandidateExtractor :> KAFIL_M3C_Component;
    part def KAFIL_M3C_EvidenceValidator :> KAFIL_M3C_Component;
    part def KAFIL_M3C_ReviewPackageBuilder :> KAFIL_M3C_Component;

    part def KAFIL_M3I_Component;
    part def KAFIL_M3I_AggregateTrendDatasetBinder :> KAFIL_M3I_Component;
    part def KAFIL_M3I_TemporalFeatureProcessor :> KAFIL_M3I_Component;
    part def KAFIL_M3I_ForecastCandidateEngine :> KAFIL_M3I_Component;
    part def KAFIL_M3I_DriftAndBacktestValidator :> KAFIL_M3I_Component;
    part def KAFIL_M3I_TrendAssessmentPublisher :> KAFIL_M3I_Component;

    part def KAFIL_M3H_Component;
    part def KAFIL_M3H_AuthorizedAssetScopeVerifier :> KAFIL_M3H_Component;
    part def KAFIL_M3H_AssetPostureImporter :> KAFIL_M3H_Component;
    part def KAFIL_M3H_DefensiveResilienceAnalyzer :> KAFIL_M3H_Component;
    part def KAFIL_M3H_FindingEvidenceValidator :> KAFIL_M3H_Component;
    part def KAFIL_M3H_RemediationReportBuilder :> KAFIL_M3H_Component;

    part def KAFIL_L3_Additional_Governed_Module_Designs {
        part m3c : KAFIL_M3C_Module_Design;
        part m3i : KAFIL_M3I_Module_Design;
        part m3h : KAFIL_M3H_Defensive_Module_Design;
    }

    part def KAFIL_M3C_Module_Design {
        part historyBinder : KAFIL_M3C_HistoricalCaseBinder;
        part normalizer : KAFIL_M3C_CaseNormalizer;
        part extractor : KAFIL_M3C_InvariantCandidateExtractor;
        part validator : KAFIL_M3C_EvidenceValidator;
        part reviewBuilder : KAFIL_M3C_ReviewPackageBuilder;
    }

    part def KAFIL_M3I_Module_Design {
        part datasetBinder : KAFIL_M3I_AggregateTrendDatasetBinder;
        part featureProcessor : KAFIL_M3I_TemporalFeatureProcessor;
        part forecastEngine : KAFIL_M3I_ForecastCandidateEngine;
        part backtestValidator : KAFIL_M3I_DriftAndBacktestValidator;
        part publisher : KAFIL_M3I_TrendAssessmentPublisher;
    }

    // Defensive-only: owned or explicitly authorized assets, bounded test context,
    // remediation-oriented outputs; no exploit or operational attack workflow.
    part def KAFIL_M3H_Defensive_Module_Design {
        part scopeVerifier : KAFIL_M3H_AuthorizedAssetScopeVerifier;
        part postureImporter : KAFIL_M3H_AssetPostureImporter;
        part analyzer : KAFIL_M3H_DefensiveResilienceAnalyzer;
        part findingValidator : KAFIL_M3H_FindingEvidenceValidator;
        part reportBuilder : KAFIL_M3H_RemediationReportBuilder;
    }
}
