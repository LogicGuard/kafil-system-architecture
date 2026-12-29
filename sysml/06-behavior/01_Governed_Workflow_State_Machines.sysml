package KAFIL_Behavior_Architecture {
    private import ScalarValues::Boolean;
    public import KAFIL_Application_Architecture::*;

    // Trigger items are typed workflow signals; they do not represent unrestricted external commands.
    item def BeginAssessment;
    item def AssessmentCompleted;
    item def HumanApprovalRecorded;
    item def HumanRejectionRecorded;
    item def BeginApprovedWork;
    item def ApprovedWorkCompleted;
    item def ReviewAccepted;
    item def SafetyHoldRequested;
    item def SystemFaultDetected;
    item def HumanResumeAuthorized;
    item def HumanStopAuthorized;

    item def OptionSubmitted;
    item def OptionEvaluationCompleted;
    item def OptionRecommended;
    item def OptionApproved;
    item def OptionRejected;
    item def OptionImplementationStarted;
    item def OptionImplementationCompleted;
    item def OptionArchived;

    item def AlertReceived;
    item def AlertTriaged;
    item def AlertAcknowledged;
    item def AlertDismissed;
    item def AlertResolved;
    item def AlertClosed;

    port def KAFIL_OperatorWorkflowPort;

    state def GovernedPlatformWorkflow {
        in attribute identityAndAuthorityValid : Boolean;
        in attribute policyChecksPassed : Boolean;
        in attribute evidenceQualityAccepted : Boolean;
        in attribute humanApprovalPresent : Boolean;
        in attribute humanResumePresent : Boolean;
        in attribute holdConditionPresent : Boolean;

        port operatorPort;

        entry;
        then idle;

        state idle;
        state assessing;
        state deciding;
        state approved;
        state implementing;
        state postImplementationReview;
        state hold;
        state stopped;

        transition beginAssessment
            first idle
            accept BeginAssessment via operatorPort
            if identityAndAuthorityValid == true and policyChecksPassed == true
            then assessing;

        transition assessmentComplete
            first assessing
            accept AssessmentCompleted via operatorPort
            if evidenceQualityAccepted == true and policyChecksPassed == true
            then deciding;

        transition assessmentToHold
            first assessing
            accept SafetyHoldRequested via operatorPort
            then hold;

        transition assessmentFaultToHold
            first assessing
            accept SystemFaultDetected via operatorPort
            then hold;

        transition approveDecision
            first deciding
            accept HumanApprovalRecorded via operatorPort
            if identityAndAuthorityValid == true and policyChecksPassed == true and humanApprovalPresent == true
            then approved;

        transition rejectDecision
            first deciding
            accept HumanRejectionRecorded via operatorPort
            if identityAndAuthorityValid == true
            then idle;

        transition decisionToHold
            first deciding
            accept SafetyHoldRequested via operatorPort
            then hold;

        transition approveToHold
            first approved
            accept SafetyHoldRequested via operatorPort
            then hold;

        transition beginApprovedWork
            first approved
            accept BeginApprovedWork via operatorPort
            if identityAndAuthorityValid == true and policyChecksPassed == true and humanApprovalPresent == true
            then implementing;

        transition implementationToHold
            first implementing
            accept SafetyHoldRequested via operatorPort
            then hold;

        transition implementationFaultToHold
            first implementing
            accept SystemFaultDetected via operatorPort
            then hold;

        transition implementationComplete
            first implementing
            accept ApprovedWorkCompleted via operatorPort
            then postImplementationReview;

        transition reviewToIdle
            first postImplementationReview
            accept ReviewAccepted via operatorPort
            if identityAndAuthorityValid == true
            then idle;

        transition reviewToHold
            first postImplementationReview
            accept SafetyHoldRequested via operatorPort
            then hold;

        // HOLD cannot be exited by timer, model output, automated policy loop or service retry.
        // Only a separately authenticated human authorization may resume the workflow.
        transition humanResumeFromHold
            first hold
            accept HumanResumeAuthorized via operatorPort
            if identityAndAuthorityValid == true and policyChecksPassed == true and humanResumePresent == true and holdConditionPresent == true == false
            then assessing;

        transition humanStopFromHold
            first hold
            accept HumanStopAuthorized via operatorPort
            if identityAndAuthorityValid == true
            then stopped;

        transition idleToHold
            first idle
            accept SafetyHoldRequested via operatorPort
            then hold;

        transition idleToStopped
            first idle
            accept HumanStopAuthorized via operatorPort
            if identityAndAuthorityValid == true
            then stopped;

        transition decidingToStopped
            first deciding
            accept HumanStopAuthorized via operatorPort
            if identityAndAuthorityValid == true
            then stopped;

        transition approvedToStopped
            first approved
            accept HumanStopAuthorized via operatorPort
            if identityAndAuthorityValid == true
            then stopped;

        transition assessingToStopped
            first assessing
            accept HumanStopAuthorized via operatorPort
            if identityAndAuthorityValid == true
            then stopped;

        transition implementingToStopped
            first implementing
            accept HumanStopAuthorized via operatorPort
            if identityAndAuthorityValid == true
            then stopped;

        transition reviewToStopped
            first postImplementationReview
            accept HumanStopAuthorized via operatorPort
            if identityAndAuthorityValid == true
            then stopped;

        transition decidingFaultToHold
            first deciding
            accept SystemFaultDetected via operatorPort
            then hold;

        transition approvedFaultToHold
            first approved
            accept SystemFaultDetected via operatorPort
            then hold;

        transition reviewFaultToHold
            first postImplementationReview
            accept SystemFaultDetected via operatorPort
            then hold;

        transition idleFaultToHold
            first idle
            accept SystemFaultDetected via operatorPort
            then hold;
    }

    state def LawfulOptionLifecycle {
        in attribute policyChecksPassed : Boolean;
        in attribute reviewerAuthorityValid : Boolean;
        in attribute humanApprovalPresent : Boolean;

        port reviewPort;

        entry;
        then draft;

        state draft;
        state evaluated;
        state recommended;
        state approved;
        state rejected;
        state implementationInProgress;
        state implemented;
        state archived;
        state hold;

        transition submitOption
            first draft
            accept OptionSubmitted via reviewPort
            if reviewerAuthorityValid == true
            then evaluated;

        transition evaluateOption
            first evaluated
            accept OptionEvaluationCompleted via reviewPort
            if policyChecksPassed == true
            then recommended;

        transition recommendToHold
            first evaluated
            accept SafetyHoldRequested via reviewPort
            then hold;

        transition approveOption
            first recommended
            accept OptionApproved via reviewPort
            if reviewerAuthorityValid == true and policyChecksPassed == true and humanApprovalPresent == true
            then approved;

        transition rejectOption
            first recommended
            accept OptionRejected via reviewPort
            if reviewerAuthorityValid == true
            then rejected;

        transition approvedToImplementation
            first approved
            accept OptionImplementationStarted via reviewPort
            if reviewerAuthorityValid == true and policyChecksPassed == true and humanApprovalPresent == true
            then implementationInProgress;

        transition completeImplementation
            first implementationInProgress
            accept OptionImplementationCompleted via reviewPort
            then implemented;

        transition optionToHold
            first recommended
            accept SafetyHoldRequested via reviewPort
            then hold;

        transition implementationToHold
            first implementationInProgress
            accept SafetyHoldRequested via reviewPort
            then hold;

        transition archiveImplemented
            first implemented
            accept OptionArchived via reviewPort
            if reviewerAuthorityValid == true
            then archived;

        transition archiveRejected
            first rejected
            accept OptionArchived via reviewPort
            if reviewerAuthorityValid == true
            then archived;

        // Any return from HOLD requires human authority and cleared hold condition.
        transition resumeOptionReview
            first hold
            accept HumanResumeAuthorized via reviewPort
            if reviewerAuthorityValid == true and policyChecksPassed == true
            then evaluated;

        transition rejectFromHold
            first hold
            accept HumanStopAuthorized via reviewPort
            if reviewerAuthorityValid == true
            then rejected;
    }

    state def OperationalAlertLifecycle {
        in attribute alertOwnerAssigned : Boolean;
        in attribute triageCompleted : Boolean;
        in attribute authorizedResponder : Boolean;

        port alertPort;

        entry;
        then raised;

        state raised;
        state triaged;
        state active;
        state dismissed;
        state resolved;
        state closed;

        transition startTriage
            first raised
            accept AlertTriaged via alertPort
            if triageCompleted == true and alertOwnerAssigned == true
            then triaged;

        transition activateAlert
            first triaged
            accept AlertAcknowledged via alertPort
            if authorizedResponder == true
            then active;

        transition dismissAlert
            first triaged
            accept AlertDismissed via alertPort
            if authorizedResponder == true
            then dismissed;

        transition resolveActiveAlert
            first active
            accept AlertResolved via alertPort
            if authorizedResponder == true
            then resolved;

        transition resolveRaisedAlert
            first raised
            accept AlertResolved via alertPort
            if authorizedResponder == true
            then resolved;

        transition closeResolvedAlert
            first resolved
            accept AlertClosed via alertPort
            if authorizedResponder == true
            then closed;

        transition closeDismissedAlert
            first dismissed
            accept AlertClosed via alertPort
            if authorizedResponder == true
            then closed;
    }
}

