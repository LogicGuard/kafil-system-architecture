# KAFIL Edge Security and Trust Architecture

- Document ID: `KAFIL-ARCH-EDGE-0005`
- Version: 0.1.0
- Status: Proposed defensive architecture and assurance controls

## 1. Security objective

Protect the central platform, Edge nodes, approved data, model artefacts and synchronization channels against unauthorized access, tampering, data leakage, denial of service, credential misuse and supply-chain compromise.

The Edge trust model assumes:
- remote site networks may be compromised or unavailable;
- node hardware may be lost, stolen or physically accessed;
- local clocks and storage may be unreliable;
- model/data packages may be corrupted or replayed;
- central services may be unavailable;
- a valid network connection does not imply a valid identity or authorization.

## 2. Trust boundaries

1. External source to Edge Gateway.
2. Site network to Edge node.
3. Human user to local workspace.
4. Edge workload to local data store.
5. Edge node to central gateway.
6. Central control plane to Edge management agent.
7. Model package and container registry to node runtime.
8. Local storage to physical maintenance / recovery interface.
9. Edge site to another Edge site (not trusted by default).

Every crossing requires a named data/command purpose, identity, authorization, protocol, data class, owner, logging and failure mode.

## 3. Identity and zero-trust controls

- Unique device identity and separate workload identities.
- Human identity remains distinct from node/service identity.
- Mutual authentication for central-edge communication.
- Resource-level authorization rather than network-location trust.
- Role/attribute/purpose checks for human and service access.
- Short-lived credentials with rotation and revocation policy.
- Just-in-time privileged access for maintenance.
- Explicit authorization of node, site, workload and dataset scope.
- Continuous posture assessment where technical capability permits.

No site-to-site trust is assumed. A node at an approved site does not gain access to another site or to the central management plane by default.

## 4. Hardware and boot integrity

Candidate controls where supported:
- TPM 2.0 or equivalent hardware root of trust;
- secure boot and signed firmware;
- measured boot and remote attestation;
- protected key storage;
- disk encryption;
- tamper-evident asset enclosure and secure maintenance process;
- hardware inventory and firmware provenance.

If hardware lacks the required root-of-trust capability, the node profile must be restricted or risk-accepted explicitly; software self-report alone is not equivalent to hardware-backed attestation.

## 5. Software and model supply chain

- Immutable versioned container and model artifacts.
- SBOM and build provenance.
- Digital signature and digest verification.
- Trusted offline artifact mirror for disconnected sites.
- Vulnerability and license scans before release.
- Signed policy/configuration bundles.
- Pin runtime and dependency versions.
- Separate build, signing and deployment identities.
- Rollback package preserved and verified.
- Revoked artifacts rejected even if previously valid.

## 6. Data security and privacy

- Data classification and purpose metadata enforced before processing.
- Minimize fields and retain only approved local data.
- Encrypt local stores, queues and backups.
- Restrict raw-data export by default.
- Use signed manifests and authenticated encrypted transport.
- Redact secrets and minimize personal data in logs.
- Ensure access control is enforced before search/vector retrieval and model context assembly.
- Support retention expiry, deletion propagation and legal hold.
- Prevent unauthorized local copies through filesystem, container and operator controls.

## 7. Policy and offline lease

A signed policy bundle defines allowed source scopes, model IDs, data classes, output destinations, retention, workload and validity period.

When disconnected:
- the node can only enforce the last valid bundle;
- no local policy modification can broaden scope;
- the node cannot extend expiry;
- certificate/model/policy revocation state is as fresh as the approved cache allows;
- stale revocation state is explicitly surfaced;
- expiry or uncertain clock state disables protected operation or invokes an explicitly approved safe fallback;
- every offline action is audit logged.

## 8. Edge compromise response

On suspected compromise:
1. isolate normal data egress;
2. mark node QUARANTINED in central fleet registry where available;
3. revoke node/workload credentials;
4. suspend model and policy release authorization;
5. preserve approved forensics and integrity evidence;
6. identify potentially affected local and synchronized data;
7. notify security, privacy, data and service owners;
8. re-image/re-enroll if required;
9. validate recovery and reconcile impacted data;
10. approve return to service only with documented evidence.

No counter-intrusion or unauthorized action against external infrastructure is permitted.

## 9. Threat-to-control matrix

| Threat | Control | Verification |
|---|---|---|
| Stolen / cloned Edge node | Unique identity, key protection, attestation, revocation | Clone / revoked certificate test |
| Malicious or corrupted model package | Digest, signature, model card, compatibility and approval | Signature mismatch / tamper test |
| Replay or duplicate synchronization | Monotonic sequence, unique event IDs, idempotency, durable receipt | Replay/duplicate/out-of-order test |
| Unauthorized raw data export | Data-class transfer allow-list, purpose and egress policy | Negative export test |
| Stale policy during disconnection | Signed lease, expiry, clock confidence and safe fallback | Policy expiry partition test |
| Supply-chain compromise | SBOM, trusted mirror, signature and provenance | Untrusted image/package rejection |
| Prompt/data injection | Treat retrieved data as untrusted; schema and output validation | Prompt-injection / data-poisoning evaluation |
| Local storage compromise | Encryption, key protection, retention and secure erase | Lost-media / restore / deletion test |
| Unauthorized site-to-site access | Mutual identity and resource policy; default deny | Cross-site negative connectivity test |
| Resource exhaustion | Quotas, queue limits, watchdog, admission and backpressure | Disk/CPU/GPU saturation test |

## 10. Standards and references

- NIST SP 800-207, Zero Trust Architecture: https://csrc.nist.gov/pubs/sp/800/207/final
- NIST SP 1800-35, Implementing a Zero Trust Architecture: https://pages.nist.gov/zero-trust-architecture/
- NIST IR 8320, Hardware-Enabled Security: https://csrc.nist.gov/pubs/ir/8320/final
- ISO/IEC 42001:2023, AI Management Systems: https://www.iso.org/standard/42001
- ISO/IEC 23894:2023, AI Risk Management: https://www.iso.org/standard/77304.html

These are design references. They do not prove that the KAFIL Edge architecture is certified or compliant.
