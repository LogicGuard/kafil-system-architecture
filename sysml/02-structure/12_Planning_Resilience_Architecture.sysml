package KAFIL_Planning_Resilience_Architecture {
    public import KAFIL_System_Interface_Contracts::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Core::*;

    doc /* Proposed, technology-neutral internal logical structure for KAFIL_SYS_DOM_005.
       Component parts are architecture roles, not mandatory microservices or deployment units.
       This package has not been parser-validated or owner-accepted. */

    part def KAFIL_Planning_Component;
    part def PLN_C01 :> KAFIL_Planning_Component; // Planning Request and Authority Intake
    part def PLN_C02 :> KAFIL_Planning_Component; // Objectives Constraints and Resource Envelope
    part def PLN_C03 :> KAFIL_Planning_Component; // Scenario and Assumption Manager
    part def PLN_C04 :> KAFIL_Planning_Component; // Horizon and Backcasting Analyzer
    part def PLN_C05 :> KAFIL_Planning_Component; // Resilience Portfolio Comparator
    part def PLN_C06 :> KAFIL_Planning_Component; // Robustness and Sensitivity Analyzer
    part def PLN_C07 :> KAFIL_Planning_Component; // Plan Alternative Packager
    part def PLN_C08 :> KAFIL_Planning_Component; // Human Review and Handoff Adapter

    part def KAFIL_SYS_DOM_005_Internal_Architecture :> KAFIL_SYS_DOM_005 {
        // Typed system-boundary ports; no protocol, physical route or deployment selected.
        port decisionProductIn : KAFIL_DataProductInputPort;
        port evidenceIn : KAFIL_EvidenceInputPort;
        port simulationApiRequired : ~KAFIL_SynchronousApiPort;
        port planningProductOut : KAFIL_DataProductOutputPort;
        port eventOut : KAFIL_EventPublisherPort;
        port auditOut : KAFIL_AuditPublisherPort;
        port telemetryOut : KAFIL_OperationalTelemetryPublisherPort;
        part pln_c01 : PLN_C01;
        part pln_c02 : PLN_C02;
        part pln_c03 : PLN_C03;
        part pln_c04 : PLN_C04;
        part pln_c05 : PLN_C05;
        part pln_c06 : PLN_C06;
        part pln_c07 : PLN_C07;
        part pln_c08 : PLN_C08;
    }

    // All external contracts, data ownership and failure semantics are defined in the
    // companion system definition and component/interface registers.
    // No API endpoint, broker topic, protocol, hardware or runtime product is selected.
}

