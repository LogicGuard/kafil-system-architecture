package KAFIL_KNW_Analysis_Contracts {
    public import ScalarValues::*;
    public import KAFIL_Data_Contracts::*;

    // Logical contracts only; serialization schemas live under interfaces/json-schema.
    item def KAFIL_AnalysisCase {
        attribute analysisCaseId : String;
        attribute aggregateVersion : Integer;
        attribute ownerContext : String;
        attribute declaredPurpose : String;
        attribute analyticalScope : String;
        attribute outcomeDefinition : String;
        attribute analysisHorizon : String;
        attribute evidencePackageReferences : String;
        attribute requestedMethods : String;
        attribute classification : String;
        attribute purposeAuthorizationReference : String;
        attribute retentionPolicyReference : String;
        attribute lifecycleState : String;
        attribute createdBy : String;
        attribute createdAt : String;
    }

    item def KAFIL_HypothesisCandidate {
        attribute hypothesisId : String;
        attribute version : Integer;
        attribute analysisCaseReference : String;
        attribute statement : String;
        attribute falsifiableImplication : String;
        attribute supportingEvidenceReferences : String;
        attribute contradictingEvidenceReferences : String;
        attribute evidenceGapReferences : String;
        attribute assumptions : String;
        attribute alternativeExplanations : String;
        attribute testability : String;
        attribute evidenceCoverage : Real;
        attribute confidenceDescription : String;
        attribute uncertaintyDescription : String;
        attribute methodVersion : String;
        attribute modelVersionReference : String;
        attribute reviewState : String;
    }

    item def KAFIL_CausalModelAssessment {
        attribute assessmentId : String;
        attribute version : Integer;
        attribute analysisCaseReference : String;
        attribute graphRepresentation : String;
        attribute variableDefinitions : String;
        attribute nodeAndEdgeStatus : String;
        attribute discoveryMethod : String;
        attribute methodVersion : String;
        attribute datasetReference : String;
        attribute assumptions : String;
        attribute confounderLimitations : String;
        attribute dataReadiness : String;
        attribute stabilityAssessmentReference : String;
        attribute identifiabilityStatus : String;
        attribute identificationLimitations : String;
        attribute reviewState : String;
    }

    item def KAFIL_CounterfactualAssessment {
        attribute assessmentId : String;
        attribute analysisCaseReference : String;
        attribute causalModelAssessmentReference : String;
        attribute estimand : String;
        attribute identificationStatus : String;
        attribute baselineValue : String;
        attribute counterfactualEstimate : String;
        attribute uncertaintyInterval : String;
        attribute sensitivityAssessmentReference : String;
        attribute supportAndOverlapAssessment : String;
        attribute assumptions : String;
        attribute limitations : String;
        attribute methodVersion : String;
        attribute reviewState : String;
    }

    item def KAFIL_AnalysisPackage {
        attribute analysisPackageId : String;
        attribute schemaVersion : String;
        attribute analysisCaseReference : String;
        attribute claimReferences : String;
        attribute hypothesisReferences : String;
        attribute causalModelAssessmentReferences : String;
        attribute counterfactualAssessmentReferences : String;
        attribute evidencePackageReferences : String;
        attribute methodVersionReferences : String;
        attribute assumptions : String;
        attribute contradictionsAndEvidenceGaps : String;
        attribute confidenceSummary : String;
        attribute uncertaintySummary : String;
        attribute limitations : String;
        attribute reviewDecisionReference : String;
        attribute approvedPurpose : String;
        attribute approvedConsumerScopes : String;
        attribute classification : String;
        attribute retentionPolicyReference : String;
        attribute publishedAt : String;
    }

    item def KAFIL_AnalysisPublicationDecision {
        attribute decisionReference : String;
        attribute analysisCaseReference : String;
        attribute exactAggregateVersion : Integer;
        attribute reviewerIdentityReference : String;
        attribute decision : String;
        attribute approvedPurpose : String;
        attribute approvedConsumerScopes : String;
        attribute rationaleReference : String;
        attribute decidedAt : String;
    }

    item def KAFIL_OutboxDispatchReceipt {
        attribute eventId : String;
        attribute dispatchStatus : String;
        attribute dispatchAttempts : Integer;
        attribute leaseOwner : String;
        attribute leaseExpiresAt : String;
        attribute nextAttemptAt : String;
        attribute lastDispatchError : String;
        // Broker acknowledgement metadata belongs to the outbox receipt, not the event payload.
        attribute brokerAcknowledgedAt : String;
        attribute deliveryGuarantee : String;
        attribute consumerDeduplicationKey : String;
    }

    // The outbox persists publication intent; broker acknowledgement is recorded separately.
    item def KAFIL_AnalysisPackagePublished :> KAFILDomainEvent;
    // EvidencePackagePublished is reused from KAFIL_Data_Contracts and is not redefined here.
}
