package KAFIL_KNW_Analysis_State_Machines {
    public import ScalarValues::*;
    public import KAFIL_KNW_Analysis_Contracts::*;

    item def AnalysisCaseCreated;
    item def EvidenceBound;
    item def AnalysisRequested;
    item def AnalysisWorkerStarted;
    item def AnalysisComputed;
    item def MethodReviewPassed;
    item def HumanReviewAccepted;
    item def HumanReviewRejected;
    item def PublicationQueued;
    item def PublicationCommitted;
    item def HoldApplied;
    item def HumanResumeAuthorized;
    item def HumanStopAuthorized;
    item def AnalysisFaultDetected;

    state def KAFIL_AnalysisCaseLifecycle {
        in attribute identityAndAuthorityValid : Boolean;
        in attribute purposeValid : Boolean;
        in attribute evidenceIntegrityValid : Boolean;
        in attribute methodAssumptionsValid : Boolean;
        in attribute identifiabilitySatisfied : Boolean;
        in attribute reviewerAuthorityValid : Boolean;
        in attribute humanApprovalPresent : Boolean;
        in attribute exactAggregateVersionReviewed : Boolean;
        in attribute destinationPurposeApproved : Boolean;
        in attribute holdConditionPresent : Boolean;

        port analystAndReviewerPort;

        first start then draft;
        then draft;

        state draft;
        state evidenceBound;
        state analysisQueued;
        state analysisRunning;
        state methodReview;
        state humanReview;
        state publishPending;
        state published;
        state hold;
        state rejected;
        state quarantined;
        state cancelled;
        state stopped;

        transition createCase
            first draft
            accept AnalysisCaseCreated via analystAndReviewerPort
            if identityAndAuthorityValid and purposeValid
            then draft;

        transition bindEvidence
            first draft
            accept EvidenceBound via analystAndReviewerPort
            if identityAndAuthorityValid and purposeValid and evidenceIntegrityValid
            then evidenceBound;

        transition requestAnalysis
            first evidenceBound
            accept AnalysisRequested via analystAndReviewerPort
            if identityAndAuthorityValid and purposeValid and evidenceIntegrityValid
            then analysisQueued;

        transition startAnalysis
            first analysisQueued
            accept AnalysisWorkerStarted via analystAndReviewerPort
            if identityAndAuthorityValid and purposeValid
            then analysisRunning;

        transition analysisComplete
            first analysisRunning
            accept AnalysisComputed via analystAndReviewerPort
            then methodReview;

        transition methodReviewPassed
            first methodReview
            accept MethodReviewPassed via analystAndReviewerPort
            if methodAssumptionsValid
            then humanReview;

        transition approvePublication
            first humanReview
            accept HumanReviewAccepted via analystAndReviewerPort
            if identityAndAuthorityValid and reviewerAuthorityValid and humanApprovalPresent and exactAggregateVersionReviewed and destinationPurposeApproved
            then publishPending;

        transition rejectPublication
            first humanReview
            accept HumanReviewRejected via analystAndReviewerPort
            if identityAndAuthorityValid and reviewerAuthorityValid
            then rejected;

        transition commitPublication
            first publishPending
            accept PublicationCommitted via analystAndReviewerPort
            if identityAndAuthorityValid and purposeValid and evidenceIntegrityValid and destinationPurposeApproved
            then published;

        transition queuePublication
            first publishPending
            accept PublicationQueued via analystAndReviewerPort
            then publishPending;

        transition holdFromEvidence
            first evidenceBound
            accept HoldApplied via analystAndReviewerPort
            then hold;

        transition holdFromAnalysis
            first analysisRunning
            accept HoldApplied via analystAndReviewerPort
            then hold;

        transition holdFromReview
            first humanReview
            accept HoldApplied via analystAndReviewerPort
            then hold;

        transition quarantineOnIntegrityFailure
            first evidenceBound
            accept AnalysisFaultDetected via analystAndReviewerPort
            if not evidenceIntegrityValid
            then quarantined;

        transition faultToHold
            first analysisRunning
            accept AnalysisFaultDetected via analystAndReviewerPort
            then hold;

        // HOLD cannot be exited by timer, model output, automated retry or service identity.
        transition humanResume
            first hold
            accept HumanResumeAuthorized via analystAndReviewerPort
            if identityAndAuthorityValid and reviewerAuthorityValid and purposeValid and not holdConditionPresent
            then evidenceBound;

        transition humanStop
            first hold
            accept HumanStopAuthorized via analystAndReviewerPort
            if identityAndAuthorityValid and reviewerAuthorityValid
            then stopped;

        transition cancelBeforePublish
            first evidenceBound
            accept HumanStopAuthorized via analystAndReviewerPort
            if identityAndAuthorityValid
            then cancelled;

        transition cancelDraft
            first draft
            accept HumanStopAuthorized via analystAndReviewerPort
            if identityAndAuthorityValid
            then cancelled;
    }

    // No model or algorithm transition can set PUBLISHED.
    // Published package versions are immutable and can only be superseded by a new review.
    // STOPPED is terminal. Rejected/quarantined states require explicit case disposition.
}
