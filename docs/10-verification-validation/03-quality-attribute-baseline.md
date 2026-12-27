# Quality Attribute and Service Objective Baseline

- Document ID: `KAFIL-ARCH-QA-0001`
- Version: 0.1.0
- Status: Target inventory and measurement framework; no target accepted as measured fact

## 1. Quality attribute scenario template

Every quality attribute must specify:
- stimulus and initiating actor;
- operating environment and load profile;
- system element under evaluation;
- response and degradation behavior;
- metric, measurement window and percentile;
- acceptance threshold and error budget;
- test environment and evidence source;
- status: stated target, unverified claim or validated measurement.

## 2. Source performance and availability figures

The following are source claims or targets, not verified production telemetry.

| Attribute | Source values | Status | Engineering treatment |
|---|---|---|---|
| Availability | 99.9% SLA; 99.95% SLO; 99.99% critical tier | UNVERIFIED_SOURCE_TARGETS | Select per service tier and measurement window |
| Latency | p50 <50ms; p95 <200ms; p99 <500ms; other source claims p95 <500ms | CONFLICT / UNVERIFIED | Separate interactive API, event processing, batch and simulation latency |
| Throughput | 10k req/s; 25k burst; Kafka 1m msg/s | UNVERIFIED_CLAIMS | Build mixed workload model and conduct capacity tests |
| Error rate | <0.1% | UNVERIFIED_TARGET | Define which errors count and denominator |
| Decision-support cycle | <5 minutes | UNVERIFIED_TARGET | Define user journey, evidence completeness and human review time separately |
| Alerts | <60s in source | UNVERIFIED_TARGET | Measure source-event-to-owner notification and acknowledgement separately |
| Recovery | RTO 15m, RPO 1h in one source | UNVERIFIED_TARGET | Establish per service/data class and validate with restore/failover tests |
| Graph scale | 10^7 nodes / 10^8 edges in source | UNVERIFIED_CLAIM | Define data shape, query profile, hardware and freshness |
| Model error | MAPE <20% in source | UNVERIFIED_TARGET | Define target variable, horizon, holdout periods and baseline |
| Audit coverage | 100% of security/decision events in source | STATED_CONTROL_TARGET | Define event taxonomy and evidence reconciliation |

## 3. Availability arithmetic correction

For a 30-day measurement month (43,200 minutes):
- 99.9% availability allows 43.2 minutes of downtime.
- 99.95% availability allows 21.6 minutes of downtime.
- 99.99% availability allows 4.32 minutes of downtime.

A legacy value of approximately 13 minutes for 99.95% is mathematically inconsistent. See OPEN-009.

Availability is not the same as reliability, resilience, or data durability. Exclusions, planned maintenance, dependency failures, partial outages and SLI measurement points must be defined.

## 4. Error budget

If a 99.95% monthly objective is eventually accepted, its nominal 30-day error budget is 0.05% of the window, or 21.6 minutes. This is a calculation example, not an accepted SLO.

## 5. Required latency classes

| Class | Example operation | Measurement |
|---|---|---|
| Interactive | User interface and bounded read APIs | p50 / p95 / p99 at API edge |
| Synchronous control | Policy, approval and workflow state validation | p50 / p95 / p99 plus error rate |
| Event processing | Publish-to-consumer completion | end-to-end event age and processing lag |
| Near-real-time analytics | Bounded analytical product generation | time-to-result and freshness |
| Batch / simulation | Ingestion, calibration and simulation jobs | queue time, run time, throughput, completion rate |

Do not combine a simulation wall-clock duration with API latency into one platform-wide p95.

## 6. Reliability patterns

Candidate engineering controls:
- idempotent handlers and bounded retries;
- timeouts and circuit breakers;
- bulkheads and workload isolation;
- queue backpressure and dead-letter handling;
- health-based traffic management;
- graceful degradation for non-critical dependencies;
- fail-closed behavior for protected state transitions if identity or policy is unavailable;
- tested backup and recovery;
- controlled release and rollback.

Numerical retry thresholds and timeout values must be derived per operation and tested.

## 7. Capacity and performance test protocol

Each load test must record:
- hardware model and node count;
- cluster/runtime/DB/broker versions;
- dataset size and sensitivity class;
- request mix, concurrency, arrival distribution and duration;
- cache state and warm-up period;
- p50/p95/p99 latency, throughput, errors and saturation;
- CPU, memory, disk, network and GPU utilization;
- queue lag, database replication lag and storage IOPS;
- test script revision and commit SHA.

Use synthetic or explicitly approved datasets. A test result is valid only for the stated environment and workload.

## 8. Service-level objective template

Each candidate service must define:
- availability SLI and dependency policy;
- API and event latency;
- correctness and data-quality SLI;
- freshness and processing lag;
- durability and recovery objective;
- security/audit completeness;
- saturation and capacity limits;
- owner, escalation and measurement dashboard.

No service-specific SLO is accepted until the owner and workload are agreed.
