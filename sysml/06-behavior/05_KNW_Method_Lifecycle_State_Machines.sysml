package KAFIL_KNW_Method_Lifecycle_State_Machines {
    public import ScalarValues::*;
    public import KAFIL_KNW_Method_Governance_Contracts::*;

    // Method profiles are governed independently from model artifacts and run records.
    // Approval is purpose/classification/deployment-profile specific and never automatic.
    state def KAFIL_KNW_MethodProfileLifecycle {
        first start then draft;
        state draft;
        state technicalReview;
        state validationPending;
        state approvedForIntendedUse;
        state suspended;
        state revoked;
        state retired;

        transition submitForTechnicalReview first draft then technicalReview;
        transition technicalReviewAccepted first technicalReview then validationPending;
        transition technicalReviewRejected first technicalReview then draft;
        transition validationPassed first validationPending then approvedForIntendedUse;
        transition validationFailed first validationPending then draft;
        transition suspendApproval first approvedForIntendedUse then suspended;
        transition restoreAfterRevalidation first suspended then validationPending;
        transition revokeProfile first approvedForIntendedUse then revoked;
        transition revokeSuspended first suspended then revoked;
        transition retireApproved first approvedForIntendedUse then retired;
        transition retireRevoked first revoked then retired;
    }

    // Only the approved profile/model/purpose tuple can pass the authorization gate.
    state def KAFIL_KNW_MethodRunLifecycle {
        first start then requested;
        state requested;
        state purposeAuthorized;
        state datasetReadinessAssessed;
        state methodProfileVerified;
        state modelApprovalVerified;
        state queued;
        state running;
        state validation;
        state humanReview;
        state completed;
        state hold;
        state rejected;
        state failed;
        state cancelled;

        transition authorizePurpose first requested then purposeAuthorized;
        transition denyPurpose first requested then rejected;
        transition datasetReady first purposeAuthorized then datasetReadinessAssessed;
        transition datasetNotReady first purposeAuthorized then hold;
        transition methodApproved first datasetReadinessAssessed then methodProfileVerified;
        transition methodNotApproved first datasetReadinessAssessed then hold;
        transition modelApproved first methodProfileVerified then modelApprovalVerified;
        transition modelNotApproved first methodProfileVerified then hold;
        transition queueRun first modelApprovalVerified then queued;
        transition startRun first queued then running;
        transition runSucceeded first running then validation;
        transition runFailed first running then failed;
        transition validationAccepted first validation then humanReview;
        transition validationHeld first validation then hold;
        transition reviewAccepted first humanReview then completed;
        transition reviewRejected first humanReview then rejected;
        transition cancelRequested first requested then cancelled;
        transition cancelQueued first queued then cancelled;
        transition cancelRun first running then cancelled;
    }

    // The KNW-01 prototype does not implement these method workers. Its persisted
    // request state remains RECORDED_NOT_EXECUTED_WORKER_AND_SYS_PLT_004_VERIFIER_PENDING.
}
