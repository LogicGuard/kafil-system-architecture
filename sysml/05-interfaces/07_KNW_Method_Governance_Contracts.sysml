package KAFIL_KNW_Method_Governance_Contracts {
    public import ScalarValues::*;
    public import KAFIL_KNW_Analysis_Contracts::*;

    // Logical contracts only; no method or model is approved by this package.
    item def KNWMethodProfile {
        attribute methodProfileId : String;
        attribute methodProfileVersion : String;
        attribute moduleId : String;
        attribute methodType : String;
        attribute methodFamily : String;
        attribute intendedScopes : String;
        attribute inputContractReferences : String;
        attribute outputContractReferences : String;
        attribute assumptions : String;
        attribute preconditions : String;
        attribute validationControls : String;
        attribute stopConditions : String;
        attribute outputSemantics : String;
        attribute methodOwnerReference : String;
        attribute approvalState : String;
    }

    item def KNWMethodProfileApproval {
        attribute approvalReference : String;
        attribute methodProfileId : String;
        attribute methodProfileVersion : String;
        attribute modelVersionReference : String;
        attribute purposeId : String;
        attribute classification : String;
        attribute deploymentProfile : String;
        attribute reviewerReferences : String;
        attribute approvalDecision : String;
        attribute approvedAt : String;
        attribute expiresAt : String;
    }

    item def KNWDatasetReadinessAssessment {
        attribute assessmentId : String;
        attribute analysisCaseReference : String;
        attribute datasetReference : String;
        attribute datasetDigest : String;
        attribute variableDictionaryReference : String;
        attribute temporalSemantics : String;
        attribute missingnessAssessment : String;
        attribute measurementAssessment : String;
        attribute selectionBiasAssessment : String;
        attribute temporalLeakageStatus : String;
        attribute confounderInventoryReference : String;
        attribute overlapSupportStatus : String;
        attribute aggregationCompliance : String;
        attribute readinessDecision : String;
        attribute limitations : String;
    }

    item def KNWCausalValidationReport {
        attribute validationReportId : String;
        attribute causalModelAssessmentReference : String;
        attribute methodProfileReference : String;
        attribute graphRepresentation : String;
        attribute stabilityAssessment : String;
        attribute equivalenceHandling : String;
        attribute confounderAssessment : String;
        attribute temporalLeakageStatus : String;
        attribute negativeControlStatus : String;
        attribute sensitivityAssessmentReference : String;
        attribute validationDecision : String;
        attribute limitations : String;
    }

    item def KNWCounterfactualIdentificationReport {
        attribute reportId : String;
        attribute counterfactualAssessmentReference : String;
        attribute estimandReference : String;
        attribute identificationStatus : String;
        attribute consistencyStatus : String;
        attribute exchangeabilityStatus : String;
        attribute positivityStatus : String;
        attribute measurementStatus : String;
        attribute temporalLeakageStatus : String;
        attribute confounderSensitivityReference : String;
        attribute numericEstimatePermitted : Boolean;
        attribute decision : String;
        attribute limitations : String;
    }

    item def KNWMethodExecutionReceipt {
        attribute methodRunId : String;
        attribute methodProfileReference : String;
        attribute modelVersionReference : String;
        attribute methodApprovalReference : String;
        attribute datasetReadinessReference : String;
        attribute executionStatus : String;
        attribute validationReportReference : String;
        attribute outputReference : String;
        attribute reproducibilityManifestReference : String;
    }
}
