# KAFIL Edge Capacity, Sizing and Site Qualification Method

- Document ID: `KAFIL-ARCH-EDGE-0006`
- Version: 0.1.0
- Status: Methodology; numerical sizing pending representative workload and hardware tests

## 1. Site qualification inputs

For every Edge site record:
- site purpose, owner and physical environment;
- data-source count and source data classes;
- daily and peak data volume;
- local processing and inference tasks;
- expected connectivity, latency, outage distribution and bandwidth;
- offline operating duration and lease constraints;
- retention and legal-hold requirements;
- local user count and access roles;
- security/physical threat profile;
- recovery requirement and available support;
- temperature, power, rack, space and environmental constraints.

## 2. Workload classification

| Class | Description | Resource dimension |
|---|---|---|
| EDGE-INGEST | Gateway, parsing, integrity and normalization | Network, CPU and I/O |
| EDGE-STORE | Encrypted local store, evidence references and queue | Storage capacity, IOPS and endurance |
| EDGE-FEATURE | Aggregate feature extraction | CPU, memory and data-read rate |
| EDGE-INFER-CPU | CPU inference | CPU, memory and latency |
| EDGE-INFER-GPU | GPU/NPU inference | Accelerator memory, compute, driver/runtime |
| EDGE-SYNC | Upload, retry, verification and reconciliation | Network, CPU and storage I/O |
| EDGE-OBS | Logs, metrics, traces and audit buffering | Storage, CPU and network |

## 3. CPU model

For workload (i):
- `lambda_i`: peak requests/jobs per second;
- `cpu_seconds_i`: measured CPU seconds per request/job;
- `utilization_target`: approved sustained target below 1;
- `headroom`: approved growth / failure multiplier.

`CPU_cores >= (Σ(lambda_i × cpu_seconds_i) / utilization_target) × headroom`

Include OS, security, telemetry, runtime, local broker and compression overhead. Measure on representative hardware.

## 4. Memory model

`RAM_total >= OS_and_runtime + peak_concurrent_working_sets + local_cache + model_weights + inference_activations + broker_buffers + safety_headroom`

Measure resident memory, not only model parameter count or container limit. For GPU/NPU inference, calculate device memory separately, including weights, activations, KV/cache where relevant and batch concurrency.

## 5. Storage / offline queue model

For payload class (j):
- daily input bytes;
- retained local days;
- expected outage duration;
- peak backlog multiplier;
- replication / local redundancy factor;
- index/metadata overhead;
- reserve free-space fraction.

`QueueStorage >= daily_exportable_bytes × max_offline_days × peak_backlog_factor × metadata_overhead`

`LocalStorage >= raw_local_retention + derived_product_retention + model_artifacts + rollback_artifacts + logs/audit + queue_storage + recovery_reserve`

Calculate raw, derived, exportable, telemetry and model artefacts separately. Apply deletion and legal-hold rules to all local copies and caches.

## 6. Network model

Estimate:
`Bandwidth_required >= Σ(payload_rate × payload_size × protocol_overhead × replication/fanout)`

Calculate upload and download separately:
- data source ingress;
- policy/model/update distribution;
- telemetry and health reports;
- batch synchronization;
- recovery and re-enrollment traffic.

Reserve capacity for critical security/quarantine communications ahead of bulk synchronization.

## 7. Accelerator selection

Do not choose a GPU/NPU by model name alone. Benchmark:
- actual approved model and precision;
- runtime/operator compatibility;
- batch size and concurrent requests;
- peak memory and thermal throttling;
- p50/p95/p99 inference latency;
- throughput under simultaneous ingestion/telemetry load;
- power and cooling;
- driver and security update lifecycle;
- device recovery after crash or power interruption.

## 8. Failure and offline sizing

Each Edge profile defines:
- maximum permitted offline duration;
- queue capacity for that duration;
- rate limiting/backpressure behavior;
- model/policy lease validity;
- local storage and memory reserve;
- behavior when no local capacity remains;
- recovery/replay throughput and time.

A node is not considered disconnected-capable until the longest approved outage scenario has been exercised with representative data volumes.

## 9. Site sizing deliverables

- Site qualification sheet.
- Workload inventory and measured profile.
- Hardware/software compatibility matrix.
- CPU/RAM/GPU/NPU sizing calculations.
- Local storage and offline queue calculation.
- Network/bandwidth and sync backlog calculation.
- Power/thermal and physical security assessment.
- Failure-domain and recovery assessment.
- 3-year lifecycle/support/TCO model.
- Site acceptance and V&V report.

## 10. No numerical assumptions

Node count, offline hours, bandwidth, retention, CPU, RAM, GPU/NPU, IOPS and storage are TBD. They require site inputs and measured workload evidence.
