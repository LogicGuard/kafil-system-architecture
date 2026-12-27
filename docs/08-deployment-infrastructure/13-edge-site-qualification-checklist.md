# KAFIL Edge Site Qualification and Acceptance Checklist

- Document ID: `KAFIL-EDGE-SITE-QUAL-0001`
- Version: 0.1.0
- Status: Proposed site acceptance control; no site qualified

## 1. Site identity and ownership

- [ ] Site ID is unique and registered.
- [ ] Site purpose, intended users and system boundary are documented.
- [ ] Site Owner and operational contact are assigned.
- [ ] Data Owner / Steward for every local data product is assigned.
- [ ] Security, Privacy/Legal and Edge Platform contacts are assigned.
- [ ] Support hours, incident route and maintenance owner are documented.
- [ ] Site profile is classified as EDGE-GW, EDGE-CPU, EDGE-AI, EDGE-HA or EDGE-DISCONNECTED.

**Evidence:** approved site profile, owner register, site architecture view.

## 2. Data scope and legal/purpose controls

- [ ] Every local source is individually identified and authorized.
- [ ] Source purpose and legal/contract basis are documented.
- [ ] Data classes and permitted local processing are defined.
- [ ] Raw, derived, exportable and quarantined data are distinguished.
- [ ] Personal data / sensitive data is minimized and restricted by approved policy.
- [ ] Edge output classes and destination allow-list are defined.
- [ ] Retention, deletion, backup and legal-hold policy are approved.
- [ ] No person-level surveillance, targeting or personal risk-scoring pipeline exists in the site profile.

**Evidence:** source authorization register, data-flow diagram, privacy assessment, retention/transfer policy.

## 3. Hardware platform trust

- [ ] Hardware asset IDs and serial references are inventoried.
- [ ] CPU architecture and instruction-set compatibility are known.
- [ ] Memory capacity and ECC capability are documented where available.
- [ ] Accelerator model/runtime compatibility is tested if GPU/NPU is present.
- [ ] Boot firmware and firmware update source are controlled.
- [ ] Secure boot is enabled where supported.
- [ ] TPM / secure element / hardware root of trust is assessed.
- [ ] Device keys are protected and not stored as exportable plaintext secrets.
- [ ] Local storage encryption and key lifecycle are tested.
- [ ] Storage endurance, redundancy and recovery procedure are assessed.
- [ ] Power, cooling, rack/space, environmental and physical access constraints are documented.
- [ ] Out-of-band management interfaces are isolated and access-controlled.
- [ ] Hardware lifecycle, warranty, patch and spare/replacement strategy is approved.

**Evidence:** hardware inventory, firmware baseline, attestation report, storage/security test, physical security review.

## 4. Network and trust zones

- [ ] Edge management plane is separated from local workload/data plane.
- [ ] Site gateway and local data sources are segmented.
- [ ] Central synchronization uses mutual authentication and encrypted transport.
- [ ] No direct database access from Edge to central domain write stores is allowed.
- [ ] Site-to-site access is denied by default.
- [ ] Egress destinations and protocols are allow-listed.
- [ ] DNS, PKI, trusted time and certificate renewal dependencies are documented.
- [ ] Quarantine mode blocks normal data export and workload activation.
- [ ] Recovery / maintenance path is separately secured and audited.

**Evidence:** network diagram, firewall/ACL review, negative connectivity tests, identity configuration.

## 5. Software and workload qualification

- [ ] OS, firmware, container runtime and kernel versions are pinned.
- [ ] Workload images have digest, signature and SBOM.
- [ ] Deployment manifest binds service/model, site, node profile and policy.
- [ ] CPU/RAM/GPU/NPU requests and limits are measured.
- [ ] Model input/output schemas are compatible.
- [ ] Model card, intended/prohibited use and evaluation evidence are approved.
- [ ] Policy bundle is signed, scoped to this site/node and time-bounded.
- [ ] Update and rollback artifacts are both available and verified.
- [ ] Local runtime can abstain when input/model/policy validity is uncertain.

**Evidence:** signed deployment manifest, SBOM, model card, compatibility matrix, smoke test and rollback report.

## 6. Offline and synchronization qualification

- [ ] Maximum approved outage duration is defined.
- [ ] Queue size and local retention are calculated from measured workload.
- [ ] Queue encryption, TTL and quota behaviour are tested.
- [ ] Expired policy/model behaviour is tested.
- [ ] Clock drift and time-source-loss behaviour are tested.
- [ ] Duplicate, replay, out-of-order and missing sequence tests pass.
- [ ] Durable receipt and domain-acceptance states are separate.
- [ ] Reconnection requires authentication, attestation, policy refresh and reconciliation.
- [ ] Conflict handling is owned by the authoritative domain context.
- [ ] No silent last-write-wins or unapproved data export exists.

**Evidence:** EDGE-VV-007/008/018/019/020/021/029, sync logs, queue capacity report.

## 7. Operational readiness

- [ ] Fleet registry record exists.
- [ ] Node lifecycle and attestation monitoring are operational.
- [ ] Health, resource, storage, policy/model age and sync metrics are visible.
- [ ] Service owner, site owner and on-call escalation are assigned.
- [ ] Runbooks for node failure, policy expiry, model failure, sync backlog and compromise exist.
- [ ] Incident response and quarantine procedure has been rehearsed.
- [ ] Backup/restore and re-image/re-enrollment are tested.
- [ ] Decommission and secure erase process is approved.

**Evidence:** runbook review, monitoring dashboard, incident exercise and restore/re-enrollment test.

## 8. Verification and acceptance

Required test set:
- identity / attestation / mTLS;
- signed policy scope / expiry;
- model digest / approval / compatibility / rollback;
- data authorization / minimization / encryption;
- store-and-forward / replay / sequence / receipt;
- clock validity / offline / rejoin;
- quarantine / egress block;
- advisory inference and human-authority boundary;
- deletion / legal hold;
- resource saturation / outage-duration / recovery.

Acceptance:
- no unresolved critical trust, privacy, safety or data-integrity anomaly;
- all required tests have signed evidence and reviewer;
- all residual risks have an accountable acceptance authority and expiry;
- the site profile is approved and version-controlled;
- the site is marked ACTIVE only by the central Fleet / Governance process.

## 9. Site acceptance decision

- Site ID:
- Site profile:
- Hardware baseline revision:
- Software baseline revision:
- Policy bundle reference:
- Model release set:
- V&V report reference:
- Residual risk register:
- Site Owner approval:
- Security approval:
- Data/Privacy approval:
- Edge Platform approval:
- System Owner acceptance:
- Effective date / review date:
