# Module Internal Design — Global Standards & Regulatory Change Monitor

- Document ID: `KAFIL-MODDES-M1I-0001`
- Canonical module ID: `KAFIL-MOD-L1-010`
- Source module ID: `M1-I`
- Source layer: L1 — Collection
- Parent system: `KAFIL-SYS-DOM-001` Source Acquisition & Registration
- Candidate service: `KAFIL-SVC-COL-03` (proposed boundary; not an approved deployable service)
- Source implementation gate: `ALLOWED_WITH_GUARDS`
- Version: `0.1.0`
- Status: **PROPOSED INTERNAL DESIGN DRAFT — REVIEW REQUIRED**
- Design technology: **NOT SELECTED**
- Source register: `module-catalog/69-module-source-catalog.json`
- Companion system definition: `docs/04-logical-architecture/systems/SYS-DOM-001-source-acquisition-registration.md`

## 1. Source provenance and source/design separation

| Source field | Preserved catalogue statement |
|---|---|
| Source name | Global Standards & Regulatory Change Monitor |
| Source mission | FATF، سازمان ملل، تصمیمات |
| Legacy architecture mission | پایش مصوبات FATF، شورای امنیت و دستورالعمل‌های تطبیق بانکی |
| Source algorithm/stack label | Semantic Diff Engine |
| Legacy source input labels | OSINT; DESIGNINT |
| Legacy source output label | Compliance Delta |
| Source target | Daily |
| Provenance | `LogicGuard/kafil.arch@main:src/engine/deliveryDocumentData.ts` · blob `a75c1095aa0749667ed08dca7eec02b35791686a` |
| Legacy detail provenance | `architecture.ts` · blob `8963d68bf5893c6e99436962fb482de8b4b7c368` |

The source catalogue and legacy architecture export differ in at least one field for this module. Both statements are preserved. The legacy input/output terms are provenance-bearing source labels, not fully specified schemas. The source target is not an approved SLO or measured result.

This internal design is a new bounded engineering interpretation of the allowed scope. It does not silently replace source wording or authorize additional data collection.

## 2. Purpose and approved scope

فقط متن رسمی و منابع مجاز؛ پردازش بر اساس سند/بند/بخش، نه افراد یا اشخاص فهرست‌شده. سامانه applicability حقوقی قطعی، تعیین ریسک فردی یا تصمیم انطباق خودکار صادر نمی‌کند. تفسیر و اثر حقوقی نهایی با مسئول حقوقی/انطباق انسانی است.

The module supports authorized, explainable, system-level or sector-level analytical products for lawful enterprise, economic, compliance or infrastructure-resilience work.

### Explicit exclusions
- Person-level profiling, identity resolution, behavioural scoring or target ranking.
- Covert collection or unauthorized source access.
- Automated legal conclusions, consequential decisions or external actuation.
- Inference beyond the authorized source purpose or permitted data class.
- Any operation that defeats the implementation boundary recorded in the source catalogue.

## 3. Logical function decomposition

| Function ID | Function | Design responsibility |
|---|---|---|
| `M1I-F01` | FetchOfficialVersion | دریافت نسخه رسمی و provenance. |
| `M1I-F02` | VerifyDocumentVersion | بررسی digest، تاریخ، نسخه و تمامیت سند. |
| `M1I-F03` | SegmentRegulatoryClauses | تفکیک بندها و حفظ ارجاع به متن اصلی. |
| `M1I-F04` | CompareDocumentVersions | محاسبه semantic diff و تشخیص تغییرات معنادار. |
| `M1I-F05` | MapSectoralApplicability | نگاشت اولیه به حوزه/بخش با برچسب عدم قطعیت؛ بدون حکم حقوقی. |
| `M1I-F06` | RouteForHumanReview | ارسال تغییر برای بازبینی انسانی و ثبت تصمیم/توضیح. |

## 4. Internal logical components

| Component ID | Component | Responsibility |
|---|---|---|
| `M1I-C01` | Official Bulletin Adapter | دریافت نسخه‌های منتشرشده از مراجع رسمی و منابع مجاز، با URL/شناسه و زمان انتشار. |
| `M1I-C02` | Document Version & Integrity Manager | ثبت نسخه سند، digest، تاریخ مؤثر، زبان، نوع سند و سوابق تغییر. |
| `M1I-C03` | Clause & Obligation Segmenter | تقسیم متن به بندها و موضوعات مقرراتی با ارجاع دقیق به محل متن. |
| `M1I-C04` | Semantic Diff Engine | مقایسه نسخه‌ها و استخراج تغییر متن/تعریف/مهلت/الزام در سطح سند و بند. |
| `M1I-C05` | Sector Impact Mapper | نگاشت تغییر به حوزه/بخش مقرراتی؛ بدون ارزیابی یا امتیازدهی اشخاص و فهرست‌سازی اهداف. |
| `M1I-C06` | Compliance Review Publisher | ارسال تغییرات به صف بازبینی حقوقی/انطباق و انتشار delta همراه با متن مرجع. |

These are logical components inside the module boundary. They are not separate processes, containers or microservices. Their internal deployment and technology mapping remain open.

## 5. Input contracts — logical draft

| Input ID | Contract | Semantics |
|---|---|---|
| `IN-M1I-01` | OfficialRegulatoryDocument | سند یا بولتن منتشرشده رسمی، نسخه قبلی، شناسه و تاریخ. |
| `IN-M1I-02` | RegulatoryTaxonomy | طبقه‌بندی حوزه، نوع الزام، مرجع صادرکننده و بخش تأثیرپذیر. |
| `IN-M1I-03` | LanguageAndDocumentMetadata | زبان، نوع فایل، نسخه، تاریخ مؤثر و کیفیت استخراج. |
| `IN-M1I-04` | SourceAuthorizationReceipt | محدوده مجاز پردازش و حقوق استفاده از سند. |

Common input envelope requirements:
- stable source and record references;
- acquisition timestamp and source publication/effective time where applicable;
- schema ID/version and content digest;
- source authorization reference, purpose, data class and retention reference;
- correlation ID and quality/provenance metadata;
- reject/hold state for missing, expired or unresolvable authorization.

## 6. Output contracts — logical draft

| Output ID | Contract | Semantics |
|---|---|---|
| `OUT-M1I-01` | RegulatoryChangeRecord | تغییر نسخه‌دار در سطح بند/تعریف/مهلت با رفرنس دقیق. |
| `OUT-M1I-02` | ComplianceDelta | خلاصه تغییر، حوزه مرتبط، زمان مؤثر، سطح اطمینان و منبع. |
| `OUT-M1I-03` | HumanReviewTask | وظیفه بازبینی حقوقی/انطباق با وضعیت pending؛ بدون نتیجه‌گیری خودکار درباره انطباق فرد یا سازمان. |

All outputs include:
- canonical module ID and module design version;
- source record references and source version/digest;
- transformation/algorithm version;
- data-quality and freshness assessments;
- uncertainty/confidence and explicit limitations;
- classification, purpose and retention metadata;
- correlation ID and human-review state where relevant.

ComplianceDelta یک تغییر مستند و قابل ارجاع است؛ نه نظر حقوقی قطعی، فهرست اشخاص یا تصمیم enforcement.

## 7. Processing sequence

1. Receive only an approved envelope from SYS-DOM-001.
2. Resolve and verify source-purpose authorization through SYS-PLT-003; do not infer permission from a connector name.
3. Validate input schema, source version, integrity and data class.
4. Apply this module's privacy/purpose minimization before any analytical transformation.
5. Normalize only the dimensions required by the approved output contract.
6. Apply the module's bounded analytical function.
7. Compute data-quality, provenance, uncertainty and freshness metadata.
8. Quarantine or reject records that violate policy, schema, integrity or quality thresholds.
9. Publish a versioned output product through the SYS-DOM-001/F0 contract path.
10. Route material uncertainty or consequential interpretation to an accountable human reviewer.

No direct write to an L2 or other system-owned database is permitted.

## 8. State and failure behaviour

Logical processing states:
`RECEIVED → AUTHORIZATION_PENDING → VALIDATED → MINIMIZED → PROCESSING → OUTPUT_REVIEW_PENDING → PUBLISHED`

Alternative states:
`DENIED`, `QUARANTINED`, `REJECTED`, `FAILED_RETRYABLE`, `FAILED_TERMINAL`, `CANCELLED`.

| Failure | Required behaviour |
|---|---|
| Authorization absent/expired | DENY/HOLD; no permissive fallback |
| Schema or version mismatch | Quarantine with exact schema/version reason |
| Integrity or provenance failure | Quarantine; do not publish |
| Data below safe aggregation threshold | Suppress or retain as non-published diagnostic |
| Insufficient coverage/quality | Publish only as explicitly low-quality if policy allows; otherwise hold |
| Algorithm/model failure | Retry only within bounded policy; preserve input and version references |
| F0 unavailable | Durable outbox/spool; idempotent retry after recovery |
| Human review unavailable | Remain pending; do not mark as approved |

## 9. Data and privacy boundary

- No persistent person-level data model is defined for this module.
- Source payload retention is inherited from the source/data-class policy, not from a module-specific invented period.
- Aggregation and minimization happen before analytic feature construction.
- Suppression thresholds and geographic/temporal granularity require privacy review and dataset-specific qualification.
- Audit data records references and decisions; logs must not duplicate restricted payloads.
- Deletion, legal hold and cache invalidation apply to derived outputs and queued references.

## 10. Interfaces and dependencies

| Interface class | Producer → Consumer | Payload | Status |
|---|---|---|---|
| Module input | SYS-DOM-001 SAA-C08 / approved source product → module | Authorized source envelope | LOGICAL_ONLY |
| Governance check | SYS-PLT-003 → SYS-DOM-001/module adapter | Authorization decision reference | LOGICAL_ONLY |
| Reference data | Approved taxonomy/market/geographic reference → module | Versioned lookup data | LOGICAL_ONLY |
| Output | Module → SYS-DOM-001/SAA-C10 → F0 → approved L2 consumer | Versioned output product/event | LOGICAL_ONLY |
| Audit/telemetry | Module → SYS-PLT-006 and SYS-PLT-003 | Minimized metrics/audit references | LOGICAL_ONLY |

No API route, topic name, protocol, port or database product is selected.

## 11. Quality attributes and verification design

No numerical target is adopted from the source catalogue. Candidate measures:
- source provenance completeness;
- percentage of records passing schema and integrity validation;
- aggregation/minimization compliance;
- data freshness and missingness;
- output reproducibility for the same source/version/parameters;
- false-positive/false-negative review rate where signals are produced;
- suppression and quarantine rate;
- durable publication delay and retry behaviour.

Verification families:
- source authorization and purpose enforcement;
- privacy/minimization negative tests;
- schema/version/integrity tests;
- deterministic replay and reproducibility;
- output lineage and uncertainty completeness;
- F0 publication idempotency and recovery;
- reviewer workflow and audit trail;
- access control and log-redaction tests.

All tests remain `NOT_RUN` until test cases are registered and evidence is produced.

## 12. Technology and implementation status

- Internal logical design: `PROPOSED_INTERNAL_DESIGN_DRAFT`.
- Data schema and API/event contracts: logical draft only.
- Runtime, framework, database and message technology: `NOT_SELECTED`.
- Source implementation: not established.
- Integration and operational qualification: not established.
- Design owner, reviewer and System Owner acceptance: TBD.

## 13. Review and exit criteria

This module draft can be promoted only after:
1. source differences are resolved or recorded as accepted residuals;
2. the exact authorized sources, purpose and data class are approved;
3. field-level data minimization and aggregation rules are reviewed;
4. input/output schemas are defined and validated;
5. data quality/uncertainty thresholds are justified;
6. interface and state/failure semantics align with SYS-DOM-001, F0 and L2;
7. privacy/security review is accepted;
8. verification cases and evidence are produced;
9. the System Owner records approval.

## 14. Internal component interaction and interface design

- SysML architecture definition: `KAFIL_MOD_L1_010_M1I_Design`
- Component type references in this module: `KAFIL_M1I_OfficialBulletinAdapter`, `KAFIL_M1I_VersionIntegrityManager`, `KAFIL_M1I_ClauseSegmenter`, `KAFIL_M1I_SemanticDiffEngine`, `KAFIL_M1I_SectorImpactMapper`, `KAFIL_M1I_HumanReviewPublisher`
- Explicit typed internal connectors: 5
- Status: **PROPOSED LOGICAL DESIGN — PARSER / OWNER REVIEW PENDING**

### 14.1 Internal interaction sequence

| Order | Producer port / component | Consumer port / component | Logical payload | Validation and failure rule |
|---:|---|---|---|---|
| 1 | `bulletinAdapter` / `KAFIL_M1I_OfficialBulletinAdapter` | `versionIntegrity` / `KAFIL_M1I_VersionIntegrityManager` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 2 | `versionIntegrity` / `KAFIL_M1I_VersionIntegrityManager` | `clauseSegmenter` / `KAFIL_M1I_ClauseSegmenter` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 3 | `clauseSegmenter` / `KAFIL_M1I_ClauseSegmenter` | `semanticDiff` / `KAFIL_M1I_SemanticDiffEngine` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 4 | `semanticDiff` / `KAFIL_M1I_SemanticDiffEngine` | `sectorImpactMapper` / `KAFIL_M1I_SectorImpactMapper` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |
| 5 | `sectorImpactMapper` / `KAFIL_M1I_SectorImpactMapper` | `humanReviewPublisher` / `KAFIL_M1I_HumanReviewPublisher` | `KAFILDataEnvelope` | Validate schema, purpose, classification, provenance and correlation; fail closed on mismatch. |

The source-level SysML architecture declares each connector explicitly. Component responsibilities remain as specified in the module's functional decomposition above; the component type IDs here bind those responsibilities to the model elements.

### 14.2 Canonical artifact contract

- Producer port: `KAFIL_DataProductOutputPort`; consumer port: `KAFIL_DataProductInputPort`.
- Logical envelope: `KAFILDataEnvelope`.
- Canonical envelope fields: `envelopeId`, `schemaVersion`, `payloadReference`, `classification`, `purpose`, `correlationId`, `provenanceReference`.
- Domain payload schema remains owned by the parent system and must be selected from the canonical schema catalogue or formally added there.
- Data envelope is not an authorization token. Identity, operation authorization and purpose checks remain external governed dependencies.

### 14.3 Transaction, state and recovery semantics

Each hand-off is a versioned artifact boundary, not shared mutable state. The producer commits its owned artifact and publication intent atomically where an outbox is used; consumers deduplicate by stable envelope/correlation identity and record the consumed version. A failed validation is quarantined or rejected with a reason reference. Transient failure permits bounded retry; replay must be idempotent. Unknown authority, stale policy, integrity mismatch or missing provenance transitions to `HOLD`, never `PUBLISHED`.

### 14.4 Security and quality controls

- Least-privilege identity and purpose-bound authorization at ingress and privileged operations.
- Classification and minimization before downstream propagation.
- Immutable provenance references and reproducible component/method versions.
- Correlated audit/telemetry with payload redaction and bounded retention.
- Schema compatibility, temporal validity, data quality and uncertainty checks.
- Human approval where required by the parent system or module implementation gate.

### 14.5 Verification obligations

| Test family | Expected evidence | Status |
|---|---|---|
| Connector integrity | All 5 connectors resolve to typed producer/consumer ports | NOT_RUN |
| Contract compatibility | Envelope/schema version and payload semantics validated | NOT_RUN |
| Authorization and purpose | Deny, expiry and cross-scope tests block processing | NOT_RUN |
| Data quality and lineage | Missing, stale, conflicting or unprovenanced input held/quarantined | NOT_RUN |
| Recovery | Duplicate delivery, retry, restart and replay produce no duplicate effect | NOT_RUN |
| Audit and human control | Correlated evidence, reviewer and approval reference retained | NOT_RUN |

Technology remains `NOT_SELECTED`; no runtime, broker, database, framework, API route or deployment unit is approved by this logical design.

