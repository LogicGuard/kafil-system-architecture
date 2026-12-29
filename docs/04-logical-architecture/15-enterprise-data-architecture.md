# KAFIL Enterprise Data Architecture and Information Governance

- Document ID: KAFIL-DATA-ARCH-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED DATA ARCHITECTURE — DATA OWNER / GOVERNANCE REVIEW REQUIRED
- Repository baseline: c11b2326d1e0fbad2ea5ec47dc31fc68842758df

## 1. Data architecture principles

1. Business facts remain in the bounded context that owns their lifecycle and invariants.
2. F0 (SYS-PLT-001) is the horizontal contract, catalogue, lineage, integrity and distribution fabric; it is not a central business database.
3. One authoritative write owner per aggregate; consumers use versioned references, read projections or governed APIs/events.
4. Source evidence, normalized records, aggregates, analytical products, model artifacts, simulation outputs, decisions and technical telemetry are different data classes with different retention and quality rules.
5. Provenance and uncertainty travel with derived data. A derived product cannot silently replace the source record.
6. Purpose and classification are checked before read, transformation, model use, publication, export and replay.
7. Data deletion, legal hold, retention and cross-border transfer are governed by SYS-PLT-003 and data owners.
8. Schema, vocabulary and identity resolution are versioned. Unknown semantics are not silently normalized.

## 2. Logical information zones

| Zone | Information purpose | Typical content | Authoritative owner |
|---|---|---|---|
| DZ-00 Source Landing / Quarantine | Controlled receipt before trust | Original source envelope, signature/digest, receipt and quarantine metadata | DOM-001 / source owner |
| DZ-01 Evidence & Provenance | Validated source claims and their evidence | Evidence references, provenance, validity, contradiction and admissibility records | DOM-002 |
| DZ-02 Governed Normalized Data | Normalized but source-traceable records | Canonical entities/attributes, unit/time normalization and source links | Owning domain context; normalization rules reviewed |
| DZ-03 Curated Aggregate Products | Aggregate/time-series and system-level facts | Sector/service indicators, dependency measures, economic series | Owning domain context |
| DZ-04 Analytical Products | Hypotheses, forecasts, causal candidates and explanations | Analysis packages, uncertainty and model/method lineage | DOM-003 |
| DZ-05 Decision & Planning Products | Human-reviewed options, decisions and plan alternatives | Decision cases, criteria, dispositions, scenarios and roadmaps | DOM-004 / DOM-005 |
| DZ-06 Simulation & Model Artifacts | Immutable experiments, run outputs and model references | Data snapshots, model versions, seeds, run manifests and results | DOM-006 for runs; PLT-004 for model release |
| DZ-07 Workflow & Domain Events | Accepted business/workflow facts | Approval, status, incident, remediation and AAR records | Owning domain context |
| DZ-08 Platform Operations & Audit | Technical runtime and security telemetry | Metrics, logs, traces, deployment and integrity checkpoints | PLT-006 |
| DZ-09 Archives / Retention / Deletion | Lifecycle closure | Expired product references, archives, deletion/legal-hold receipts | Data owner + PLT-003 policy |

These zones are logical lifecycle stages and access boundaries, not an instruction to create one physical database per zone.

## 3. Data ownership allocation

| Data domain | Proposed authoritative owner | F0 role | Open decision |
|---|---|---|---|
| Source registration and source access | DOM-001 | Contract/product metadata and lineage references | Source rights and provider-specific obligations |
| Evidence admissibility and provenance | DOM-002 | Register/publish evidence product references | Distinguish domain evidence from PLT-006 technical audit |
| Hypotheses, claims and analysis results | DOM-003 | Product catalogue, schema, lineage and controlled distribution | Canonical claim/hypothesis vocabulary |
| Decision cases and human dispositions | DOM-004 / DOM-007 | Publish signed references and lineage | Which context is authoritative for each decision aggregate |
| Planning/scenario/portfolio records | DOM-005 | Register approved products and schema | Aggregate roots and resource ownership |
| Simulation experiments and run results | DOM-006 | Register immutable result products | Artifact retention and compute ownership |
| Model artifact/version/release | PLT-004 | Register product/reference metadata only | Model risk tiers, release and revocation authority |
| Identity/authorization decisions | PLT-002 | Carry authorization receipt references | Identity assurance and proof retention |
| Governance policy and classification | PLT-003 | Register policy/schema references | Exact classification taxonomy and retention schedule |
| Workflow/incident/AAR domain records | DOM-007 | Register event/product references | Split of workflow and incident aggregate ownership |
| Technical runtime telemetry and audit transport | PLT-006 | No domain authority; reference only where needed | Retention, integrity checkpoints and operator access |
| ESV / enterprise semantic vocabulary | UNRESOLVED | No ownership assumption | Recover source variants and appoint semantic owner |

## 4. Canonical data-product contract

Every product declares:
- productId, semantic name, version, immutable digest and schemaRef;
- producer context, single data owner, domain steward and approved consumers;
- purpose, classification, jurisdiction, retention and legal hold;
- sourceRefs, lineage graph, transformation code/version and model/method version;
- effective/valid time, observation time, publication time and freshness window;
- quality state, completeness, uncertainty, known limitations and reconciliation status;
- permitted aggregation/field visibility and export policy;
- lifecycle state DRAFT, VALIDATING, REGISTERED, PUBLISHED, SUSPENDED, SUPERSEDED, QUARANTINED or RETIRED.

A product's existence in the catalogue is not a read grant. Consumer authorization is checked at access time and obligations are enforced by the consuming PEP.

## 5. Temporal and semantic data model

Use explicit distinctions:
- event time: when the domain fact occurred;
- recorded time: when the platform stored it;
- valid time: when the fact is true in the business domain;
- knowledge time: when KAFIL could know the fact;
- source observation time: when the provider observed it;
- ingestion time: when KAFIL received it.

Preserve source timezone, calendar, unit, interval, revision and late-arriving-data semantics. Do not coerce unknown units or timestamps to defaults. Bitemporal or revision-aware modeling is required where historical knowledge state matters.

## 6. Storage pattern and logical components

| Pattern | Use | Ownership rule | Technology state |
|---|---|---|---|
| Transactional operational store | Aggregate writes and domain invariants | One store/write API per bounded context/aggregate owner | NOT_SELECTED |
| Object/artifact storage | Large immutable source/evidence/model/simulation artifacts | Owner metadata and content digest; policy-bound retrieval | NOT_SELECTED |
| Event transport/log | Asynchronous domain fact delivery | Platform operates transport; producer owns event semantics | NOT_SELECTED |
| Search index | Search projection over approved records | Rebuildable projection; no authoritative writes | NOT_SELECTED |
| Graph projection | Relationships and evidence linkage | Domain owner controls source facts; graph is versioned projection unless explicitly owner-approved | NOT_SELECTED |
| Time-series/analytical store | Aggregate metrics and historical series | Domain source/product owner controls canonical values and revisions | NOT_SELECTED |
| Feature/embedding index | Approved model feature/retrieval projection | Bound to dataset/model/index version and access policy | NOT_SELECTED |
| Backup/archive | Recovery and retention | Data owner, PLT-003 policy and PLT-006 operations | NOT_SELECTED |

Polyglot persistence is justified by access patterns and lifecycle, not by a desire to maximize technology count. A projection is disposable only when it can be deterministically rebuilt from authoritative records or an approved snapshot.

## 7. Data quality and reconciliation

Each product has a quality contract across:
- schema conformance and required fields;
- source authenticity and integrity;
- completeness and missingness;
- accuracy/validity rules agreed with source owner;
- consistency of units, time, entity identity and reference data;
- freshness, timeliness and revision handling;
- uniqueness, idempotency and sequence;
- provenance and lineage completeness;
- privacy/aggregation threshold;
- uncertainty and model/data limitations.

Quality states are PASS, PARTIAL, UNKNOWN, FAILED, QUARANTINED and NOT_APPLICABLE. Do not collapse PARTIAL or UNKNOWN into PASS.

## 8. Privacy, classification and retention

SYS-PLT-003 owns the approved classification taxonomy and processing-purpose policy. Exact labels, thresholds, retention durations, deletion rules and legal-hold semantics are intentionally TBD pending governance. Enforce purpose limitation, field minimization, aggregation, small-cohort suppression, access audit and export restrictions. Derived features/embeddings and cached projections inherit source constraints. Hashing or pseudonymization alone does not make data anonymous.

## 9. ESV, F0 and source reconciliation blockers

- Enterprise Semantic Vocabulary (ESV) owner remains unresolved.
- F0 source inventory has variant claims of 30 candidate produced event names with 8 mapped to AsyncAPI (22 unmapped), and 37 candidates with 26 unmapped. Preserve both until row-level inventory is reconciled.
- Six F0 legacy source variants have missing capability names; recover from the source archive, do not reconstruct by guess.
- F0 integrity/evidence capability overlaps domain evidence (DOM-002) and technical audit (PLT-006); owner and separation must be explicitly approved.
- Schema presence does not equal event activation. Producer, consumer, purpose, classification, version, compatibility and test evidence are required.

## 10. Acceptance gates

1. Every aggregate has one owner, invariants, transaction boundary, lifecycle and event publisher.
2. ESV has an accountable semantic owner and versioning process.
3. Every source and product has owner, rights, purpose, class, retention and quality definition.
4. Data products and event contracts are versioned and producer/consumer accepted.
5. Lineage and temporal semantics can be reconstructed.
6. Retention, legal hold, deletion and export have approved policy and tests.
7. No cross-context direct writes or hidden central business database.
8. Privacy, small-cohort and model feature/embedding reuse risks are assessed.
9. SLO, data quality and recovery objectives are measured under representative workload.
10. SysML/data-flow models, schema registry and source inventory reconcile.

## 11. Maturity

PROPOSED ENTERPRISE DATA ARCHITECTURE. Data ownership, exact classification labels, ESV, schemas, persistence products, retention and operational acceptance remain open.
