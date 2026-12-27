package KAFIL_System_Requirements {
    public import KAFIL_Functional_Architecture::*;

    requirement def <'KAFIL-SYS-001'> PlatformBoundaryIsExplicit {
        subject platform : KAFIL_Platform;
        doc /* The platform shall define its system boundary, external actors, external systems and trust boundaries. */
    }

    requirement def <'KAFIL-SYS-002'> OnPremisesDeployment {
        subject platform : KAFIL_Platform;
        doc /* The production deployment architecture shall support on-premises operation. */
    }

    requirement def <'KAFIL-SYS-003'> MicroserviceArchitecture {
        subject platform : KAFIL_Platform;
        doc /* The software architecture shall use independently deployable services with explicit ownership and versioned interfaces. */
    }

    requirement def <'KAFIL-SYS-010'> SevenLayerFunctionalBaseline {
        subject platform : KAFIL_Platform;
        doc /* The functional architecture shall preserve the seven source layers L1 through L7 and their source module membership. */
    }

    requirement def <'KAFIL-SYS-011'> F0IsHorizontal {
        subject platform : KAFIL_Platform;
        doc /* The architecture shall represent F0 as a horizontal common data fabric, not as an eighth sequential functional layer. */
    }

    requirement def <'KAFIL-SYS-012'> GovernedInformationAndFeedbackFlows {
        subject platform : KAFIL_Platform;
        doc /* The architecture shall represent information progression from L1 toward L7 and governed feedback paths from L7 toward lower layers. */
    }

    requirement def <'KAFIL-SYS-020'> BoundedContextWriteOwnership {
        subject platform : KAFIL_Platform;
        doc /* Each bounded context shall own its authoritative write model and expose governed interfaces to other contexts. */
    }

    requirement def <'KAFIL-SYS-021'> GovernedDataProducts {
        subject platform : KAFIL_Platform;
        doc /* Shared cross-context data products shall have explicit schemas, versioning, lineage, quality metadata and access policy. */
    }

    requirement def <'KAFIL-SYS-022'> EndToEndTraceability {
        subject platform : KAFIL_Platform;
        doc /* The platform shall maintain traceability from source records through evidence, claims, derived state, recommendations, decisions and audit records where applicable. */
    }

    requirement def <'KAFIL-SYS-030'> IdentityAndLeastPrivilege {
        subject platform : KAFIL_Platform;
        doc /* The platform shall enforce authenticated identity, least privilege, separation of duties and auditable authorization for protected operations. */
    }

    requirement def <'KAFIL-SYS-031'> TamperEvidentAudit {
        subject platform : KAFIL_Platform;
        doc /* The platform shall provide tamper-evident audit records for security-relevant and decision-relevant events. */
    }

    requirement def <'KAFIL-SYS-032'> ExplainableDecisionSupport {
        subject platform : KAFIL_Platform;
        doc /* Decision-support outputs shall expose provenance, uncertainty, rationale and applicable policy constraints to authorized human reviewers. */
    }

    requirement def <'KAFIL-SYS-033'> HumanControlAndStop {
        subject platform : KAFIL_Platform;
        doc /* Authorized human operators shall retain the ability to hold, stop, override, approve or reject governed workflows. */
    }

    requirement def <'KAFIL-SYS-034'> PrivacyAndPurposeLimitation {
        subject platform : KAFIL_Platform;
        doc /* Data processing and model use shall be subject to privacy, legal, safety, retention and purpose-limitation controls. */
    }

    requirement def <'KAFIL-SYS-040'> MeasurableServiceObjectives {
        subject platform : KAFIL_Platform;
        doc /* The platform shall define measurable SLI/SLO/SLA values for each critical service and end-to-end user journey. */
    }

    requirement def <'KAFIL-SYS-041'> RecoveryAndResilience {
        subject platform : KAFIL_Platform;
        doc /* The platform shall support backup, restoration, disaster recovery and tested recovery procedures for designated critical data and services. */
    }

    requirement def <'KAFIL-SYS-042'> PerformanceEvidenceStatus {
        subject platform : KAFIL_Platform;
        doc /* Performance, throughput, latency, availability and capacity figures shall be labeled as targets, unverified claims or validated measurements. */
    }

    // Requirement definitions are normative model elements.
    // Satisfaction and verification usages will be added only when
    // an implementing design element and objective verification case exist.
}
