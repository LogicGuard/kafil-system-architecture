package KAFIL_Data_Contracts {
    public import ScalarValues::*;
    // Canonical data contracts are logical definitions. Physical schemas and serialization remain separate artifacts.
    item def SourceRecord {
        attribute sourceRecordId : String;
        attribute sourceSystemId : String;
        attribute sourceReference : String;
        attribute collectedAt : String;
        attribute receivedAt : String;
        attribute sourceAuthorizationRef : String;
        attribute contentDigest : String;
        attribute schemaVersion : String;
        attribute classification : String;
        attribute purposeTag : String;
    }

    item def IngestionJob {
        attribute ingestionJobId : String;
        attribute sourceRecordId : String;
        attribute jobState : String;
        attribute startedAt : String;
        attribute completedAt : String;
        attribute validationStatus : String;
        attribute correlationId : String;
    }

    item def EvidenceReference {
        attribute evidenceId : String;
        attribute sourceRecordId : String;
        attribute integrityDigest : String;
        attribute provenanceRef : String;
        attribute qualityStatus : String;
        attribute validTime : String;
        attribute transactionTime : String;
    }

    item def EvidencePackage {
        attribute evidencePackageId : String;
        attribute schemaVersion : String;
        attribute evidenceReferences : String;
        attribute lineageReference : String;
        attribute classification : String;
        attribute qualityStatus : String;
        attribute publishedAt : String;
    }

    item def AnalyticalClaim {
        attribute claimId : String;
        attribute claimText : String;
        attribute supportingEvidenceRefs : String;
        attribute contradictingEvidenceRefs : String;
        attribute methodVersion : String;
        attribute confidenceDescription : String;
        attribute uncertaintyDescription : String;
        attribute createdAt : String;
    }

    item def AnalysisPackage {
        attribute analysisPackageId : String;
        attribute claimReferences : String;
        attribute assumptions : String;
        attribute limitations : String;
        attribute modelVersion : String;
        attribute provenanceRef : String;
        attribute reviewStatus : String;
    }

    item def EntityStateSnapshot {
        attribute snapshotId : String;
        attribute schemaVersion : String;
        attribute domainEntityRef : String;
        attribute validTime : String;
        attribute publishedAt : String;
        attribute provenanceRef : String;
        attribute qualityStatus : String;
        attribute classification : String;
        attribute immutableVersion : String;
    }

    item def DecisionRecord {
        attribute decisionId : String;
        attribute decisionCaseId : String;
        attribute decisionStatus : String;
        attribute rationaleRef : String;
        attribute policyEvaluationRef : String;
        attribute humanApproverRef : String;
        attribute approvedAt : String;
        attribute auditCorrelationId : String;
    }

    item def ScenarioSet {
        attribute scenarioSetId : String;
        attribute scenarioVersion : String;
        attribute assumptions : String;
        attribute constraints : String;
        attribute horizon : String;
        attribute ownerContext : String;
    }

    item def SimulationRun {
        attribute simulationRunId : String;
        attribute modelVersion : String;
        attribute parameterSetRef : String;
        attribute seed : String;
        attribute executionEnvironment : String;
        attribute startedAt : String;
        attribute completedAt : String;
        attribute validationStatus : String;
    }

    item def SimulationResult {
        attribute resultSetId : String;
        attribute simulationRunId : String;
        attribute outputReference : String;
        attribute uncertaintySummary : String;
        attribute calibrationStatus : String;
        attribute createdAt : String;
    }

    item def AuditRecord {
        attribute auditRecordId : String;
        attribute actorRef : String;
        attribute authorityRef : String;
        attribute eventType : String;
        attribute targetRef : String;
        attribute occurredAt : String;
        attribute policyDecisionRef : String;
        attribute integrityReference : String;
    }

    item def KAFILApiRequest {
        attribute requestId : String;
        attribute operationName : String;
        attribute resourceReference : String;
        attribute correlationId : String;
        attribute requestedBy : String;
    }

    item def KAFILApiResponse {
        attribute requestId : String;
        attribute responseStatus : String;
        attribute resultReference : String;
        attribute errorCode : String;
        attribute correlationId : String;
    }

    item def KAFILDomainEvent {
        attribute eventId : String;
        attribute eventType : String;
        attribute schemaVersion : String;
        attribute producerContext : String;
        attribute correlationId : String;
        attribute causationId : String;
        attribute occurredAt : String;
        // Set by the dispatcher only after broker publication; not present on a pending outbox intent.
        attribute publishedAt : String;
        attribute classification : String;
        attribute purpose : String;
        attribute provenanceRef : String;
    }

    item def SourceRecordRegistered :> KAFILDomainEvent;
    item def IngestionCompleted :> KAFILDomainEvent;
    item def EvidencePackagePublished :> KAFILDomainEvent;
    item def EntitySnapshotPublished :> KAFILDomainEvent;
    item def AnalysisPackagePublished :> KAFILDomainEvent;
    item def DecisionContextApproved :> KAFILDomainEvent;
    item def SimulationRequested :> KAFILDomainEvent;
    item def SimulationCompleted :> KAFILDomainEvent;
    item def SimulationResultPublished :> KAFILDomainEvent;
    item def WorkflowCommandRequested :> KAFILDomainEvent;
    item def WorkflowStateChanged :> KAFILDomainEvent;
    item def AlertRaised :> KAFILDomainEvent;
    item def AlertResolved :> KAFILDomainEvent;
}
