package KAFIL_System_Interface_Contracts {
    private import ScalarValues::String;
    public import KAFIL_Core::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_AI_Model_Lifecycle_Contracts::*;

    // Shared logical ports. Protocol, network route and deployment are defined elsewhere.
    // These are contract types, not deployed endpoints.

    port def KAFIL_SynchronousApiPort {
        in item request : KAFILApiRequest;
        out item response : KAFILApiResponse;
    }

    interface def KAFIL_SynchronousApiInterface {
        end provider : KAFIL_SynchronousApiPort;
        end consumer : ~KAFIL_SynchronousApiPort;
        flow consumer.request to provider.request;
        flow provider.response to consumer.response;
    }

    port def KAFIL_EventPublisherPort {
        out item domainEvent : KAFILDomainEvent;
    }

    port def KAFIL_EventSubscriberPort {
        in item domainEvent : KAFILDomainEvent;
    }

    interface def KAFIL_EventExchange {
        end publisher : KAFIL_EventPublisherPort;
        end subscriber : KAFIL_EventSubscriberPort;
        flow publisher.domainEvent to subscriber.domainEvent;
    }

    port def KAFIL_EvidenceOutputPort {
        out item evidence : KAFILEvidenceEnvelope;
    }

    port def KAFIL_EvidenceInputPort {
        in item evidence : KAFILEvidenceEnvelope;
    }

    interface def KAFIL_EvidenceExchange {
        end producer : KAFIL_EvidenceOutputPort;
        end consumer : KAFIL_EvidenceInputPort;
        flow producer.evidence to consumer.evidence;
    }

    port def KAFIL_DataProductOutputPort {
        out item dataProduct : KAFILDataEnvelope;
    }

    port def KAFIL_DataProductInputPort {
        in item dataProduct : KAFILDataEnvelope;
    }

    interface def KAFIL_DataProductExchange {
        end producer : KAFIL_DataProductOutputPort;
        end consumer : KAFIL_DataProductInputPort;
        flow producer.dataProduct to consumer.dataProduct;
    }

    port def KAFIL_AuditPublisherPort {
        out item auditRecord : AuditRecord;
    }

    port def KAFIL_AuditSubscriberPort {
        in item auditRecord : AuditRecord;
    }

    interface def KAFIL_AuditExchange {
        end publisher : KAFIL_AuditPublisherPort;
        end subscriber : KAFIL_AuditSubscriberPort;
        flow publisher.auditRecord to subscriber.auditRecord;
    }

    // Typed control and provenance contracts for the SYS-DOM-002 system boundary.
    // These are logical evidence types; they do not grant rights or authority by themselves.
    item def KAFIL_SourceAuthorizationEvidence {
        attribute authorizationReference : String;
        attribute sourceSystemId : String;
        attribute sourceRecordScope : String;
        attribute rightsEvidenceReference : String;
        attribute accountableCustodianReference : String;
        attribute approvedPurposeReference : String;
        attribute permittedDataClass : String;
        attribute permittedOperations : String;
        attribute validFrom : String;
        attribute validUntil : String;
        attribute evidenceDigest : String;
        attribute approvalReference : String;
    }

    item def KAFIL_OperationalTelemetryRecord {
        attribute telemetryRecordId : String;
        attribute producerComponentId : String;
        attribute eventType : String;
        attribute observedAt : String;
        attribute correlationId : String;
        attribute traceId : String;
        attribute severity : String;
        attribute metricName : String;
        attribute metricValue : String;
        attribute unit : String;
        attribute auditReference : String;
    }

    item def KAFIL_DataProductFeedback {
        attribute feedbackId : String;
        attribute productId : String;
        attribute productVersion : String;
        attribute producerContextId : String;
        attribute consumerContextId : String;
        attribute feedbackType : String;
        attribute feedbackReference : String;
        attribute receivedAt : String;
        attribute correlationId : String;
    }

    port def KAFIL_SourceAuthorizationEvidencePublisherPort {
        out item authorizationEvidence : KAFIL_SourceAuthorizationEvidence;
    }
    port def KAFIL_SourceAuthorizationEvidenceConsumerPort {
        in item authorizationEvidence : KAFIL_SourceAuthorizationEvidence;
    }
    interface def KAFIL_SourceAuthorizationExchange {
        end producer : KAFIL_SourceAuthorizationEvidencePublisherPort;
        end consumer : KAFIL_SourceAuthorizationEvidenceConsumerPort;
        flow producer.authorizationEvidence to consumer.authorizationEvidence;
    }

    port def KAFIL_ModelReleasePublisherPort {
        out item releaseManifest : KAFIL_ModelReleaseManifest;
    }
    port def KAFIL_ModelReleaseConsumerPort {
        in item releaseManifest : KAFIL_ModelReleaseManifest;
    }
    interface def KAFIL_ModelReleaseExchange {
        end publisher : KAFIL_ModelReleasePublisherPort;
        end consumer : KAFIL_ModelReleaseConsumerPort;
        flow publisher.releaseManifest to consumer.releaseManifest;
    }

    port def KAFIL_OperationalTelemetryPublisherPort {
        out item telemetryRecord : KAFIL_OperationalTelemetryRecord;
    }
    port def KAFIL_OperationalTelemetryCollectorPort {
        in item telemetryRecord : KAFIL_OperationalTelemetryRecord;
    }
    interface def KAFIL_OperationalTelemetryExchange {
        end publisher : KAFIL_OperationalTelemetryPublisherPort;
        end collector : KAFIL_OperationalTelemetryCollectorPort;
        flow publisher.telemetryRecord to collector.telemetryRecord;
    }

    port def KAFIL_DataProductFeedbackPublisherPort {
        out item feedback : KAFIL_DataProductFeedback;
    }
    port def KAFIL_DataProductFeedbackConsumerPort {
        in item feedback : KAFIL_DataProductFeedback;
    }
    interface def KAFIL_DataProductFeedbackExchange {
        end publisher : KAFIL_DataProductFeedbackPublisherPort;
        end consumer : KAFIL_DataProductFeedbackConsumerPort;
        flow publisher.feedback to consumer.feedback;
    }

}

