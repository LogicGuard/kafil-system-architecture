package KAFIL_Identity_Governance_State_Machines {
    public import ScalarValues::*;
    public import KAFIL_Identity_Trust_Architecture::*;
    public import KAFIL_Governance_Privacy_Assurance_Architecture::*;

    item def IdentityValidated;
    item def IdentitySuspended;
    item def IdentityRevoked;
    item def IdentityRetired;
    item def WorkloadAttested;
    item def SVIDIssued;
    item def SVIDRotated;
    item def AttestationFailed;
    item def PolicySubmitted;
    item def OwnerReviewPassed;
    item def PrivacySecurityReviewPassed;
    item def HumanApprovalsComplete;
    item def PolicySigned;
    item def PolicyPublished;
    item def PolicySuspended;
    item def PolicyRevoked;
    item def HoldApplied;
    item def HoldReleased;

    state def HumanPrincipalLifecycle {
        first start then pending;
        state pending;
        state active;
        state suspended;
        state revoked;
        state retired;

        transition activate
            first pending
            accept IdentityValidated
            then active;

        transition suspend
            first active
            accept IdentitySuspended
            then suspended;

        transition resume
            first suspended
            accept IdentityValidated
            then active;

        transition revokeActive
            first active
            accept IdentityRevoked
            then revoked;

        transition revokeSuspended
            first suspended
            accept IdentityRevoked
            then revoked;

        transition retire
            first revoked
            accept IdentityRetired
            then retired;
    }

    state def WorkloadCredentialLifecycle {
        first start then registered;
        state registered;
        state attesting;
        state credentialIssued;
        state rotating;
        state quarantined;
        state revoked;
        state retired;

        transition beginAttestation
            first registered
            accept WorkloadAttested
            then attesting;

        transition issueCredential
            first attesting
            accept SVIDIssued
            then credentialIssued;

        transition beginRotation
            first credentialIssued
            accept SVIDRotated
            then rotating;

        transition rotationComplete
            first rotating
            accept SVIDIssued
            then credentialIssued;

        transition quarantineOnFailure
            first attesting
            accept AttestationFailed
            then quarantined;

        transition revokeFromIssued
            first credentialIssued
            accept IdentityRevoked
            then revoked;

        transition retireCredential
            first revoked
            accept IdentityRetired
            then retired;
    }

    state def GovernancePolicyBundleLifecycle {
        first start then draft;
        state draft;
        state ownerReview;
        state privacySecurityReview;
        state approved;
        state signed;
        state published;
        state suspended;
        state revoked;
        state retired;

        transition submit
            first draft
            accept PolicySubmitted
            then ownerReview;

        transition ownerReviewPassed
            first ownerReview
            accept OwnerReviewPassed
            then privacySecurityReview;

        transition privacySecurityPassed
            first privacySecurityReview
            accept PrivacySecurityReviewPassed
            then approved;

        transition approve
            first approved
            accept HumanApprovalsComplete
            then signed;

        transition sign
            first signed
            accept PolicySigned
            then published;

        transition suspend
            first published
            accept PolicySuspended
            then suspended;

        transition revokePublished
            first published
            accept PolicyRevoked
            then revoked;

        transition revokeSuspended
            first suspended
            accept PolicyRevoked
            then revoked;

        transition retireRevoked
            first revoked
            accept IdentityRetired
            then retired;
    }

    // Published versions are immutable. Changes create a new version and repeat approvals.
    // No transition bypasses human approval, privacy/security review or signing.
    // Revoked versions cannot be reactivated or used as rollback targets.
    // Legal hold blocks deletion even when ordinary retention expires.
}
