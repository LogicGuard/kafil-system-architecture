package KAFIL_SYS_DOM_004_Verification_Architecture {
    public import KAFIL_SYS_DOM_004_Requirements::*;
    public import KAFIL_Decision_Support_Architecture::*;
    public import KAFIL_Decision_Support_Contracts::*;
    public import KAFIL_Functional_Architecture::*;
    private import VerificationCases::*;

    verification def DEC_AuthorityAndEvidenceVerification {
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
        objective authorityAndEvidenceObjective {
            verify requirement decisionCasePurposeAndAuthorityBinding : DecisionCasePurposeAndAuthorityBinding;
            verify requirement immutableEvidenceAndAnalysisBinding : ImmutableEvidenceAndAnalysisBinding;
        }
        doc /* DEC-V01..DEC-V03. All execution status remains NOT_RUN. */
    }
    verification def DEC_TransparentEvaluationVerification {
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
        objective transparentEvaluationObjective {
            verify requirement versionedOptionAndCriteriaControl : VersionedOptionAndCriteriaControl;
            verify requirement transparentEvaluationDecomposition : TransparentEvaluationDecomposition;
        }
        doc /* DEC-V04..DEC-V06. All execution status remains NOT_RUN. */
    }
    verification def DEC_UncertaintyAndExplanationVerification {
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
        objective uncertaintyAndExplanationObjective {
            verify requirement uncertaintyRiskAndSensitivityDisclosure : UncertaintyRiskAndSensitivityDisclosure;
            verify requirement evidenceLinkedExplanationAndInferenceSeparation : EvidenceLinkedExplanationAndInferenceSeparation;
        }
        doc /* DEC-V07..DEC-V09. All execution status remains NOT_RUN. */
    }
    verification def DEC_HumanDecisionGovernanceVerification {
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
        objective humanDecisionGovernanceObjective {
            verify requirement independentHumanDecisionOnExactVersion : IndependentHumanDecisionOnExactVersion;
        }
        doc /* DEC-V10 and DEC-V11. Execution status remains NOT_RUN. */
    }
    verification def DEC_PolicyAndModelQualificationVerification {
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
        objective policyAndModelQualificationObjective {
            verify requirement externalPolicyAndPurposeRevalidation : ExternalPolicyAndPurposeRevalidation;
            verify requirement approvedMethodAndModelIntendedUse : ApprovedMethodAndModelIntendedUse;
        }
        doc /* DEC-V12 and DEC-V13. Execution status remains NOT_RUN. */
    }
    verification def DEC_PublicationAndNonAutomationVerification {
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
        objective publicationAndNonAutomationObjective {
            verify requirement namedConsumerAndPublicationGate : NamedConsumerAndPublicationGate;
            verify requirement immutableAuditRetentionAndLegalHold : ImmutableAuditRetentionAndLegalHold;
            verify requirement noAutonomousActuationOrProhibitedOptimization : NoAutonomousActuationOrProhibitedOptimization;
        }
        doc /* DEC-V14..DEC-V18. Execution status remains NOT_RUN. */
    }
}
