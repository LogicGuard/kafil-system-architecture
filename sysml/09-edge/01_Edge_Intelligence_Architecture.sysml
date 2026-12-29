package KAFIL_Edge_Intelligence_Architecture {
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
        enum Active;
        enum Degraded;
        enum Disconnected;
        enum Rejoining;
        enum Quarantined;
        enum Maintenance;
        enum Retired;
    }

    enum def KAFIL_EdgeConnectivityState {
        enum Connected;
        enum Degraded;
        enum Disconnected;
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

    item def EdgeEnrollmentRequested;
    item def EdgeIdentityValidated;
    item def EdgeAttestationAccepted;
    item def EdgeAttestationRejected;
    item def EdgePolicyBundleReceived;
    item def EdgeModelReleaseReceived;
    item def EdgeModelActivated;
    item def EdgeConnectivityDegraded;
    item def EdgeConnectivityLost;
    item def EdgeConnectivityRestored;
    item def EdgeSyncBatchCreated;
    item def EdgeSyncBatchAcknowledged;
    item def EdgeSecurityIncidentDetected;
    item def EdgeQuarantineReleased;
    item def EdgeMaintenanceStarted;
    item def EdgeRetirementAuthorized;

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
        in attribute identityValid : Boolean;
        in attribute attestationValid : Boolean;
        in attribute policyValid : Boolean;
        in attribute integrityValid : Boolean;
        in attribute securityIncidentPresent : Boolean;
        in attribute recoveryAccepted : Boolean;
        port lifecyclePort;

        entry;
        then registered;

        state registered;
        state provisioning;
        state enrolled;
        state attested;
        state active;
        state degraded;
        state disconnected;
        state rejoining;
        state quarantined;
        state maintenance;
        state retired;

        transition beginProvisioning
            first registered
            accept EdgeEnrollmentRequested via lifecyclePort
            then provisioning;

        transition enrollmentComplete
            first provisioning
            accept EdgeIdentityValidated via lifecyclePort
            if identityValid == true
            then enrolled;

        transition attestationPass
            first enrolled
            accept EdgeAttestationAccepted via lifecyclePort
            if identityValid == true and attestationValid == true and integrityValid == true
            then attested;

        transition attestationFail
            first enrolled
            accept EdgeAttestationRejected via lifecyclePort
            then quarantined;

        transition activate
            first attested
            accept EdgePolicyBundleReceived via lifecyclePort
            if identityValid == true and attestationValid == true and policyValid == true and integrityValid == true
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

        transition restoreFromDisconnected
            first disconnected
            accept EdgeConnectivityRestored via lifecyclePort
            if identityValid == true and integrityValid == true
            then rejoining;

        transition restoreFromDegraded
            first degraded
            accept EdgeConnectivityRestored via lifecyclePort
            if identityValid == true and integrityValid == true
            then rejoining;

        transition reattest
            first rejoining
            accept EdgeAttestationAccepted via lifecyclePort
            if identityValid == true and attestationValid == true and integrityValid == true and policyValid == true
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

        transition maintenanceFromActive
            first active
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition quarantineMaintenance
            first quarantined
            accept EdgeMaintenanceStarted via lifecyclePort
            then maintenance;

        transition maintenanceReprovision
            first maintenance
            accept EdgeEnrollmentRequested via lifecyclePort
            if recoveryAccepted == true
            then provisioning;

        transition retirement
            first maintenance
            accept EdgeRetirementAuthorized via lifecyclePort
            then retired;

        transition invalidPolicyQuarantine
            first active
            accept EdgeAttestationRejected via lifecyclePort
            if policyValid == true == false
            then quarantined;
    }

    state def KAFIL_EdgeConnectivityLifecycle {
        in attribute authenticatedCentralChannel : Boolean;
        in attribute centralChannelHealthy : Boolean;
        in attribute localPolicyLeaseValid : Boolean;
        in attribute clockTrusted : Boolean;
        port connectivityPort;

        entry;
        then connected;

        state connected;
        state degraded;
        state disconnected;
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

        transition safeLocalDegraded
            first disconnected
            accept EdgeConnectivityDegraded via connectivityPort
            if localPolicyLeaseValid == true and clockTrusted == true
            then disconnected;

        transition reconnectStart
            first disconnected
            accept EdgeConnectivityRestored via connectivityPort
            if authenticatedCentralChannel == true
            then rejoining;

        transition reconnectComplete
            first rejoining
            accept EdgeConnectivityRestored via connectivityPort
            if authenticatedCentralChannel == true and centralChannelHealthy == true and localPolicyLeaseValid == true
            then connected;

        transition invalidOfflineTrust
            first disconnected
            accept EdgeAttestationRejected via connectivityPort
            if localPolicyLeaseValid == true == false or clockTrusted == true == false
            then quarantined;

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

