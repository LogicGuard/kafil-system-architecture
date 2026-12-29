package KAFIL_Simulation_Digital_Twin_Architecture {
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_System_Interface_Contracts::*;
    private import ScalarValues::String;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_DOM_006.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       Domain ModelVersion authority remains SYS-PLT-004; data and policy authority remain external.
       No operational targeting, coercive optimization, external actuation or live asset control is in scope. */

    // Typed logical contracts. These define information semantics, not a selected wire format.
    item def KAFIL_SimulationRunRequest {
        attribute requestId : String;
        attribute scenarioSetReference : String;
        attribute modelReleaseReference : String;
        attribute parameterSetReference : String;
        attribute purposeReference : String;
        attribute horizonReference : String;
        attribute resourceBudgetReference : String;
        attribute approvalReference : String;
        attribute idempotencyKey : String;
    }

    item def KAFIL_ApprovedModelReleaseReference {
        attribute modelId : String;
        attribute modelVersion : String;
        attribute artifactDigest : String;
        attribute modelCardReference : String;
        attribute runtimeCompatibilityReference : String;
        attribute validityWindow : String;
        attribute revocationStatus : String;
    }

    item def KAFIL_SimulationDatasetSnapshotReference {
        attribute datasetId : String;
        attribute datasetVersion : String;
        attribute contentDigest : String;
        attribute schemaReference : String;
        attribute unitsReference : String;
        attribute temporalCoverage : String;
        attribute lineageReference : String;
        attribute purposeReference : String;
        attribute classificationReference : String;
        attribute qualityStatus : String;
    }

    item def KAFIL_SimulationAuthorizationReceipt {
        attribute principalReference : String;
        attribute purposeReference : String;
        attribute datasetReference : String;
        attribute modelReference : String;
        attribute permittedOperation : String;
        attribute resourceBudgetReference : String;
        attribute policyBundleDigest : String;
        attribute expiresAt : String;
        attribute auditCorrelationId : String;
    }

    item def KAFIL_SimulationExecutionEnvelope {
        attribute runId : String;
        attribute charterDigest : String;
        attribute modelAndDataDigestSet : String;
        attribute resourceQuotaReference : String;
        attribute networkPolicyReference : String;
        attribute egressAllowListReference : String;
        attribute cancellationTokenReference : String;
        attribute policyDecisionReference : String;
        attribute expiresAt : String;
    }

    item def KAFIL_SimulationEngineJob {
        attribute runId : String;
        attribute engineImageDigest : String;
        attribute inputSnapshotReference : String;
        attribute parameterSetReference : String;
        attribute randomSeedPolicyReference : String;
        attribute resourceQuotaReference : String;
        attribute cancellationTokenReference : String;
    }

    item def KAFIL_SimulationEngineResultEnvelope {
        attribute runId : String;
        attribute resultDigest : String;
        attribute outputArtifactReference : String;
        attribute outputUnitsReference : String;
        attribute engineVersion : String;
        attribute executionDiagnosticsReference : String;
        attribute completionState : String;
    }

    item def KAFIL_CalibratedModelCandidateReference {
        attribute candidateId : String;
        attribute modelFamily : String;
        attribute calibrationEvidenceReference : String;
        attribute parameterSetReference : String;
        attribute datasetWindowReference : String;
        attribute limitationReference : String;
    }

    item def KAFIL_SimulationResultReference {
        attribute resultId : String;
        attribute runId : String;
        attribute modelDigest : String;
        attribute scenarioDigest : String;
        attribute metricsReference : String;
        attribute uncertaintyReference : String;
        attribute validationStatus : String;
        attribute provenanceReference : String;
    }

    item def KAFIL_SimulationRuntimeTelemetry {
        attribute runId : String;
        attribute queueAgeReference : String;
        attribute resourceUseReference : String;
        attribute executionState : String;
        attribute failureCode : String;
        attribute observedAt : String;
    }

    // Typed ports for internal component boundaries and external system interfaces.
    port def KAFIL_SimulationRunRequestInputPort {
        in item request : KAFIL_SimulationRunRequest;
    }
    port def KAFIL_ApprovedModelReleaseInputPort {
        in item modelRelease : KAFIL_ApprovedModelReleaseReference;
    }
    port def KAFIL_SimulationDatasetInputPort {
        in item datasetSnapshot : KAFIL_SimulationDatasetSnapshotReference;
    }
    port def KAFIL_SimulationAuthorizationInputPort {
        in item authorization : KAFIL_SimulationAuthorizationReceipt;
    }
    port def KAFIL_SimulationExecutionEnvelopeOutputPort {
        out item executionEnvelope : KAFIL_SimulationExecutionEnvelope;
    }
    port def KAFIL_SimulationExecutionEnvelopeInputPort {
        in item executionEnvelope : KAFIL_SimulationExecutionEnvelope;
    }
    port def KAFIL_SimulationEngineJobOutputPort {
        out item engineJob : KAFIL_SimulationEngineJob;
    }
    port def KAFIL_SimulationEngineJobInputPort {
        in item engineJob : KAFIL_SimulationEngineJob;
    }
    port def KAFIL_SimulationEngineResultOutputPort {
        out item engineResult : KAFIL_SimulationEngineResultEnvelope;
    }
    port def KAFIL_SimulationEngineResultInputPort {
        in item engineResult : KAFIL_SimulationEngineResultEnvelope;
    }
    port def KAFIL_CalibratedModelCandidateOutputPort {
        out item modelCandidate : KAFIL_CalibratedModelCandidateReference;
    }
    port def KAFIL_SimulationResultOutputPort {
        out item simulationResult : KAFIL_SimulationResultReference;
    }
    port def KAFIL_SimulationRuntimeTelemetryOutputPort {
        out item runtimeTelemetry : KAFIL_SimulationRuntimeTelemetry;
    }
    port def KAFIL_SimulationRuntimeTelemetryInputPort {
        in item runtimeTelemetry : KAFIL_SimulationRuntimeTelemetry;
    }

    interface def KAFIL_SimulationExecutionEnvelopeExchange {
        end producer : KAFIL_SimulationExecutionEnvelopeOutputPort;
        end consumer : KAFIL_SimulationExecutionEnvelopeInputPort;
        flow producer.executionEnvelope to consumer.executionEnvelope;
    }
    interface def KAFIL_SimulationEngineJobExchange {
        end producer : KAFIL_SimulationEngineJobOutputPort;
        end consumer : KAFIL_SimulationEngineJobInputPort;
        flow producer.engineJob to consumer.engineJob;
    }
    interface def KAFIL_SimulationEngineResultExchange {
        end producer : KAFIL_SimulationEngineResultOutputPort;
        end consumer : KAFIL_SimulationEngineResultInputPort;
        flow producer.engineResult to consumer.engineResult;
    }
    interface def KAFIL_SimulationRuntimeTelemetryExchange {
        end producer : KAFIL_SimulationRuntimeTelemetryOutputPort;
        end consumer : KAFIL_SimulationRuntimeTelemetryInputPort;
        flow producer.runtimeTelemetry to consumer.runtimeTelemetry;
    }

    part def KAFIL_Simulation_Component;

    part def SIM_C01 :> KAFIL_Simulation_Component {
        port modelReleaseIn : KAFIL_ApprovedModelReleaseInputPort;
        port authorizationIn : KAFIL_SimulationAuthorizationInputPort;
        port modelBindingOut : KAFIL_DataProductOutputPort;
    } // Simulation Model Contract Adapter

    part def SIM_C02 :> KAFIL_Simulation_Component {
        port requestIn : KAFIL_SimulationRunRequestInputPort;
        port modelBindingIn : KAFIL_DataProductInputPort;
        port scenarioBindingIn : KAFIL_DataProductInputPort;
        port parameterSetIn : KAFIL_DataProductInputPort;
        port authorizationIn : KAFIL_SimulationAuthorizationInputPort;
        port experimentDefinitionOut : KAFIL_DataProductOutputPort;
    } // Experiment and Run Definition Manager

    part def SIM_C03 :> KAFIL_Simulation_Component {
        port scenarioIn : KAFIL_DataProductInputPort;
        port datasetIn : KAFIL_SimulationDatasetInputPort;
        port authorizationIn : KAFIL_SimulationAuthorizationInputPort;
        port scenarioBindingOut : KAFIL_DataProductOutputPort;
        port parameterSetOut : KAFIL_DataProductOutputPort;
    } // Scenario and Parameter Space Manager

    part def SIM_C04 :> KAFIL_Simulation_Component {
        port executionEnvelopeIn : KAFIL_SimulationExecutionEnvelopeInputPort;
        port engineJobOut : KAFIL_SimulationEngineJobOutputPort;
        port engineResultIn : KAFIL_SimulationEngineResultInputPort;
        port runtimeTelemetryOut : KAFIL_SimulationRuntimeTelemetryOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Simulation Orchestrator

    part def SIM_C05 :> KAFIL_Simulation_Component {
        port engineJobIn : KAFIL_SimulationEngineJobInputPort;
        port engineResultOut : KAFIL_SimulationEngineResultOutputPort;
    } // Simulation Engine Adapter Layer

    part def SIM_C06 :> KAFIL_Simulation_Component {
        port datasetIn : KAFIL_SimulationDatasetInputPort;
        port engineResultIn : KAFIL_SimulationEngineResultInputPort;
        port authorizationIn : KAFIL_SimulationAuthorizationInputPort;
        port calibratedCandidateOut : KAFIL_CalibratedModelCandidateOutputPort;
    } // Calibration and Parameter Estimation

    part def SIM_C07 :> KAFIL_Simulation_Component {
        port engineResultIn : KAFIL_SimulationEngineResultInputPort;
        port outcomeOut : KAFIL_DataProductOutputPort;
    } // Uncertainty, Sensitivity and Outcome Analyzer

    part def SIM_C08 :> KAFIL_Simulation_Component {
        port outcomeIn : KAFIL_DataProductInputPort;
        port validationReportOut : KAFIL_DataProductOutputPort;
        port evidenceOut : KAFIL_EvidenceOutputPort;
    } // Model Validation and Verification Harness

    part def SIM_C09 :> KAFIL_Simulation_Component {
        port validationReportIn : KAFIL_DataProductInputPort;
        port authorizationIn : KAFIL_SimulationAuthorizationInputPort;
        port resultOut : KAFIL_SimulationResultOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Simulation Result and Provenance Publisher

    part def SIM_C10 :> KAFIL_Simulation_Component {
        port experimentDefinitionIn : KAFIL_DataProductInputPort;
        port authorizationIn : KAFIL_SimulationAuthorizationInputPort;
        port executionEnvelopeOut : KAFIL_SimulationExecutionEnvelopeOutputPort;
        port telemetryIn : KAFIL_SimulationRuntimeTelemetryInputPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port eventOut : KAFIL_EventPublisherPort;
    } // Execution Safety and Resource Guard

    part def KAFIL_SYS_DOM_006_Internal_Architecture :> KAFIL_SYS_DOM_006 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port scenarioProductIn : KAFIL_DataProductInputPort;
        port modelReleaseIn : KAFIL_ModelReleaseConsumerPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port simulationResultOut : KAFIL_DataProductOutputPort;
        port eventIn : KAFIL_EventSubscriberPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        part modelContractAdapter : SIM_C01;
        part experimentManager : SIM_C02;
        part scenarioParameterManager : SIM_C03;
        part simulationOrchestrator : SIM_C04;
        part engineAdapter : SIM_C05;
        part calibrationEstimator : SIM_C06;
        part uncertaintyAnalyzer : SIM_C07;
        part validationHarness : SIM_C08;
        part resultPublisher : SIM_C09;
        part executionGuard : SIM_C10;

        interface model_binding : KAFIL_DataProductExchange
            connect modelContractAdapter.modelBindingOut to experimentManager.modelBindingIn;
        interface scenario_binding : KAFIL_DataProductExchange
            connect scenarioParameterManager.scenarioBindingOut to experimentManager.scenarioBindingIn;
        interface parameter_binding : KAFIL_DataProductExchange
            connect scenarioParameterManager.parameterSetOut to experimentManager.parameterSetIn;
        interface execution_request : KAFIL_DataProductExchange
            connect experimentManager.experimentDefinitionOut to executionGuard.experimentDefinitionIn;
        interface guarded_execution_envelope : KAFIL_SimulationExecutionEnvelopeExchange
            connect executionGuard.executionEnvelopeOut to simulationOrchestrator.executionEnvelopeIn;
        interface engine_job : KAFIL_SimulationEngineJobExchange
            connect simulationOrchestrator.engineJobOut to engineAdapter.engineJobIn;
        interface raw_result_to_calibration : KAFIL_SimulationEngineResultExchange
            connect engineAdapter.engineResultOut to calibrationEstimator.engineResultIn;
        interface raw_result_to_analysis : KAFIL_SimulationEngineResultExchange
            connect engineAdapter.engineResultOut to uncertaintyAnalyzer.engineResultIn;
        interface analysis_to_validation : KAFIL_DataProductExchange
            connect uncertaintyAnalyzer.outcomeOut to validationHarness.outcomeIn;
        interface validation_to_publication : KAFIL_DataProductExchange
            connect validationHarness.validationReportOut to resultPublisher.validationReportIn;
        interface runtime_guard_telemetry : KAFIL_SimulationRuntimeTelemetryExchange
            connect simulationOrchestrator.runtimeTelemetryOut to executionGuard.telemetryIn;
    }

    part simulationDigitalTwin : KAFIL_SYS_DOM_006_Internal_Architecture;

    // External contracts remain controlled by the owning systems:
    // SYS-DOM-005 owns scenario/experiment intent; SYS-DOM-002 and SYS-PLT-001
    // own governed aggregate dataset products; SYS-PLT-004 owns ModelVersion/release;
    // SYS-PLT-002/003 authorize principal, purpose, data and operation; SYS-PLT-006
    // owns worker runtime and platform telemetry/audit infrastructure.
    // SIM-C06 submits a calibrated candidate only; it cannot register or release a model.
    // SIM-C09 publishes advisory results only after validation and authorization checks.
    // Protocol, endpoint, transport, runtime and products remain NOT_SELECTED.
}
