package KAFIL_AI_Model_Lifecycle_State_Machines {
    public import KAFIL_AI_ML_Model_Governance_Architecture::*;
    public import KAFIL_AI_Model_Lifecycle_Contracts::*;

    item def ModelRegistrationAccepted;
    item def DataAuthorityApproved;
    item def BuildCompleted;
    item def EvaluationPassed;
    item def EvaluationFailed;
    item def SafetySecurityReviewPassed;
    item def HumanModelApprovalGranted;
    item def ArtifactSigned;
    item def CentralCompatibilityPassed;
    item def EdgeSiteCompatibilityPassed;
    item def DeploymentStageApproved;
    item def CanaryHealthPassed;
    item def HumanPromotionApproved;
    item def HumanPromotionRejected;
    item def HealthGateFailed;
    item def DriftCritical;
    item def ReleaseSuspended;
    item def ReleaseRevoked;
    item def HumanRollbackApproved;
    item def ModelRetired;

    state def ModelReleaseLifecycle {
        state draft;
        state registered;
        state dataApproved;
        state built;
        state evaluated;
        state safetySecurityReviewed;
        state humanApproved;
        state signed;
        state centralReady;
        state edgeEligible;
        state staged;
        state canary;
        state promotionPending;
        state promotionRejected;
        state active;
        state onHold;
        state quarantined;
        state suspended;
        state revoked;
        state retired;

        transition registerModel
            first draft
            accept ModelRegistrationAccepted
            then registered;

        transition approveData
            first registered
            accept DataAuthorityApproved
            then dataApproved;

        transition completeBuild
            first dataApproved
            accept BuildCompleted
            then built;

        transition evaluationPass
            first built
            accept EvaluationPassed
            then evaluated;

        transition evaluationFail
            first built
            accept EvaluationFailed
            then onHold;

        transition securityReviewPass
            first evaluated
            accept SafetySecurityReviewPassed
            then safetySecurityReviewed;

        transition approveRelease
            first safetySecurityReviewed
            accept HumanModelApprovalGranted
            then humanApproved;

        transition signArtifact
            first humanApproved
            accept ArtifactSigned
            then signed;

        transition centralCompatibility
            first signed
            accept CentralCompatibilityPassed
            then centralReady;

        transition edgeCompatibility
            first centralReady
            accept EdgeSiteCompatibilityPassed
            then edgeEligible;

        transition stageRelease
            first centralReady
            accept DeploymentStageApproved
            then staged;

        transition stageEdgeRelease
            first edgeEligible
            accept DeploymentStageApproved
            then staged;

        transition beginCanary
            first staged
            accept DeploymentStageApproved
            then canary;

        transition passCanary
            first canary
            accept CanaryHealthPassed
            then promotionPending;

        transition rejectPromotion
            first promotionPending
            accept HumanPromotionRejected
            then promotionRejected;

        transition retireRejectedPromotion
            first promotionRejected
            accept ModelRetired
            then retired;

        transition canaryHealthFailure
            first canary
            accept HealthGateFailed
            then onHold;

        transition canaryDriftHold
            first canary
            accept DriftCritical
            then onHold;

        transition revokeCanary
            first canary
            accept ReleaseRevoked
            then revoked;

        transition revokePromotionPending
            first promotionPending
            accept ReleaseRevoked
            then revoked;

        transition revokePromotionRejected
            first promotionRejected
            accept ReleaseRevoked
            then revoked;

        transition revokeStaged
            first staged
            accept ReleaseRevoked
            then revoked;

        transition revokeCentralReady
            first centralReady
            accept ReleaseRevoked
            then revoked;

        transition revokeEdgeEligible
            first edgeEligible
            accept ReleaseRevoked
            then revoked;

        transition humanActivate
            first promotionPending
            accept HumanPromotionApproved
            then active;

        transition holdOnFailure
            first active
            accept HealthGateFailed
            then onHold;

        transition driftHold
            first active
            accept DriftCritical
            then onHold;

        transition quarantineOnRevocation
            first active
            accept ReleaseSuspended
            then quarantined;

        transition revokeActive
            first active
            accept ReleaseRevoked
            then revoked;

        transition revokeHeld
            first onHold
            accept ReleaseRevoked
            then revoked;

        transition rollbackApproval
            first onHold
            accept HumanRollbackApproved
            then staged;

        transition retireRelease
            first revoked
            accept ModelRetired
            then retired;
    }

    // The state machine is a proposed lifecycle, not executable authority.
    // HumanPromotionApproved is mandatory before an artifact becomes ACTIVE.
    // A health/drift signal may HOLD or QUARANTINE only; it cannot approve or promote.
    // Edge validity leases cannot be extended by a disconnected node.
    // Revoked artifacts cannot be used as rollback targets.
}
