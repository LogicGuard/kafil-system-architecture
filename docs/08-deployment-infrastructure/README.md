# KAFIL Deployment and Infrastructure Architecture

## Controlled documents

| ID | Artifact | Purpose |
|---|---|---|
| DEP-01 | [01-onprem-deployment-baseline.md](01-onprem-deployment-baseline.md) | On-prem deployment baseline |
| DEP-02 | [02-environment-and-network-segmentation.md](02-environment-and-network-segmentation.md) | Environment isolation and network planes |
| DEP-03 | [03-onprem-runtime-topology.md](03-onprem-runtime-topology.md) | Control/data/management planes, zones and worker pools |
| DEP-04 | [04-runtime-service-placement.md](04-runtime-service-placement.md) | Candidate service placement and isolation |
| DEP-05 | [05-onprem-technology-selection.md](05-onprem-technology-selection.md) | Technology trade study framework |
| DEP-06 | [06-capacity-sizing-methodology.md](06-capacity-sizing-methodology.md) | Central platform capacity sizing method |
| DEP-07 | [07-devsecops-and-supply-chain.md](07-devsecops-and-supply-chain.md) | Secure software supply chain and promotion |
| EDGE-01 | [09-edge-federation-and-offline-synchronization.md](09-edge-federation-and-offline-synchronization.md) | Central–Edge federation and store-and-forward |
| EDGE-02 | [10-edge-capacity-and-site-qualification.md](10-edge-capacity-and-site-qualification.md) | Edge resource sizing |
| EDGE-03 | [11-central-edge-interface-control-document.md](11-central-edge-interface-control-document.md) | Central–Edge interface control document |
| EDGE-04 | [12-edge-architecture-trade-study.md](12-edge-architecture-trade-study.md) | Central-only vs federated vs autonomous alternatives |
| EDGE-05 | [13-edge-site-qualification-checklist.md](13-edge-site-qualification-checklist.md) | Site acceptance checklist |
| EDGE-06 | [14-edge-hardware-platform-reference.md](14-edge-hardware-platform-reference.md) | Hardware trust, compute, storage and lifecycle |
| EDGE-07 | [15-edge-site-network-segmentation.md](15-edge-site-network-segmentation.md) | Local site network planes and trust boundaries |

## Deployment rules

- On-premises remains the approved top-level deployment decision.
- Edge is a federated subsystem of the platform, not a second autonomous authority.
- Node count, hardware vendor, CPU/GPU/NPU, network speeds and storage capacities are TBD until measured.
- Every site requires an approved profile, owner, threat/privacy review, signed policy, workload compatibility and site acceptance evidence.
- No node is ACTIVE solely because network connectivity is available.


## New Edge technology package

See [16-edge-technology-architecture.md](16-edge-technology-architecture.md) for the Edge technology reference and [17-edge-site-execution-system-definition.md](17-edge-site-execution-system-definition.md) for the system definition.
