# KAFIL Alerting, On-Call and Service Ownership

- Document ID: `KAFIL-ARCH-OPS-0003`
- Version: 0.1.0
- Status: Proposed operating policy framework

## 1. Ownership hierarchy

Every alert must resolve to one accountable service owner and one currently assigned response owner. Routing is based on service ownership and incident domain, not only on technical source.

| Role | Responsibility | Authority boundary |
|---|---|---|
| Primary on-call | Acknowledge, triage and coordinate first response | May perform pre-authorized reversible diagnostics |
| Secondary on-call | Backup coverage and independent review | May assume coordination when primary unavailable |
| Service owner | Accountable for service health, remediation and recovery acceptance | Approves service-specific changes under change policy |
| Incident coordinator | Maintains incident record, timeline, status and cross-team coordination | Does not replace domain approval authority |
| Security lead | Leads security incident assessment, evidence handling and security governance | Actions limited to authorized defensive scope |
| Escalation manager | Resolves priority conflicts, resource needs and executive notification | Escalation authority defined by governance policy |
| Decision authority | Approves high-impact or cross-domain business decisions | Human approval; scope bound by delegated authority |
| Auditor / observer | Reviews records and control compliance | Read-only access unless separately authorized |

## 2. Alert source domains

- Infrastructure and node health
- Service/API health and dependency availability
- Event backlog and processing lag
- Data quality and freshness
- Data integrity and lineage
- Security telemetry and privileged access
- Model serving, drift and evaluation
- Backup, restore and recovery
- Governance, policy and privacy exceptions
- User-reported service impact

## 3. Alert lifecycle

`RAISED → TRIAGED → ACKNOWLEDGED → ACTIVE → RESOLVED → CLOSED`

Alternative branches:
- `TRIAGED → DISMISSED` with duplicate/false-positive rationale and reviewer.
- `RAISED → RESOLVED` for automatically cleared non-critical service conditions, with resolution evidence.
- `ACTIVE → INCIDENT_DECLARED` when impact and incident criteria are met.

Every lifecycle transition records actor, timestamp, policy result, owner, evidence and correlation ID.

## 4. Routing and escalation

Routing sequence:
1. Alert manager groups and deduplicates related signals.
2. Resolve service and dependency owner from service catalogue.
3. Assign primary on-call and backup.
4. Confirm acknowledgement and impact assessment.
5. Escalate to service owner, security lead or incident coordinator according to domain.
6. Notify accountable decision authority when impact crosses approved threshold.
7. Record closure and post-incident review requirement.

Escalation is for service incidents, safety, privacy, compliance and governance. Coercive or punitive escalation ladders from source material are not implemented.

## 5. Response objectives and timers

Source material lists SEV-1 <15m, SEV-2 <1h, SEV-3 <4h and SEV-4 <24h; the alert source also mentions five-minute triage, 15-minute no-ack escalation and 60-minute unresolved escalation. These are source assertions only.

They must not be configured as production timers until:
- severity definitions and time origin are approved;
- coverage hours and holiday policy are defined;
- ownership and notification dependencies are tested;
- timer pause/resume and duplicate behavior are defined;
- availability and acknowledgement telemetry are measured;
- legal, contractual and service-tier obligations are reconciled.

No acknowledgement timer may automatically authorize a consequential remediation action.

## 6. On-call coverage

The source proposes three tiers (primary, secondary, escalation manager), 12-hour shifts, weekly rotation and 24/7 coverage. These are staffing assumptions, not an approved workforce policy.

Before implementation define:
- service criticality and coverage window;
- minimum staffing and backup depth;
- shift length, handover overlap and fatigue controls;
- paging routes and notification fallbacks;
- skill/clearance requirements;
- access elevation and just-in-time privilege;
- compensation and labor-law compliance;
- incident handover record and post-shift review.

## 7. Handover record

Minimum fields:
- outgoing/incoming responders;
- active incidents and alerts;
- affected services and dependencies;
- latest status and timeline;
- outstanding approvals and risks;
- recent changes/releases;
- evidence and dashboards;
- next actions, owners and deadlines;
- access/privilege expiry and break-glass state.

## 8. SLO and error-budget boundaries

- Acknowledgement time is not resolution time.
- Alert detection latency is not incident declaration latency.
- Incident response time is not service restoration time.
- Service availability is not the same as event freshness or data correctness.
- Critical end-to-end workflows require their own SLIs and user-journey objectives.
- Error-budget policy must define measurement window, dependency attribution, maintenance exclusions and freeze conditions.

SLO values remain unapproved until workload characterization and baseline measurements exist.
