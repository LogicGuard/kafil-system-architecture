package KAFIL_Common_Data_Fabric_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_Core::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Data_Persistence_Architecture::*;
    public import KAFIL_System_Decomposition::*;

    // PROPOSED F0 internal logical decomposition.
    // F0 is a horizontal platform fabric; it owns no domain business aggregate.
    // These parts do not imply six independently deployable microservices.

    part def KAFIL_F0_Schema_Registry;
    part def KAFIL_F0_Data_Product_Catalogue;
    part def KAFIL_F0_Product_Distribution;
    part def KAFIL_F0_Trust_Policy_Adapter;

    part def KAFIL_F0_Internal_Architecture :> KAFIL_SYS_PLT_001 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port dataProductIn : KAFIL_DataProductInputPort;
        port dataProductOut : KAFIL_DataProductOutputPort;
        port trustPolicyApiRequired : ~KAFIL_SynchronousApiPort;
        port auditIn : KAFIL_AuditSubscriberPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part eventBackbone : KAFIL_EventBackbone;
        part schemaRegistry : KAFIL_F0_Schema_Registry;
        part dataProductCatalogue : KAFIL_DataCatalogAndLineage;
        part productDistribution : KAFIL_F0_Product_Distribution;
        part integrityInfrastructure : KAFIL_EvidenceIntegrityStore;
        part trustPolicyAdapter : KAFIL_F0_Trust_Policy_Adapter;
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

