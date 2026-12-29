package KAFIL_Integration_API_Mediation_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Application_Architecture::*;
    public import KAFIL_Identity_Governance_Contracts::*;

    // Mediated integration and API governance; no domain fact ownership.

    part def KAFIL_INT_Component;
    part def KAFIL_INT_APIGatewayMediation :> KAFIL_INT_Component;
    part def KAFIL_INT_ConnectorRegistryLifecycle :> KAFIL_INT_Component;
    part def KAFIL_INT_SchemaVersionRouter :> KAFIL_INT_Component;
    part def KAFIL_INT_RateQuotaBackpressure :> KAFIL_INT_Component;
    part def KAFIL_INT_EgressDestinationGuard :> KAFIL_INT_Component;
    part def KAFIL_INT_WebhookCallbackDelivery :> KAFIL_INT_Component;
    part def KAFIL_INT_IntegrationHealthDiscovery :> KAFIL_INT_Component;

    part def KAFIL_SYS_PLT_005_Logical_Design :> KAFIL_SYS_PLT_005 {
        part apiGateway : KAFIL_INT_APIGatewayMediation;
        part connectorRegistry : KAFIL_INT_ConnectorRegistryLifecycle;
        part schemaVersionRouter : KAFIL_INT_SchemaVersionRouter;
        part rateController : KAFIL_INT_RateQuotaBackpressure;
        part egressGuard : KAFIL_INT_EgressDestinationGuard;
        part callbackDelivery : KAFIL_INT_WebhookCallbackDelivery;
        part healthDiscovery : KAFIL_INT_IntegrationHealthDiscovery;
    }

    // Default-deny egress; approved destinations only; no unmanaged connectors.
    // Identity and policy decisions are consumed from SYS-PLT-002/003.
}
