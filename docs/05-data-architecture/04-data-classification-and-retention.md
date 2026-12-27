# Data Classification, Handling and Retention Baseline

- Document ID: `KAFIL-ARCH-DATA-0003`
- Version: 0.1.0
- Status: Proposed policy model; legal and owner approval pending

## 1. Purpose

Define the fields and control decisions required for classifying, handling, retaining and deleting KAFIL data. This document does not approve any legal basis, classification level, or retention period.

## 2. Source classification reference

The legacy architecture defines four source levels:
- Open
- Protected
- Sensitive
- Critical

The source access groups and transfer mechanisms are preserved in the legacy snapshots. They are not adopted as an approved KAFIL classification policy because their definitions, legal basis, owner, and transfer rules require formal approval.

## 3. Proposed enterprise classification vocabulary

| Draft level | Meaning | Example data class | Minimum control baseline |
|---|---|---|---|
| PUBLIC | Approved for public release | Public reports, public regulatory publications | Integrity, provenance, source terms, publication review |
| INTERNAL | Non-public information for authorized organization use | Internal analytical products, operational metadata | Authenticated access, least privilege, audit, retention |
| CONFIDENTIAL | Sensitive business, security, or contract-restricted information | Contracted datasets, sensitive operational records, model evaluation data | Strong access control, encryption, purpose restriction, export controls |
| RESTRICTED | Highest-impact information requiring specifically authorized access | Credentials, cryptographic materials, highly sensitive security records, legally restricted data | Segregation, privileged access controls, enhanced audit, approved transfer path, strict lifecycle controls |

This is a proposed organizational vocabulary. Final names and mapping to regulations or national classifications require approval.

## 4. Data class handling matrix

| Data class | Proposed owner | Permitted purpose | Access pattern | Retention period |
|---|---|---|---|---|
| Public source record | Collection | Authorized public-source research and enterprise analysis | Role/purpose governed | TBD by source terms and archive policy |
| Licensed/contracted source data | Collection + Legal/Data Governance | Contractually permitted analysis only | Contract scope, user and purpose checks | TBD by contract and legal review |
| Internal analytical products | Producing context | Decision support, reporting, planning | Context owner and authorized consumers | TBD by product owner |
| Confidential business data | Owning context / data owner | Declared enterprise purposes | RBAC/ABAC, encryption, audit | TBD by contractual/legal basis |
| Personal data | Designated controller / privacy owner | Strictly necessary lawful purpose only | Minimize, segregate, restrict and log | Minimum necessary; approved schedule required |
| Identity and security telemetry | Security | Authentication, authorization, security operations | Restricted security roles | TBD by legal/security policy |
| Decision and approval records | Decision Governance | Accountability, audit, legal evidence | Authorized reviewers and auditors | TBD by record schedule/legal hold |
| Model, feature and evaluation data | Model owner + Data Governance | Training/evaluation for declared intended use | Dataset approval, lineage and access audit | TBD by model/data lifecycle |
| Service logs, metrics and traces | Service owner / SRE | Reliability, debugging and security monitoring | Operations/security roles, PII minimization | TBD by observability schedule |
| Backups and recovery copies | Platform Operations | Disaster recovery and integrity restoration | Separate backup credentials and controlled restore | TBD by backup and legal-hold policy |

## 5. Mandatory metadata

Every data product must identify:
- data owner and producing bounded context;
- business purpose and legal/contract basis;
- source/provenance and schema version;
- classification and permitted consumers;
- personal-data flag and minimization status, where applicable;
- quality status and known limitations;
- retention policy reference and retention trigger;
- deletion / archival state and legal-hold reference;
- export and cross-boundary transfer restrictions.

## 6. Retention and deletion controls

A retention schedule must define:
1. retention trigger (creation, receipt, closure, last activity, contract expiry, etc.);
2. minimum and maximum period;
3. archive tier and retrieval expectations;
4. deletion or anonymization method;
5. legal hold and exception owner;
6. backup expiry and cryptographic erasure where appropriate;
7. evidence of deletion and audit retention;
8. disposal requirements for replicas, caches, indexes and derived features.

No numeric retention period is accepted in this baseline. Legacy audit/logging values differ by source batch and must be reconciled in the issue register.

## 7. Transfer and cross-domain handling

- Data export requires an approved purpose, recipient, classification check and audit record.
- Cross-zone transfer uses an explicitly approved transfer mechanism.
- One-way transfer or air-gap is a design option, not a substitute for content validation, source authorization or destination access control.
- Quarantined or schema-invalid material is not made available to analytical consumers until reviewed.

## 8. Open approvals

- Final classification vocabulary and mapping.
- Data controller/owner role by bounded context.
- Legal basis and source licensing register.
- Retention periods by data class and record type.
- Deletion, backup expiry, legal hold and audit record schedule.
