package KAFIL_Edge_Verification_Architecture {
    public import KAFIL_Edge_Intelligence_Architecture::*;
    public import KAFIL_Edge_Requirements::*;
    private import VerificationCases::*;

    verification def EdgeNodeTrustVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeNodeTrustObjective {
            verify requirement uniqueEdgeNodeIdentity : UniqueEdgeNodeIdentity;
            verify requirement edgePlatformAttestation : EdgePlatformAttestation;
            verify requirement mutuallyAuthenticatedEdgeChannels : MutuallyAuthenticatedEdgeChannels;
        }
    }

    verification def EdgePolicyAndOfflineVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgePolicyAndOfflineObjective {
            verify requirement signedScopedPolicyLease : SignedScopedPolicyLease;
            verify requirement boundedOfflineOperation : BoundedOfflineOperation;
        }
    }

    verification def EdgeModelReleaseVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeModelReleaseObjective {
            verify requirement verifiedEdgeModelActivation : VerifiedEdgeModelActivation;
            verify requirement edgeModelRollback : EdgeModelRollback;
        }
    }

    verification def EdgeDataProtectionVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeDataProtectionObjective {
            verify requirement edgeDataPurposeAndMinimization : EdgeDataPurposeAndMinimization;
            verify requirement encryptedBoundedEdgeBuffer : EncryptedBoundedEdgeBuffer;
            verify requirement edgeDeletionPropagation : EdgeDeletionPropagation;
        }
    }

    verification def EdgeSynchronizationVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeSynchronizationObjective {
            verify requirement replaySafeEdgeSynchronization : ReplaySafeEdgeSynchronization;
            verify requirement edgeTrustedTimeSemantics : EdgeTrustedTimeSemantics;
        }
    }

    verification def EdgeObservabilityVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeObservabilityObjective {
            verify requirement edgeObservabilityAndTelemetry : EdgeObservabilityAndTelemetry;
        }
    }

    verification def EdgeQuarantineAndHumanAuthorityVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeQuarantineAndHumanAuthorityObjective {
            verify requirement edgeQuarantineContainment : EdgeQuarantineContainment;
            verify requirement edgeInferenceIsAdvisory : EdgeInferenceIsAdvisory;
        }
    }

    verification def EdgeSiteCapacityVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeSiteCapacityObjective {
            verify requirement edgeSiteCapacityQualification : EdgeSiteCapacityQualification;
        }
    }
}
