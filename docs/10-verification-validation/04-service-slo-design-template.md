# Service-Level Objective Design Template

- Document ID: `KAFIL-ARCH-SLO-0001`
- Version: 0.1.0
- Status: Template and register created; all service objectives remain TBD

## 1. SLI / SLO / SLA separation

- **SLI**: an observed measurement with a precise numerator, denominator, population and measurement window.
- **SLO**: an internal objective agreed by the service owner and reliability stakeholders.
- **SLA**: an external commitment with contractual scope, exclusions, remedies and measurement rules.

A target in a legacy source document is not automatically an SLO or an SLA.

## 2. Required service profile

Every one of the 26 candidate services has a row in `traceability/service-slo-register.csv`. Complete it only after service boundary and owner approval.

Required profile fields:
- owner and criticality tier;
- workload / traffic profile and dependencies;
- availability numerator, denominator and measurement window;
- latency definition and percentile (interactive APIs, event handling and batch jobs are separate);
- error / correctness rate and exclusions;
- data freshness and event lag objective;
- durability, RTO and RPO;
- error budget and freeze policy;
- dependency attribution and maintenance exclusions;
- dashboard and alert references;
- benchmark, recovery and contract test evidence;
- approval authority and effective date.

A JSON contract is defined in `interfaces/json-schema/service-slo-profile.schema.json`.

## 3. SLI definitions

### Availability
Define a successful eligible request or completed user journey. Exclude only documented and approved cases. Measure from the user or consumer boundary, not just process health.

### Latency
Use operation-specific histograms and percentiles. Do not mix API request latency with event completion age, simulation runtime or human review duration.

### Event freshness
Measure event occurrence/availability time to successful consumer processing. Report backlog depth and oldest-message age separately.

### Data correctness
Measure schema validation, invariant violations, reconciliation differences and lineage completeness. A fast incorrect response is not a successful service outcome.

### Recovery
Measure service restoration and data recovery separately. RTO is elapsed recovery time; RPO is the maximum accepted data-loss interval.

## 4. Tiering proposal

| Tier | Proposed meaning | Typical consequence |
|---|---|---|
| Tier 0 | Identity, policy, control-plane or audit-critical dependency | Fail-closed protection and independently reviewed recovery |
| Tier 1 | Critical workflow and authoritative decision/record services | Strong availability, durability and recovery obligations |
| Tier 2 | Core analytical / integration services | Graceful degradation and controlled backlog |
| Tier 3 | Non-critical batch, reporting or experimental workloads | Queueing and delayed completion may be acceptable |
| Unassigned | Candidate boundary not yet assessed | No SLO assigned |

The mapping of individual KAFIL services to tiers is TBD.

## 5. Error budget policy

Only after an SLO is accepted:
- calculate the error budget from the exact measurement window;
- define alert burn-rate windows and thresholds;
- specify deployment freeze conditions;
- distinguish service-caused failures from external dependencies without hiding end-user impact;
- document approved maintenance and exceptional exclusions;
- link corrective actions to the service owner.

Do not copy a platform-wide 99.95% target to all services.

## 6. Review and approval

Service owner drafts the profile; SRE/platform reliability reviews measurement correctness; data owner reviews data freshness and correctness; security/governance reviews critical controls; the accountable authority approves any external SLA.

## 7. Current state

All 26 rows are `NOT_MEASURED` and `NOT_APPROVED`. Legacy numerical targets remain unverified source claims.
