package KAFIL_Domain_Model {
    private import ScalarValues::String;
    public import KAFIL_Data_Contracts::*;

    // Logical domain types. These definitions are not physical database tables.
    enum def EntityKind {
        enum LegalEntity;
        enum Institution;
        enum EnterpriseSystem;
        enum InfrastructureAsset;
        enum AbstractSystem;
        enum GeographicRegion;
    }

    enum def ReviewState {
        enum Draft;
        enum PendingReview;
        enum Accepted;
        enum Rejected;
        enum Superseded;
        enum Withdrawn;
    }

    item def EntityRecord {
        attribute entityId : String;
        attribute entityKind : EntityKind;
        attribute displayName : String;
        attribute jurisdiction : String;
        attribute sourceReferences : String;
        attribute validFrom : String;
        attribute validTo : String;
        attribute classification : String;
        attribute purpose : String;
        attribute reviewState : ReviewState;
    }

    item def TemporalRelation {
        attribute relationId : String;
        attribute sourceEntityId : String;
        attribute targetEntityId : String;
        attribute relationType : String;
        attribute validFrom : String;
        attribute validTo : String;
        attribute recordedAt : String;
        attribute evidenceReferences : String;
        attribute confidenceDescription : String;
        attribute reviewState : ReviewState;
    }

    item def Hypothesis {
        attribute hypothesisId : String;
        attribute statement : String;
        attribute supportingEvidenceReferences : String;
        attribute contradictingEvidenceReferences : String;
        attribute assumptions : String;
        attribute confidenceDescription : String;
        attribute uncertaintyDescription : String;
        attribute reviewState : ReviewState;
    }

    item def CausalModel {
        attribute causalModelId : String;
        attribute modelVersion : String;
        attribute variableDefinitions : String;
        attribute causalAssumptions : String;
        attribute identificationLimitations : String;
        attribute dataLineageReference : String;
        attribute validationStatus : String;
    }

    item def PlanAlternative {
        attribute planId : String;
        attribute planVersion : String;
        attribute declaredPurpose : String;
        attribute constraints : String;
        attribute criteria : String;
        attribute riskSummary : String;
        attribute reviewState : ReviewState;
    }

    item def ModelVersion {
        attribute modelId : String;
        attribute version : String;
        attribute intendedUse : String;
        attribute prohibitedUse : String;
        attribute modelCardReference : String;
        attribute datasetLineageReference : String;
        attribute evaluationEvidenceReference : String;
        attribute approvalState : ReviewState;
    }

    item def WorkflowInstance {
        attribute workflowId : String;
        attribute workflowType : String;
        attribute currentState : String;
        attribute aggregateVersion : String;
        attribute ownerReference : String;
        attribute lastTransitionReference : String;
        attribute holdCondition : String;
        attribute stopReason : String;
        attribute auditCorrelationId : String;
    }

    item def OperationalIncident {
        attribute incidentId : String;
        attribute severity : String;
        attribute status : String;
        attribute declarationAuthority : String;
        attribute impactSummary : String;
        attribute evidenceReferences : String;
        attribute recoveryValidationReference : String;
    }
}
