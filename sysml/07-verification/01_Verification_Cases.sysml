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

    verification def SimulationRunGovernanceVerification {
        subject platform : KAFIL_Platform;
        objective simulationRunGovernanceObjective {
            verify SIM_001;
            verify SIM_002;
            verify SIM_003;
        }
        doc /* NOT_RUN: execution completion, cancellation and worker reconciliation must be tested independently of scientific validation and publication. */
    }

    verification def IntegrationContractLifecycleVerification {
        subject platform : KAFIL_Platform;
        objective integrationContractLifecycleObjective {
            verify INT_001;
            verify INT_002;
        }
        doc /* NOT_RUN: activation requires owner, contract, security and provider/consumer compatibility evidence. */
    }

    verification def EdgeNodeTrustAndOfflineVerification {
        subject platform : KAFIL_Platform;
        objective edgeNodeTrustAndOfflineObjective {
            verify EDGE_001;
            verify EDGE_002;
            verify EDGE_003;
        }
        doc /* NOT_RUN: offline lease expiry, clock uncertainty and revocation during partition must be validated in an isolated test environment. */
    }

    verification def PlatformIncidentRecoveryVerification {
        subject platform : KAFIL_Platform;
        objective platformIncidentRecoveryObjective {
            verify OPS_001;
            verify OPS_002;
        }
        doc /* NOT_RUN: recovery is not closure; HOLD requires explicit human resume or stop authorization. */
    }
}
