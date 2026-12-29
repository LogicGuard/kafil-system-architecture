package KAFIL_Core {
    private import ScalarValues::String;
    doc /* Shared base vocabulary only.
       System structure is defined in KAFIL_Functional_Architecture.
       Application/service structure is defined in KAFIL_Application_Architecture.
       This package deliberately contains no duplicate platform or layer definitions. */

    item def KAFILDataEnvelope {
        attribute envelopeId : String;
        attribute schemaVersion : String;
        attribute payloadReference : String;
        attribute classification : String;
        attribute purpose : String;
        attribute correlationId : String;
        attribute provenanceReference : String;
    }

    item def KAFILEvidenceEnvelope {
        attribute evidenceEnvelopeId : String;
        attribute evidencePackageReference : String;
        attribute contentDigest : String;
        attribute lineageReference : String;
        attribute verificationStatus : String;
        attribute classification : String;
        attribute purpose : String;
    }
    item def KAFILEventEnvelope;
    item def KAFILCommandEnvelope;

    item def KAFILCorrelationContext {
        attribute correlationId : String;
        attribute causationId : String;
        attribute traceId : String;
    }

    item def KAFILProvenanceReference {
        attribute sourceSystemId : String;
        attribute sourceRecordId : String;
        attribute sourceVersion : String;
        attribute contentDigest : String;
    }
}
