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
        port quarantineEvidenceOut : KAFIL_EvidenceOutputPort;
        port sourceAuthorizationIn : KAFIL_SourceAuthorizationEvidenceConsumerPort;
        port identityApiRequired : ~KAFIL_SynchronousApiPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port sourceApiRequired : ~KAFIL_SynchronousApiPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C02_Schema_Reference_Normalizer :> KAFIL_DIE_Component {
        port quarantineEvidenceOut : KAFIL_EvidenceOutputPort;
        port normalizedModalityOut : KAFIL_DataProductOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C03_Temporal_Semantics_Manager :> KAFIL_DIE_Component {
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
    }
    part def KAFIL_DIE_C04_Privacy_Scope_Enforcement_Adapter :> KAFIL_DIE_Component {
        port sourceAuthorizationIn : KAFIL_SourceAuthorizationEvidenceConsumerPort;
        port identityApiRequired : ~KAFIL_SynchronousApiPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port policyApiRequired : ~KAFIL_SynchronousApiPort;
        port scopeDecisionProvided : KAFIL_SynchronousApiPort;
        port policyEventIn : KAFIL_EventSubscriberPort;
    }
    part def KAFIL_DIE_C05_Aggregate_Domain_Graph_Builder :> KAFIL_DIE_Component {
        port aggregateGraphOut : KAFIL_DataProductOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port scopeDecisionRequired : ~KAFIL_SynchronousApiPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C06_Cross_Modal_Evidence_Fusion :> KAFIL_DIE_Component {
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port normalizedModalityIn : KAFIL_DataProductInputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port scopeDecisionRequired : ~KAFIL_SynchronousApiPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C07_Temporal_Knowledge_Graph_Manager :> KAFIL_DIE_Component {
        port quarantineEvidenceOut : KAFIL_EvidenceOutputPort;
        port aggregateGraphIn : KAFIL_DataProductInputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C08_Trade_Rail_Resilience_Analytics :> KAFIL_DIE_Component {
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port scopeDecisionRequired : ~KAFIL_SynchronousApiPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C09_Evidence_Quality_Conflict_Manager :> KAFIL_DIE_Component {
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port productIn : KAFIL_DataProductInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C10_Evidence_Provenance_Integrity_Ledger :> KAFIL_DIE_Component {
        port quarantineEvidenceOut : KAFIL_EvidenceOutputPort;
        port integrityFailureEventOut : KAFIL_EventPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
    }
    part def KAFIL_DIE_C11_Evidence_Product_Publisher :> KAFIL_DIE_Component {
        port feedbackIn : KAFIL_DataProductFeedbackConsumerPort;
        port eventIn : KAFIL_EventSubscriberPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port productOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
    }
    part def KAFIL_DIE_C12_Quarantine_Reconciliation_Manager :> KAFIL_DIE_Component {
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port quarantineEvidenceIn : KAFIL_EvidenceInputPort;
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port reconciliationApiProvided : KAFIL_SynchronousApiPort;
    }

    part def KAFIL_SYS_DOM_002_Internal_Architecture :> KAFIL_SYS_DOM_002 {
        // External control, publication, feedback and assurance boundaries.
        port approvedSourceProvider : KAFIL_SynchronousApiPort;
        port identityAuthorityProvider : KAFIL_SynchronousApiPort;
        port governancePolicyProvider : KAFIL_SynchronousApiPort;
        port governancePolicyEventPublisher : KAFIL_EventPublisherPort;
        port sourceAuthorizationProvider : KAFIL_SourceAuthorizationEvidencePublisherPort;
        port modelReleaseProvider : KAFIL_ModelReleasePublisherPort;
        port f0ProductConsumer : KAFIL_DataProductInputPort;
        port f0EventConsumer : KAFIL_EventSubscriberPort;
        port operationsTelemetryCollector : KAFIL_OperationalTelemetryCollectorPort;
        port knowledgeFeedbackPublisher : KAFIL_DataProductFeedbackPublisherPort;
        port reconciliationOperator : ~KAFIL_SynchronousApiPort;
        port auditCollector : KAFIL_AuditSubscriberPort;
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
        interface quality_to_product_publisher_events : KAFIL_EventExchange
            connect qualityConflict.eventOut to productPublisher.eventIn;

        // IF-001/002/003: explicitly mediated external source, identity and policy control.
        interface source_api_to_intake : KAFIL_SynchronousApiInterface
            connect approvedSourceProvider to evidenceIntake.sourceApiRequired;
        interface identity_to_intake : KAFIL_SynchronousApiInterface
            connect identityAuthorityProvider to evidenceIntake.identityApiRequired;
        interface identity_to_privacy_scope : KAFIL_SynchronousApiInterface
            connect identityAuthorityProvider to privacyScope.identityApiRequired;
        interface policy_to_privacy_scope : KAFIL_SynchronousApiInterface
            connect governancePolicyProvider to privacyScope.policyApiRequired;
        interface policy_refresh_to_privacy_scope : KAFIL_EventExchange
            connect governancePolicyEventPublisher to privacyScope.policyEventIn;
        interface source_rights_to_intake : KAFIL_SourceAuthorizationExchange
            connect sourceAuthorizationProvider to evidenceIntake.sourceAuthorizationIn;
        interface source_rights_to_privacy_scope : KAFIL_SourceAuthorizationExchange
            connect sourceAuthorizationProvider to privacyScope.sourceAuthorizationIn;

        // IF-018: model artifacts are signed centrally and only consumed by named model-backed components.
        interface model_release_to_cross_modal : KAFIL_ModelReleaseExchange
            connect modelReleaseProvider to crossModalFusion.modelReleaseIn;
        interface model_release_to_trade_rail : KAFIL_ModelReleaseExchange
            connect modelReleaseProvider to tradeRailAnalytics.modelReleaseIn;

        // IF-019/020: explicit normalized modality and aggregate graph hand-offs.
        interface normalized_modality_to_cross_modal : KAFIL_DataProductExchange
            connect schemaNormalizer.normalizedModalityOut to crossModalFusion.normalizedModalityIn;
        interface aggregate_graph_to_temporal_graph : KAFIL_DataProductExchange
            connect aggregateGraph.aggregateGraphOut to temporalGraph.aggregateGraphIn;

        // IF-014: quarantine receives evidence references and events from the authoritative stages.
        interface intake_quarantine_evidence : KAFIL_EvidenceExchange
            connect evidenceIntake.quarantineEvidenceOut to quarantineReconciliation.quarantineEvidenceIn;
        interface normalization_quarantine_evidence : KAFIL_EvidenceExchange
            connect schemaNormalizer.quarantineEvidenceOut to quarantineReconciliation.quarantineEvidenceIn;
        interface temporal_graph_quarantine_evidence : KAFIL_EvidenceExchange
            connect temporalGraph.quarantineEvidenceOut to quarantineReconciliation.quarantineEvidenceIn;
        interface integrity_quarantine_evidence : KAFIL_EvidenceExchange
            connect provenanceIntegrity.quarantineEvidenceOut to quarantineReconciliation.quarantineEvidenceIn;
        interface temporal_graph_quarantine_event : KAFIL_EventExchange
            connect temporalGraph.eventOut to quarantineReconciliation.eventIn;
        interface integrity_quarantine_event : KAFIL_EventExchange
            connect provenanceIntegrity.integrityFailureEventOut to quarantineReconciliation.eventIn;

        // IF-015: F0 publication is downstream of quality and integrity gates.
        interface approved_product_to_f0 : KAFIL_DataProductExchange
            connect productPublisher.productOut to f0ProductConsumer;
        interface domain_event_to_f0 : KAFIL_EventExchange
            connect productPublisher.eventOut to f0EventConsumer;
        interface quarantine_event_to_f0 : KAFIL_EventExchange
            connect quarantineReconciliation.eventOut to f0EventConsumer;

        // IF-017: component telemetry is separate from domain evidence and protected audit.
        interface telemetry_c01 : KAFIL_OperationalTelemetryExchange
            connect evidenceIntake.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c02 : KAFIL_OperationalTelemetryExchange
            connect schemaNormalizer.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c03 : KAFIL_OperationalTelemetryExchange
            connect temporalSemantics.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c04 : KAFIL_OperationalTelemetryExchange
            connect privacyScope.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c05 : KAFIL_OperationalTelemetryExchange
            connect aggregateGraph.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c06 : KAFIL_OperationalTelemetryExchange
            connect crossModalFusion.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c07 : KAFIL_OperationalTelemetryExchange
            connect temporalGraph.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c08 : KAFIL_OperationalTelemetryExchange
            connect tradeRailAnalytics.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c09 : KAFIL_OperationalTelemetryExchange
            connect qualityConflict.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c10 : KAFIL_OperationalTelemetryExchange
            connect provenanceIntegrity.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c11 : KAFIL_OperationalTelemetryExchange
            connect productPublisher.telemetryOut to operationsTelemetryCollector;
        interface telemetry_c12 : KAFIL_OperationalTelemetryExchange
            connect quarantineReconciliation.telemetryOut to operationsTelemetryCollector;

        // IF-022: consumer feedback is version-bound and cannot mutate evidence values.
        interface knowledge_feedback_to_publisher : KAFIL_DataProductFeedbackExchange
            connect knowledgeFeedbackPublisher to productPublisher.feedbackIn;

        interface reconciliation_api_to_operator : KAFIL_SynchronousApiInterface
            connect quarantineReconciliation.reconciliationApiProvided to reconciliationOperator;
        interface integrity_audit_to_pl006 : KAFIL_AuditExchange
            connect provenanceIntegrity.auditOut to auditCollector;
        interface quarantine_audit_to_pl006 : KAFIL_AuditExchange
            connect quarantineReconciliation.auditOut to auditCollector;
    }

    part dataIntegrationEvidence : KAFIL_SYS_DOM_002_Internal_Architecture;

    // Module mapping is governed by the system definition and module gate crosswalk:
    // DIE-C05 -> M2; DIE-C06 -> M4/M2-G; DIE-C07 -> M2-E;
    // DIE-C08 -> M2-B/M2-C; DIE-C10 -> M2-H.
    // M2-A, M2-D and M2-F are restricted source-only and remain absent.
    // The 12 components are logical roles, not deployable service promises.
}

