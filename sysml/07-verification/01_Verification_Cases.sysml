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
}
