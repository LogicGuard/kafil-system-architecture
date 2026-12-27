package KAFIL_Edge_Verification_Architecture {
    public import KAFIL_Edge_Intelligence_Architecture::*;
    public import KAFIL_Edge_Requirements::*;
    private import VerificationCases::*;

    verification def EdgeNodeTrustVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeNodeTrustObjective {
            verify UniqueEdgeNodeIdentity;
            verify EdgePlatformAttestation;
            verify MutuallyAuthenticatedEdgeChannels;
        }
    }

    verification def EdgePolicyAndOfflineVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgePolicyAndOfflineObjective {
            verify SignedScopedPolicyLease;
            verify BoundedOfflineOperation;
        }
    }

    verification def EdgeModelReleaseVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeModelReleaseObjective {
            verify VerifiedEdgeModelActivation;
            verify EdgeModelRollback;
        }
    }

    verification def EdgeDataProtectionVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeDataProtectionObjective {
            verify EdgeDataPurposeAndMinimization;
            verify EncryptedBoundedEdgeBuffer;
            verify EdgeDeletionPropagation;
        }
    }

    verification def EdgeSynchronizationVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeSynchronizationObjective {
            verify ReplaySafeEdgeSynchronization;
            verify EdgeTrustedTimeSemantics;
        }
    }

    verification def EdgeObservabilityVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeObservabilityObjective {
            verify EdgeObservabilityAndTelemetry;
        }
    }

    verification def EdgeQuarantineAndHumanAuthorityVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeQuarantineAndHumanAuthorityObjective {
            verify EdgeQuarantineContainment;
            verify EdgeInferenceIsAdvisory;
        }
    }

    verification def EdgeSiteCapacityVerification {
        subject edgeSubsystem : KAFIL_FederatedEdgeSubsystem;
        objective edgeSiteCapacityObjective {
            verify EdgeSiteCapacityQualification;
        }
    }
}
