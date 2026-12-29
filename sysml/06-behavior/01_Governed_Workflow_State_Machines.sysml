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


    // Cross-system lifecycle state machines added for visualization and scenario verification.
    // All accepted transitions consume validated evidence/authority records rather than raw flags.

    item def SimulationRunSubmissionAuthorized :> KAFIL_HumanApprovalEvidence {
        attribute experimentCharterReference : String;
        attribute experimentCharterDigest : String;
    }
    item def SimulationExecutionAuthorized :> KAFIL_AuthorizedWorkflowDecision {
        attribute authorizationReceiptReference : String;
        attribute modelReleaseReference : String;
        attribute datasetSnapshotReference : String;
        attribute resourceBudgetReference : String;
    }
    item def SimulationQuotaAdmitted :> KAFIL_ValidatedEvidenceDisposition {
        attribute queueAdmissionReference : String;
        attribute resourceReservationReference : String;
    }
    item def SimulationWorkerStarted {
        attribute runReference : String;
        attribute workerIdentityReference : String;
        attribute executionEnvelopeReference : String;
        attribute startedAt : String;
    }
    item def SimulationEngineCompletionReported {
        attribute runReference : String;
        attribute resultEnvelopeReference : String;
        attribute executionStatus : String;
        attribute resultDigest : String;
        attribute completedAt : String;
    }
    item def SimulationEngineFailureReported {
        attribute runReference : String;
        attribute failureCodeReference : String;
        attribute diagnosticEvidenceReference : String;
    }
    item def SimulationWorkerOutcomeUnknown {
        attribute runReference : String;
        attribute lastHeartbeatReference : String;
        attribute workerLeaseReference : String;
    }
    item def SimulationWorkerOutcomeReconciled :> KAFIL_ValidatedEvidenceDisposition {
        attribute runReference : String;
        attribute finalWorkerStateReference : String;
        attribute outputDigestSetReference : String;
    }
    item def SimulationCancellationAuthorized :> KAFIL_AuthorizedWorkflowDecision {
        attribute runReference : String;
        attribute cancellationReasonReference : String;
    }
    item def SimulationCancellationConfirmed :> KAFIL_ValidatedEvidenceDisposition {
        attribute runReference : String;
        attribute workerTerminationEvidenceReference : String;
    }
    item def SimulationResultPublicationApproved :> KAFIL_HumanApprovalEvidence {
        attribute runReference : String;
        attribute resultDigest : String;
        attribute calibrationEvidenceReference : String;
        attribute independentValidationEvidenceReference : String;
        attribute limitationsReviewReference : String;
    }
    item def SimulationResultPublicationRejected :> KAFIL_AuthorizedWorkflowDecision {
        attribute runReference : String;
        attribute rejectionRationaleReference : String;
    }
    item def SimulationResultHeld :> KAFIL_AuthorizedWorkflowDecision {
        attribute runReference : String;
        attribute holdReasonReference : String;
    }
    item def SimulationReviewResumeAuthorized :> KAFIL_HumanApprovalEvidence {
        attribute runReference : String;
        attribute remediationEvidenceReference : String;
    }

    state def KAFIL_SimulationRunLifecycle {
        port simulationPort;
        entry;
        then draft;

        state draft;
        state charterReview;
        state authorized;
        state queued;
        state running;
        state cancellationPending;
        state reconciliationRequired;
        state resultsReview;
        state held;
        state released;
        state rejected;
        state cancelled;
        state failed;

        transition submitRun
            first draft
            accept SimulationRunSubmissionAuthorized via simulationPort
            then charterReview;

        transition authorizeRun
            first charterReview
            accept SimulationExecutionAuthorized via simulationPort
            then authorized;

        transition admitRun
            first authorized
            accept SimulationQuotaAdmitted via simulationPort
            then queued;

        transition startRun
            first queued
            accept SimulationWorkerStarted via simulationPort
            then running;

        transition completeRun
            first running
            accept SimulationEngineCompletionReported via simulationPort
            then resultsReview;

        transition failRun
            first running
            accept SimulationEngineFailureReported via simulationPort
            then failed;

        transition uncertainWorkerOutcome
            first running
            accept SimulationWorkerOutcomeUnknown via simulationPort
            then reconciliationRequired;

        transition reconcileCompletedWorker
            first reconciliationRequired
            accept SimulationWorkerOutcomeReconciled via simulationPort
            then resultsReview;

        transition reconcileFailedWorker
            first reconciliationRequired
            accept SimulationEngineFailureReported via simulationPort
            then failed;

        transition cancelQueuedRun
            first queued
            accept SimulationCancellationAuthorized via simulationPort
            then cancelled;

        transition requestRunningCancellation
            first running
            accept SimulationCancellationAuthorized via simulationPort
            then cancellationPending;

        transition confirmWorkerCancellation
            first cancellationPending
            accept SimulationCancellationConfirmed via simulationPort
            then cancelled;

        transition uncertainCancellation
            first cancellationPending
            accept SimulationWorkerOutcomeUnknown via simulationPort
            then reconciliationRequired;

        transition publishReviewedResult
            first resultsReview
            accept SimulationResultPublicationApproved via simulationPort
            then released;

        transition rejectResult
            first resultsReview
            accept SimulationResultPublicationRejected via simulationPort
            then rejected;

        transition holdResult
            first resultsReview
            accept SimulationResultHeld via simulationPort
            then held;

        transition resumeHeldReview
            first held
            accept SimulationReviewResumeAuthorized via simulationPort
            then resultsReview;
    }

    item def IntegrationRegistrationSubmitted :> KAFIL_AuthorizedWorkflowDecision {
        attribute integrationId : String;
        attribute accountableOwnerReference : String;
        attribute purposeReference : String;
        attribute interfaceScopeReference : String;
    }
    item def IntegrationOwnerVerified :> KAFIL_ValidatedEvidenceDisposition;
    item def IntegrationContractReviewPassed :> KAFIL_ValidatedEvidenceDisposition;
    item def IntegrationSecurityReviewPassed :> KAFIL_ValidatedEvidenceDisposition;
    item def ProviderConsumerCompatibilityPassed :> KAFIL_ValidatedEvidenceDisposition {
        attribute providerContractVersion : String;
        attribute consumerContractSetReference : String;
        attribute compatibilityReportReference : String;
    }
    item def IntegrationActivationApproved :> KAFIL_HumanApprovalEvidence {
        attribute integrationId : String;
        attribute approvedContractDigest : String;
        attribute approvedPurposeReference : String;
    }
    item def IntegrationSuspensionOrdered :> KAFIL_AuthorizedWorkflowDecision;
    item def IntegrationQuarantineRequested :> KAFIL_AuthorizedWorkflowDecision;
    item def IntegrationRevalidationAuthorized :> KAFIL_HumanApprovalEvidence;
    item def IntegrationRemediationVerified :> KAFIL_ValidatedEvidenceDisposition;
    item def IntegrationDeprecationApproved :> KAFIL_HumanApprovalEvidence;
    item def IntegrationConsumerMigrationVerified :> KAFIL_ValidatedEvidenceDisposition;
    item def IntegrationRetirementApproved :> KAFIL_HumanApprovalEvidence;
    item def IntegrationPolicyRevoked :> KAFIL_AuthorizedWorkflowDecision;

    state def KAFIL_IntegrationContractLifecycle {
        port integrationPort;
        entry;
        then draft;

        state draft;
        state ownerReview;
        state contractReview;
        state securityReview;
        state compatibilityVerification;
        state approved;
        state active;
        state suspended;
        state quarantined;
        state deprecated;
        state retirementReview;
        state retired;

        transition submitIntegration
            first draft
            accept IntegrationRegistrationSubmitted via integrationPort
            then ownerReview;

        transition verifyOwner
            first ownerReview
            accept IntegrationOwnerVerified via integrationPort
            then contractReview;

        transition reviewContract
            first contractReview
            accept IntegrationContractReviewPassed via integrationPort
            then securityReview;

        transition passSecurityReview
            first securityReview
            accept IntegrationSecurityReviewPassed via integrationPort
            then compatibilityVerification;

        transition passProviderConsumerTests
            first compatibilityVerification
            accept ProviderConsumerCompatibilityPassed via integrationPort
            then approved;

        transition activateApprovedIntegration
            first approved
            accept IntegrationActivationApproved via integrationPort
            then active;

        transition suspendIntegration
            first active
            accept IntegrationSuspensionOrdered via integrationPort
            then suspended;

        transition revokeIntegrationPolicy
            first active
            accept IntegrationPolicyRevoked via integrationPort
            then suspended;

        transition quarantineIntegration
            first active
            accept IntegrationQuarantineRequested via integrationPort
            then quarantined;

        transition revalidateSuspendedIntegration
            first suspended
            accept IntegrationRevalidationAuthorized via integrationPort
            then securityReview;

        transition revalidateQuarantinedIntegration
            first quarantined
            accept IntegrationRemediationVerified via integrationPort
            then securityReview;

        transition deprecateIntegration
            first active
            accept IntegrationDeprecationApproved via integrationPort
            then deprecated;

        transition beginRetirementReview
            first deprecated
            accept IntegrationConsumerMigrationVerified via integrationPort
            then retirementReview;

        transition retireIntegration
            first retirementReview
            accept IntegrationRetirementApproved via integrationPort
            then retired;
    }

    item def EdgeEnrollmentAccepted :> KAFIL_ValidatedEvidenceDisposition;
    item def EdgeAttestationPassed :> KAFIL_ValidatedEvidenceDisposition {
        attribute nodeIdentityReference : String;
        attribute measuredBootEvidenceReference : String;
    }
    item def EdgeSiteQualificationPassed :> KAFIL_ValidatedEvidenceDisposition;
    item def EdgeProvisioningApproved :> KAFIL_HumanApprovalEvidence;
    item def EdgeSignedReleaseApplied :> KAFIL_ValidatedEvidenceDisposition {
        attribute signedReleaseReference : String;
        attribute monotonicSequence : String;
    }
    item def EdgeNetworkLostWithValidLease :> KAFIL_ValidatedEvidenceDisposition {
        attribute leaseReference : String;
        attribute leaseExpiry : String;
        attribute revocationFreshnessReference : String;
    }
    item def EdgeConnectivityRestored {
        attribute siteReference : String;
        attribute reconnectedAt : String;
    }
    item def EdgeSyncAndAttestationReconciled :> KAFIL_ValidatedEvidenceDisposition {
        attribute acceptedSequenceReference : String;
        attribute attestationFreshnessReference : String;
        attribute revocationCheckReference : String;
    }
    item def EdgeCentralRejoinApproved :> KAFIL_HumanApprovalEvidence {
        attribute siteReference : String;
        attribute nodeReference : String;
        attribute rejoinEvidenceReference : String;
    }
    item def EdgeLeaseExpired;
    item def EdgeClockUncertaintyExceeded;
    item def EdgePolicyRevoked :> KAFIL_AuthorizedWorkflowDecision;
    item def EdgeDeviceRevoked :> KAFIL_AuthorizedWorkflowDecision;
    item def EdgeSecurityViolationDetected :> KAFIL_ValidatedEvidenceDisposition;
    item def EdgeNodeRetirementApproved :> KAFIL_HumanApprovalEvidence;

    state def KAFIL_EdgeNodeTrustLifecycle {
        port edgeTrustPort;
        entry;
        then unregistered;

        state unregistered;
        state enrollmentPending;
        state attesting;
        state siteQualification;
        state provisioning;
        state activeConnected;
        state activeOfflineLeaseValid;
        state reconciling;
        state safeMaintenance;
        state quarantined;
        state revoked;
        state retired;

        transition enrollNode
            first unregistered
            accept EdgeEnrollmentAccepted via edgeTrustPort
            then enrollmentPending;

        transition startAttestation
            first enrollmentPending
            accept EdgeAttestationPassed via edgeTrustPort
            then attesting;

        transition qualifySite
            first attesting
            accept EdgeSiteQualificationPassed via edgeTrustPort
            then siteQualification;

        transition approveProvisioning
            first siteQualification
            accept EdgeProvisioningApproved via edgeTrustPort
            then provisioning;

        transition activateSignedRelease
            first provisioning
            accept EdgeSignedReleaseApplied via edgeTrustPort
            then activeConnected;

        transition enterBoundedOfflineMode
            first activeConnected
            accept EdgeNetworkLostWithValidLease via edgeTrustPort
            then activeOfflineLeaseValid;

        transition enterSafeMaintenanceOnLeaseExpiry
            first activeOfflineLeaseValid
            accept EdgeLeaseExpired via edgeTrustPort
            then safeMaintenance;

        transition enterSafeMaintenanceOnClockUncertainty
            first activeOfflineLeaseValid
            accept EdgeClockUncertaintyExceeded via edgeTrustPort
            then safeMaintenance;

        transition reconnectAndReconcile
            first activeOfflineLeaseValid
            accept EdgeConnectivityRestored via edgeTrustPort
            then reconciling;

        transition completeReconciliation
            first reconciling
            accept EdgeSyncAndAttestationReconciled via edgeTrustPort
            then siteQualification;

        transition rejoinAfterCentralApproval
            first siteQualification
            accept EdgeCentralRejoinApproved via edgeTrustPort
            then activeConnected;

        transition quarantineOnPolicyRevocation
            first activeConnected
            accept EdgePolicyRevoked via edgeTrustPort
            then quarantined;

        transition quarantineOfflineOnPolicyRevocation
            first activeOfflineLeaseValid
            accept EdgePolicyRevoked via edgeTrustPort
            then quarantined;

        transition quarantineOnSecurityViolation
            first activeConnected
            accept EdgeSecurityViolationDetected via edgeTrustPort
            then quarantined;

        transition revokeConnectedNode
            first activeConnected
            accept EdgeDeviceRevoked via edgeTrustPort
            then revoked;

        transition revokeOfflineNode
            first activeOfflineLeaseValid
            accept EdgeDeviceRevoked via edgeTrustPort
            then revoked;

        transition retireRevokedNode
            first revoked
            accept EdgeNodeRetirementApproved via edgeTrustPort
            then retired;
    }

    item def PlatformIncidentDetected {
        attribute incidentReference : String;
        attribute affectedServiceReference : String;
        attribute detectionEvidenceReference : String;
        attribute detectedAt : String;
    }
    item def PlatformIncidentTriageAccepted :> KAFIL_ValidatedEvidenceDisposition;
    item def PlatformIncidentOwnerAcknowledged :> KAFIL_AuthorizedWorkflowDecision;
    item def PlatformMitigationAuthorized :> KAFIL_HumanApprovalEvidence;
    item def PlatformRecoveryAuthorized :> KAFIL_HumanApprovalEvidence;
    item def PlatformRecoveryValidated :> KAFIL_ValidatedEvidenceDisposition;
    item def PlatformIncidentClosureApproved :> KAFIL_HumanApprovalEvidence;
    item def PlatformIncidentHoldAuthorized :> KAFIL_AuthorizedWorkflowDecision;
    item def PlatformIncidentResumeApproved :> KAFIL_HumanApprovalEvidence;
    item def PlatformIncidentStopAuthorized :> KAFIL_AuthorizedWorkflowDecision;

    state def KAFIL_PlatformIncidentRecoveryLifecycle {
        port incidentPort;
        entry;
        then normal;

        state normal;
        state observed;
        state triaged;
        state acknowledged;
        state mitigating;
        state restoring;
        state validating;
        state held;
        state closed;
        state stopped;

        transition detectIncident
            first normal
            accept PlatformIncidentDetected via incidentPort
            then observed;

        transition triageIncident
            first observed
            accept PlatformIncidentTriageAccepted via incidentPort
            then triaged;

        transition acknowledgeIncident
            first triaged
            accept PlatformIncidentOwnerAcknowledged via incidentPort
            then acknowledged;

        transition authorizeMitigation
            first acknowledged
            accept PlatformMitigationAuthorized via incidentPort
            then mitigating;

        transition authorizeRecovery
            first mitigating
            accept PlatformRecoveryAuthorized via incidentPort
            then restoring;

        transition validateRecovery
            first restoring
            accept PlatformRecoveryValidated via incidentPort
            then validating;

        transition closeIncident
            first validating
            accept PlatformIncidentClosureApproved via incidentPort
            then closed;

        transition holdObservedIncident
            first observed
            accept PlatformIncidentHoldAuthorized via incidentPort
            then held;

        transition holdTriagedIncident
            first triaged
            accept PlatformIncidentHoldAuthorized via incidentPort
            then held;

        transition holdAcknowledgedIncident
            first acknowledged
            accept PlatformIncidentHoldAuthorized via incidentPort
            then held;

        transition holdMitigation
            first mitigating
            accept PlatformIncidentHoldAuthorized via incidentPort
            then held;

        transition holdRestoration
            first restoring
            accept PlatformIncidentHoldAuthorized via incidentPort
            then held;

        transition holdValidation
            first validating
            accept PlatformIncidentHoldAuthorized via incidentPort
            then held;

        transition resumeHeldIncident
            first held
            accept PlatformIncidentResumeApproved via incidentPort
            then triaged;

        transition stopHeldIncident
            first held
            accept PlatformIncidentStopAuthorized via incidentPort
            then stopped;
    }

    // Cross-system invariants:
    // 1. A simulation engine completion is not scientific validation or publication approval.
    // 2. An unknown worker outcome must be reconciled before retry or result publication.
    // 3. Integration activation requires owner, contract, security, compatibility and human approval.
    // 4. Edge offline execution is bounded by an existing signed lease; disconnected nodes cannot renew it.
    // 5. Reconnected Edge nodes reconcile sequence, attestation and revocation before central rejoin.
    // 6. Incident recovery is not closure; closure requires independent evidence and human approval.
    // 7. HOLD, quarantine and revoked states are not exited by timers, retries or autonomous model output.

}
