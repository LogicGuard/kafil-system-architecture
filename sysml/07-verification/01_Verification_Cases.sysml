package KAFIL_Verification_Architecture {
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_System_Requirements::*;
    private import VerificationCases::*;

    verification def ArchitectureBoundaryVerification {
        subject platform : KAFIL_Platform;
        objective architectureBoundaryObjective {
            verify PlatformBoundaryIsExplicit;
            verify OnPremisesDeployment;
            verify MicroserviceArchitecture;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def FunctionalArchitectureVerification {
        subject platform : KAFIL_Platform;
        objective functionalArchitectureObjective {
            verify SevenLayerFunctionalBaseline;
            verify F0IsHorizontal;
            verify GovernedInformationAndFeedbackFlows;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def DataOwnershipAndLineageVerification {
        subject platform : KAFIL_Platform;
        objective dataOwnershipAndLineageObjective {
            verify BoundedContextWriteOwnership;
            verify GovernedDataProducts;
            verify EndToEndTraceability;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def SecurityAndPrivacyVerification {
        subject platform : KAFIL_Platform;
        objective securityAndPrivacyObjective {
            verify IdentityAndLeastPrivilege;
            verify TamperEvidentAudit;
            verify PrivacyAndPurposeLimitation;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def HumanGovernanceVerification {
        subject platform : KAFIL_Platform;
        objective humanGovernanceObjective {
            verify ExplainableDecisionSupport;
            verify HumanControlAndStop;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def ReliabilityAndPerformanceEvidenceVerification {
        subject platform : KAFIL_Platform;
        objective reliabilityAndPerformanceObjective {
            verify MeasurableServiceObjectives;
            verify RecoveryAndResilience;
            verify PerformanceEvidenceStatus;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def IdentityTrustAndGovernanceVerification {
        subject platform : KAFIL_Platform;
        objective identityTrustAndGovernanceObjective {
            verify IDT_001;
            verify IDT_002;
            verify IDT_003;
            verify IDT_004;
            verify IDT_005;
            verify IDT_006;
            verify IDT_007;
            verify IDT_008;
            verify IDT_009;
            verify IDT_010;
            verify IDT_011;
            verify IDT_012;
            verify GOV_001;
            verify GOV_002;
            verify GOV_003;
            verify GOV_004;
            verify GOV_005;
            verify GOV_006;
            verify GOV_007;
            verify GOV_008;
            verify GOV_009;
            verify GOV_010;
            verify GOV_011;
            verify GOV_012;
        }
        doc /* Candidate verification allocation only. All tests remain NOT_RUN until implementation, on-prem profile and evidence are approved. */
    }

    verification def AIModelLifecycleVerification {
        subject platform : KAFIL_Platform;
        objective aiModelLifecycleObjective {
            verify MLG_001;
            verify MLG_002;
            verify MLG_003;
            verify MLG_004;
            verify MLG_005;
            verify MLG_006;
            verify MLG_007;
            verify MLG_008;
            verify MLG_009;
            verify MLG_010;
            verify MLG_011;
            verify MLG_012;
        }
        doc /* Candidate verification allocation only. All tests remain NOT_RUN until model registry, build pipeline, signing, central runtime and approved Edge profile are implemented and qualified. */
    }
}
