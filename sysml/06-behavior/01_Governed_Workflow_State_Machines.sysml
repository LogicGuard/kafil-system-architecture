package KAFIL_Behavior_Architecture {
    private import ScalarValues::String;
    public import KAFIL_Application_Architecture::*;

    // Authorization/evidence envelopes make transition preconditions explicit.
    // State machines consume validated decisions, not untrusted Boolean flags.
    item def KAFIL_AuthorizedWorkflowDecision {
        attribute principalReference : String;
        attribute authorityReference : String;
        attribute authorizationDecisionReference : String;
        attribute policyBundleDigest : String;
        attribute purposeReference : String;
        attribute validUntil : String;
        attribute auditCorrelationId : String;
    }

    item def KAFIL_HumanApprovalEvidence :> KAFIL_AuthorizedWorkflowDecision {
        attribute approvalEvidenceReference : String;
        attribute subjectReference : String;
        attribute subjectVersion : String;
        attribute subjectDigest : String;
        attribute separationOfDutiesEvidenceReference : String;
    }

    item def KAFIL_ValidatedEvidenceDisposition {
        attribute evidencePackageReference : String;
        attribute qualityAssessmentReference : String;
        attribute policyDecisionReference : String;
        attribute producerReference : String;
        attribute auditCorrelationId : String;
        attribute validatedAt : String;
    }

    // Incoming commands / observed facts.
    item def BeginAssessment;
    item def AssessmentCompleted;
    item def HumanApprovalRecorded;
    item def HumanRejectionRecorded;
    item def BeginApprovedWork;
    item def ApprovedWorkCompleted;
    item def ReviewAccepted;
    item def SafetyHoldRequested {
        attribute requesterPrincipalReference : String;
        attribute authorityReference : String;
        attribute holdReasonReference : String;
        attribute safetyEvidenceReference : String;
        attribute auditCorrelationId : String;
        attribute requestedAt : String;
    }
    item def SystemFaultDetected {
        attribute componentReference : String;
        attribute faultRecordReference : String;
        attribute impactReference : String;
        attribute detectedAt : String;
        attribute auditCorrelationId : String;
    }
    item def HumanResumeAuthorized;
    item def HumanStopAuthorized;

    // Validated outcomes consumed by the governed state machines.
    item def AssessmentAuthorizationGranted :> KAFIL_AuthorizedWorkflowDecision;
    item def AssessmentEvidenceAccepted :> KAFIL_ValidatedEvidenceDisposition;
    item def DecisionApprovalAuthorized :> KAFIL_HumanApprovalEvidence;
    item def DecisionRejectionAuthorized :> KAFIL_AuthorizedWorkflowDecision;
    item def ApprovedWorkAuthorizationGranted :> KAFIL_HumanApprovalEvidence;
    item def ApprovedWorkCompletionValidated :> KAFIL_ValidatedEvidenceDisposition;
    item def PostImplementationReviewAccepted :> KAFIL_ValidatedEvidenceDisposition;
    item def WorkflowResumeAuthorized :> KAFIL_HumanApprovalEvidence;
    item def WorkflowStopAuthorized :> KAFIL_AuthorizedWorkflowDecision;

    item def OptionSubmitted;
    item def OptionEvaluationCompleted;
    item def OptionRecommended;
    item def OptionApproved;
    item def OptionRejected;
    item def OptionImplementationStarted;
    item def OptionImplementationCompleted;
    item def OptionArchived;

    item def OptionSubmissionAuthorized :> KAFIL_AuthorizedWorkflowDecision;
    item def OptionEvaluationAccepted :> KAFIL_ValidatedEvidenceDisposition;
    item def OptionApprovalAuthorized :> KAFIL_HumanApprovalEvidence;
    item def OptionRejectionAuthorized :> KAFIL_AuthorizedWorkflowDecision;
    item def OptionImplementationAuthorized :> KAFIL_HumanApprovalEvidence;
    item def OptionImplementationValidated :> KAFIL_ValidatedEvidenceDisposition;
    item def OptionArchivalAuthorized :> KAFIL_AuthorizedWorkflowDecision;
    item def OptionReviewResumptionAuthorized :> KAFIL_HumanApprovalEvidence;
    item def OptionTerminationAuthorized :> KAFIL_AuthorizedWorkflowDecision;

    item def AlertReceived;
    item def AlertTriaged;
    item def AlertAcknowledged;
    item def AlertDismissed;
    item def AlertResolved;
    item def AlertClosed;

    item def AlertTriageAndAssignmentAccepted :> KAFIL_ValidatedEvidenceDisposition {
        attribute alertReference : String;
        attribute assignedOwnerReference : String;
        attribute triageRecordReference : String;
    }
    item def AlertResponseAuthorized :> KAFIL_AuthorizedWorkflowDecision {
        attribute alertReference : String;
        attribute responderAssignmentReference : String;
    }
    item def AlertDismissalAuthorized :> KAFIL_AuthorizedWorkflowDecision {
        attribute alertReference : String;
        attribute dismissalRationaleReference : String;
    }
    item def AlertResolutionAuthorized :> KAFIL_ValidatedEvidenceDisposition {
        attribute alertReference : String;
        attribute remediationEvidenceReference : String;
    }
    item def AlertClosureAuthorized :> KAFIL_AuthorizedWorkflowDecision {
        attribute alertReference : String;
        attribute closureReviewReference : String;
    }

    port def KAFIL_OperatorWorkflowPort;

    state def GovernedPlatformWorkflow {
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
            accept AssessmentAuthorizationGranted via operatorPort
            then assessing;

        transition assessmentComplete
            first assessing
            accept AssessmentEvidenceAccepted via operatorPort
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
            accept DecisionApprovalAuthorized via operatorPort
            then approved;

        transition rejectDecision
            first deciding
            accept DecisionRejectionAuthorized via operatorPort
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
            accept ApprovedWorkAuthorizationGranted via operatorPort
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
            accept ApprovedWorkCompletionValidated via operatorPort
            then postImplementationReview;

        transition reviewToIdle
            first postImplementationReview
            accept PostImplementationReviewAccepted via operatorPort
            then idle;

        transition reviewToHold
            first postImplementationReview
            accept SafetyHoldRequested via operatorPort
            then hold;

        // HOLD cannot be exited by timer, model output, automated policy loop or service retry.
        // Only a separately authenticated human authorization may resume the workflow.
        transition humanResumeFromHold
            first hold
            accept WorkflowResumeAuthorized via operatorPort
            then assessing;

        transition humanStopFromHold
            first hold
            accept WorkflowStopAuthorized via operatorPort
            then stopped;

        transition idleToHold
            first idle
            accept SafetyHoldRequested via operatorPort
            then hold;

        transition idleToStopped
            first idle
            accept WorkflowStopAuthorized via operatorPort
            then stopped;

        transition decidingToStopped
            first deciding
            accept WorkflowStopAuthorized via operatorPort
            then stopped;

        transition approvedToStopped
            first approved
            accept WorkflowStopAuthorized via operatorPort
            then stopped;

        transition assessingToStopped
            first assessing
            accept WorkflowStopAuthorized via operatorPort
            then stopped;

        transition implementingToStopped
            first implementing
            accept WorkflowStopAuthorized via operatorPort
            then stopped;

        transition reviewToStopped
            first postImplementationReview
            accept WorkflowStopAuthorized via operatorPort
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
            accept OptionSubmissionAuthorized via reviewPort
            then evaluated;

        transition evaluateOption
            first evaluated
            accept OptionEvaluationAccepted via reviewPort
            then recommended;

        transition recommendToHold
            first evaluated
            accept SafetyHoldRequested via reviewPort
            then hold;

        transition approveOption
            first recommended
            accept OptionApprovalAuthorized via reviewPort
            then approved;

        transition rejectOption
            first recommended
            accept OptionRejectionAuthorized via reviewPort
            then rejected;

        transition approvedToImplementation
            first approved
            accept OptionImplementationAuthorized via reviewPort
            then implementationInProgress;

        transition completeImplementation
            first implementationInProgress
            accept OptionImplementationValidated via reviewPort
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
            accept OptionArchivalAuthorized via reviewPort
            then archived;

        transition archiveRejected
            first rejected
            accept OptionArchivalAuthorized via reviewPort
            then archived;

        // Any return from HOLD requires explicit reviewer, policy and human authority evidence.
        transition resumeOptionReview
            first hold
            accept OptionReviewResumptionAuthorized via reviewPort
            then evaluated;

        transition rejectFromHold
            first hold
            accept OptionTerminationAuthorized via reviewPort
            then rejected;
    }

    state def OperationalAlertLifecycle {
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
            accept AlertTriageAndAssignmentAccepted via alertPort
            then triaged;

        transition activateAlert
            first triaged
            accept AlertResponseAuthorized via alertPort
            then active;

        transition dismissAlert
            first triaged
            accept AlertDismissalAuthorized via alertPort
            then dismissed;

        transition resolveActiveAlert
            first active
            accept AlertResolutionAuthorized via alertPort
            then resolved;

        transition resolveRaisedAlert
            first raised
            accept AlertResolutionAuthorized via alertPort
            then resolved;

        transition closeResolvedAlert
            first resolved
            accept AlertClosureAuthorized via alertPort
            then closed;

        transition closeDismissedAlert
            first dismissed
            accept AlertClosureAuthorized via alertPort
            then closed;
    }
}
