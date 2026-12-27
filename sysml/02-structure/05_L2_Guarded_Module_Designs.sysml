package KAFIL_L2_Guarded_Module_Designs {
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Source_Acquisition_Architecture::*;

    // PROPOSED internal structures for seven L2 modules with ALLOWED_WITH_GUARDS.
    // Restricted modules M2-A, M2-D and M2-F are intentionally not decomposed here.
    // No technology choices, deployable service boundaries or parser validation are implied.
    part def KAFIL_M2_Component;
    part def KAFIL_M2_Intake :> KAFIL_M2_Component;
    part def KAFIL_M2_Normalizer :> KAFIL_M2_Component;
    part def KAFIL_M2_RelationshipBuilder :> KAFIL_M2_Component;
    part def KAFIL_M2_TemporalQuality :> KAFIL_M2_Component;
    part def KAFIL_M2_Publisher :> KAFIL_M2_Component;
    part def KAFIL_M4_Component;
    part def KAFIL_M4_ModalityGateway :> KAFIL_M4_Component;
    part def KAFIL_M4_Parser :> KAFIL_M4_Component;
    part def KAFIL_M4_Alignment :> KAFIL_M4_Component;
    part def KAFIL_M4_ConflictEvaluator :> KAFIL_M4_Component;
    part def KAFIL_M4_ProjectionPublisher :> KAFIL_M4_Component;
    part def KAFIL_M2B_Component;
    part def KAFIL_M2B_TradeAdapter :> KAFIL_M2B_Component;
    part def KAFIL_M2B_UnitHarmonizer :> KAFIL_M2B_Component;
    part def KAFIL_M2B_FlowModel :> KAFIL_M2B_Component;
    part def KAFIL_M2B_Reconciliation :> KAFIL_M2B_Component;
    part def KAFIL_M2B_Publisher :> KAFIL_M2B_Component;
    part def KAFIL_M2C_Component;
    part def KAFIL_M2C_RailAdapter :> KAFIL_M2C_Component;
    part def KAFIL_M2C_MetricNormalizer :> KAFIL_M2C_Component;
    part def KAFIL_M2C_PublishedNetworkModel :> KAFIL_M2C_Component;
    part def KAFIL_M2C_ResilienceEvaluator :> KAFIL_M2C_Component;
    part def KAFIL_M2C_Publisher :> KAFIL_M2C_Component;
    part def KAFIL_M2E_Component;
    part def KAFIL_M2E_FactIntake :> KAFIL_M2E_Component;
    part def KAFIL_M2E_TemporalNormalizer :> KAFIL_M2E_Component;
    part def KAFIL_M2E_GraphStoreAdapter :> KAFIL_M2E_Component;
    part def KAFIL_M2E_LineageManager :> KAFIL_M2E_Component;
    part def KAFIL_M2E_SnapshotPublisher :> KAFIL_M2E_Component;
    part def KAFIL_M2G_Component;
    part def KAFIL_M2G_AssetIntake :> KAFIL_M2G_Component;
    part def KAFIL_M2G_MetadataNormalizer :> KAFIL_M2G_Component;
    part def KAFIL_M2G_FeatureExtractor :> KAFIL_M2G_Component;
    part def KAFIL_M2G_ConsistencyEvaluator :> KAFIL_M2G_Component;
    part def KAFIL_M2G_Publisher :> KAFIL_M2G_Component;
    part def KAFIL_M2H_Component;
    part def KAFIL_M2H_Canonicalizer :> KAFIL_M2H_Component;
    part def KAFIL_M2H_DigestService :> KAFIL_M2H_Component;
    part def KAFIL_M2H_MerkleBuilder :> KAFIL_M2H_Component;
    part def KAFIL_M2H_ReceiptAdapter :> KAFIL_M2H_Component;
    part def KAFIL_M2H_VerificationAPI :> KAFIL_M2H_Component;

    part def KAFIL_MOD_L2_001_M2_Design :> KAFIL_MOD_L2_001 {
        part intake : KAFIL_M2_Intake;
        part normalizer : KAFIL_M2_Normalizer;
        part relationshipBuilder : KAFIL_M2_RelationshipBuilder;
        part temporalQuality : KAFIL_M2_TemporalQuality;
        part publisher : KAFIL_M2_Publisher;
    }
    part def KAFIL_MOD_L2_002_M4_Design :> KAFIL_MOD_L2_002 {
        part modalityGateway : KAFIL_M4_ModalityGateway;
        part parser : KAFIL_M4_Parser;
        part alignment : KAFIL_M4_Alignment;
        part conflictEvaluator : KAFIL_M4_ConflictEvaluator;
        part publisher : KAFIL_M4_ProjectionPublisher;
    }
    part def KAFIL_MOD_L2_004_M2B_Design :> KAFIL_MOD_L2_004 {
        part tradeAdapter : KAFIL_M2B_TradeAdapter;
        part harmonizer : KAFIL_M2B_UnitHarmonizer;
        part flowModel : KAFIL_M2B_FlowModel;
        part reconciliation : KAFIL_M2B_Reconciliation;
        part publisher : KAFIL_M2B_Publisher;
    }
    part def KAFIL_MOD_L2_005_M2C_Design :> KAFIL_MOD_L2_005 {
        part railAdapter : KAFIL_M2C_RailAdapter;
        part normalizer : KAFIL_M2C_MetricNormalizer;
        part networkModel : KAFIL_M2C_PublishedNetworkModel;
        part evaluator : KAFIL_M2C_ResilienceEvaluator;
        part publisher : KAFIL_M2C_Publisher;
    }
    part def KAFIL_MOD_L2_007_M2E_Design :> KAFIL_MOD_L2_007 {
        part factIntake : KAFIL_M2E_FactIntake;
        part temporalNormalizer : KAFIL_M2E_TemporalNormalizer;
        part graphStore : KAFIL_M2E_GraphStoreAdapter;
        part lineageManager : KAFIL_M2E_LineageManager;
        part snapshotPublisher : KAFIL_M2E_SnapshotPublisher;
    }
    part def KAFIL_MOD_L2_009_M2G_Design :> KAFIL_MOD_L2_009 {
        part assetIntake : KAFIL_M2G_AssetIntake;
        part metadataNormalizer : KAFIL_M2G_MetadataNormalizer;
        part featureExtractor : KAFIL_M2G_FeatureExtractor;
        part consistencyEvaluator : KAFIL_M2G_ConsistencyEvaluator;
        part publisher : KAFIL_M2G_Publisher;
    }
    part def KAFIL_MOD_L2_010_M2H_Design :> KAFIL_MOD_L2_010 {
        part canonicalizer : KAFIL_M2H_Canonicalizer;
        part digestService : KAFIL_M2H_DigestService;
        part merkleBuilder : KAFIL_M2H_MerkleBuilder;
        part receiptAdapter : KAFIL_M2H_ReceiptAdapter;
        part verificationAPI : KAFIL_M2H_VerificationAPI;
    }
    // M2-A, M2-D and M2-F are RESTRICTED_REDESIGN and intentionally have no operational structure here.
    // Every approved L2 product is purpose-limited, provenance-bearing, quality/uncertainty aware and non-personal.
    // Parser validation status remains NOT_PARSER_VALIDATED.
}
