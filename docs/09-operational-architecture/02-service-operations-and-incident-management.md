# KAFIL Service Operations and Incident Management

- Document ID: `KAFIL-ARCH-OPS-0002`
- Version: 0.1.0
- Status: Derived operating model; role assignments and service SLOs pending approval

## 1. Operating model

KAFIL operations are organized around service ownership, accountable workflow ownership, security governance, and user-facing service reliability. A functional layer is not automatically an operating team, and a candidate service is not an approved production service.

Every production service must have:
- named service owner and technical custodian;
- business/data owner where applicable;
- on-call primary and secondary coverage;
- service catalogue entry and dependency map;
- runbook, recovery procedure and escalation contacts;
- SLI/SLO and dashboard;
- data classification and retention reference;
- threat model and access-policy definition;
- backup/restore and continuity tier;
- deployment and rollback procedure.

## 2. Incident response framework

The operational model aligns to NIST SP 800-61 Rev. 3 (April 2025), which integrates incident response into cybersecurity risk management using the six NIST CSF 2.0 Functions: Govern, Identify, Protect, Detect, Respond and Recover. Rev. 3 supersedes Rev. 2.

Mapping for KAFIL:
- **Govern:** policy, risk tolerance, roles, authority, communications and evidence-retention rules.
- **Identify:** service inventory, dependencies, assets, data classes, criticality and exposure.
- **Protect:** access control, secure configuration, backup, patching, training and preventive safeguards.
- **Detect:** monitoring, logging, alert triage, event correlation and incident declaration.
- **Respond:** authorized incident coordination, containment decisions, communication, evidence preservation and recovery planning.
- **Recover:** restore service and data, validate integrity, monitor residual risk and conduct lessons learned.

This is a risk-management lifecycle, not only a technical alert sequence. Preparation and improvement continue outside individual incidents.

## 3. Operational incident lifecycle

Canonical lifecycle:
`SIGNAL → TRIAGE → INCIDENT_DECLARED (if criteria met) → RESPONDING → RECOVERY → VALIDATION → CLOSED → LESSONS_RECORDED`

Required incident record:
- incident ID and correlation ID;
- declaration authority and severity rationale;
- start/detection/declaration timestamps;
- affected service, environment, dependencies and data class;
- observed impact and confidence;
- incident commander / coordinator;
- action owner and approval reference per consequential action;
- evidence references and chain-of-custody metadata;
- stakeholder communications and notification decisions;
- recovery steps and integrity validation;
- residual risk, closure authority and post-incident review.

## 4. Severity model

The source material uses SEV-1 through SEV-4 and gives response-time claims:
- SEV-1: under 15 minutes
- SEV-2: under 1 hour
- SEV-3: under 4 hours
- SEV-4: under 24 hours

These values are retained as **unverified source targets**, not approved contractual obligations. A severity definition must be based on impact, scope, data sensitivity, service criticality, safety/legal impact, duration, recoverability and uncertainty—not solely on a model-generated score.

Recommended impact dimensions:
1. Availability and service continuity.
2. Integrity or corruption of data and decision records.
3. Confidentiality or unauthorized disclosure.
4. Safety, privacy, legal or contractual exposure.
5. Dependency and cascading impact.
6. Recoverability and time sensitivity.

Severity, notification threshold and response objectives require formal approval by the accountable risk owner.

## 5. Incident command and decision authority

Operational incident coordination roles:
- **Incident Coordinator:** maintains incident state, timeline, workstream coordination and status cadence.
- **Technical Lead:** provides service diagnosis, dependency assessment and recovery recommendation.
- **Security Lead:** handles security incident classification, access and evidence requirements.
- **Service Owner:** accountable for service impact, technical remediation and recovery acceptance.
- **Communications / Governance Lead:** coordinates internal, customer, regulatory and legal notifications as applicable.
- **Decision Authority:** approves high-impact or cross-organizational decisions within delegated authority.
- **Auditor / Observer:** reviews evidence and governance compliance without operational write access.

RACI and delegation must be adapted to the organization's actual structure and approved authority policy.

## 6. Safe response constraints

- Only authorized personnel may act on systems owned by the organization or explicitly within the approved response scope.
- Containment and recovery actions require documented authority, impact analysis and rollback plan.
- Evidence preservation must not unnecessarily expose personal or third-party data.
- Incident response must not include unauthorized access, retaliation, counter-intrusion or disruptive action against external systems.
- Policy/identity service failure causes protected workflows to fail closed; an approved break-glass path must be separately governed and audited.
- Automation may enrich, correlate, notify and propose; it must not autonomously perform consequential or destructive operations.

## 7. Operational cadence

The source daily cycle includes eight steps and a schedule spanning early monitoring to end-of-day review. Canonical operating cadence:
1. Review overnight health, security and data-quality alerts.
2. Confirm active incidents, service ownership and on-call handover.
3. Review ingestion, event lag, model and data-product freshness.
4. Review open analysis/decision-support work and unresolved policy issues.
5. Hold service owner / operations coordination stand-up.
6. Conduct authorized human review of consequential decisions and pending approvals.
7. Monitor service health, risk exceptions, user feedback and recovery actions.
8. Produce daily operational summary, evidence links and lessons/handovers.

Clock times from the source are not mandated; shift coverage and business-hour requirements must be approved.

## 8. Operational workspace

The source proposes a seven-display wall with common operating picture, option comparison, digital twin, narrative, graph, knowledge graph and timeline views. This is retained as a workspace concept, not a command authority mechanism.

Recommended workspace panels:
- Service health and dependency status
- Open incidents, severity and owner
- Data ingestion and event lag
- Data quality, freshness and lineage
- Analytical products and uncertainty
- Human approvals and policy exceptions
- Simulation job status and reproducibility
- Audit trail and incident timeline

Access is role- and purpose-scoped. The interface must distinguish facts, estimates, inferred relationships and model predictions.

## 9. Service catalogue and dependencies

The 26 candidate service families are not yet approved production units. The catalogue must evolve to include:
- service ID, owner, context and source-module references;
- API/event contracts and dependencies;
- criticality and tier;
- runtime and persistence profile;
- SLI/SLO, error budget and capacity;
- data classification and retention;
- recovery objectives and operational runbook.

A candidate service must not be assigned a production on-call rotation or a service-level commitment until its boundary is approved.

## 10. Post-incident review

A post-incident review is blameless and evidence-led. It should record:
- incident scope and impact;
- what was expected and observed;
- detection and response timeline;
- contributing factors and dependency failures;
- decision and communication quality;
- data/model/tooling contribution where applicable;
- recovery validation and residual risk;
- corrective actions with owner, priority and due date;
- changes to architecture, controls, training and tests.

Lessons learned feed back into Govern, Identify and Protect as well as Detect, Respond and Recover.

## 11. References

- NIST SP 800-61 Rev. 3, *Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile*, April 2025: https://csrc.nist.gov/pubs/sp/800/61/r3/final
- NIST CSF 2.0: https://www.nist.gov/cyberframework
- NIST SP 800-61 Rev. 3 publication announcement: https://www.nist.gov/news-events/news/2025/04/nist-revises-sp-800-61-incident-response-recommendations-and-considerations
