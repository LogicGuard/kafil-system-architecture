package KAFIL_Application_Architecture {
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Domain_Model::*;

    // API/event interfaces reuse canonical data-contract definitions.
    // Restricted source-trace placeholders intentionally expose no operational ports.
    part def KAFIL_RestrictedServicePlaceholder;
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
    part def KAFIL_ServiceEndpoint {
        port apiProvided : KAFIL_SynchronousApiPort;
        port apiRequired : ~KAFIL_SynchronousApiPort;
        port eventOut : KAFIL_EventPublisherPort;
        port eventIn : KAFIL_EventSubscriberPort;
    }

    // CANDIDATE model: these are candidate deployable units, not approved services.
    // The DDD context map is still proposed; no deployment sizing is implied.
    // KAFIL-SVC-COL-01 | BC-COL | M1, M1-A, M1-B, M1-C, M1-J, M1-K | restricted source trace only
    part def KAFIL_SVC_COL_01 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-COL-02 | BC-COL | M1-D, M1-H | restricted source trace only
    part def KAFIL_SVC_COL_02 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-COL-03 | BC-COL | M1-I | proposed guarded standards/regulatory change product
    part def KAFIL_SVC_COL_03 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-COL-04 | BC-COL | M1-E | proposed guarded sales-channel aggregates
    part def KAFIL_SVC_COL_04 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-COL-05 | BC-COL | M1-F | proposed guarded technology/patent trends
    part def KAFIL_SVC_COL_05 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-COL-06 | BC-COL | M1-G | proposed guarded infrastructure resilience indicators
    part def KAFIL_SVC_COL_06 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-FUS-01 | BC-FUS | M2-D | RESTRICTED source-trace placeholder; no operational ports
    part def KAFIL_SVC_FUS_01 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-FUS-02 | BC-FUS | M2-A, M2-F | RESTRICTED source-trace placeholder; no operational ports
    part def KAFIL_SVC_FUS_02 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-FUS-03 | BC-FUS | source modules M2-B
    part def KAFIL_SVC_FUS_03 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-FUS-04 | BC-FUS | source modules M4, M2-G
    part def KAFIL_SVC_FUS_04 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-FUS-05 | BC-FUS | source modules M2-H
    part def KAFIL_SVC_FUS_05 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-FUS-06 | BC-FUS | source modules M2, M2-E | proposed aggregate read-model projection
    part def KAFIL_SVC_FUS_06 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-FUS-07 | BC-FUS | source module M2-C | proposed aggregate payment-rail resilience analytics
    part def KAFIL_SVC_FUS_07 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-KNW-01 | BC-KNW | source modules M3-A, M3-B, M3-J
    part def KAFIL_SVC_KNW_01 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-KNW-02 | BC-KNW | M3-D | restricted source trace only
    part def KAFIL_SVC_KNW_02 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-KNW-04 | BC-KNW | M3-C | proposed guarded theory/invariant extraction
    part def KAFIL_SVC_KNW_04 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-KNW-05 | BC-KNW | M3-I | proposed guarded long-horizon trends
    part def KAFIL_SVC_KNW_05 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-KNW-03 | BC-KNW | M3-E, M3-F, M3-G | restricted source trace only
    part def KAFIL_SVC_KNW_03 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-KNW-06 | BC-KNW | M3-H | authorized defensive vulnerability assessment only
    part def KAFIL_SVC_KNW_06 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-DEC-01 | BC-DEC | source modules M7, M4-G
    part def KAFIL_SVC_DEC_01 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-DEC-02 | BC-DEC | M5, M4-A | restricted source trace only
    part def KAFIL_SVC_DEC_02 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-DEC-05 | BC-DEC | M4-B, M4-C, M4-E | proposed guarded multi-criteria evaluation
    part def KAFIL_SVC_DEC_05 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-DEC-03 | BC-DEC | source modules M4-D
    part def KAFIL_SVC_DEC_03 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-DEC-04 | BC-DEC | source modules M4-F
    part def KAFIL_SVC_DEC_04 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-PLN-01 | BC-PLN | source modules M3, M5-A, M5-B, M5-C, M5-D, M5-E
    part def KAFIL_SVC_PLN_01 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-PLN-02 | BC-PLN | source modules M5-F, M5-G
    part def KAFIL_SVC_PLN_02 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-SIM-01 | BC-SIM | source modules M6-A, M6-J
    part def KAFIL_SVC_SIM_01 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-SIM-02 | BC-SIM | source modules M6-B, M6-C
    part def KAFIL_SVC_SIM_02 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-SIM-03 | BC-SIM | source modules M6-D, M6-F, M6-G
    part def KAFIL_SVC_SIM_03 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-SIM-04 | BC-SIM | source modules M6-H, M6-I
    part def KAFIL_SVC_SIM_04 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-SIM-05 | BC-SIM | source modules M6-E
    part def KAFIL_SVC_SIM_05 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-OPS-01 | BC-OPS | M7-A, M7-C | restricted source trace only
    part def KAFIL_SVC_OPS_01 :> KAFIL_RestrictedServicePlaceholder;

    // KAFIL-SVC-OPS-06 | BC-OPS | M7-F | human-governed exercise coordination
    part def KAFIL_SVC_OPS_06 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-OPS-07 | BC-OPS | M9 | authorized defensive exercise validation only
    part def KAFIL_SVC_OPS_07 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-OPS-02 | BC-OPS | source modules M7-B
    part def KAFIL_SVC_OPS_02 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-OPS-03 | BC-OPS | source modules M7-E
    part def KAFIL_SVC_OPS_03 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-OPS-04 | BC-OPS | source modules M7-G, M7-I
    part def KAFIL_SVC_OPS_04 :> KAFIL_ServiceEndpoint;

    // KAFIL-SVC-OPS-05 | BC-OPS | source modules M7-H
    part def KAFIL_SVC_OPS_05 :> KAFIL_ServiceEndpoint;

    // F0 is modeled as a horizontal set of shared platform capabilities.
    // KAFIL-F0-SVC-01 | Event Backbone
    part def KAFIL_F0_SVC_01 :> KAFIL_ServiceEndpoint;

    // KAFIL-F0-SVC-02 | Schema Registry
    part def KAFIL_F0_SVC_02 :> KAFIL_ServiceEndpoint;

    // KAFIL-F0-SVC-03 | Data Catalog & Lineage
    part def KAFIL_F0_SVC_03 :> KAFIL_ServiceEndpoint;

    // KAFIL-F0-SVC-04 | ESV Data Product
    part def KAFIL_F0_SVC_04 :> KAFIL_ServiceEndpoint;

    // KAFIL-F0-SVC-05 | Evidence Integrity Ledger
    part def KAFIL_F0_SVC_05 :> KAFIL_ServiceEndpoint;

    // KAFIL-F0-SVC-06 | API & Integration Gateway
    part def KAFIL_F0_SVC_06 :> KAFIL_ServiceEndpoint;

    // KAFIL-F0-SVC-07 | Identity & Policy Integration
    part def KAFIL_F0_SVC_07 :> KAFIL_ServiceEndpoint;

    // KAFIL-F0-SVC-08 | Observability & Audit Pipeline
    part def KAFIL_F0_SVC_08 :> KAFIL_ServiceEndpoint;

    // Candidate bounded-context groupings.
    part def BC_Collection {
        part col_01 : KAFIL_SVC_COL_01; // Source Intake & Registration
        part col_02 : KAFIL_SVC_COL_02; // Restricted Maritime & Crypto Observation — Source Trace Only
        part col_03 : KAFIL_SVC_COL_03; // Global Standards & Regulatory Change Monitor
        part col_04 : KAFIL_SVC_COL_04; // Sales Channel Aggregate Analytics
        part col_05 : KAFIL_SVC_COL_05; // Technology Market & Patent Trend Monitor
        part col_06 : KAFIL_SVC_COL_06; // Economic Infrastructure Resilience Indicators
    }

    part def BC_Fusion {
        part fus_01 : KAFIL_SVC_FUS_01; // Entity & Record Resolution
        part fus_02 : KAFIL_SVC_FUS_02; // Graph & Temporal Fusion
        part fus_03 : KAFIL_SVC_FUS_03; // Trade Flow Analysis
        part fus_04 : KAFIL_SVC_FUS_04; // Multimodal Fusion
        part fus_05 : KAFIL_SVC_FUS_05; // Evidence & Lineage
        part fus_06 : KAFIL_SVC_FUS_06; // Aggregate Network & Temporal Projection
        part fus_07 : KAFIL_SVC_FUS_07; // Payment Rail Capacity & Resilience Analytics
    }

    part def BC_Knowledge {
        part knw_01 : KAFIL_SVC_KNW_01; // Hypothesis & Causal Analysis
        part knw_02 : KAFIL_SVC_KNW_02; // Pattern & Trend Knowledge
        part knw_03 : KAFIL_SVC_KNW_03; // Restricted Adversarial & Threat Analysis — Source Trace Only
        part knw_04 : KAFIL_SVC_KNW_04; // Governed Theory & Invariant Extraction
        part knw_05 : KAFIL_SVC_KNW_05; // Long-Horizon Trend Analysis
        part knw_06 : KAFIL_SVC_KNW_06; // Authorized Defensive Vulnerability Assessment
    }

    part def BC_Decision_Governance {
        part dec_01 : KAFIL_SVC_DEC_01; // Decision Case & Workbench
        part dec_02 : KAFIL_SVC_DEC_02; // Option Evaluation & Risk
        part dec_03 : KAFIL_SVC_DEC_03; // Decision Explainability
        part dec_04 : KAFIL_SVC_DEC_04; // Decision Record & Audit
        part dec_05 : KAFIL_SVC_DEC_05; // Governed Multi-Criteria Option Evaluation
    }

    part def BC_Planning {
        part pln_01 : KAFIL_SVC_PLN_01; // Scenario & Robust Planning
        part pln_02 : KAFIL_SVC_PLN_02; // Resource & Timeline Planning
    }

    part def BC_Simulation {
        part sim_01 : KAFIL_SVC_SIM_01; // Digital Twin & Calibration
        part sim_02 : KAFIL_SVC_SIM_02; // Impact & Counterfactual Simulation
        part sim_03 : KAFIL_SVC_SIM_03; // Economic System Simulation
        part sim_04 : KAFIL_SVC_SIM_04; // Network & Strategic Scenario Analysis
        part sim_05 : KAFIL_SVC_SIM_05; // Multi-Agent Simulation Sandbox
    }

    part def BC_Operations_Coordination {
        part ops_01 : KAFIL_SVC_OPS_01; // Workflow Coordination
        part ops_02 : KAFIL_SVC_OPS_02; // Policy & Guardrail Runtime
        part ops_03 : KAFIL_SVC_OPS_03; // Operator Workspace
        part ops_04 : KAFIL_SVC_OPS_04; // Operational Audit & Review
        part ops_05 : KAFIL_SVC_OPS_05; // Alert & Incident Management
        part ops_06 : KAFIL_SVC_OPS_06; // Human-Governed Team Exercise Coordination
        part ops_07 : KAFIL_SVC_OPS_07; // Authorized Defensive Exercise Validation
    }

    part def F0_CrossCutting_Services {
        part svc_01 : KAFIL_F0_SVC_01; // Event Backbone
        part svc_02 : KAFIL_F0_SVC_02; // Schema Registry
        part svc_03 : KAFIL_F0_SVC_03; // Data Catalog & Lineage
        part svc_04 : KAFIL_F0_SVC_04; // ESV Data Product
        part svc_05 : KAFIL_F0_SVC_05; // Evidence Integrity Ledger
        part svc_06 : KAFIL_F0_SVC_06; // API & Integration Gateway
        part svc_07 : KAFIL_F0_SVC_07; // Identity & Policy Integration
        part svc_08 : KAFIL_F0_SVC_08; // Observability & Audit Pipeline
    }

    part def KAFIL_Application_Platform {
        part collection : BC_Collection;
        part fusion : BC_Fusion;
        part knowledge : BC_Knowledge;
        part decisionGovernance : BC_Decision_Governance;
        part planning : BC_Planning;
        part simulation : BC_Simulation;
        part operationsCoordination : BC_Operations_Coordination;
        part commonFabric : F0_CrossCutting_Services;

        // Representative event-bus connections; each still requires a versioned AsyncAPI/schema contract.
        // COL-01 remains a restricted source-trace placeholder; it exposes no operational event port.
        // No event-bus path is allocated until its source/module gate is explicitly approved.
        // EntitySnapshotPublished from restricted FUS-01 is held: no authorized consumer path is modelled.
        interface event_exchange_03 : KAFIL_EventExchange connect fusion.fus_05.eventOut to commonFabric.svc_01.eventIn; // Evidence-package publication to shared event backbone.
        interface event_exchange_04 : KAFIL_EventExchange connect commonFabric.svc_01.eventOut to knowledge.knw_01.eventIn; // Evidence package events delivered to Knowledge analysis.
        interface event_exchange_05 : KAFIL_EventExchange connect knowledge.knw_01.eventOut to commonFabric.svc_01.eventIn; // Analysis package publication to shared event backbone.
        interface event_exchange_06 : KAFIL_EventExchange connect commonFabric.svc_01.eventOut to decisionGovernance.dec_01.eventIn; // Analysis package events delivered to human-governed decision case.
        interface event_exchange_07 : KAFIL_EventExchange connect decisionGovernance.dec_04.eventOut to commonFabric.svc_01.eventIn; // Approved decision record publication.
        interface event_exchange_08 : KAFIL_EventExchange connect commonFabric.svc_01.eventOut to planning.pln_01.eventIn; // Approved decision context delivered to planning.
        interface event_exchange_09 : KAFIL_EventExchange connect planning.pln_01.eventOut to commonFabric.svc_01.eventIn; // Scenario and planning events publication.
        interface event_exchange_10 : KAFIL_EventExchange connect commonFabric.svc_01.eventOut to simulation.sim_02.eventIn; // Bounded simulation request delivery.
        interface event_exchange_11 : KAFIL_EventExchange connect simulation.sim_02.eventOut to commonFabric.svc_01.eventIn; // Simulation result publication.

        // Representative synchronous contracts; API schemas and authorization claims remain external contract artifacts.
        interface policy_decision_check : KAFIL_SynchronousApiInterface connect operationsCoordination.ops_02.apiProvided to decisionGovernance.dec_01.apiRequired;
        interface evidence_query : KAFIL_SynchronousApiInterface connect fusion.fus_05.apiProvided to decisionGovernance.dec_03.apiRequired;
        interface simulation_submission : KAFIL_SynchronousApiInterface connect simulation.sim_02.apiProvided to planning.pln_01.apiRequired;

        interface event_exchange_12 : KAFIL_EventExchange connect commonFabric.svc_01.eventOut to planning.pln_01.eventIn; // Simulation result event delivery to planning.
        interface event_exchange_13 : KAFIL_EventExchange connect fusion.fus_06.eventOut to commonFabric.svc_01.eventIn; // Proposed GraphProjectionPublished; producer contract remains pending.
        interface event_exchange_14 : KAFIL_EventExchange connect commonFabric.svc_01.eventOut to fusion.fus_05.eventIn; // Proposed graph projection consumption; no broker or runtime is deployed.
    }

    part applicationPlatform : KAFIL_Application_Platform;
}
