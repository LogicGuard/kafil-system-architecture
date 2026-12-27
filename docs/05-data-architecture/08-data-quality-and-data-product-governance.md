# Data Quality, Ingestion and Data Product Governance

- Document ID: `KAFIL-ARCH-DATA-0008`
- Version: 0.1.0
- Status: Derived architecture baseline; thresholds and owners pending approval

## 1. Controlled ingestion lifecycle

`Source Authorization → Acquisition → Integrity Check → Classification → Schema Validation → Normalization → Deduplication → Quality Assessment → Quarantine / Enrichment → Approved Publication`

Each stage records:
- source and connector identity;
- approved purpose and authorization reference;
- received timestamp and source timestamp;
- content digest and immutable raw reference;
- schema and connector versions;
- validation results and quality dimensions;
- transformation code/version and parameters;
- operator or service identity;
- policy decision and correlation ID.

Only authorized public, licensed or otherwise lawfully approved sources may enter production ingestion. Source accessibility alone does not establish permission to collect, retain or process.

## 2. Quarantine rules

Material is quarantined when:
- source authorization is missing or expired;
- schema or signature validation fails;
- content integrity cannot be established;
- classification or purpose cannot be determined;
- quality checks exceed approved failure thresholds;
- duplicate/collision handling is ambiguous;
- malware or unsafe active content is detected;
- a privacy/legal hold or deletion request applies.

Quarantined records are not visible to analytical consumers until authorized review and disposition.

## 3. Data quality dimensions

| Dimension | Definition | Example measure |
|---|---|---|
| Completeness | Required fields/records present | Required-field completeness ratio |
| Validity | Values conform to domain and schema rules | Validation failure rate |
| Uniqueness | Duplicate records controlled | Duplicate/collision rate |
| Consistency | Related records do not contradict key invariants without explanation | Referential/reconciliation exceptions |
| Timeliness | Data available within declared freshness window | Source-to-publication age |
| Accuracy | Degree of agreement with independent evidence or authoritative source | Audited discrepancy rate |
| Lineage completeness | Transformation and source path is recorded | Percentage with complete lineage |
| Fitness for purpose | Product meets declared consumer use and quality threshold | Consumer acceptance / suitability review |

No numerical thresholds are accepted without a data owner and representative validation sample.

## 4. Data product contract

Every published data product defines:
- stable data product ID and owner;
- producing bounded context;
- description and intended consumers;
- schema and semantic version;
- field glossary, units and temporal meaning;
- source lineage and transformation;
- classification, permitted purpose and legal/contract basis;
- quality dimensions and measured status;
- refresh / freshness behavior;
- retention, deletion and legal-hold policy;
- API/event/query contract;
- compatibility and deprecation policy;
- support and incident contact.

## 5. Schema registry and evolution

- Producers register schemas before publication.
- Consumers declare compatible schema versions.
- Compatibility mode is chosen per event family (backward, forward or full) and recorded.
- Breaking semantic changes require major version and migration period.
- Additive optional fields require consumer compatibility tests.
- Field deprecation is announced and monitored before removal.
- Unknown fields are handled according to the contract; do not silently discard critical provenance or classification fields.
- Schema compatibility is not semantic compatibility: meaning, unit, time basis and privacy scope also require review.

## 6. Data Mesh and Data Fabric relationship

KAFIL uses a federated data-product principle with a shared technical fabric:
- domain contexts own data products and authoritative write models;
- F0 provides event transport, schema catalog, lineage, policy integration and distribution;
- consumers discover and access governed products through published contracts;
- central governance sets minimum standards, while domain owners remain accountable for quality and meaning.

This avoids both extremes: a central ownerless data lake and isolated domain silos without interoperability.

## 7. Data quality operational metrics

Track separately:
- ingestion acceptance/quarantine ratio;
- schema and integrity failure rate;
- duplicate rate;
- source freshness and publication lag;
- evidence lineage coverage;
- graph projection lag and consistency;
- vector/search index refresh and deletion lag;
- data-product consumer contract failures;
- correction and data incident resolution time.

Metrics must be labeled as measured, stated target or unverified claim.

## 8. Governance and stewardship

Proposed responsibilities:
- Data Product Owner: meaning, purpose, quality and consumer contract.
- Data Steward: glossary, classification, lineage and quality rule maintenance.
- Platform Data Engineer: infrastructure, ingestion pipeline and reliability.
- Security/Privacy Officer: access, legal basis, minimization, retention and transfer review.
- Consumer Context Owner: correct use, schema compatibility and incident feedback.

Final role assignments require organizational approval.
