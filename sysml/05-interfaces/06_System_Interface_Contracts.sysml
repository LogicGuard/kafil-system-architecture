package KAFIL_System_Interface_Contracts {
    public import KAFIL_Core::*;
    public import KAFIL_Data_Contracts::*;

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
}
