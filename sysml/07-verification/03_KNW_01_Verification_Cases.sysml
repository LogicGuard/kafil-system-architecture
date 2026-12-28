package KAFIL_KNW_01_Verification_Architecture {
    public import KAFIL_KNW_01_Requirements::*;
    private import VerificationCases::*;

    verification def KNW_01_EvidenceAndAuthorizationVerification {
        subject knowledge : KAFIL_Platform;
        objective evidenceAndAuthorizationObjective {
            verify AnalysisCasePurposeAndEvidenceBinding;
            verify CitationGrounding;
            verify FactInferenceSeparation;
            verify DerivedDataGovernancePropagation;
        }
        doc /* Test cases KNW01-V01, V02, V06, V07 and V20. All are NOT_RUN until evidence is recorded. */
    }

    verification def KNW_01_HypothesisQualityVerification {
        subject knowledge : KAFIL_Platform;
        objective hypothesisQualityObjective {
            verify HypothesisEvidenceAndFalsifiability;
            verify UntrustedEvidenceAndPromptInjection;
        }
        doc /* Test cases KNW01-V03, V04 and V05. All are NOT_RUN until evidence is recorded. */
    }

    verification def KNW_01_CausalValidityVerification {
        subject knowledge : KAFIL_Platform;
        objective causalValidityObjective {
            verify CausalAssumptionsAndIdentifiability;
            verify DatasetReadinessGate;
            verify CausalEquivalenceAndUncertaintyPreservation;
            verify AnalyticalReproducibility;
        }
        doc /* Test cases KNW01-V08, V09, V10, V11 and V19. All are NOT_RUN until evidence is recorded. */
    }

    verification def KNW_01_CounterfactualVerification {
        subject knowledge : KAFIL_Platform;
        objective counterfactualObjective {
            verify CounterfactualIdentificationGate;
            verify CounterfactualIdentificationAndSupportGate;
        }
        doc /* Test cases KNW01-V12, V13 and V14. All are NOT_RUN until evidence is recorded. */
    }

    verification def KNW_01_ModelAndHumanGovernanceVerification {
        subject knowledge : KAFIL_Platform;
        objective modelAndHumanGovernanceObjective {
            verify ApprovedModelIntendedUse;
            verify MethodProfileAndIntendedUseApproval;
            verify HumanPublicationApproval;
            verify KNW01ScopeExclusions;
        }
        doc /* Test cases KNW01-V15, V16, V17 and V18. All are NOT_RUN until evidence is recorded. */
    }
}
