package KAFIL_Identity_Governance_Contracts {
    private import ScalarValues::Boolean;
    private import ScalarValues::String;
    // Logical data contracts only. Physical JSON Schema definitions are maintained in interfaces/json-schema.

    item def KAFIL_PrincipalContext {
        attribute principalId : String;
        attribute principalType : String;
        attribute issuer : String;
        attribute externalSubjectReference : String;
        attribute audience : String;
        attribute authenticationAssurance : String;
        attribute authenticatedAt : String;
        attribute expiresAt : String;
        attribute lifecycleState : String;
        attribute correlationId : String;
    }

    item def KAFIL_AuthorizationRequest {
        attribute requestId : String;
        attribute principalContextReference : String;
        attribute 'action' : String;
        attribute resourceType : String;
        attribute resourceId : String;
        attribute purposeReference : String;
        attribute legalBasisReference : String;
        attribute classificationMarkingReference : String;
        attribute environmentReference : String;
        attribute correlationId : String;
    }

    item def KAFIL_AuthorizationDecision {
        attribute decisionId : String;
        attribute requestId : String;
        attribute decision : String;
        attribute policyBundleId : String;
        attribute policyBundleVersion : String;
        attribute policyBundleDigest : String;
        attribute validUntil : String;
        attribute obligationsReference : String;
        attribute correlationId : String;
    }

    item def KAFIL_PolicyBundleManifest {
        attribute bundleId : String;
        attribute version : String;
        attribute contentDigest : String;
        attribute signatureReference : String;
        attribute signerKeyReference : String;
        attribute approvalReferences : String;
        attribute purposeReferences : String;
        attribute classificationScope : String;
        attribute validFrom : String;
        attribute expiresAt : String;
        attribute revocationStatus : String;
    }

    item def KAFIL_ProcessingPurpose {
        attribute purposeId : String;
        attribute purposeStatement : String;
        attribute accountableOwnerReference : String;
        attribute authorityReference : String;
        attribute sourceOrProductScope : String;
        attribute permittedOperations : String;
        attribute approvedConsumerReferences : String;
        attribute expiresAt : String;
        attribute status : String;
    }

    item def KAFIL_DataClassificationMarking {
        attribute markingId : String;
        attribute taxonomyVersion : String;
        attribute sensitivityTier : String;
        attribute personalDataMarker : String;
        attribute handlingConstraints : String;
        attribute purposeReferences : String;
        attribute retentionPolicyReference : String;
        attribute enforcementDisposition : String;
    }

    item def KAFIL_RetentionDecision {
        attribute decisionId : String;
        attribute subjectReference : String;
        attribute retentionPolicyReference : String;
        attribute legalHoldActive : Boolean;
        attribute dispositionAction : String;
        attribute downstreamPropagationRequired : Boolean;
        attribute decisionAuthorityReference : String;
    }

    item def KAFIL_GovernanceApproval {
        attribute approvalId : String;
        attribute subjectId : String;
        attribute subjectVersion : String;
        attribute subjectDigest : String;
        attribute requesterPrincipalReference : String;
        attribute approverReferences : String;
        attribute separationOfDutiesPassed : Boolean;
        attribute validUntil : String;
        attribute auditCorrelationId : String;
    }
}
