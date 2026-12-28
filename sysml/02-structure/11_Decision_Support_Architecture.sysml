package KAFIL_Decision_Support_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_KNW_Analysis_Contracts::*;

    item def KAFIL_DecisionCase {
        attribute decisionCaseId : String;
        attribute aggregateVersion : Integer;
        attribute declaredPurpose : String;
        attribute decisionScope : String;
        attribute classification : String;
        attribute retentionPolicyReference : String;
        attribute authorizationReceiptReference : String;
        attribute lifecycleState : String;
        attribute ownerPrincipalReference : String;
        attribute createdAt : String;
        attribute updatedAt : String;
    }

    item def KAFIL_DecisionEvidenceBinding {
        attribute bindingId : String;
        attribute sourcePackageReference : String;
        attribute sourcePackageVersion : String;
        attribute manifestDigest : String;
        attribute lineageReference : String;
        attribute evidenceAuthorityReference : String;
        attribute bindingVerificationStatus : String;
    }

    item def KAFIL_DecisionOption {
        attribute optionId : String;
        attribute optionSetVersion : String;
        attribute optionDescription : String;
        attribute lawfulScopeReference : String;
        attribute assumptions : String;
        attribute limitations : String;
        attribute authorReference : String;
    }

    item def KAFIL_DecisionCriteriaSet {
        attribute criteriaSetId : String;
        attribute criteriaSetVersion : String;
        attribute criteriaDefinitionReference : String;
        attribute weightSetReference : String;
        attribute normalizationMethodReference : String;
        attribute constraintSetReference : String;
        attribute rationaleReference : String;
    }

    item def KAFIL_DecisionEvaluationRun {
        attribute evaluationRunId : String;
        attribute decisionCaseReference : String;
        attribute evidenceSnapshotReference : String;
        attribute optionSetVersion : String;
        attribute criteriaSetVersion : String;
        attribute methodProfileReference : String;
        attribute methodProfileVersion : String;
        attribute modelVersionReference : String;
        attribute reproducibilityManifestReference : String;
        attribute uncertaintyAndSensitivityReference : String;
        attribute resultDigest : String;
    }

    item def KAFIL_DecisionReviewPackage {
        attribute reviewPackageId : String;
        attribute decisionCaseReference : String;
        attribute reviewedAggregateVersion : Integer;
        attribute evidenceCoverageReference : String;
        attribute explanationReference : String;
        attribute uncertaintyAndSensitivityReference : String;
        attribute contradictionsAndGapsReference : String;
        attribute limitationManifestReference : String;
        attribute reviewerAssignmentReference : String;
    }

    item def KAFIL_HumanDecisionRecord {
        attribute decisionRecordId : String;
        attribute decisionCaseReference : String;
        attribute exactReviewedAggregateVersion : Integer;
        attribute reviewerPrincipalReference : String;
        attribute reviewerAuthorityReceipt : String;
        attribute decision : String;
        attribute rationaleReference : String;
        attribute approvedPurpose : String;
        attribute approvedConsumerScopes : String;
        attribute decidedAt : String;
    }

    item def KAFIL_DecisionPublicationReceipt {
        attribute publicationIntentId : String;
        attribute decisionRecordReference : String;
        attribute consumerReference : String;
        attribute consumerScope : String;
        attribute policyDecisionReference : String;
        attribute brokerOrConsumerAcknowledgementReference : String;
        attribute publicationStatus : String;
    }

    part def KAFIL_DEC_C01;
    part def KAFIL_DEC_C02;
    part def KAFIL_DEC_C03;
    part def KAFIL_DEC_C04;
    part def KAFIL_DEC_C05;
    part def KAFIL_DEC_C06;
    part def KAFIL_DEC_C07;
    part def KAFIL_DEC_C08;
    part def KAFIL_DEC_C09;
    part def KAFIL_DEC_C10;
    part def KAFIL_DEC_C11;
    part def KAFIL_DEC_C12;

    part def KAFIL_SYS_DOM_004_Decision_Support :> KAFIL_SYS_DOM_004 {
        part decisionCaseAndReviewManager : KAFIL_DEC_C01;
        part evidenceAndProvenanceBinder : KAFIL_DEC_C02;
        part optionAndCriteriaRegistry : KAFIL_DEC_C03;
        part multiCriteriaEvaluationEngine : KAFIL_DEC_C04;
        part riskAndSensitivityReview : KAFIL_DEC_C05;
        part explanationAndRationaleComposer : KAFIL_DEC_C06;
        part humanApprovalAndDecisionLedger : KAFIL_DEC_C07;
        part purposeAndPolicyEligibilityAdapter : KAFIL_DEC_C08;
        part methodAndModelQualificationAdapter : KAFIL_DEC_C09;
        part decisionPublicationAndConsumerGate : KAFIL_DEC_C10;
        part auditRetentionAndLegalHoldAdapter : KAFIL_DEC_C11;
        part evaluationReproducibilityAndQualityLedger : KAFIL_DEC_C12;
    }

    // DEC-02 remains restricted/source-trace only and is intentionally not allocated.
    // These are logical components, not independent deployable services.
    // Policy, identity, model authority, planning state and workflow ownership remain external.
}
