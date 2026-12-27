package KAFIL_Derived_Architecture_Requirements {
    public import KAFIL_Functional_Architecture::*;

    // ENGINEERING_DERIVED requirements. These do not replace source requirement IDs.
    requirement def <'KAFIL-DREQ-DEP-001'> EnvironmentIsolation {
        doc /* Production and non-production environments shall use separate identity clients,
           secrets, network boundaries and data stores or independently enforced isolation controls. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-002'> ControlledExternalConnectivity {
        doc /* External ingress and egress shall traverse approved gateways or relays;
           data-plane endpoints shall not be directly exposed to untrusted external networks. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-003'> WorkloadResourceAndOwnershipDeclaration {
        doc /* Every production workload shall declare owner, runtime class, resource requests/limits,
           isolation policy and scaling boundary. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-004'> ImmutableArtifactPromotion {
        doc /* Production shall promote the same immutable signed artifact digest that passed
           build, security, integration and staging gates. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-005'> RecoveryEvidence {
        doc /* Each critical data store and service shall have an approved backup, restore and
           recovery procedure with recorded restore-test evidence. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DEP-006'> NPlusOneCapacityEvidence {
        doc /* Critical workload pools shall demonstrate surviving capacity for the declared
           failure unit and approved degraded-service workload. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-001'> ContextWriteOwnership {
        doc /* Each bounded context shall be the sole authoritative writer for its aggregate roots;
           cross-context mutation shall occur only through owner-controlled commands. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-002'> DataProductGovernanceMetadata {
        doc /* Every published data product shall declare owner, context, schema version,
           classification, purpose, lineage, quality, freshness and retention metadata. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-003'> DomainEventEnvelopeCompleteness {
        doc /* Every domain event shall include event identity/type, schema version, producer,
           correlation, timestamps, classification and purpose. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-004'> IdempotentEventConsumption {
        doc /* At-least-once event consumers shall be idempotent and use correlation/causation
           references to support replay and reconciliation. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-005'> GovernedProjectionLifecycle {
        doc /* Derived graph, vector, search and cache projections shall retain source version
           and lineage and support governed rebuild and deletion propagation. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-DATA-006'> ExplicitTemporalSemantics {
        doc /* Time-dependent records shall distinguish valid time, transaction time,
           source observation time and platform processing/publication time. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-001'> FailClosedPolicyDependency {
        doc /* Protected workflow transitions shall fail closed when identity, authorization
           or policy validation is unavailable or inconclusive. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-GOV-002'> HumanOnlyHoldResumeAndTerminalStop {
        doc /* HOLD resumes only after separate human authentication, delegated authority,
           cleared hold condition and fresh policy evaluation; STOPPED is terminal. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-AI-001'> GovernedModelRelease {
        doc /* A model version shall not be promoted without a model card, data lineage,
           evaluation evidence, privacy/security review and human approval. */
        subject platform : KAFIL_Platform;
    }

    requirement def <'KAFIL-DREQ-OPS-001'> ProductionServiceReadiness {
        doc /* A service shall not enter production until ownership, on-call route, runbook,
           SLI/SLO profile, recovery profile and audit requirements are approved. */
        subject platform : KAFIL_Platform;
    }
}
