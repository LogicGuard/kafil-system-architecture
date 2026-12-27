# KAFIL System Definition — Federated Edge Site Execution

- Document ID: `KAFIL-SYSDEF-EDG-002`
- System ID: `KAFIL-SYS-EDG-002`
- Version: `0.1.0`
- Status: **PROPOSED SYSTEM DEFINITION — TECHNOLOGY NOT SELECTED**
- Parent: KAFIL Federated Edge Subsystem
- Central counterpart: `KAFIL-SYS-EDG-001` Central Edge Fleet & Release Management
- Technology architecture: `16-edge-technology-architecture.md`

## 1. Mission

Provide an organization-controlled local execution environment for only those source-processing, minimization, aggregate-feature, advisory-inference, secure-buffering and synchronization workloads that have been centrally approved for the exact site and node.

This system is not a separate command platform and does not own central policy, identity authority, model approval, domain records or consequential decisions.

## 2. Boundary and responsibilities

### In scope
- site and node identity consumption and posture reporting;
- verification of signed site configuration, policy, workload and model packages;
- approved local source ingress;
- schema/integrity validation, data minimization and allow-listed aggregate processing;
- centrally approved local model inference;
- encrypted local data store, event buffer and telemetry buffer;
- bounded store-and-forward synchronization;
- signed update, safe rollback, quarantine and rejoin;
- local read-only operational/status projection.

### Out of scope
- local policy authoring, policy broadening or lease extension;
- local model evaluation approval, promotion or signing;
- independent human decision approval;
- direct write access to central domain databases;
- raw-data export by default;
- unapproved source discovery, person-level surveillance, targeting or personal risk scoring;
- cyber intrusion, external control or autonomous consequential action.

## 3. Logical component allocation

The existing logical components EDGE-C01…EDGE-C14 are retained. The companion technology mapping `system-catalog/edge-component-technology-mapping.csv` maps each logical role to candidate technology layers while keeping all product/technology decisions unselected.

| Component | Primary function | Technology plane |
|---|---|---|
| EDGE-C01 Node Identity Agent | Consume node/workload identity and certificate status | Hardware trust / identity |
| EDGE-C02 Attestation Agent | Collect measured posture evidence for central assessment | Hardware trust / attestation |
| EDGE-C03 Approved Workload Runtime | Execute signed workloads under resource and capability restrictions | Host OS / runtime |
| EDGE-C04 Local Data Gateway | Receive approved source/system data | Workload / network |
| EDGE-C05 Data Minimization & Quality | Validate and minimize permitted data | Workload / local data |
| EDGE-C06 Local Event Buffer | Persist bounded exportable event batches | Local data plane |
| EDGE-C07 Local Feature Processor | Compute approved aggregate features | Workload / compute |
| EDGE-C08 Edge Model Runtime | Execute only approved model versions | AI runtime |
| EDGE-C09 Edge Policy Enforcement Agent | Enforce cached signed scope and expiry | Trust / policy |
| EDGE-C10 Sync Agent | Deliver signed manifests and permitted payload batches | Network / federation |
| EDGE-C11 Observability Agent | Buffer minimized logs, metrics, traces and audit references | Operations |
| EDGE-C12 Update / Recovery Agent | Verify, stage, activate and roll back signed packages | Supply chain / lifecycle |
| EDGE-C13 Local Workspace Adapter | Show read-only local health and approved outputs | Local presentation |
| EDGE-C14 Secure Local Store | Protect local persistent data and key handles | Hardware / storage |

## 4. Site profiles and deployment realization

Site archetypes are EDGE-GW, EDGE-CPU, EDGE-AI, EDGE-HA and EDGE-DISCONNECTED. No profile is qualified. The technology allocation matrix states candidate OS/runtime/storage/inference patterns per profile. No node count, CPU, RAM, accelerator, storage, link, bandwidth, retention or outage duration is accepted by this document.

## 5. Data and synchronization authority

- Central KAFIL owns global identifiers and authoritative domain records.
- Edge local identifiers use node/site namespace and monotonic local sequence; central correlation IDs and exact identity allocation require contract approval.
- Local data is classified into local-only raw, local derived, exportable aggregate, telemetry, control metadata and quarantined.
- Export requires a valid policy, purpose, source, destination, class, lease and schema.
- The sync protocol distinguishes manifest received, payload durable, integrity verified, policy accepted and domain applied. A network acknowledgement is not proof of business acceptance.
- At-least-once transfer is assumed for the candidate pattern; duplicate suppression and idempotent business effects are mandatory.

## 6. Trust, operating modes and failure behaviour

The device must pass enrollment, secure boot/measured posture assessment where required, identity check, signed baseline application and policy/model verification before READY.

Operational states include ACTIVE, DEGRADED, DISCONNECTED, HOLD, QUARANTINED, REJOIN_PENDING and RETIRED. Offline operation does not extend authority. Unknown or expired policy/model validity, uncertain clock, failed identity, storage exhaustion or integrity error must produce HOLD or a pre-approved safe degraded state.

## 7. Requirements, interfaces and verification

The 16 Edge-derived requirements and 30 Edge verification cases remain separately registered. The 30 existing Edge test cases are all NOT_RUN. The new technology architecture adds technology-selection and site-qualification gates; it does not mark any verification as passed.

## 8. Technology and implementation status

- logical Edge components: proposed;
- technology partitioning: proposed;
- hardware/firmware and Root-of-Trust products: not selected;
- host OS and runtime: not selected;
- persistent local store/broker: not selected;
- AI runtime/accelerator: not selected;
- network routes, protocols, ports and devices: not selected;
- site profiles, capacity, node count and offline lease duration: TBD;
- system implementation and site qualification: not established.

