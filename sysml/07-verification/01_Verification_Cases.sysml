package KAFIL_Verification_Architecture {
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_System_Requirements::*;
    private import VerificationCases::*;

    verification def ArchitectureBoundaryVerification {
        subject platform : KAFIL_Platform;
        objective {
            verify PlatformBoundaryIsExplicit;
            verify OnPremisesDeployment;
            verify MicroserviceArchitecture;
        }
        return verdict : VerdictKind;
    }

    verification def FunctionalArchitectureVerification {
        subject platform : KAFIL_Platform;
        objective {
            verify SevenLayerFunctionalBaseline;
            verify F0IsHorizontal;
            verify GovernedInformationAndFeedbackFlows;
        }
        return verdict : VerdictKind;
    }

    verification def DataOwnershipAndLineageVerification {
        subject platform : KAFIL_Platform;
        objective {
            verify BoundedContextWriteOwnership;
            verify GovernedDataProducts;
            verify EndToEndTraceability;
        }
        return verdict : VerdictKind;
    }

    verification def SecurityAndPrivacyVerification {
        subject platform : KAFIL_Platform;
        objective {
            verify IdentityAndLeastPrivilege;
            verify TamperEvidentAudit;
            verify PrivacyAndPurposeLimitation;
        }
        return verdict : VerdictKind;
    }

    verification def HumanGovernanceVerification {
        subject platform : KAFIL_Platform;
        objective {
            verify ExplainableDecisionSupport;
            verify HumanControlAndStop;
        }
        return verdict : VerdictKind;
    }

    verification def ReliabilityAndPerformanceEvidenceVerification {
        subject platform : KAFIL_Platform;
        objective {
            verify MeasurableServiceObjectives;
            verify RecoveryAndResilience;
            verify PerformanceEvidenceStatus;
        }
        return verdict : VerdictKind;
    }
}
