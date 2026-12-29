# ADR-016 — On-Prem Trust Zones and Default-Deny Workload Connectivity

- Status: PROPOSED — PLATFORM OPERATIONS / SECURITY OWNER REVIEW REQUIRED
- Date: 2026-12-29
- Context: KAFIL is intended to deploy on-premises with separately governed domains, platform services, integration perimeter, persistence, simulation/model execution and Edge.
- Decision proposal: Use logical security zones for user access, ingress, external integration, domain application, platform control, data persistence, model/simulation execution, management/supply chain and Edge. Default-deny east-west connectivity; permit only identity-bound, contract-backed flows.
- Consequences: No user or integration perimeter direct database access. No cross-context database writes. Simulation/model workers are isolated and no-egress by default. Administrative management is separated from user/application traffic. Edge connects through fleet/synchronization boundary and has no direct database path.
- Alternatives considered: Flat trusted network; rejected because it erases trust boundaries and simplifies lateral movement. Product-specific segmentation; deferred until technology ADRs and workload evidence.
- Verification: Network policy tests, workload identity, egress denial, privileged access, secrets rotation and zone failure exercises.
- Approval: TBD. Vendor, subnet, firewall, orchestration and service mesh selections remain open.