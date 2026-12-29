package KAFIL_Workflow_Accountable_Coordination_Architecture {
    public import ScalarValues::*;
    public import KAFIL_System_Decomposition::*;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Identity_Governance_Contracts::*;
    public import KAFIL_Decision_Support_Architecture::*;

    // Human-governed workflow and operational coordination; no autonomous
    // consequential action or live command dispatch.

    part def KAFIL_OPS_Component;
    part def KAFIL_OPS_WorkflowTaskStateManager :> KAFIL_OPS_Component;
    part def KAFIL_OPS_HumanReviewQueue :> KAFIL_OPS_Component;
    part def KAFIL_OPS_DefensiveExerciseCoordinator :> KAFIL_OPS_Component;
    part def KAFIL_OPS_AlertIncidentLifecycle :> KAFIL_OPS_Component;
    part def KAFIL_OPS_OperationalAuditLedger :> KAFIL_OPS_Component;
    part def KAFIL_OPS_AfterActionReview :> KAFIL_OPS_Component;
    part def KAFIL_OPS_HoldStopGuard :> KAFIL_OPS_Component;

    part def KAFIL_SYS_DOM_007_Logical_Design :> KAFIL_SYS_DOM_007 {
        part workflowManager : KAFIL_OPS_WorkflowTaskStateManager;
        part humanReviewQueue : KAFIL_OPS_HumanReviewQueue;
        part defensiveExerciseCoordinator : KAFIL_OPS_DefensiveExerciseCoordinator;
        part alertIncidentLifecycle : KAFIL_OPS_AlertIncidentLifecycle;
        part auditLedger : KAFIL_OPS_OperationalAuditLedger;
        part afterActionReview : KAFIL_OPS_AfterActionReview;
        part holdStopGuard : KAFIL_OPS_HoldStopGuard;
    }

    // Human authority, separation of duties, audit, HOLD and terminal STOP are mandatory.
    // Defensive exercises are limited to authorized tabletop/control validation contexts.
}
