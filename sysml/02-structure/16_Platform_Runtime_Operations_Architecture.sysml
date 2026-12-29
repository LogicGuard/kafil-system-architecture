package KAFIL_Platform_Runtime_Operations_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_PLT_006.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Runtime_Component;
    part def RUN_C01 :> KAFIL_Runtime_Component {
        port workloadDeploymentIn : KAFIL_DataProductInputPort;
        port secretBindingIn : KAFIL_DataProductInputPort;
        port verifiedArtifactIn : KAFIL_EvidenceInputPort;
        port runtimePolicyRequired : ~KAFIL_SynchronousApiPort;
        port workloadLifecycleOut : KAFIL_DataProductOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Runtime Platform and Workload Orchestration
    part def RUN_C02 :> KAFIL_Runtime_Component {
        port secretRequestIn : KAFIL_DataProductInputPort;
        port policyRequired : ~KAFIL_SynchronousApiPort;
        port secretReferenceOut : KAFIL_DataProductOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Configuration and Secret Reference Broker
    part def RUN_C03 :> KAFIL_Runtime_Component {
        port deploymentManifestIn : KAFIL_DataProductInputPort;
        port verifiedArtifactIn : KAFIL_EvidenceInputPort;
        port deploymentReleaseOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Artifact Deployment and Release Adapter
    part def RUN_C04 :> KAFIL_Runtime_Component {
        port telemetryIn : KAFIL_OperationalTelemetryCollectorPort;
        port serviceTelemetryWindowOut : KAFIL_DataProductOutputPort;
        port capacityMeasurementOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Logs Metrics and Traces Pipeline
    part def RUN_C05 :> KAFIL_Runtime_Component {
        port auditFactIn : KAFIL_AuditSubscriberPort;
        port auditEvidenceOut : KAFIL_EvidenceOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Protected Audit Pipeline
    part def RUN_C06 :> KAFIL_Runtime_Component {
        port backupRestoreRequestIn : KAFIL_DataProductInputPort;
        port backupStateOut : KAFIL_DataProductOutputPort;
        port recoveryEvidenceOut : KAFIL_EvidenceOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port eventOut : KAFIL_EventPublisherPort;
    } // Backup Restore and Disaster Recovery Coordinator
    part def RUN_C07 :> KAFIL_Runtime_Component {
        port capacityMeasurementIn : KAFIL_DataProductInputPort;
        port capacityProfileOut : KAFIL_DataProductOutputPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
    } // Capacity and Performance Management
    part def RUN_C08 :> KAFIL_Runtime_Component {
        port incidentChangeIn : KAFIL_DataProductInputPort;
        port platformIncidentEventIn : KAFIL_EventSubscriberPort;
        port recoveryEvidenceIn : KAFIL_EvidenceInputPort;
        port incidentStatusOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // Platform Incident and Change Operations
    part def RUN_C09 :> KAFIL_Runtime_Component {
        port buildAttestationIn : KAFIL_EvidenceInputPort;
        port verifiedArtifactOut : KAFIL_EvidenceOutputPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // DevSecOps and Software Supply Chain
    part def RUN_C10 :> KAFIL_Runtime_Component {
        port serviceTelemetryWindowIn : KAFIL_DataProductInputPort;
        port capacityProfileIn : KAFIL_DataProductInputPort;
        port sloReviewOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
    } // SLO Reliability and Service Catalogue

    part def KAFIL_SYS_PLT_006_Internal_Architecture :> KAFIL_SYS_PLT_006 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port workloadDeploymentIn : KAFIL_DataProductInputPort;
        port secretBindingApiRequired : ~KAFIL_SynchronousApiPort;
        port verifiedArtifactIn : KAFIL_EvidenceInputPort;
        port runtimeTelemetryIn : KAFIL_OperationalTelemetryCollectorPort;
        port auditFactIn : KAFIL_AuditSubscriberPort;
        port backupRestoreApi : KAFIL_SynchronousApiPort;
        port capacityMeasurementIn : KAFIL_DataProductInputPort;
        port incidentChangeIn : KAFIL_DataProductInputPort;
        port buildAttestationIn : KAFIL_EvidenceInputPort;
        port serviceTelemetryWindowIn : KAFIL_DataProductInputPort;
        port sloReviewOut : KAFIL_DataProductOutputPort;
        port runtimePolicyApiRequired : ~KAFIL_SynchronousApiPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        part run_c01 : RUN_C01;
        part run_c02 : RUN_C02;
        part run_c03 : RUN_C03;
        part run_c04 : RUN_C04;
        part run_c05 : RUN_C05;
        part run_c06 : RUN_C06;
        part run_c07 : RUN_C07;
        part run_c08 : RUN_C08;
        part run_c09 : RUN_C09;
        part run_c10 : RUN_C10;

        // Component-to-component typed exchanges: interface types enforce direction and payload family.
        interface verified_artifact : KAFIL_EvidenceExchange
            connect run_c09.verifiedArtifactOut to run_c03.verifiedArtifactIn;
        interface approved_deployment : KAFIL_DataProductExchange
            connect run_c03.deploymentReleaseOut to run_c01.workloadDeploymentIn;
        interface workload_secret_reference : KAFIL_DataProductExchange
            connect run_c02.secretReferenceOut to run_c01.secretBindingIn;
        interface workload_telemetry : KAFIL_OperationalTelemetryExchange
            connect run_c01.telemetryOut to run_c04.telemetryIn;
        interface service_telemetry_window : KAFIL_DataProductExchange
            connect run_c04.serviceTelemetryWindowOut to run_c10.serviceTelemetryWindowIn;
        interface capacity_measurement : KAFIL_DataProductExchange
            connect run_c04.capacityMeasurementOut to run_c07.capacityMeasurementIn;
        interface capacity_profile : KAFIL_DataProductExchange
            connect run_c07.capacityProfileOut to run_c10.capacityProfileIn;
        interface audit_fact : KAFIL_AuditExchange
            connect run_c01.auditOut to run_c05.auditFactIn;
        interface incident_event : KAFIL_EventExchange
            connect run_c04.eventOut to run_c08.platformIncidentEventIn;
        interface recovery_evidence : KAFIL_EvidenceExchange
            connect run_c06.recoveryEvidenceOut to run_c08.recoveryEvidenceIn;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}
