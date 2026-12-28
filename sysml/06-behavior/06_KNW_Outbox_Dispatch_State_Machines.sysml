package KAFIL_KNW_Outbox_Dispatch_State_Machines {
    public import ScalarValues::*;
    public import KAFIL_KNW_Analysis_Contracts::*;

    item def OutboxClaimed;
    item def BrokerAcknowledged;
    item def TransientDeliveryFailure;
    item def PermanentEnvelopeFailure;
    item def RetryWindowElapsed;
    item def LeaseExpired;
    item def MaximumAttemptsReached;

    state def KAFIL_KNW_OutboxDispatchLifecycle {
        in attribute eventEnvelopeValid : Boolean;
        in attribute publisherConfigured : Boolean;
        in attribute brokerAcknowledgementReceived : Boolean;
        in attribute leaseOwnedByThisWorker : Boolean;
        in attribute leaseExpired : Boolean;
        in attribute transientFailure : Boolean;
        in attribute permanentEnvelopeFailure : Boolean;
        in attribute attemptCountBelowLimit : Boolean;
        in attribute retryWindowElapsed : Boolean;

        port dispatcherAndBrokerPort;

        first start then pending;

        state pending;
        state inFlight;
        state retryable;
        state published;
        state deadLetter;

        transition claimPending
            first pending
            accept OutboxClaimed via dispatcherAndBrokerPort
            if eventEnvelopeValid and publisherConfigured and leaseOwnedByThisWorker
            then inFlight;

        transition brokerConfirmed
            first inFlight
            accept BrokerAcknowledged via dispatcherAndBrokerPort
            if brokerAcknowledgementReceived and leaseOwnedByThisWorker
            then published;

        transition transientFailureToRetry
            first inFlight
            accept TransientDeliveryFailure via dispatcherAndBrokerPort
            if transientFailure and attemptCountBelowLimit and leaseOwnedByThisWorker
            then retryable;

        transition retryWindowElapsedToClaimable
            first retryable
            accept RetryWindowElapsed via dispatcherAndBrokerPort
            if retryWindowElapsed
            then pending;

        transition recoverExpiredLease
            first inFlight
            accept LeaseExpired via dispatcherAndBrokerPort
            if leaseExpired
            then pending;

        transition invalidEnvelopeToDeadLetter
            first inFlight
            accept PermanentEnvelopeFailure via dispatcherAndBrokerPort
            if permanentEnvelopeFailure
            then deadLetter;

        transition exhaustedAttemptsToDeadLetter
            first inFlight
            accept MaximumAttemptsReached via dispatcherAndBrokerPort
            if not attemptCountBelowLimit
            then deadLetter;
    }

    // Delivery semantics are at-least-once, never exactly-once.
    // A worker crash after broker acknowledgement but before the DB commit can cause redelivery.
    // Consumers MUST deduplicate on immutable eventId; business effects need their own idempotency key.
    // PUBLISHED is terminal. DEAD_LETTER requires an explicit operational replay/disposition decision.
    // No broker or provider implementation is selected by this logical model.
}
