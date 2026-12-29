package KAFIL_Knowledge_Analytical_Contracts {
    private import ScalarValues::String;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_AI_Model_Lifecycle_Contracts::*;

    enum def KAFIL_KnowledgeEvidenceRelation {
        enum Supports;
        enum Refutes;
        enum Context;
        enum Supersedes;
        enum Unresolved;
    }

    enum def KAFIL_KnowledgeReviewStatus {
        enum Draft;
        enum Validated;
        enum Held;
        enum Accepted;
        enum Rejected;
        enum Published;
        enum Superseded;
    }

    item def KAFIL_GovernedEvidenceSetReference {
        attribute evidenceSetId : String;
        attribute evidenceSetVersion : String;
        attribute evidenceReferenceList : String;
        attribute evidenceDigestSetReference : String;
        attribute lineageReference : String;
        attribute classificationReference : String;
        attribute purposeReference : String;
        attribute retentionReference : String;
        attribute integrityReceiptReference : String;
        attribute validTimeWindow : String;
        attribute freshnessAssessmentReference : String;
    }

    item def KAFIL_HypothesisEvidenceBinding {
        attribute bindingId : String;
        attribute hypothesisId : String;
        attribute hypothesisVersion : String;
        attribute evidenceReference : String;
        attribute proposedRelation : KAFIL_KnowledgeEvidenceRelation;
        attribute rationaleReference : String;
        attribute reviewerDispositionReference : String;
        attribute bindingVersion : String;
    }

    item def KAFIL_ClaimEvidenceStatus {
        attribute hypothesisId : String;
        attribute hypothesisVersion : String;
        attribute supportingEvidenceSetReference : String;
        attribute contradictingEvidenceSetReference : String;
        attribute unresolvedEvidenceSetReference : String;
        attribute confidenceDescription : String;
        attribute uncertaintyDescription : String;
        attribute reviewStatus : KAFIL_KnowledgeReviewStatus;
    }

    item def KAFIL_CausalMethodExecutionSpec {
        attribute methodId : String;
        attribute methodVersion : String;
        attribute methodDigest : String;
        attribute variableDefinitionReference : String;
        attribute causalGraphReference : String;
        attribute identificationStrategy : String;
        attribute confounderAssessmentReference : String;
        attribute assumptionsReference : String;
        attribute approvedModelReleaseReference : String;
        attribute allowedPurposeReference : String;
        attribute validationPlanReference : String;
    }

    item def KAFIL_GovernedAggregateSeries {
        attribute seriesId : String;
        attribute seriesVersion : String;
        attribute metricDefinitionReference : String;
        attribute unit : String;
        attribute aggregateDimensionScope : String;
        attribute temporalCoverage : String;
        attribute validTimePolicy : String;
        attribute aggregationMethodReference : String;
        attribute minimumCohortAssessmentReference : String;
        attribute datasetSnapshotReference : String;
        attribute qualityAssessmentReference : String;
        attribute provenanceReference : String;
    }

    item def KAFIL_ResilienceIndicatorSet {
        attribute indicatorSetId : String;
        attribute indicatorSetVersion : String;
        attribute systemScopeReference : String;
        attribute indicatorDefinitionSetReference : String;
        attribute baselineReference : String;
        attribute scenarioHorizon : String;
        attribute uncertaintyAndIntervalReference : String;
        attribute unitCompatibilityAssessment : String;
        attribute supportingEvidenceReference : String;
        attribute qualityAssessmentReference : String;
        attribute prohibitedUseReference : String;
    }

    item def KAFIL_AnalyticalResultBundle {
        attribute resultBundleId : String;
        attribute resultBundleVersion : String;
        attribute analyticalQuestionReference : String;
        attribute methodVersionAndDigest : String;
        attribute modelReleaseReference : String;
        attribute datasetSnapshotReference : String;
        attribute resultArtifactReference : String;
        attribute diagnosticEvidenceReference : String;
        attribute assumptionsReference : String;
        attribute uncertaintyAndSensitivityReference : String;
        attribute causalIdentificationDisposition : String;
        attribute limitationsReference : String;
        attribute reviewStatus : KAFIL_KnowledgeReviewStatus;
    }

    item def KAFIL_AnalysisPackageCandidate {
        attribute packageCandidateId : String;
        attribute packageVersion : String;
        attribute claimEvidenceStatusReference : String;
        attribute analyticalResultReferences : String;
        attribute evidenceLineageReference : String;
        attribute methodAndModelReleaseReferences : String;
        attribute assumptionsAndLimitationsReference : String;
        attribute uncertaintyDisclosureReference : String;
        attribute schemaReference : String;
        attribute classificationReference : String;
        attribute purposeReference : String;
        attribute accountableOwnerReference : String;
        attribute humanReviewDispositionReference : String;
        attribute publicationApprovalReference : String;
        attribute candidateDigest : String;
        attribute reviewStatus : KAFIL_KnowledgeReviewStatus;
    }

    item def KAFIL_ProcessingAuthorizationReceipt {
        attribute authorizationReceiptId : String;
        attribute principalReference : String;
        attribute resourceAndVersionReference : String;
        attribute operation : String;
        attribute purposeReference : String;
        attribute legalBasisReference : String;
        attribute classificationReference : String;
        attribute obligationsReference : String;
        attribute policyBundleVersion : String;
        attribute policyBundleDigest : String;
        attribute issuedAt : String;
        attribute validUntil : String;
        attribute decisionReference : String;
        attribute auditCorrelationId : String;
    }

    item def KAFIL_KnowledgeReproducibilityRequest {
        attribute reproducibilityRequestId : String;
        attribute resultBundleReference : String;
        attribute evidenceSetReference : String;
        attribute methodAndModelVersionReferences : String;
        attribute parameterSetDigest : String;
        attribute randomSeedReference : String;
        attribute executionEnvironmentReference : String;
        attribute requestedReproductionLevel : String;
        attribute purposeReference : String;
        attribute requesterAuthorityReference : String;
    }

    item def KAFIL_KnowledgeReproducibilityRecord {
        attribute reproducibilityRecordId : String;
        attribute reproducibilityRecordVersion : String;
        attribute originalResultDigest : String;
        attribute methodAndModelDigestSet : String;
        attribute evidenceAndDatasetDigestSet : String;
        attribute parameterSetDigest : String;
        attribute randomSeedReference : String;
        attribute executionEnvironmentDigest : String;
        attribute reproductionOutcome : String;
        attribute deviationAndToleranceReport : String;
        attribute limitationsReference : String;
        attribute auditCorrelationId : String;
    }

    port def KAFIL_GovernedEvidenceSetInputPort {
        in item evidenceSet : KAFIL_GovernedEvidenceSetReference;
    }
    port def KAFIL_GovernedEvidenceSetOutputPort {
        out item evidenceSet : KAFIL_GovernedEvidenceSetReference;
    }
    interface def KAFIL_GovernedEvidenceSetExchange {
        end producer : KAFIL_GovernedEvidenceSetOutputPort;
        end consumer : KAFIL_GovernedEvidenceSetInputPort;
        flow producer.evidenceSet to consumer.evidenceSet;
    }

    port def KAFIL_HypothesisEvidenceBindingInputPort {
        in item evidenceBinding : KAFIL_HypothesisEvidenceBinding;
    }
    port def KAFIL_HypothesisEvidenceBindingOutputPort {
        out item evidenceBinding : KAFIL_HypothesisEvidenceBinding;
    }
    interface def KAFIL_HypothesisEvidenceBindingExchange {
        end producer : KAFIL_HypothesisEvidenceBindingOutputPort;
        end consumer : KAFIL_HypothesisEvidenceBindingInputPort;
        flow producer.evidenceBinding to consumer.evidenceBinding;
    }

    port def KAFIL_ClaimEvidenceStatusInputPort {
        in item claimStatus : KAFIL_ClaimEvidenceStatus;
    }
    port def KAFIL_ClaimEvidenceStatusOutputPort {
        out item claimStatus : KAFIL_ClaimEvidenceStatus;
    }
    interface def KAFIL_ClaimEvidenceStatusExchange {
        end producer : KAFIL_ClaimEvidenceStatusOutputPort;
        end consumer : KAFIL_ClaimEvidenceStatusInputPort;
        flow producer.claimStatus to consumer.claimStatus;
    }

    port def KAFIL_CausalMethodExecutionSpecInputPort {
        in item methodSpec : KAFIL_CausalMethodExecutionSpec;
    }
    port def KAFIL_CausalMethodExecutionSpecOutputPort {
        out item methodSpec : KAFIL_CausalMethodExecutionSpec;
    }
    interface def KAFIL_CausalMethodExecutionSpecExchange {
        end producer : KAFIL_CausalMethodExecutionSpecOutputPort;
        end consumer : KAFIL_CausalMethodExecutionSpecInputPort;
        flow producer.methodSpec to consumer.methodSpec;
    }

    port def KAFIL_GovernedAggregateSeriesInputPort {
        in item aggregateSeries : KAFIL_GovernedAggregateSeries;
    }
    port def KAFIL_GovernedAggregateSeriesOutputPort {
        out item aggregateSeries : KAFIL_GovernedAggregateSeries;
    }
    interface def KAFIL_GovernedAggregateSeriesExchange {
        end producer : KAFIL_GovernedAggregateSeriesOutputPort;
        end consumer : KAFIL_GovernedAggregateSeriesInputPort;
        flow producer.aggregateSeries to consumer.aggregateSeries;
    }

    port def KAFIL_ResilienceIndicatorSetInputPort {
        in item indicatorSet : KAFIL_ResilienceIndicatorSet;
    }
    port def KAFIL_ResilienceIndicatorSetOutputPort {
        out item indicatorSet : KAFIL_ResilienceIndicatorSet;
    }
    interface def KAFIL_ResilienceIndicatorSetExchange {
        end producer : KAFIL_ResilienceIndicatorSetOutputPort;
        end consumer : KAFIL_ResilienceIndicatorSetInputPort;
        flow producer.indicatorSet to consumer.indicatorSet;
    }

    port def KAFIL_AnalyticalResultBundleInputPort {
        in item resultBundle : KAFIL_AnalyticalResultBundle;
    }
    port def KAFIL_AnalyticalResultBundleOutputPort {
        out item resultBundle : KAFIL_AnalyticalResultBundle;
    }
    interface def KAFIL_AnalyticalResultBundleExchange {
        end producer : KAFIL_AnalyticalResultBundleOutputPort;
        end consumer : KAFIL_AnalyticalResultBundleInputPort;
        flow producer.resultBundle to consumer.resultBundle;
    }

    port def KAFIL_AnalysisPackageCandidateInputPort {
        in item candidate : KAFIL_AnalysisPackageCandidate;
    }
    port def KAFIL_AnalysisPackageCandidateOutputPort {
        out item candidate : KAFIL_AnalysisPackageCandidate;
    }
    interface def KAFIL_AnalysisPackageCandidateExchange {
        end producer : KAFIL_AnalysisPackageCandidateOutputPort;
        end consumer : KAFIL_AnalysisPackageCandidateInputPort;
        flow producer.candidate to consumer.candidate;
    }

    port def KAFIL_ProcessingAuthorizationInputPort {
        in item authorization : KAFIL_ProcessingAuthorizationReceipt;
    }
    port def KAFIL_ProcessingAuthorizationPublisherPort {
        out item authorization : KAFIL_ProcessingAuthorizationReceipt;
    }
    interface def KAFIL_ProcessingAuthorizationExchange {
        end producer : KAFIL_ProcessingAuthorizationPublisherPort;
        end consumer : KAFIL_ProcessingAuthorizationInputPort;
        flow producer.authorization to consumer.authorization;
    }

    port def KAFIL_KnowledgeReproducibilityRequestInputPort {
        in item request : KAFIL_KnowledgeReproducibilityRequest;
    }
    port def KAFIL_KnowledgeReproducibilityRequestOutputPort {
        out item request : KAFIL_KnowledgeReproducibilityRequest;
    }
    interface def KAFIL_KnowledgeReproducibilityRequestExchange {
        end producer : KAFIL_KnowledgeReproducibilityRequestOutputPort;
        end consumer : KAFIL_KnowledgeReproducibilityRequestInputPort;
        flow producer.request to consumer.request;
    }

    port def KAFIL_KnowledgeReproducibilityRecordInputPort {
        in item record : KAFIL_KnowledgeReproducibilityRecord;
    }
    port def KAFIL_KnowledgeReproducibilityRecordOutputPort {
        out item record : KAFIL_KnowledgeReproducibilityRecord;
    }
    interface def KAFIL_KnowledgeReproducibilityRecordExchange {
        end producer : KAFIL_KnowledgeReproducibilityRecordOutputPort;
        end consumer : KAFIL_KnowledgeReproducibilityRecordInputPort;
        flow producer.record to consumer.record;
    }
}
