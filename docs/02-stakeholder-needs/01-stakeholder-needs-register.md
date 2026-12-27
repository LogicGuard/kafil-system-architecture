# KAFIL Stakeholder Needs and Concern Register

- Register ID: `KAFIL-REG-STK-0001`
- Version: 0.1.0
- Status: Proposed stakeholder model; real stakeholder identification and approval pending

## 1. Stakeholder register

| Stakeholder ID | Stakeholder / role | Primary concerns | Desired outcome | Evidence of satisfaction |
|---|---|---|---|---|
| STK-001 | System Owner / Sponsor | Mission scope, cost, risk, acceptance and lifecycle | A coherent and governable platform | Signed CONOPS, baseline and acceptance report |
| STK-002 | Analyst / Senior Analyst | Data quality, explainability, usability, timely information | Evidence-grounded analysis with visible uncertainty | User acceptance and task-based validation |
| STK-003 | Decision Authority | Accountability, authority, alternatives, consequences and audit | Transparent human decision workflow | Approval records, rationale, audit trail |
| STK-004 | Data Owner / Steward | Data semantics, lineage, quality, access, retention | Trusted governed data products | Data contract and quality evidence |
| STK-005 | Platform / Software Engineering | Service boundaries, operability, integration, lifecycle cost | Maintainable and independently evolvable components | Architecture review, CI and service readiness |
| STK-006 | Edge Site Operator | Node health, safe update, offline operation, recovery | Reliable local service within central governance | Fleet health, attestation and recovery tests |
| STK-007 | AI/ML Model Owner | Intended use, quality, drift, model lifecycle and reproducibility | Controlled, validated and explainable model release | Model card, evaluation, approval and monitoring |
| STK-008 | Security Lead | Threats, identity, trust boundaries, supply chain and response | Defensible platform and verifiable controls | Threat model, security test and incident evidence |
| STK-009 | Privacy / Legal Owner | Lawful purpose, minimization, rights, cross-border/site transfer | Compliant data handling and auditable processing | Privacy assessment and approved retention/transfer policy |
| STK-010 | SRE / Operations | Availability, error budget, alert ownership, capacity and recovery | Supportable service with measured service objectives | SLI/SLO dashboards, runbooks and restore evidence |
| STK-011 | Auditor / Assurance | Evidence integrity, traceability and separation of duties | Independent access to trustworthy records | Audit package and control test results |
| STK-012 | External Data Provider / Enterprise System Owner | Contractual data use, integration, schema and availability | Safe and reliable exchange with explicit obligations | Interface agreement and contract tests |
| STK-013 | Procurement / Finance | Lifecycle support, TCO, licensing and supplier risk | Defensible technology selection and budget | Trade study and approved bill of materials |
| STK-014 | Safety / Risk Authority | Misuse, automation, human control and foreseeable harm | Bounded, reviewable and safely stoppable workflows | Hazard/risk analysis and safety acceptance |

## 2. Stakeholder needs

| Need ID | Stakeholder need | Source / origin | Derived requirement link | Validation approach | Status |
|---|---|---|---|---|---|
| KAFIL-NEED-001 | The system boundary and external responsibilities shall be unambiguous. | STK-001 / STK-005 | KAFIL-SYS-001 | Architecture review | PROPOSED |
| KAFIL-NEED-002 | Users shall be able to trace important analytical claims to evidence and limitations. | STK-002 / STK-003 | KAFIL-SYS-032 | User scenario validation | PROPOSED |
| KAFIL-NEED-003 | Consequential decisions shall remain attributable to an authorized human. | STK-003 / STK-014 | KAFIL-SYS-033 | Workflow demonstration and audit test | PROPOSED |
| KAFIL-NEED-004 | Each data product shall have a clear owner, purpose and lifecycle. | STK-004 / STK-009 | KAFIL-DREQ-DATA-002 | Data governance review | PROPOSED |
| KAFIL-NEED-005 | Edge sites shall operate only within pre-approved local policy during disconnection. | STK-006 / STK-008 / STK-014 | KAFIL-DREQ-EDGE-004 | Partition and expiry tests | PROPOSED |
| KAFIL-NEED-006 | Edge model updates shall be verified, approved, reversible and auditable. | STK-006 / STK-007 | KAFIL-DREQ-EDGE-006 | Signed bundle / rollback test | PROPOSED |
| KAFIL-NEED-007 | Security and privacy controls shall apply across central and Edge trust boundaries. | STK-008 / STK-009 | KAFIL-DREQ-EDGE-001 | Threat-based validation | PROPOSED |
| KAFIL-NEED-008 | Services shall have measured and owner-approved operational objectives. | STK-010 | KAFIL-DREQ-OPS-001 | Service readiness review | PROPOSED |
| KAFIL-NEED-009 | All design claims and source requirements shall remain traceable. | STK-001 / STK-011 | KAFIL-SYS-042 | Traceability audit | PROPOSED |
| KAFIL-NEED-010 | Technology choices shall be supported by evidence and lifecycle cost. | STK-013 | KAFIL-SYS-002 / KAFIL-SYS-003 | Trade study review | PROPOSED |

## 3. Stakeholder concern to viewpoint allocation

| Concern | Architecture viewpoint | Evidence |
|---|---|---|
| System boundary and ecosystem | Context | Context model / CONOPS |
| Mission and operating modes | Operational | CONOPS / scenarios |
| Functional capability and flow | Functional | L1–L7 model / function allocation |
| Ownership and transaction boundaries | Logical / DDD | Context map / aggregate catalogue |
| Data trust and semantics | Information | Data contracts / lineage / classification |
| AI quality and intended use | AI/ML | Model card / validation / monitoring |
| Edge autonomy and synchronization | Edge | Edge architecture / state model / interface contracts |
| Cybersecurity and privacy | Security | STRIDE / Zero Trust / privacy assessment |
| Deployment and recovery | Physical / deployment | On-prem and Edge deployment views |
| Service supportability | Operational | Service catalogue / SLO / runbooks |
| Proof of conformance | V&V | Verification and validation plan |

## 4. Open stakeholder decisions

- Identify real accountable roles and decision authorities.
- Confirm sites and deployment environments that qualify as Edge.
- Approve local data retention and allowed offline operation windows.
- Approve data transfer classes and cross-site transfer policy.
- Confirm human review requirements for each class of output.
- Confirm accessibility, usability, language and training needs.
