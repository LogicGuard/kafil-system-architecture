# KAFIL AI/ML and Edge Intelligence Architecture

## Controlled documents

| ID | Artifact | Purpose |
|---|---|---|
| AI-BASE | [01-ai-ml-platform-architecture.md](01-ai-ml-platform-architecture.md) | Central AI/ML lifecycle, model serving, RAG and governance |
| AI-CARD | [02-model-card-template.md](02-model-card-template.md) | Model card and release evidence |
| EDGE-REF | [05-federated-edge-intelligence-reference-architecture.md](05-federated-edge-intelligence-reference-architecture.md) | Central–Edge split, node components and data/inference flow |
| EDGE-TECH | [../08-deployment-infrastructure/16-edge-technology-architecture.md](../08-deployment-infrastructure/16-edge-technology-architecture.md) | Technology reference, hardware trust, OS/runtime, local data, AI runtime and offline supply-chain options |
| EDGE-FLEET | [06-edge-fleet-and-node-lifecycle.md](06-edge-fleet-and-node-lifecycle.md) | Node enrollment, attestation, policy, model rollout and quarantine |
| EDGE-MLOPS | [07-edge-model-operations-and-inference-governance.md](07-edge-model-operations-and-inference-governance.md) | Edge model release, inference, monitoring and rollback |
| EDGE-ALLOC | [08-edge-service-allocation-matrix.md](08-edge-service-allocation-matrix.md) | Allocation of 26 services and F0 capabilities to Edge |

## Governing design principles

- Central KAFIL remains authoritative for model approval, intended/prohibited use, signing, release and revocation.
- Edge nodes execute only centrally approved inference/workloads within a signed, scoped and time-bounded policy.
- Default Edge model mode is inference-only; any federated training requires separate risk, privacy and approval design.
- All inference results carry model identity, digest, policy version, input provenance, uncertainty and limitations.
- Edge inference outputs are advisory; no automated consequential decision or external action.
- Out-of-scope, stale or untrusted inputs produce abstention/inconclusive results.

## Open decisions

Model serving runtime, GPU/NPU types, rollout windows, lease values and Edge site sizing remain TBD until hardware profiles, workload evidence and accountable owners are approved.
