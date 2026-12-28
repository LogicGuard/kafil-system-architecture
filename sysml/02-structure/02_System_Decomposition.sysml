package KAFIL_System_Decomposition {
    public import KAFIL_Functional_Architecture::*;

    // PROPOSED structural decomposition of the accepted KAFIL platform boundary.
    // These are logical system candidates, not approved deployable services.
    // Module-to-system primary allocation is derived from source layer for traceability.
    // Detailed logical drafts exist for SYS-DOM-001/002 and SYS-PLT-001/002/003; other systems remain not designed.
    // These drafts are proposals only; no technology selection or owner acceptance is implied.
    
    part def KAFIL_Domain_System;
    part def KAFIL_Platform_Foundation_System;
    part def KAFIL_Edge_Federation_System;

    // Domain capability system candidates.
    // Primary layer alignment is not an exclusive one-to-one constraint.
    part def KAFIL_SYS_DOM_001 :> KAFIL_Domain_System; // L1 Source Acquisition & Registration
    part def KAFIL_SYS_DOM_002 :> KAFIL_Domain_System; // L2 Data Integration & Evidence
    part def KAFIL_SYS_DOM_003 :> KAFIL_Domain_System; // L3 Knowledge & Analytical Products
    part def KAFIL_SYS_DOM_004 :> KAFIL_Domain_System; // L4 Decision Support & Human Review
    part def KAFIL_SYS_DOM_005 :> KAFIL_Domain_System; // L5 Planning & Resilience Analysis
    part def KAFIL_SYS_DOM_006 :> KAFIL_Domain_System; // L6 Simulation & Digital Twin
    part def KAFIL_SYS_DOM_007 :> KAFIL_Domain_System; // L7 Workflow & Accountable Coordination

    // Horizontal platform foundation candidates.
    part def KAFIL_SYS_PLT_001 :> KAFIL_Platform_Foundation_System; // F0 Common Data Fabric
    part def KAFIL_SYS_PLT_002 :> KAFIL_Platform_Foundation_System; // Identity, Access & Trust
    part def KAFIL_SYS_PLT_003 :> KAFIL_Platform_Foundation_System; // Governance, Privacy & Assurance
    part def KAFIL_SYS_PLT_004 :> KAFIL_Platform_Foundation_System; // AI/ML Enablement & Model Governance
    part def KAFIL_SYS_PLT_005 :> KAFIL_Platform_Foundation_System; // Integration & API Mediation
    part def KAFIL_SYS_PLT_006 :> KAFIL_Platform_Foundation_System; // Platform Runtime & Service Operations

    // Federated Edge candidates: central control plane and remote site execution plane.
    part def KAFIL_SYS_EDG_001 :> KAFIL_Edge_Federation_System; // Central Edge Fleet & Release Management
    part def KAFIL_SYS_EDG_002 :> KAFIL_Edge_Federation_System; // Federated Edge Site Execution

    part def KAFIL_Domain_Capability_Subsystem {
        part sourceAcquisition : KAFIL_SYS_DOM_001;
        part dataIntegration : KAFIL_SYS_DOM_002;
        part knowledge : KAFIL_SYS_DOM_003;
        part decisionSupport : KAFIL_SYS_DOM_004;
        part planning : KAFIL_SYS_DOM_005;
        part simulation : KAFIL_SYS_DOM_006;
        part workflow : KAFIL_SYS_DOM_007;
    }

    part def KAFIL_Platform_Foundation_Subsystem {
        part commonDataFabric : KAFIL_SYS_PLT_001;
        part identityTrust : KAFIL_SYS_PLT_002;
        part governanceAssurance : KAFIL_SYS_PLT_003;
        part aiMlGovernance : KAFIL_SYS_PLT_004;
        part integrationMediation : KAFIL_SYS_PLT_005;
        part runtimeOperations : KAFIL_SYS_PLT_006;
    }

    part def KAFIL_Federated_Edge_Subsystem {
        part centralFleetManagement : KAFIL_SYS_EDG_001;
        part siteExecution : KAFIL_SYS_EDG_002;
    }

    part def KAFIL_Platform_Decomposition {
        part domainCapability : KAFIL_Domain_Capability_Subsystem;
        part platformFoundation : KAFIL_Platform_Foundation_Subsystem;
        part federatedEdge : KAFIL_Federated_Edge_Subsystem;
    }

    // Allocation semantics:
    // - Functional-layer membership remains authoritative in KAFIL_Functional_Architecture.
    // - Proposed system allocation is tracked in traceability/module-to-system-allocation.csv.
    // - Candidate service allocation remains in KAFIL_Application_Architecture.
    // - No part definition in this package implies implementation or parser validation.
}
