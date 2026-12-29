package KAFIL_SYS_DOM_004_Requirements {
    public import ScalarValues::*;
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_Decision_Support_Architecture::*;
    public import KAFIL_Decision_Support_Contracts::*;

    requirement def <'DEC-REQ-001'> DecisionCasePurposeAndAuthorityBinding {
        doc /* Every DecisionCase binds verified principal, delegated authority, declared purpose, scope, classification, retention and authorization receipt. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-002'> ImmutableEvidenceAndAnalysisBinding {
        doc /* Evidence and AnalysisPackage references bind immutable ID, exact version, digest and lineage; source systems remain authoritative and read-only. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-003'> VersionedOptionAndCriteriaControl {
        doc /* Human-authored options, criteria, weights, constraints, units and normalization rules are versioned and rationale-linked; changes increment aggregate version. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-004'> TransparentEvaluationDecomposition {
        doc /* Evaluation exposes criterion inputs, weight contributions, normalization, missing-data handling, units, rounding and exact method/software versions. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-005'> UncertaintyRiskAndSensitivityDisclosure {
        doc /* Review package preserves uncertainty, sensitivity, material risk, conflicting evidence, coverage gaps and limitations; no single score is objective truth. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-006'> EvidenceLinkedExplanationAndInferenceSeparation {
        doc /* Explanations resolve source assertions to authorized evidence and distinguish source facts, analytical inferences, assumptions and human judgements. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-007'> IndependentHumanDecisionOnExactVersion {
        doc /* Decisions are recorded by a separately authorized human reviewer against the exact current aggregate version; authors cannot approve their own review package. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-008'> ExternalPolicyAndPurposeRevalidation {
        doc /* Purpose, allowed action class, classification, destination and retention are revalidated by SYS-PLT-003; unavailable or adverse decisions fail closed. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-009'> ApprovedMethodAndModelIntendedUse {
        doc /* Every computational evaluation binds exact method/model versions approved by SYS-PLT-004 for declared purpose, classification and intended use. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-010'> NamedConsumerAndPublicationGate {
        doc /* Publication requires human approval, fresh policy revalidation, retention compatibility and named consumer scope; consumers independently authorize access. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-011'> ImmutableAuditRetentionAndLegalHold {
        doc /* Decision records retain actor/authority, aggregate version, evidence, method/model, rationale, policy and publication provenance under retention/legal hold. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
    requirement def <'DEC-REQ-012'> NoAutonomousActuationOrProhibitedOptimization {
        doc /* The system does not autonomously select, approve or execute consequential action, rank people/targets, design harmful options or operationalize evasion/bypass playbooks. */
        subject decisionSupport : KAFIL_SYS_DOM_004_Decision_Support;
    }
}
