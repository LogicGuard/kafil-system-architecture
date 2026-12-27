# Environment and Network Segmentation Baseline

- Document ID: `KAFIL-ARCH-NET-0001`
- Version: 0.1.0
- Status: Logical target; implementation topology pending

## 1. Environment isolation

| Environment | Purpose | Data policy | Promotion rule |
|---|---|---|---|
| DEV | Local development and integration | Synthetic or explicitly sanitized data | CI checks and code review |
| TEST | Automated functional, contract and security tests | Synthetic or approved test fixtures | Test evidence required |
| STAGING | Production-like acceptance and release rehearsal | Masked, minimized approved data | Change approval and release candidate |
| PROD | Operational platform | Approved production data only | Signed artifact, controlled change and rollback |

Identity, secrets, database instances/logical ownership, event infrastructure, network access, and artifact credentials must be isolated per environment.

## 2. Logical network planes

- North-south ingress: approved user/API access through controlled ingress.
- Service east-west: authenticated service-to-service traffic with explicit policy.
- Data plane: private storage and database communication, inaccessible directly from user networks.
- Management plane: cluster, network, storage and security administration.
- Observability plane: telemetry collection and restricted audit access.
- Backup plane: isolated transfer and restore control path.

## 3. Segmentation rules

1. Default deny between zones and namespaces.
2. Every allowed flow has source service, destination service, protocol, port, business purpose, owner and review date.
3. No public exposure of internal databases, brokers, vector stores or orchestration control planes.
4. Administrative access uses a separate path and privileged identity controls.
5. Egress is explicitly allowlisted and monitored.
6. Service identity is distinct from human identity.
7. Secrets and certificates are centrally managed and rotated.
8. Data export is classified, authorized, logged and rate-limited.

## 4. On-premises topology options

Three implementation options remain open:
- bare-metal Kubernetes;
- virtualized infrastructure hosting Kubernetes;
- hybrid deployment with selected stateful data services on dedicated nodes.

Selection criteria include recovery, operator skills, hardware support, resource overcommit policy, storage latency, network architecture, offline update capability and total cost.

## 5. Not yet specified

IP addressing, VLAN IDs, firewall rules, CNI, ingress controller, service mesh, load balancer, DNS topology, storage classes, hardware specifications and node counts are not yet baselined. They require a separate infrastructure design package.
