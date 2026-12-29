package KAFIL_Knowledge_Analytical_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;
    public import KAFIL_Knowledge_Analytical_Contracts::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_DOM_003.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Knowledge_Component;

    part def KNW_C01 :> KAFIL_Knowledge_Component {
        port evidenceSetIn : KAFIL_GovernedEvidenceSetInputPort;
        port processingAuthorizationIn : KAFIL_ProcessingAuthorizationInputPort;
        port hypothesisEvidenceBindingOut : KAFIL_HypothesisEvidenceBindingOutputPort;
        port governedAggregateSeriesOut : KAFIL_GovernedAggregateSeriesOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Governed Evidence Intake and Scope Validator

    part def KNW_C02 :> KAFIL_Knowledge_Component {
        port hypothesisEvidenceBindingIn : KAFIL_HypothesisEvidenceBindingInputPort;
        port claimEvidenceStatusOut : KAFIL_ClaimEvidenceStatusOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Hypothesis and Claim Registry

    part def KNW_C03 :> KAFIL_Knowledge_Component {
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port causalMethodExecutionSpecOut : KAFIL_CausalMethodExecutionSpecOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Analytical Method and Assumption Catalogue

    part def KNW_C04 :> KAFIL_Knowledge_Component {
        port methodExecutionSpecIn : KAFIL_CausalMethodExecutionSpecInputPort;
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port analyticalResultOut : KAFIL_AnalyticalResultBundleOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Causal Analysis and Confounder Assessment

    part def KNW_C05 :> KAFIL_Knowledge_Component {
        port aggregateSeriesIn : KAFIL_GovernedAggregateSeriesInputPort;
        port processingAuthorizationIn : KAFIL_ProcessingAuthorizationInputPort;
        port resilienceIndicatorOut : KAFIL_ResilienceIndicatorSetOutputPort;
        port analyticalResultOut : KAFIL_AnalyticalResultBundleOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Temporal and Aggregate Trend Analytics

    part def KNW_C06 :> KAFIL_Knowledge_Component {
        port resilienceIndicatorIn : KAFIL_ResilienceIndicatorSetInputPort;
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port analyticalResultOut : KAFIL_AnalyticalResultBundleOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Economic and Infrastructure Resilience Analytics

    part def KNW_C07 :> KAFIL_Knowledge_Component {
        port analyticalResultIn : KAFIL_AnalyticalResultBundleInputPort;
        port claimEvidenceStatusIn : KAFIL_ClaimEvidenceStatusInputPort;
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port analysisPackageCandidateOut : KAFIL_AnalysisPackageCandidateOutputPort;
        port reproducibilityRequestOut : KAFIL_KnowledgeReproducibilityRequestOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Explanation and Uncertainty Composer

    part def KNW_C08 :> KAFIL_Knowledge_Component {
        port analysisPackageCandidateIn : KAFIL_AnalysisPackageCandidateInputPort;
        port reproducibilityRecordIn : KAFIL_KnowledgeReproducibilityRecordInputPort;
        port processingAuthorizationIn : KAFIL_ProcessingAuthorizationInputPort;
        port dataProductOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Analytical Product Publisher and Lineage Adapter

    part def KNW_C09 :> KAFIL_Knowledge_Component {
        port reproducibilityRequestIn : KAFIL_KnowledgeReproducibilityRequestInputPort;
        port evidenceSetIn : KAFIL_GovernedEvidenceSetInputPort;
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port reproducibilityRecordOut : KAFIL_KnowledgeReproducibilityRecordOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Research Reproducibility Workspace

    part def KAFIL_SYS_DOM_003_Internal_Architecture :> KAFIL_SYS_DOM_003 {
        // External inputs are references and signed decisions; raw source payloads remain DOM-002-owned.
        port evidenceProvider : KAFIL_GovernedEvidenceSetOutputPort;
        port modelReleaseProvider : KAFIL_ModelReleasePublisherPort;
        port processingAuthorizationProvider : KAFIL_ProcessingAuthorizationPublisherPort;

        // Output boundaries are consumed by F0, protected audit and PLT-006 operations.
        port f0ProductConsumer : KAFIL_DataProductInputPort;
        port f0EventConsumer : KAFIL_EventSubscriberPort;
        port auditCollector : KAFIL_AuditSubscriberPort;
        port telemetryCollector : KAFIL_OperationalTelemetryCollectorPort;

        part knw_c01 : KNW_C01;
        part knw_c02 : KNW_C02;
        part knw_c03 : KNW_C03;
        part knw_c04 : KNW_C04;
        part knw_c05 : KNW_C05;
        part knw_c06 : KNW_C06;
        part knw_c07 : KNW_C07;
        part knw_c08 : KNW_C08;
        part knw_c09 : KNW_C09;

        // KNW-IF-001: consume the approved evidence reference set from DOM-002 only.
        interface evidence_to_intake : KAFIL_GovernedEvidenceSetExchange
            connect evidenceProvider to knw_c01.evidenceSetIn;

        // KNW-IF-002/004: one accepted evidence scope feeds claim binding and aggregate-only analytics.
        interface hypothesis_evidence_binding : KAFIL_HypothesisEvidenceBindingExchange
            connect knw_c01.hypothesisEvidenceBindingOut to knw_c02.hypothesisEvidenceBindingIn;
        interface governed_series_to_analytics : KAFIL_GovernedAggregateSeriesExchange
            connect knw_c01.governedAggregateSeriesOut to knw_c05.aggregateSeriesIn;

        // KNW-IF-003/005: versioned methods and aggregate resilience indicators.
        interface causal_method_spec : KAFIL_CausalMethodExecutionSpecExchange
            connect knw_c03.causalMethodExecutionSpecOut to knw_c04.methodExecutionSpecIn;
        interface resilience_indicator_flow : KAFIL_ResilienceIndicatorSetExchange
            connect knw_c05.resilienceIndicatorOut to knw_c06.resilienceIndicatorIn;

        // KNW-IF-006: descriptive, causal and resilience results remain separate inputs to explanation.
        interface causal_result_to_explanation : KAFIL_AnalyticalResultBundleExchange
            connect knw_c04.analyticalResultOut to knw_c07.analyticalResultIn;
        interface aggregate_result_to_explanation : KAFIL_AnalyticalResultBundleExchange
            connect knw_c05.analyticalResultOut to knw_c07.analyticalResultIn;
        interface resilience_result_to_explanation : KAFIL_AnalyticalResultBundleExchange
            connect knw_c06.analyticalResultOut to knw_c07.analyticalResultIn;
        interface claim_status_to_explanation : KAFIL_ClaimEvidenceStatusExchange
            connect knw_c02.claimEvidenceStatusOut to knw_c07.claimEvidenceStatusIn;

        // KNW-IF-007/011: package candidates are reproducible and remain unpublished until review.
        interface review_package_to_publisher : KAFIL_AnalysisPackageCandidateExchange
            connect knw_c07.analysisPackageCandidateOut to knw_c08.analysisPackageCandidateIn;
        interface reproducibility_request : KAFIL_KnowledgeReproducibilityRequestExchange
            connect knw_c07.reproducibilityRequestOut to knw_c09.reproducibilityRequestIn;
        interface reproducibility_record_to_publisher : KAFIL_KnowledgeReproducibilityRecordExchange
            connect knw_c09.reproducibilityRecordOut to knw_c08.reproducibilityRecordIn;

        // KNW-IF-009: model cards and signed release manifests remain PLT-004-owned.
        interface model_release_to_method_catalogue : KAFIL_ModelReleaseExchange
            connect modelReleaseProvider to knw_c03.modelReleaseIn;
        interface model_release_to_causal_analysis : KAFIL_ModelReleaseExchange
            connect modelReleaseProvider to knw_c04.modelReleaseIn;
        interface model_release_to_explanation : KAFIL_ModelReleaseExchange
            connect modelReleaseProvider to knw_c07.modelReleaseIn;
        interface model_release_to_reproducibility : KAFIL_ModelReleaseExchange
            connect modelReleaseProvider to knw_c09.modelReleaseIn;

        // KNW-IF-010: central policy/identity authority provides bounded decisions to each PEP.
        interface authorization_to_intake : KAFIL_ProcessingAuthorizationExchange
            connect processingAuthorizationProvider to knw_c01.processingAuthorizationIn;
        interface authorization_to_aggregate_analytics : KAFIL_ProcessingAuthorizationExchange
            connect processingAuthorizationProvider to knw_c05.processingAuthorizationIn;
        interface authorization_to_product_publisher : KAFIL_ProcessingAuthorizationExchange
            connect processingAuthorizationProvider to knw_c08.processingAuthorizationIn;

        // KNW-IF-008: approved analysis products are candidates for F0 registration/distribution.
        interface product_to_f0 : KAFIL_DataProductExchange
            connect knw_c08.dataProductOut to f0ProductConsumer;
        interface product_event_to_f0 : KAFIL_EventExchange
            connect knw_c08.eventOut to f0EventConsumer;

        // Cross-cutting audit and minimized operational telemetry.
        interface audit_from_intake : KAFIL_AuditExchange
            connect knw_c01.auditOut to auditCollector;
        interface audit_from_publisher : KAFIL_AuditExchange
            connect knw_c08.auditOut to auditCollector;
        interface audit_from_reproducibility : KAFIL_AuditExchange
            connect knw_c09.auditOut to auditCollector;
        interface telemetry_c01 : KAFIL_OperationalTelemetryExchange
            connect knw_c01.telemetryOut to telemetryCollector;
        interface telemetry_c02 : KAFIL_OperationalTelemetryExchange
            connect knw_c02.telemetryOut to telemetryCollector;
        interface telemetry_c03 : KAFIL_OperationalTelemetryExchange
            connect knw_c03.telemetryOut to telemetryCollector;
        interface telemetry_c04 : KAFIL_OperationalTelemetryExchange
            connect knw_c04.telemetryOut to telemetryCollector;
        interface telemetry_c05 : KAFIL_OperationalTelemetryExchange
            connect knw_c05.telemetryOut to telemetryCollector;
        interface telemetry_c06 : KAFIL_OperationalTelemetryExchange
            connect knw_c06.telemetryOut to telemetryCollector;
        interface telemetry_c07 : KAFIL_OperationalTelemetryExchange
            connect knw_c07.telemetryOut to telemetryCollector;
        interface telemetry_c08 : KAFIL_OperationalTelemetryExchange
            connect knw_c08.telemetryOut to telemetryCollector;
        interface telemetry_c09 : KAFIL_OperationalTelemetryExchange
            connect knw_c09.telemetryOut to telemetryCollector;
    }
    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}

