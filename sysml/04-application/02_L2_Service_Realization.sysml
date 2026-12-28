package KAFIL_L2_Service_Realization {
    public import KAFIL_Application_Architecture::*;
    public import KAFIL_L2_Guarded_Module_Designs::*;
    public import KAFIL_Data_Contracts::*;

    // PROPOSED SERVICE-LEVEL REALIZATION.
    // These compositions refine candidate service boundaries using the existing
    // guarded module designs. They do not approve services, source feeds or deployment.
    // FUS-01/FUS-02 remain restricted source-trace placeholders and are not composed here.

    // FUS-03: aggregate trade-flow reconciliation (M2-B only).
    part def KAFIL_SVC_FUS_03_Realization :> KAFIL_SVC_FUS_03 {
        part tradeFlowModule : KAFIL_MOD_L2_004_M2B_Design;
    }

    // FUS-04: governed multimodal fusion (M4 and M2-G only).
    part def KAFIL_SVC_FUS_04_Realization :> KAFIL_SVC_FUS_04 {
        part multidomainFusionModule : KAFIL_MOD_L2_002_M4_Design;
        part multimodalEvidenceModule : KAFIL_MOD_L2_009_M2G_Design;
    }

    // FUS-05: evidence package lifecycle and integrity receipt.
    // Cryptographic primitives and key custody remain F0 / central PKI-HSM authority.
    part def KAFIL_SVC_FUS_05_Realization :> KAFIL_SVC_FUS_05 {
        part evidenceIntegrityModule : KAFIL_MOD_L2_010_M2H_Design;
    }

    // FUS-06: aggregate institutional/economic graph and temporal read products.
    // No ESV authority is inferred; restricted M2-A/M2-F are excluded.
    part def KAFIL_SVC_FUS_06_Realization :> KAFIL_SVC_FUS_06 {
        part aggregateNetworkModule : KAFIL_MOD_L2_001_M2_Design;
        part temporalProjectionModule : KAFIL_MOD_L2_007_M2E_Design;
    }

    // FUS-07: high-level published payment-rail capacity and resilience analytics.
    // No transaction routing, settlement control or bypass capability is defined.
    part def KAFIL_SVC_FUS_07_Realization :> KAFIL_SVC_FUS_07 {
        part paymentRailModule : KAFIL_MOD_L2_005_M2C_Design;
    }

    // Candidate BC-FUS composition. Event flow is asynchronous through the F0 event backbone.
    // Producers do not synchronously call FUS-05 to commit their own product publication.
    part def KAFIL_BC_FUS_L2_Realization {
        part fus03 : KAFIL_SVC_FUS_03_Realization;
        part fus04 : KAFIL_SVC_FUS_04_Realization;
        part fus05 : KAFIL_SVC_FUS_05_Realization;
        part fus06 : KAFIL_SVC_FUS_06_Realization;
        part fus07 : KAFIL_SVC_FUS_07_Realization;

        interface trade_flow_evidence_exchange : KAFIL_EventExchange
            connect fus03.eventOut to fus05.eventIn;
        interface multimodal_evidence_exchange : KAFIL_EventExchange
            connect fus04.eventOut to fus05.eventIn;
        interface aggregate_projection_evidence_exchange : KAFIL_EventExchange
            connect fus06.eventOut to fus05.eventIn;
    }

    // Integration gates:
    // - FUS-03 upstream authorized source contract is not approved.
    // - FUS-04 source rights, modality and parser/model approval are pending.
    // - FUS-06 upstream source contract is TBD; GraphProjection is not ESV.
    // - FUS-07 is a published aggregate read product; event producer is unassigned.
    // - FUS-05 downstream publication to KNW-01 remains subject to consumer-purpose approval.
    // - All interfaces remain logical candidates; no broker topic or runtime endpoint is provisioned.
    // Parser validation status remains NOT_PARSER_VALIDATED.
}
