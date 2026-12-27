# KAFIL Edge Hardware Platform Reference Architecture

- Document ID: `KAFIL-ARCH-EDGE-HW-0001`
- Version: 0.1.0
- Status: Hardware architecture reference; no vendor or bill of materials selected

## 1. Hardware design objectives

The Edge hardware platform must support secure boot, device identity, local data protection, bounded processing, optional accelerator inference, stable time, monitored storage and recoverable operation under intermittent connectivity.

Hardware is selected by site workload and security profile. The existence of a 69-module platform does not imply a hardware requirement for every module at every Edge site.

## 2. Hardware building blocks

| Building block | Required design concern | Selection / verification criteria |
|---|---|---|
| CPU platform | General-purpose processing and runtime compatibility | ISA, core count, virtualization, performance/watt, support lifecycle |
| Memory | Runtime, cache and model working set | Capacity, ECC where available, memory bandwidth, expansion |
| GPU / NPU (optional) | Approved model inference acceleration | Runtime/operator support, device memory, driver lifecycle, thermal limits, isolation |
| Root of Trust | Device identity and platform integrity | TPM 2.0 / secure element or equivalent, key protection, provisioning and revocation |
| Firmware / boot | Boot chain and firmware integrity | Secure boot, signed firmware, measured boot / attestation support |
| Storage | Local source, models, cache and sync queue | NVMe/SATA class, endurance, encryption, power-loss protection, redundancy/recovery |
| Network interfaces | Source ingress, central sync and management | Segmentation support, interface redundancy where needed, bandwidth/latency measurement |
| Power | Continuity and safe shutdown | Redundant supply where justified, UPS and power-failure response |
| Thermal / enclosure | Environmental and physical security | Temperature/humidity operating range, airflow, tamper access, dust/ingress requirements |
| Out-of-band management | Hardware lifecycle administration | Separate management network, MFA, audit and disablement controls |
| Time source | Certificate, policy and model validity | Trusted source, drift measurement, holdover behaviour and failure alert |
| Physical asset | Site protection and serviceability | Asset ID, access logging, mounting, replacement and secure disposal |

## 3. Hardware profile classes

### EDGE-GW
Gateway-first node. Prioritize secure identity, reliable storage and network interfaces. No accelerator assumed.

### EDGE-CPU
Local normalization, aggregate feature processing and CPU inference. Size from measured throughput, concurrency and offline queue.

### EDGE-AI
Optional GPU/NPU for approved inference. Requires compatibility evidence, thermal/power test, driver support, artifact isolation and model-specific benchmark.

### EDGE-HA
Multiple compute/storage/network components with tested node failure and rejoin behaviour. HA is defined for a named failure unit, not assumed from the presence of multiple machines.

### EDGE-DISCONNECTED
Designed for prolonged loss of central connectivity within a bounded policy/model lease. Requires trusted time/holdover, local encrypted queue, signed update bundles and explicit local recovery.

## 4. Hardware trust requirements

- Root-of-trust capability is inventoried and tied to the Node ID.
- Secure boot chain is measured or otherwise verifiably controlled.
- Firmware updates are signed and approved.
- Device private keys are non-exportable where hardware permits.
- Storage encryption keys are protected and can be revoked/rotated through a documented lifecycle.
- Debug/JTAG/serial/BIOS management access is disabled or restricted under an approved maintenance profile.
- Hardware inventory, firmware baseline and attestation evidence are retained.

A hardware platform that cannot produce the required trust evidence may be restricted to a less sensitive site profile or rejected. Software self-report is not a substitute for hardware-backed evidence where the threat model requires it.

## 5. Accelerator governance

GPU/NPU selection is model-specific:
- model graph/operator compatibility;
- precision/quantization support;
- memory footprint under worst supported batch/concurrency;
- thermal throttling and sustained duty cycle;
- multi-workload isolation;
- signed driver/runtime lifecycle;
- failure/restart/reload behaviour;
- power and cooling;
- measured p50/p95/p99 latency and throughput.

No accelerator model or count is selected until approved model workload and hardware benchmark evidence exists.

## 6. Hardware lifecycle

`SELECT → QUALIFY → PROCURE → INVENTORY → SECURE PROVISION → ENROLL → ATTEST → OPERATE → PATCH / REPAIR → RE-ATTEST → RETIRE → SECURE ERASE / DISPOSE`

Each lifecycle transition has an owner and evidence record. Replacement nodes receive new identity; old identity is revoked and not copied.

## 7. Sizing and procurement evidence

The site qualification package must contain:
- bill of materials candidate(s);
- support lifecycle and firmware source;
- measured CPU/memory/storage/network profile;
- accelerator benchmark where applicable;
- storage endurance and recovery report;
- power/thermal/environment report;
- security and hardware trust assessment;
- spares, repair and replacement plan;
- total cost of ownership and exit/migration options.

No numerical hardware specification is accepted in this baseline.
