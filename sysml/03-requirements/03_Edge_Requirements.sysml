package KAFIL_Edge_Requirements {
    public import KAFIL_Functional_Architecture::*;

    // ENGINEERING_DERIVED requirements for the federated Edge subsystem.
    requirement def <'KAFIL-DREQ-EDGE-001'> UniqueEdgeNodeIdentity {
        doc /* Every operational Edge node shall have a globally unique node identity
           bound to an approved site, owner, deployment profile and credential lifecycle. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-002'> EdgePlatformAttestation {
        doc /* An Edge node shall not enter ACTIVE unless required platform posture and
           attestation evidence satisfy the central acceptance policy. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-003'> MutuallyAuthenticatedEdgeChannels {
        doc /* Central-to-Edge management and synchronization channels shall use mutually
           authenticated encrypted communication with separate node and workload identities. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-004'> SignedScopedPolicyLease {
        doc /* An Edge node shall execute only workloads, data sources and outputs covered
           by a valid signed central policy bundle bound to node/site scope and validity. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-005'> BoundedOfflineOperation {
        doc /* During disconnection an Edge node shall not broaden authorization, change policy,
           promote models or continue protected processing after policy/model expiry. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-006'> VerifiedEdgeModelActivation {
        doc /* An Edge model shall activate only after digest, signature, model card, approval,
           schema and runtime/hardware compatibility are verified. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-007'> EdgeModelRollback {
        doc /* Every rollout shall identify a previously approved rollback version and
           demonstrate rollback or safe suspension under release guardrails. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-008'> EdgeDataPurposeAndMinimization {
        doc /* Edge processing shall enforce source authorization, purpose, classification
           and minimization before inference or export. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-009'> EncryptedBoundedEdgeBuffer {
        doc /* Edge queues and retained data shall be encrypted at rest, quota-bounded and
           governed by explicit TTL, retention and legal-hold policy. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-010'> ReplaySafeEdgeSynchronization {
        doc /* Edge synchronization shall be idempotent and replay-safe using node-scoped
           monotonic sequence, unique event IDs, durable receipts and conflict quarantine. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-011'> EdgeTrustedTimeSemantics {
        doc /* Edge records distinguish source, capture, processing and central receipt times;
           time uncertainty shall not extend policy or model validity. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-012'> EdgeObservabilityAndTelemetry {
        doc /* Each Edge node shall expose authenticated health, resource, attestation,
           policy/model age, queue, sync and security telemetry without secret leakage. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-013'> EdgeQuarantineContainment {
        doc /* A node with invalid identity, attestation, policy, integrity or security state
           shall enter QUARANTINED and block normal workload activation and data export. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-014'> EdgeInferenceIsAdvisory {
        doc /* Edge inference outputs shall be marked advisory, include provenance and
           uncertainty, and shall not grant authority for consequential decisions. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-015'> EdgeDeletionPropagation {
        doc /* Approved deletion/retention actions shall propagate to Edge data, derived
           products, caches, search/vector projections and queued exports. */
        subject platform : KAFIL_Platform;
    }
    requirement def <'KAFIL-DREQ-EDGE-016'> EdgeSiteCapacityQualification {
        doc /* Each Edge site shall have a measured workload/capacity profile and demonstrate
           offline queue, resource headroom and failure recovery before acceptance. */
        subject platform : KAFIL_Platform;
    }
}
