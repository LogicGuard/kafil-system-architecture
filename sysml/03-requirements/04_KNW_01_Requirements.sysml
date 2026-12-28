package KAFIL_KNW_01_Requirements {
    public import KAFIL_Functional_Architecture::*;

    // Engineering-derived KNW-01 requirements; source requirement inventory is not modified.
    requirement def <'KNW-REQ-001'> AnalysisCasePurposeAndEvidenceBinding {
        doc /* Every AnalysisCase shall bind an explicit purpose, approved scope, classification, retention reference and immutable EvidencePackage IDs/versions before analytical processing. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-002'> HypothesisEvidenceAndFalsifiability {
        doc /* Every HypothesisCandidate shall include a falsifiable implication, assumptions, supporting evidence references, contradicting evidence references, uncertainty and method/model version provenance. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-003'> CitationGrounding {
        doc /* Every generated factual citation shall resolve to an authorized immutable evidence reference and be checked for support; unverifiable citations shall be rejected or explicitly marked unsupported. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-004'> FactInferenceSeparation {
        doc /* The analytical representation shall distinguish source observations, source assertions, model inferences, assumptions and human interpretations. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-005'> CausalAssumptionsAndIdentifiability {
        doc /* Every CausalModelAssessment shall disclose variable semantics, temporal meaning, method assumptions, confounder limitations, graph equivalence, stability and identifiability status. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-006'> CounterfactualIdentificationGate {
        doc /* A CounterfactualAssessment shall contain a numeric causal estimate only when the declared estimand is identified under reviewed assumptions and has adequate data support; otherwise it shall return an explicit non-estimated status. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-007'> ApprovedModelIntendedUse {
        doc /* Every model or analytical runtime shall be approved through SYS-PLT-004 for the exact intended use, data purpose and deployment profile before execution. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-008'> HumanPublicationApproval {
        doc /* AnalysisPackagePublished shall not be emitted unless an authenticated human reviewer approves the exact AnalysisCase aggregate version and named downstream purpose/consumer scope. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-009'> KNW01ScopeExclusions {
        doc /* KNW-01 shall reject personal profiling, person/target ranking, restricted-source event paths, adversarial playbook operationalization and harmful action optimization. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-010'> AnalyticalReproducibility {
        doc /* Each analytical result shall be reproducible or explain variance using immutable evidence/dataset, model, method, parameter, code and environment version references. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-011'> DerivedDataGovernancePropagation {
        doc /* Purpose, classification, retention, legal-hold and deletion obligations shall propagate to AnalysisCase records, AnalysisPackages, cached/search/graph projections and downstream exports. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-012'> UntrustedEvidenceAndPromptInjection {
        doc /* Source documents and retrieved content shall be treated as untrusted data; embedded instructions shall not modify authorization, policy, workflow state or tool permissions. */
        subject knowledge : KAFIL_Platform;
    }

    // Requirement allocation and verification traceability is maintained in:
    // requirements/knw-01-derived-requirements.csv
    // traceability/knw-01-requirements-verification.csv

    requirement def <'KNW-REQ-013'> MethodProfileAndIntendedUseApproval {
        doc /* Each method run resolves an immutable method-profile version and exact SYS-PLT-004 model approval for the AnalysisCase purpose, classification and execution profile. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-014'> DatasetReadinessGate {
        doc /* Each causal-discovery or counterfactual run binds a readiness assessment covering variable semantics, temporal ordering, sampling, missingness, measurement quality, selection bias, confounders, aggregation and minimum support. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-015'> CausalEquivalenceAndUncertaintyPreservation {
        doc /* Causal-discovery results preserve graph representation, equivalence class, unresolved orientations, latent-confounding limits, method assumptions and stability; no unresolved edge is forced into a unique direction. */
        subject knowledge : KAFIL_Platform;
    }

    requirement def <'KNW-REQ-016'> CounterfactualIdentificationAndSupportGate {
        doc /* Numerical counterfactual estimates are withheld unless the exact aggregate estimand is identified and consistency, exchangeability, positivity/support, temporal and confounding diagnostics pass. */
        subject knowledge : KAFIL_Platform;
    }
}
