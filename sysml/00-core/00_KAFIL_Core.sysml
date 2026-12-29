package KAFIL_Core {
    private import ScalarValues::String;
    doc /* Shared base vocabulary only.
       System structure is defined in KAFIL_Functional_Architecture.
       Application/service structure is defined in KAFIL_Application_Architecture.
       This package deliberately contains no duplicate platform or layer definitions. */

    item def KAFILDataEnvelope;
    item def KAFILEvidenceEnvelope;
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
