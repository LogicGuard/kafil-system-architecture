# KAFIL Edge Site Network Segmentation and Connectivity Design

- Document ID: `KAFIL-ARCH-EDGE-NET-0001`
- Version: 0.1.0
- Status: Logical target; IPs, VLANs, ports and firewall rules pending site design

## 1. Site network planes

| Plane | Purpose | Allowed communication |
|---|---|---|
| Local source zone | Approved local enterprise / sensor / business-system data sources | To local Edge Gateway on approved protocol and source identity |
| Edge workload zone | Edge containers, local processing and inference | Within declared workload policy and service identity |
| Local data zone | Encrypted local store, event buffer, model artefacts | Only authorized workload identities |
| Edge management zone | Node administration, attestation, runtime and update management | Restricted operator and central management traffic |
| Central sync egress | Authenticated export of permitted batches and telemetry | Outbound to central Edge gateway only |
| Local user zone | Authorized local workspace users | Read-only or explicitly scoped application access |
| Recovery / maintenance zone | Reimage, diagnostics and recovery | Time-bounded, separately approved maintenance path |

## 2. Default-deny rules

- No direct local source to central data-store connectivity.
- No direct Edge node to Edge node traffic unless a separately approved application requires it.
- No direct public exposure of local data stores or orchestration endpoints.
- Edge sync egress is limited to the approved central gateway.
- Management access is separate from application/data traffic.
- Quarantined nodes cannot use normal sync egress.
- Site operators cannot alter central firewall/policy configuration through the Edge application.
- All allowed flows record source/destination identity, protocol, port, owner and purpose.

## 3. Central-to-Edge traffic

Inbound to Edge is limited to:
- signed policy/configuration bundles;
- approved signed model and workload releases;
- revocation/quarantine/update status;
- authenticated management and health-check traffic.

No central channel is exposed as arbitrary remote shell, unbounded file transfer or general-purpose command execution.

## 4. Edge-to-central traffic

Outbound from Edge is limited to:
- node status and attestation evidence;
- security and service telemetry under minimization policy;
- signed synchronization batches with approved data classes;
- model status and inference result references;
- incident/quarantine evidence where authorized.

## 5. Site-to-site isolation

Every site has unique identity and policy. A node at Site A cannot reach Site B merely because both belong to the same organization. Cross-site exchange occurs through the central governed data fabric or a separately approved integration boundary.

## 6. Network failure and recovery

- Loss of central connectivity moves node to DEGRADED/DISCONNECTED after approved thresholds.
- Local policy/model lease is enforced independently of the link.
- Reconnection begins in REJOINING and requires identity, attestation, policy, version and queue reconciliation.
- Network routing recovery does not itself authorize normal processing.
- Queue transfer is rate-limited and replay-safe.

## 7. Site-specific engineering details

IP plan, VLAN/subnet IDs, firewall ports, CNI, VPN/overlay, DNS, NTP, PKI endpoints, routing, bandwidth, failover paths and QoS require a site-specific network design and security approval.
