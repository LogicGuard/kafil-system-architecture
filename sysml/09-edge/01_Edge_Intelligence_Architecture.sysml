package KAFIL_Edge_Intelligence_Architecture {
    public import KAFIL_Core::*;
    private import ScalarValues::String;
    private import ScalarValues::Boolean;
    public import KAFIL_Application_Architecture::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Edge_Requirements::*;

    enum def KAFIL_EdgeNodeState {
        enum Registered;
        enum Provisioning;
        enum Enrolled;
        enum Attested;
        enum Qualified;
        enum ReleaseStaged;
        enum Rollback;
        enum Active;
        enum Degraded;
        enum Disconnected;
        enum OfflineSafeMode;
        enum Rejoining;
        enum Quarantined;
        enum Maintenance;
        enum Revoked;
        enum Retired;
    }

    enum def KAFIL_EdgeConnectivityState {
        enum Connected;
        enum Degraded;
        enum Disconnected;
        enum OfflineSafeMode;
        enum Rejoining;
        enum Quarantined;
    }

    enum def KAFIL_EdgeInferenceState {
        enum Valid;
        enum Abstained;
        enum Rejected;
        enum Quarantined;
        enum Inconclusive;
    }

    item def KAFIL_EdgePolicyBundle {
        attribute bundleId : String;
        attribute version : String;
        attribute targetNodeAndSiteScope : String;
        attribute allowedSourceScope : String;
        attribute allowedModelScope : String;
        attribute allowedOutputScope : String;
        attribute offlineLease : String;
        attribute retentionAndQuotaPolicy : String;
        attribute digest : String;
        attribute signatureReference : String;
        attribute expiresAt : String;
    }

    item def KAFIL_EdgeModelReleaseManifest {
        attribute releaseId : String;
        attribute modelId : String;
        attribute modelVersion : String;
        attribute artifactDigest : String;
        attribute modelCardReference : String;
        attribute approvalReference : String;
        attribute runtimeCompatibility : String;
        attribute hardwareCompatibility : String;
        attribute sbomReference : String;
        attribute signatureReference : String;
        attribute validityWindow : String;
        attribute rollbackVersion : String;
    }

    item def KAFIL_EdgeSyncBatch {
        attribute batchId : String;
        attribute nodeId : String;
        attribute siteId : String;
        attribute sequenceRange : String;
        attribute payloadReferences : String;
        attribute policyBundleReference : String;
        attribute classification : String;
        attribute purpose : String;
        attribute payloadDigest : String;
        attribute signatureReference : String;
        attribute expiresAt : String;
    }

    item def KAFIL_EdgeInferenceResult {
        attribute inferenceResultId : String;
        attribute nodeId : String;
        attribute modelIdAndVersion : String;
        attribute modelArtifactDigest : String;
        attribute policyBundleReference : String;
        attribute inputProvenanceReferences : String;
        attribute outputReference : String;
        attribute uncertaintyDescription : String;
        attribute resultState : KAFIL_EdgeInferenceState;
        attribute advisoryOnly : Boolean;
        attribute consequentialDecisionAllowed : Boolean;
        attribute humanReviewRequired : Boolean;
    }

    item def KAFIL_EdgeNodeStatus {
        attribute nodeId : String;
        attribute siteId : String;
        attribute lifecycleState : KAFIL_EdgeNodeState;
        attribute connectivityState : KAFIL_EdgeConnectivityState;
        attribute attestationState : String;
        attribute policyBundleVersion : String;
        attribute activeModelVersions : String;
        attribute queueState : String;
        attribute resourceState : String;
        attribute observedAt : String;
    }

    // State-machine events carry evidence and authority references.
    // Raw requests are never treated as proof that a trust or policy check passed.
    item def KAFIL_EdgeTrustDecisionEvidence {
        attribute nodeId : String;
        attribute siteId : String;
        attribute decisionReference : String;
        attribute policyBundleDigest : String;
        attribute evidenceReference : String;
        attribute trustAnchorReference : String;
        attribute validUntil : String;
        attribute auditCorrelationId : String;
    }

    item def EdgeEnrollmentRequested {
        attribute enrollmentRequestReference : String;
        attribute nodeId : String;
        attribute siteId : String;
        attribute requesterPrincipalReference : String;
        attribute enrollmentAuthorityReference : String;
        attribute auditCorrelationId : String;
        attribute requestedAt : String;
    }
    item def EdgeIdentityValidated :> KAFIL_EdgeTrustDecisionEvidence;
    item def EdgeAttestationAccepted :> KAFIL_EdgeTrustDecisionEvidence;
    item def EdgeAttestationRejected :> KAFIL_EdgeTrustDecisionEvidence {
        attribute rejectionReasonReference : String;
    }
    item def EdgePolicyBundleReceived;
    item def EdgePolicyBundleValidated :> KAFIL_EdgeTrustDecisionEvidence;
    item def EdgePolicyBundleRejected :> KAFIL_EdgeTrustDecisionEvidence {
        attribute rejectionReasonReference : String;
    }
    item def EdgeNodeQualified :> KAFIL_EdgeTrustDecisionEvidence;
    item def EdgeModelReleaseReceived;
    item def EdgeModelReleaseValidated :> KAFIL_EdgeTrustDecisionEvidence {
        attribute releaseManifestReference : String;
        attribute modelArtifactDigest : String;
        attribute runtimeCompatibilityReportReference : String;
    }
    item def EdgeModelReleaseRejected :> KAFIL_EdgeTrustDecisionEvidence {
        attribute rejectionReasonReference : String;
        attribute rollbackPlanReference : String;
    }
    item def EdgeModelActivated :> KAFIL_EdgeTrustDecisionEvidence {
        attribute activeReleaseReference : String;
        attribute activationReceiptReference : String;
    }
    item def EdgeModelRollbackCompleted :> KAFIL_EdgeTrustDecisionEvidence {
        attribute rollbackReceiptReference : String;
        attribute restoredReleaseReference : String;
    }
    item def EdgeNodeRevocationAuthorized :> KAFIL_EdgeTrustDecisionEvidence {
        attribute revocationReasonReference : String;
        attribute revocationEffectiveAt : String;
    }
    item def EdgeConnectivityDegraded {
        attribute nodeId : String;
        attribute degradationEvidenceReference : String;
        attribute observedAt : String;
    }
    item def EdgeConnectivityLost {
        attribute nodeId : String;
        attribute connectivityIncidentReference : String;
        attribute observedAt : String;
    }
    item def EdgeConnectivityRestored;
    item def EdgeRejoinTrustValidated :> KAFIL_EdgeTrustDecisionEvidence {
        attribute authenticatedCentralChannelReference : String;
        attribute freshAttestationReference : String;
        attribute integrityVerificationReference : String;
    }
    item def EdgeSyncLeaseRenewalAccepted :> KAFIL_EdgeTrustDecisionEvidence {
        attribute syncReceiptReference : String;
        attribute renewedLeaseReference : String;
        attribute leaseExpiresAt : String;
    }
    item def EdgeOfflineLeaseClockValidated :> KAFIL_EdgeTrustDecisionEvidence {
        attribute offlineLeaseReference : String;
        attribute trustedTimeEvidenceReference : String;
        attribute permittedOfflineWorkloadSetReference : String;
    }
    item def EdgeOfflineTrustInvalidated :> KAFIL_EdgeTrustDecisionEvidence {
        attribute invalidationReasonReference : String;
        attribute detectedAt : String;
    }
    item def EdgeSyncBatchCreated;
    item def EdgeSyncBatchAcknowledged;
    item def EdgeSecurityIncidentDetected {
        attribute nodeId : String;
        attribute incidentReference : String;
        attribute severityReference : String;
        attribute evidenceReference : String;
        attribute detectedAt : String;
    }
    item def EdgeQuarantineReleased :> KAFIL_EdgeTrustDecisionEvidence;
    item def EdgeMaintenanceStarted {
        attribute nodeId : String;
        attribute maintenanceAuthorizationReference : String;
        attribute changeRecordReference : String;
        attribute startedAt : String;
    }
    item def EdgeRecoveryAccepted :> KAFIL_EdgeTrustDecisionEvidence {
        attribute recoveryPlanReference : String;
        attribute recoveryVerificationReference : String;
    }
    item def EdgeRetirementAuthorized :> KAFIL_EdgeTrustDecisionEvidence {
        attribute retirementApprovalReference : String;
        attribute retirementEffectiveAt : String;
    }

    port def KAFIL_EdgeManagementPort {
        in item policyBundle : KAFIL_EdgePolicyBundle;
        in item modelRelease : KAFIL_EdgeModelReleaseManifest;
        out item nodeStatus : KAFIL_EdgeNodeStatus;
    }

    port def KAFIL_EdgeSyncPort {
        out item syncBatch : KAFIL_EdgeSyncBatch;
        in item syncReceipt : String;
        out item inferenceResult : KAFIL_EdgeInferenceResult;
    }

    port def KAFIL_EdgeLocalDataPort {
        in item approvedLocalInput : KAFILDataEnvelope;
        out item normalizedLocalProduct : KAFILEvidenceEnvelope;
    }

    part def KAFIL_EdgeNodeIdentityAgent;
    part def KAFIL_EdgeAttestationAgent;
    part def KAFIL_EdgeWorkloadRuntime;
    part def KAFIL_EdgeLocalDataGateway;
    part def KAFIL_EdgeDataMinimizationAndQuality;
    part def KAFIL_EdgeLocalEventBuffer;
    part def KAFIL_EdgeFeatureProcessor;
    part def KAFIL_EdgeModelRuntime;
    part def KAFIL_EdgePolicyEnforcementAgent;
    part def KAFIL_EdgeSyncAgent;
    part def KAFIL_EdgeObservabilityAgent;
    part def KAFIL_EdgeUpdateAndRecoveryAgent;
    part def KAFIL_EdgeWorkspaceAdapter;
    part def KAFIL_EdgeSecureLocalStore;

    part def KAFIL_EdgeNode {
        port management : KAFIL_EdgeManagementPort;
        port sync : KAFIL_EdgeSyncPort;
        port localData : KAFIL_EdgeLocalDataPort;

        part identityAgent : KAFIL_EdgeNodeIdentityAgent;
        part attestationAgent : KAFIL_EdgeAttestationAgent;
        part workloadRuntime : KAFIL_EdgeWorkloadRuntime;
        part localDataGateway : KAFIL_EdgeLocalDataGateway;
        part dataMinimization : KAFIL_EdgeDataMinimizationAndQuality;
        part localEventBuffer : KAFIL_EdgeLocalEventBuffer;
        part featureProcessor : KAFIL_EdgeFeatureProcessor;
        part modelRuntime : KAFIL_EdgeModelRuntime;
        part policyAgent : KAFIL_EdgePolicyEnforcementAgent;
        part syncAgent : KAFIL_EdgeSyncAgent;
        part observabilityAgent : KAFIL_EdgeObservabilityAgent;
        part updateAgent : KAFIL_EdgeUpdateAndRecoveryAgent;
        part workspaceAdapter : KAFIL_EdgeWorkspaceAdapter;
        part secureStore : KAFIL_EdgeSecureLocalStore;
    }

    part def KAFIL_EdgeFleetRegistry;
    part def KAFIL_EdgeDeviceTrustService;
    part def KAFIL_EdgeAttestationPolicyService;
    part def KAFIL_EdgePolicyAuthoringService;
    part def KAFIL_EdgeModelReleaseManager;
    part def KAFIL_EdgeWorkloadCatalogue;
    part def KAFIL_EdgeSyncGateway;
    part def KAFIL_EdgeFleetObservability;
    part def KAFIL_EdgeIncidentAndQuarantineManager;
    part def KAFIL_EdgeConfigurationBaselineService;

    part def KAFIL_CentralEdgeManagement {
        part fleetRegistry : KAFIL_EdgeFleetRegistry;
        part deviceTrust : KAFIL_EdgeDeviceTrustService;
        part attestationPolicy : KAFIL_EdgeAttestationPolicyService;
        part policyAuthoring : KAFIL_EdgePolicyAuthoringService;
        part modelReleaseManager : KAFIL_EdgeModelReleaseManager;
        part workloadCatalogue : KAFIL_EdgeWorkloadCatalogue;
        part syncGateway : KAFIL_EdgeSyncGateway;
        part fleetObservability : KAFIL_EdgeFleetObservability;
        part incidentQuarantine : KAFIL_EdgeIncidentAndQuarantineManager;
        part configurationBaseline : KAFIL_EdgeConfigurationBaselineService;
    }

    state def KAFIL_EdgeNodeLifecycle {
        port lifecyclePort;

        entry;
        then registered;

        state registered;
        state provisioning;
        state enrolled;
        state attested;
        state qualified;
        state releaseStaged;
        state rollback;
        state active;
        state degraded;
        state disconnected;
        state offlineSafeMode;
        state rejoining;
        state quarantined;
        state maintenance;
        state revoked;
        state retired;

        transition beginProvisioning
            first registered
            accept EdgeEnrollmentRequested via lifecyclePort
            then provisioning;

        transition enrollmentComplete
            first provisioning
            accept EdgeIdentityValidated via lifecyclePort
            then enrolled;

        transition attestationPass
            first enrolled
            accept EdgeAttestationAccepted via lifecyclePort
            then attested;

        transition attestationFail
            first enrolled
            accept EdgeAttestationRejected via lifecyclePort
            then quarantined;

        transition qualifyNode
            first attested
            accept EdgePolicyBundleValidated via lifecyclePort
            then qualified;

        transition invalidPolicyQuarantine
            first attested
            accept EdgePolicyBundleRejected via lifecyclePort
            then quarantined;

        transition stageModelRelease
            first qualified
            accept EdgeModelReleaseValidated via lifecyclePort
            then releaseStaged;

        transition rejectModelRelease
            first releaseStaged
            accept EdgeModelReleaseRejected via lifecyclePort
            then rollback;

        transition completeRollback
            first rollback
            accept EdgeModelRollbackCompleted via lifecyclePort
            then qualified;

        transition activateModel
            first releaseStaged
            accept EdgeModelActivated via lifecyclePort
            then active;

        transition activeDegraded
            first active
            accept EdgeConnectivityDegraded via lifecyclePort
            then degraded;

        transition degradedDisconnected
            first degraded
            accept EdgeConnectivityLost via lifecyclePort
            then disconnected;

        transition activeDisconnected
            first active
            accept EdgeConnectivityLost via lifecyclePort
            then disconnected;

        transition disconnectedOfflineSafe
            first disconnected
            accept EdgeOfflineLeaseClockValidated via lifecyclePort
            then offlineSafeMode;

        transition degradedOfflineSafe
            first degraded
            accept EdgeOfflineLeaseClockValidated via lifecyclePort
            then offlineSafeMode;

        transition offlineTrustInvalidated
            first offlineSafeMode
            accept EdgeOfflineTrustInvalidated via lifecyclePort
            then quarantined;

        transition disconnectedTrustInvalidated
            first disconnected
            accept EdgeOfflineTrustInvalidated via lifecyclePort
            then quarantined;

        transition restoreFromDisconnected
            first disconnected
            accept EdgeRejoinTrustValidated via lifecyclePort
            then rejoining;

        transition restoreFromDegraded
            first degraded
            accept EdgeRejoinTrustValidated via lifecyclePort
            then rejoining;

        transition restoreFromOfflineSafeMode
            first offlineSafeMode
            accept EdgeRejoinTrustValidated via lifecyclePort
            then rejoining;

        transition reattestAndSync
            first rejoining
            accept EdgeSyncLeaseRenewalAccepted via lifecyclePort
            then active;

        transition securityQuarantine
            first active
            accept EdgeSecurityIncidentDetected via lifecyclePort
            then quarantined;

        transition degradedQuarantine
            first degraded
            accept EdgeSecurityIncidentDetected via lifecyclePort
            then quarantined;

        transition disconnectedQuarantine
            first disconnected
            accept EdgeSecurityIncidentDetected via lifecyclePort
            then quarantined;

        transition offlineQuarantine
            first offlineSafeMode
            accept EdgeSecurityIncidentDetected via lifecyclePort
            then quarantined;

        transition rejoinQuarantine
            first rejoining
            accept EdgeSecurityIncidentDetected via lifecyclePort
            then quarantined;

        transition activeRevoked
            first active
            accept EdgeNodeRevocationAuthorized via lifecyclePort
            then revoked;

        transition releaseRevoked
            first releaseStaged
            accept EdgeNodeRevocationAuthorized via lifecyclePort
            then revoked;

        transition maintenanceFromActive
            first active
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition maintenanceFromDegraded
            first degraded
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition maintenanceFromDisconnected
            first disconnected
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition maintenanceFromOfflineSafeMode
            first offlineSafeMode
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition quarantineMaintenance
            first quarantined
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition rollbackMaintenance
            first rollback
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition maintenanceReprovision
            first maintenance
            accept EdgeRecoveryAccepted via lifecyclePort
            then provisioning;

        transition retirement
            first maintenance
            accept EdgeRetirementAuthorized via lifecyclePort
            then retired;

        transition revokedRetirement
            first revoked
            accept EdgeRetirementAuthorized via lifecyclePort
            then retired;
    }

    state def KAFIL_EdgeConnectivityLifecycle {
        port connectivityPort;

        entry;
        then connected;

        state connected;
        state degraded;
        state disconnected;
        state offlineSafeMode;
        state rejoining;
        state quarantined;

        transition linkDegraded
            first connected
            accept EdgeConnectivityDegraded via connectivityPort
            then degraded;

        transition linkLost
            first connected
            accept EdgeConnectivityLost via connectivityPort
            then disconnected;

        transition degradedLost
            first degraded
            accept EdgeConnectivityLost via connectivityPort
            then disconnected;

        transition enterOfflineSafeMode
            first disconnected
            accept EdgeOfflineLeaseClockValidated via connectivityPort
            then offlineSafeMode;

        transition invalidateOfflineTrust
            first disconnected
            accept EdgeOfflineTrustInvalidated via connectivityPort
            then quarantined;

        transition expireOfflineTrust
            first offlineSafeMode
            accept EdgeOfflineTrustInvalidated via connectivityPort
            then quarantined;

        transition reconnectFromDisconnected
            first disconnected
            accept EdgeRejoinTrustValidated via connectivityPort
            then rejoining;

        transition reconnectFromOffline
            first offlineSafeMode
            accept EdgeRejoinTrustValidated via connectivityPort
            then rejoining;

        transition reconnectFromDegraded
            first degraded
            accept EdgeRejoinTrustValidated via connectivityPort
            then rejoining;

        transition reconnectComplete
            first rejoining
            accept EdgeSyncLeaseRenewalAccepted via connectivityPort
            then connected;

        transition quarantineOnFault
            first rejoining
            accept EdgeSecurityIncidentDetected via connectivityPort
            then quarantined;
    }

    part def KAFIL_FederatedEdgeSubsystem {
        part centralEdgeManagement : KAFIL_CentralEdgeManagement;
        part edgeNodes[1..*] : KAFIL_EdgeNode;
    }

    part federatedEdge : KAFIL_FederatedEdgeSubsystem;
}


