package KAFIL_AI_Model_Lifecycle_Contracts {
    private import ScalarValues::String;
    private import ScalarValues::Integer;
    private import ScalarValues::*;
    public import KAFIL_Identity_Governance_Contracts::*;

    item def KAFIL_ModelRegistration {
        attribute modelId : String;
        attribute modelVersion : String;
        attribute modelOwnerReference : String;
        attribute domainSystemReference : String;
        attribute artifactDigest : String;
        attribute modelCardReference : String;
        attribute buildProvenanceReference : String;
        attribute sbomReference : String;
        attribute datasetSnapshotReferences : String;
        attribute sourceModuleIds : String;
        attribute implementationGate : String;
        attribute registrationStatus : String;
    }

    item def KAFIL_ModelCard {
        attribute modelId : String;
        attribute modelVersion : String;
        attribute intendedUse : String;
        attribute prohibitedUse : String;
        attribute knownLimitations : String;
        attribute uncertaintyMethod : String;
        attribute outOfDistributionBehavior : String;
        attribute allowedPurposeReferences : String;
        attribute humanReviewConditions : String;
    }

    item def KAFIL_ModelBuildProvenance {
        attribute buildId : String;
        attribute sourceCommitReference : String;
        attribute builderWorkloadIdentityReference : String;
        attribute buildRecipeDigest : String;
        attribute dependencyLockDigest : String;
        attribute datasetSnapshotReferences : String;
        attribute artifactDigest : String;
        attribute sbomReference : String;
        attribute provenanceAttestationReference : String;
    }

    item def KAFIL_ModelEvaluationReport {
        attribute evaluationId : String;
        attribute modelId : String;
        attribute modelVersion : String;
        attribute artifactDigest : String;
        attribute evaluationSuiteVersion : String;
        attribute evaluationDatasetReferences : String;
        attribute metricsReference : String;
        attribute uncertaintyAssessmentReference : String;
        attribute overallResult : String;
        attribute reportDigest : String;
    }

    item def KAFIL_ModelReleaseRequest {
        attribute releaseRequestId : String;
        attribute modelId : String;
        attribute modelVersion : String;
        attribute artifactDigest : String;
        attribute modelCardDigest : String;
        attribute evaluationReportReferences : String;
        attribute policyBundleDigest : String;
        attribute targetSiteReferences : String;
        attribute requestedRolloutStages : String;
        attribute requesterPrincipalReference : String;
        attribute requiredApprovalCount : Integer;
    }

    item def KAFIL_ModelReleaseManifest {
        attribute releaseId : String;
        attribute modelId : String;
        attribute modelVersion : String;
        attribute artifactDigest : String;
        attribute runtimeImageDigest : String;
        attribute modelCardDigest : String;
        attribute evaluationReportReferences : String;
        attribute approvalReferences : String;
        attribute policyBundleDigest : String;
        attribute targetSiteReferences : String;
        attribute signerKeyReference : String;
        attribute signatureReference : String;
        attribute expiresAt : String;
        attribute antiRollbackSequence : Integer;
    }

    item def KAFIL_ModelDeploymentApproval {
        attribute deploymentApprovalId : String;
        attribute releaseId : String;
        attribute releaseManifestDigest : String;
        attribute targetSiteReference : String;
        attribute runtimeProfileReference : String;
        attribute rolloutStage : String;
        attribute approverPrincipalReferences : String;
        attribute decision : String;
        attribute auditCorrelationId : String;
    }

    item def KAFIL_ModelDriftAssessment {
        attribute assessmentId : String;
        attribute modelId : String;
        attribute modelVersion : String;
        attribute releaseId : String;
        attribute targetSiteReference : String;
        attribute baselineReference : String;
        attribute driftMetrics : String;
        attribute telemetryCompleteness : String;
        attribute recommendedDisposition : String;
        attribute automatedPromotionAllowed : Boolean;
    }
}
