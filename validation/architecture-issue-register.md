# Architecture Issue and Conflict Register

- Register ID: `KAFIL-REG-ISSUES-0001`
- Version: 1.0.0
- Status: Open engineering register

| Issue ID | Topic | Source evidence / conflict | Current disposition | Required resolution |
|---|---|---|---|---|
| OPEN-001 | Module vs microservice count | Source catalogue has 69 functional modules; some documents describe 69 services | Keep separate; 26 candidate service families map 68 operationally eligible modules, one source capability excluded from operational decomposition | Approve service boundaries after DDD/data/security/operations review |
| OPEN-002 | F0 decomposition | One source model contains 2 F0 modules; other material refers to 6 engines plus ledger; new candidate map has 8 horizontal capability slices | Preserve each source representation; 8 slices are a candidate canonical decomposition | Reconcile responsibilities, ownership and overlaps; ADR required |
| OPEN-003 | DDD bounded contexts | DA1 lists Collection/Fusion/Knowledge/Decision/Planning/Simulation; DM1 lists Collection/Fusion/Causal/Decision-DMDU/Digital Twin/Mosaic C2 | Seven candidate contexts proposed; not accepted | Decide six contexts with subdomains vs seven contexts after source pack recovery |
| OPEN-004 | Functional layers vs bounded contexts | L1–L7 are functional layers; six-context data models differ | Treat layers and contexts as separate architectural views | Approve layer-to-context allocation matrix |
| OPEN-005 | ESV ownership | ESV described as shared read-only kernel; owner not explicit | Fusion is proposed owner of immutable versioned ESV data product | Approve or replace proposal through ADR-003 |
| OPEN-006 | Source identifier collisions | M3/M5/M7/M9 reused across layer/document contexts | Preserve source IDs; canonical IDs unique | Complete all source crosswalks before model freeze |
| OPEN-007 | Data architecture identifier drift | DA2 is logical data model in one batch; DA2 is Avro/Protobuf in one atlas view | Treat as source-label collision, not same artifact | Build source document-to-atlas crosswalk for DA1–DA16 |
| OPEN-008 | Diagram atlas counts | Historical counts 105/98/85 appear in earlier material; current source atlas has 133 IDs across 15 categories | 133 is current imported atlas baseline; older totals treated as partial/revision-specific | Recover history/versioning and distinguish full vs filtered atlas |
| OPEN-009 | Availability arithmetic | 99.95% uptime over 30 days yields 21.6 minutes downtime, not 13 minutes; 99.9% yields 43.2 minutes | Arithmetic correction recorded; all source SLA/SLO figures still unverified | Decide service-tier objectives, measurement window and exclusions |
| OPEN-010 | SLO/SLA conflicts | OP7/DO1/QA4 contain different availability and latency targets | Preserve source claims; do not merge | Derive SLI/SLO per service and end-to-end journey from workload and test evidence |
| OPEN-011 | Retention conflicts | Audit, logs, evidence and data-archive periods differ among source batches | No single global retention value accepted | Approve retention by data class, legal basis, record type and legal-hold condition |
| OPEN-012 | API/event contracts incomplete | Events, APIs, schema registry and integration flows are described but paths/topics/schemas are not consistently defined | Logical event and API contracts created; physical schemas now being drafted | Approve domain owners, contract names, versioning and provider/consumer obligations |
| OPEN-013 | Performance values are unverified | Throughput, p95/p99, latency, MAPE, graph scale and availability claims appear in source material | Tag as stated target / unverified claim / validated measurement | Build workload model and test evidence; do not publish targets as measured results |
| OPEN-014 | Source requirements completeness | Legacy source states 90 requirements (50 IR + 40 OR), but only group ranges and selected examples are visible in code | 90 is a source claim; explicit individual requirements imported only when text exists | Recover full requirement source pack; no inferred requirements |
| OPEN-015 | Missing source batches | Batches 03, 05, 09, 10 unavailable as independent source packs | Source recovery required | Locate original files, preserve exact revision and add source hashes |
| OPEN-016 | Behavioral source packs | BD1–BD10 topics exist in project record; independent details not all archived in this repository | Safe governed behavioral baseline created; BD5 remains excluded from operationalization | Recover exact source statements and update behavioral crosswalk |
| OPEN-017 | SysML package semantics | Legacy `sysmlData.ts` defines custom application data cards, not OMG SysML v2 language model | Legacy files archived; new text models are separate | Parse all new .sysml files with conformant SysML v2 toolchain |
| OPEN-018 | Parser/toolchain | No SysML v2 parser currently executed against repository files | All SysML models marked NOT_PARSER_VALIDATED | Select version-pinned parser/toolchain and add CI validation |
| OPEN-019 | Deployment product selection | Source includes AWS/EKS/H100 and other vendor/product references; accepted baseline is on-prem | Keep product list as source alternatives, not selected architecture | Conduct on-prem option trade study and approve specific platforms |
| OPEN-020 | Data classification levels | Source MLS-4 model uses labels and access groupings not formally approved here | Treat as source taxonomy only | Approve enterprise classification policy and map to controls |
| OPEN-021 | Operational diagram rendering | Diagram atlas has 133 specifications; current imported cards are not proof that all are rendered or validated | Track source spec, detailed design, render and validation as separate states | Generate views from approved SysML/architecture baseline and verify each output |
| OPEN-022 | Source data schema variability | Legacy data models use different terms for Entity, Event, Evidence, Claim, ESV, COA/Option, Decision and Scenario | Canonical data contracts started; semantic definitions incomplete | Complete glossary, aggregates, field semantics and schema ownership |

| OPEN-023 | Dual module catalogues disagree | `deliveryDocumentData.ts` and `architecture.ts` both define module fields; 42 matched records differ in at least one field, and 27 modules have no detailed input/output record in the latter source | Preserve both source values in enriched catalogue; do not overwrite | Resolve field-by-field with source revision, owner decision and canonical semantics |

## Arithmetic reference

For a 30-day month:
- 99.9% availability ⇒ (30 × 24 × 60 × 0.001 = 43.2) minutes downtime.
- 99.95% availability ⇒ (30 × 24 × 60 × 0.0005 = 21.6) minutes downtime.
- 99.99% availability ⇒ (30 × 24 × 60 × 0.0001 = 4.32) minutes downtime.

This arithmetic does not itself approve any availability target.
