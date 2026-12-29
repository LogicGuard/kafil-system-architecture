package KAFIL_Source_Acquisition_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;

    // PROPOSED logical internal decomposition of KAFIL-SYS-DOM-001.
    // No physical process, container, endpoint, database product or connector product is selected.
    // Module-level allocation remains not designed; see module-internal-design-register.csv.

    part def KAFIL_SAA_Component;

    part def KAFIL_SAA_C01 :> KAFIL_SAA_Component; // Source Registry & Catalogue
    part def KAFIL_SAA_C02 :> KAFIL_SAA_Component; // Authorization Reference Adapter
    part def KAFIL_SAA_C03 :> KAFIL_SAA_Component; // Connector Configuration Manager
    part def KAFIL_SAA_C04 :> KAFIL_SAA_Component; // Ingestion Job Orchestrator
    part def KAFIL_SAA_C05 :> KAFIL_SAA_Component; // Approved Connector Runtime
    part def KAFIL_SAA_C06 :> KAFIL_SAA_Component; // Ingestion Gateway & Envelope Builder
    part def KAFIL_SAA_C07 :> KAFIL_SAA_Component; // Schema, Integrity & Quality Validator
    part def KAFIL_SAA_C08 :> KAFIL_SAA_Component; // SourceRecord & Provenance Manager
    part def KAFIL_SAA_C09 :> KAFIL_SAA_Component; // Quarantine & Failure Disposition Manager
    part def KAFIL_SAA_C10 :> KAFIL_SAA_Component; // Transactional Outbox Publisher
    part def KAFIL_SAA_C11 :> KAFIL_SAA_Component; // Connector Observability & Audit Adapter

    part def KAFIL_Source_Acquisition_Logical_Design :> KAFIL_SYS_DOM_001 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port sourceRegistryApiRequired : ~KAFIL_SynchronousApiPort;
        port sourceAuthorizationApiRequired : ~KAFIL_SynchronousApiPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port dataProductOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part sourceRegistry : KAFIL_SAA_C01;
        part authorizationReference : KAFIL_SAA_C02;
        part connectorConfiguration : KAFIL_SAA_C03;
        part jobOrchestrator : KAFIL_SAA_C04;
        part connectorRuntime : KAFIL_SAA_C05;
        part ingestionGateway : KAFIL_SAA_C06;
        part validator : KAFIL_SAA_C07;
        part sourceRecordManager : KAFIL_SAA_C08;
        part quarantineManager : KAFIL_SAA_C09;
        part outboxPublisher : KAFIL_SAA_C10;
        part observabilityAdapter : KAFIL_SAA_C11;
    }

    // AuthorizationReferenceAdapter consults the authoritative central governance system.
    // It never owns/creates legal authorization or policy.
    // SourceRecord, Provenance and Outbox are persisted under one logical commit boundary.
    // Publication is asynchronous and idempotent; no event may precede durable commit.
    // All connector execution is allow-listed and bounded; no unapproved collection.
    // The package remains NOT_PARSER_VALIDATED in the repository manifest.
}

