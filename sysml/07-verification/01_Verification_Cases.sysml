package KAFIL_Verification_Architecture {
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_System_Requirements::*;
    public import KAFIL_Derived_Architecture_Requirements::*;
    private import VerificationCases::*;

    verification def ArchitectureBoundaryVerification {
        subject platform : KAFIL_Platform;
        objective architectureBoundaryObjective {
            verify requirement platformBoundaryIsExplicit : PlatformBoundaryIsExplicit;
            verify requirement onPremisesDeployment : OnPremisesDeployment;
            verify requirement microserviceArchitecture : MicroserviceArchitecture;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def FunctionalArchitectureVerification {
        subject platform : KAFIL_Platform;
        objective functionalArchitectureObjective {
            verify requirement sevenLayerFunctionalBaseline : SevenLayerFunctionalBaseline;
            verify requirement f0IsHorizontal : F0IsHorizontal;
            verify requirement governedInformationAndFeedbackFlows : GovernedInformationAndFeedbackFlows;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def DataOwnershipAndLineageVerification {
        subject platform : KAFIL_Platform;
        objective dataOwnershipAndLineageObjective {
            verify requirement boundedContextWriteOwnership : BoundedContextWriteOwnership;
            verify requirement governedDataProducts : GovernedDataProducts;
            verify requirement endToEndTraceability : EndToEndTraceability;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def SecurityAndPrivacyVerification {
        subject platform : KAFIL_Platform;
        objective securityAndPrivacyObjective {
            verify requirement identityAndLeastPrivilege : IdentityAndLeastPrivilege;
            verify requirement tamperEvidentAudit : TamperEvidentAudit;
            verify requirement privacyAndPurposeLimitation : PrivacyAndPurposeLimitation;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def HumanGovernanceVerification {
        subject platform : KAFIL_Platform;
        objective humanGovernanceObjective {
            verify requirement explainableDecisionSupport : ExplainableDecisionSupport;
            verify requirement humanControlAndStop : HumanControlAndStop;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def ReliabilityAndPerformanceEvidenceVerification {
        subject platform : KAFIL_Platform;
        objective reliabilityAndPerformanceObjective {
            verify requirement measurableServiceObjectives : MeasurableServiceObjectives;
            verify requirement recoveryAndResilience : RecoveryAndResilience;
            verify requirement performanceEvidenceStatus : PerformanceEvidenceStatus;
        }
        doc /* Verification objectives are linked to requirements.
           Execution procedure, evidence bindings and verdict evaluation
           are defined in the verification plan; no result is implied. */
    }

    verification def IdentityTrustAndGovernanceVerification {
        subject platform : KAFIL_Platform;
        objective identityTrustAndGovernanceObjective {
            verify requirement iDT_001 : IDT_001;
            verify requirement iDT_002 : IDT_002;
            verify requirement iDT_003 : IDT_003;
            verify requirement iDT_004 : IDT_004;
            verify requirement iDT_005 : IDT_005;
            verify requirement iDT_006 : IDT_006;
            verify requirement iDT_007 : IDT_007;
            verify requirement iDT_008 : IDT_008;
            verify requirement iDT_009 : IDT_009;
            verify requirement iDT_010 : IDT_010;
            verify requirement iDT_011 : IDT_011;
            verify requirement iDT_012 : IDT_012;
            verify requirement gOV_001 : GOV_001;
            verify requirement gOV_002 : GOV_002;
            verify requirement gOV_003 : GOV_003;
            verify requirement gOV_004 : GOV_004;
            verify requirement gOV_005 : GOV_005;
            verify requirement gOV_006 : GOV_006;
            verify requirement gOV_007 : GOV_007;
            verify requirement gOV_008 : GOV_008;
            verify requirement gOV_009 : GOV_009;
            verify requirement gOV_010 : GOV_010;
            verify requirement gOV_011 : GOV_011;
            verify requirement gOV_012 : GOV_012;
            verify requirement gOV_013 : FailClosedPolicyDependency;
            verify requirement gOV_014 : HumanOnlyHoldResumeAndTerminalStop;
        }
        doc /* Candidate verification allocation only. All tests remain NOT_RUN until implementation, on-prem profile and evidence are approved. */
    }

    verification def AIModelLifecycleVerification {
        subject platform : KAFIL_Platform;
        objective aiModelLifecycleObjective {
            verify requirement mLG_001 : MLG_001;
            verify requirement mLG_002 : MLG_002;
            verify requirement mLG_003 : MLG_003;
            verify requirement mLG_004 : MLG_004;
            verify requirement mLG_005 : MLG_005;
            verify requirement mLG_006 : MLG_006;
            verify requirement mLG_007 : MLG_007;
            verify requirement mLG_008 : MLG_008;
            verify requirement mLG_009 : MLG_009;
            verify requirement mLG_010 : MLG_010;
            verify requirement mLG_011 : MLG_011;
            verify requirement mLG_012 : MLG_012;
        }
        doc /* Candidate verification allocation only. All tests remain NOT_RUN until model registry, build pipeline, signing, central runtime and approved Edge profile are implemented and qualified. */
    }
}
