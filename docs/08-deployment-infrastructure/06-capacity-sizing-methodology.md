# Capacity Sizing and Workload Modeling Methodology

- Document ID: `KAFIL-ARCH-CAP-0001`
- Version: 0.1.0
- Status: Methodology baseline; all numeric capacity values TBD pending workload evidence

## 1. Why module counts do not size infrastructure

The 69 functional modules and 26 candidate service families are not a capacity model. Sizing requires request rates, concurrency, event volume, data growth, retention, analytical job profiles, model sizes, recovery objectives and peak/seasonal patterns.

Source claims such as 10k requests/s, 25k burst, 1m events/s, graph scale and p95 latency remain unverified until workload and hardware are defined.

## 2. Workload inventory

For each service or workload, capture:
- transaction / request types and mix;
- average and peak arrival rate;
- concurrency and burst duration;
- CPU seconds and memory working set per request/job;
- payload sizes and serialization overhead;
- event publish/consume rate and backlog tolerance;
- read/write ratio and consistency requirements;
- storage growth, index amplification and retention;
- cacheability and data freshness;
- GPU model type, model size, batch size and concurrency;
- availability tier, RPO/RTO and maintenance windows.

## 3. CPU sizing model

For workload class (i):
- (lambda_i): peak arrival rate in requests or jobs per second;
- (c_i): average CPU-seconds consumed per request/job;
- (u_t): target sustained CPU utilization, expressed as a fraction below 1;
- (g): approved growth/headroom multiplier.

Approximate required CPU cores:

`CPU_cores ≥ (Σ(λ_i × c_i) / u_t) × g`

This is a first-order estimate. Validate using measured CPU profiles, queuing behavior, burst patterns, garbage collection, sidecars and system overhead.

## 4. Memory sizing model

Estimate:
- steady-state application RSS per replica;
- in-flight request/job working set;
- cache and connection-pool memory;
- runtime / OS / sidecar overhead;
- graph and search index working set;
- model weights, activation/batch memory and accelerator staging buffers.

For each pool, sum the maximum supported concurrent resident working sets, add platform overhead, then apply an explicitly approved safety/headroom factor. Do not equate JVM/container heap to total RSS.

## 5. Storage sizing model

For each data class:
- `ingest_GB_per_day`
- `retention_days`
- `replication_factor`
- `index_overhead_factor`
- `compression_ratio`
- `backup_copy_factor`
- `growth_factor`

A planning estimate is:

`Primary capacity ≈ daily ingest × retention × replication × index/compression adjustment`

`Protected capacity ≈ primary capacity + backup/archive copies + recovery working space`

Calculate separately for:
- relational databases and WAL;
- graph and temporal stores;
- search/vector indexes;
- object/evidence storage;
- event logs and replay retention;
- logs, metrics and traces;
- model artifacts and datasets;
- backup, immutable and offline archive.

Deduplication and compression must be measured, not assumed. Retention and deletion must follow the approved data-class schedule.

## 6. Network sizing model

For each data flow:
- message/request rate;
- average and p95/p99 payload size;
- protocol and framing overhead;
- replication / fan-out multiplier;
- encryption and compression impact;
- burst duration and queueing tolerance.

Estimate link load from the sum of peak rates × payload size × overhead, then validate with observed traffic, replication and failover tests. Size north-south and east-west traffic separately.

## 7. GPU and accelerator sizing

For each approved workload:
- model architecture, precision and parameter size;
- weights and KV-cache footprint;
- target batch and concurrency;
- input/output token or tensor rate;
- latency and throughput objective;
- memory fragmentation and model loading;
- multi-model sharing and isolation;
- training vs inference duty cycle.

GPU selection requires representative model benchmarks on the intended driver/runtime stack. A generic “H100” or accelerator reference in source material is not a hardware decision.

## 8. N+1 and failure capacity

For each critical pool, demonstrate that the remaining healthy nodes can carry the declared critical workload after the largest defined failure event. Define:
- failure unit (process, node, rack, storage device, network path or site);
- surviving capacity;
- degraded-service policy;
- queue/backlog limits;
- recovery and rebalancing time;
- data durability and consistency.

Do not claim N+1 until this has been tested or quantitatively analyzed for the actual topology.

## 9. Load-test model

Test representative scenarios:
- normal daily mix;
- expected peak;
- burst and burst recovery;
- read-heavy and write-heavy;
- analytical batch overlap;
- event backlog and replay;
- degraded dependency;
- node loss and data failover;
- cold cache / warm cache;
- GPU saturation and model reload.

Record environment, hardware, versions, input dataset, workload generator, result percentiles, errors, resource saturation and test commit.

## 10. Required sizing deliverables

Before procurement or node counts are baselined, produce:
1. Workload model workbook / CSV.
2. Data growth and retention model.
3. Service dependency and failure-domain map.
4. CPU/memory/GPU/storage/network calculations.
5. N+1 and DR capacity evidence.
6. Benchmarks and performance test report.
7. Bill of materials alternatives and 3-year TCO.
8. Signed capacity assumption register.

## 11. Open parameters

All numeric values remain TBD: node count, CPU, memory, GPU models/count, network bandwidth, IOPS, usable storage, replication factor, retention, utilization target, growth factor and concurrency.
