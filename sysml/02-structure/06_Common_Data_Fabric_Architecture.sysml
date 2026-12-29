package KAFIL_Common_Data_Fabric_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_Core::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Data_Persistence_Architecture::*;
    public import KAFIL_System_Decomposition::*;

    // PROPOSED F0 internal logical decomposition.
    // Parser validation uses one source file per documented MontiCore CLI invocation.
    // F0 is a horizontal platform fabric; it owns no domain business aggregate.
    // These parts do not imply six independently deployable microservices.

    part def KAFIL_F0_Event_Backbone_Adapter {
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_F0_Schema_Registry {
        port schemaIn : KAFIL_DataProductInputPort;
        port schemaOut : KAFIL_DataProductOutputPort;
    }
    part def KAFIL_F0_Catalogue_Adapter {
        port schemaIn : KAFIL_DataProductInputPort;
        port catalogueOut : KAFIL_DataProductOutputPort;
    }
    part def KAFIL_F0_Product_Distribution {
        port eventIn : KAFIL_EventSubscriberPort;
        port catalogueIn : KAFIL_DataProductInputPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port policyDecisionIn : KAFIL_DataProductInputPort;
        port productIn : KAFIL_DataProductInputPort;
        port productOut : KAFIL_DataProductOutputPort;
    }
    part def KAFIL_F0_Integrity_Adapter {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port auditIn : KAFIL_AuditSubscriberPort;
        port auditOut : KAFIL_AuditPublisherPort;
    }
    part def KAFIL_F0_Trust_Policy_Adapter {
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port policyDecisionOut : KAFIL_DataProductOutputPort;
    }

    part def KAFIL_F0_Internal_Architecture :> KAFIL_SYS_PLT_001 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port dataProductIn : KAFIL_DataProductInputPort;
        port dataProductOut : KAFIL_DataProductOutputPort;
        port trustPolicyApiRequired : ~KAFIL_SynchronousApiPort;
        port auditIn : KAFIL_AuditSubscriberPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part eventBackbone : KAFIL_F0_Event_Backbone_Adapter;
        part schemaRegistry : KAFIL_F0_Schema_Registry;
        part dataProductCatalogue : KAFIL_F0_Catalogue_Adapter;
        part productDistribution : KAFIL_F0_Product_Distribution;
        part integrityInfrastructure : KAFIL_F0_Integrity_Adapter;
        part trustPolicyAdapter : KAFIL_F0_Trust_Policy_Adapter;

        // External boundary mappings.
        connect eventIn to eventBackbone.eventIn;
        connect eventBackbone.eventOut to eventOut;
        connect dataProductIn to productDistribution.productIn;
        connect productDistribution.productOut to dataProductOut;
        connect trustPolicyApiRequired to trustPolicyAdapter.policyApiRequired;
        connect auditIn to integrityInfrastructure.auditIn;
        connect integrityInfrastructure.auditOut to auditOut;

        // Internal F0 capability composition.
        connect eventBackbone.eventOut to productDistribution.eventIn;
        connect schemaRegistry.schemaOut to dataProductCatalogue.schemaIn;
        connect dataProductCatalogue.catalogueOut to productDistribution.catalogueIn;
        connect integrityInfrastructure.evidenceOut to productDistribution.evidenceIn;
        connect trustPolicyAdapter.policyDecisionOut to productDistribution.policyDecisionIn;
    }

    // Domain producers own transactional outbox and authoritative writes.
    // F0 transports committed events; candidate delivery is at-least-once.
    // Consumers own idempotency/inbox state and business acceptance.
    // ESV remains a read-only product candidate pending ADR-003 and eligible producer authority.
    // F0 integrity infrastructure supplies technical primitives; FUS-05 candidate owns domain EvidencePackage/IntegrityReceipt lifecycle.
    // API gateway, identity/policy authority, runtime observability and protected audit authority are adjacent platform systems.
    // Six historical F0 engines remain unrecovered; this package does not assign invented names.
    // Manifest validation status remains NOT_PARSER_VALIDATED.
}

