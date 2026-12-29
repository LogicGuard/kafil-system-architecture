package KAFIL_Data_Integration_Evidence_Architecture {
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_System_Interface_Contracts::*;

    doc /* Proposed system-internal architecture for SYS-DOM-002.
       It composes the 12 roles from the system definition, not 12 deployable services.
       Restricted M2-A, M2-D and M2-F functions are deliberately absent.
       Source rights, identity, policy and model-release authority remain external. */

    part def KAFIL_DIE_Component;

    part def KAFIL_DIE_C01_Evidence_Intake_Adapter :> KAFIL_DIE_Component {
        port sourceApiRequired : ~KAFIL_SynchronousApiPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C02_Schema_Reference_Normalizer :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C03_Temporal_Semantics_Manager :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
    }
    part def KAFIL_DIE_C04_Privacy_Scope_Enforcement_Adapter :> KAFIL_DIE_Component {
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port scopeDecisionProvided : KAFIL_SynchronousApiPort;
        port policyEventIn : KAFIL_EventSubscriberPort;
    }
    part def KAFIL_DIE_C05_Aggregate_Domain_Graph_Builder :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port scopeDecisionRequired : ~KAFIL_SynchronousApiPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C06_Cross_Modal_Evidence_Fusion :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port scopeDecisionRequired : ~KAFIL_SynchronousApiPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C07_Temporal_Knowledge_Graph_Manager :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C08_Trade_Rail_Resilience_Analytics :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port scopeDecisionRequired : ~KAFIL_SynchronousApiPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C09_Evidence_Quality_Conflict_Manager :> KAFIL_DIE_Component {
        port productIn : KAFIL_DataProductInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C10_Evidence_Provenance_Integrity_Ledger :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
    }
    part def KAFIL_DIE_C11_Evidence_Product_Publisher :> KAFIL_DIE_Component {
        port evidenceIn : KAFIL_EvidenceInputPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C12_Quarantine_Reconciliation_Manager :> KAFIL_DIE_Component {
        port quarantineEvidenceIn : KAFIL_EvidenceInputPort;
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port reconciliationApi : KAFIL_SynchronousApiPort;
    }

    part def KAFIL_SYS_DOM_002_Internal_Architecture :> KAFIL_SYS_DOM_002 {
        // Typed system-boundary ports; protocol, physical route and deployment remain unselected.
        port evidenceIn : KAFIL_EvidenceInputPort;
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port dataProductOut : KAFIL_DataProductOutputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        part evidenceIntake : KAFIL_DIE_C01_Evidence_Intake_Adapter;
        part schemaNormalizer : KAFIL_DIE_C02_Schema_Reference_Normalizer;
        part temporalSemantics : KAFIL_DIE_C03_Temporal_Semantics_Manager;
        part privacyScope : KAFIL_DIE_C04_Privacy_Scope_Enforcement_Adapter;
        part aggregateGraph : KAFIL_DIE_C05_Aggregate_Domain_Graph_Builder;
        part crossModalFusion : KAFIL_DIE_C06_Cross_Modal_Evidence_Fusion;
        part temporalGraph : KAFIL_DIE_C07_Temporal_Knowledge_Graph_Manager;
        part tradeRailAnalytics : KAFIL_DIE_C08_Trade_Rail_Resilience_Analytics;
        part qualityConflict : KAFIL_DIE_C09_Evidence_Quality_Conflict_Manager;
        part provenanceIntegrity : KAFIL_DIE_C10_Evidence_Provenance_Integrity_Ledger;
        part productPublisher : KAFIL_DIE_C11_Evidence_Product_Publisher;
        part quarantineReconciliation : KAFIL_DIE_C12_Quarantine_Reconciliation_Manager;

        interface intake_to_normalization : KAFIL_EvidenceExchange
            connect evidenceIntake.evidenceOut to schemaNormalizer.evidenceIn;
        interface normalization_to_temporal : KAFIL_EvidenceExchange
            connect schemaNormalizer.evidenceOut to temporalSemantics.evidenceIn;
        interface temporal_to_aggregate_graph : KAFIL_EvidenceExchange
            connect temporalSemantics.evidenceOut to aggregateGraph.evidenceIn;
        interface temporal_to_cross_modal : KAFIL_EvidenceExchange
            connect temporalSemantics.evidenceOut to crossModalFusion.evidenceIn;
        interface temporal_to_temporal_graph : KAFIL_EvidenceExchange
            connect temporalSemantics.evidenceOut to temporalGraph.evidenceIn;
        interface temporal_to_trade_rail : KAFIL_EvidenceExchange
            connect temporalSemantics.evidenceOut to tradeRailAnalytics.evidenceIn;

        interface scope_to_aggregate_graph : KAFIL_SynchronousApiInterface
            connect privacyScope.scopeDecisionProvided to aggregateGraph.scopeDecisionRequired;
        interface scope_to_cross_modal : KAFIL_SynchronousApiInterface
            connect privacyScope.scopeDecisionProvided to crossModalFusion.scopeDecisionRequired;
        interface scope_to_trade_rail : KAFIL_SynchronousApiInterface
            connect privacyScope.scopeDecisionProvided to tradeRailAnalytics.scopeDecisionRequired;

        interface aggregate_graph_to_quality : KAFIL_DataProductExchange
            connect aggregateGraph.productOut to qualityConflict.productIn;
        interface cross_modal_to_quality : KAFIL_DataProductExchange
            connect crossModalFusion.productOut to qualityConflict.productIn;
        interface temporal_graph_to_quality : KAFIL_DataProductExchange
            connect temporalGraph.productOut to qualityConflict.productIn;
        interface trade_rail_to_quality : KAFIL_DataProductExchange
            connect tradeRailAnalytics.productOut to qualityConflict.productIn;

        interface quality_to_integrity : KAFIL_EvidenceExchange
            connect qualityConflict.evidenceOut to provenanceIntegrity.evidenceIn;
        interface integrity_to_publisher : KAFIL_EvidenceExchange
            connect provenanceIntegrity.evidenceOut to productPublisher.evidenceIn;

        interface intake_quarantine : KAFIL_EventExchange
            connect evidenceIntake.eventOut to quarantineReconciliation.eventIn;
        interface normalization_quarantine : KAFIL_EventExchange
            connect schemaNormalizer.eventOut to quarantineReconciliation.eventIn;
        interface quality_quarantine : KAFIL_EventExchange
            connect qualityConflict.eventOut to quarantineReconciliation.eventIn;
    }

    part dataIntegrationEvidence : KAFIL_SYS_DOM_002_Internal_Architecture;

    // Module mapping is governed by the system definition and module gate crosswalk:
    // DIE-C05 -> M2; DIE-C06 -> M4/M2-G; DIE-C07 -> M2-E;
    // DIE-C08 -> M2-B/M2-C; DIE-C10 -> M2-H.
    // M2-A, M2-D and M2-F are restricted source-only and remain absent.
    // The 12 components are logical roles, not deployable service promises.
}

