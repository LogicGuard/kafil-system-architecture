# KAFIL JSON Schemas

These files define initial logical data-contract schemas for provider/consumer contract testing and future registry publication.

## Schema set

- `event-envelope.schema.json`
- `source-record.schema.json`
- `evidence-package.schema.json`
- `analytical-claim.schema.json`
- `decision-record.schema.json`
- `scenario-set.schema.json`
- `simulation-run.schema.json`
- `audit-record.schema.json`

## Contract rules

1. Schema version uses `major.minor.patch`.
2. Contract evolution follows the compatibility policy in the event contract catalogue.
3. Event delivery is assumed at-least-once; consumers must be idempotent.
4. A source record requires a source authorization reference, purpose tag and provenance.
5. Evidence packages require integrity and lineage references.
6. Decision records in `approved` status require a human approver, approval reference and timestamp.
7. Scenario and simulation artifacts require versioned assumptions and reproducibility metadata.
8. Audit records require actor, authority, event, correlation and integrity references.

## Important limits

- These are v1.0.0 draft schemas, not registered in a running Schema Registry.
- No Kafka topic names, REST routes, authentication claims or database schemas are selected.
- Classification values and retention policy identifiers are placeholders for governed vocabularies; their approved enumerations remain open.
- Date-time fields use RFC 3339 / JSON Schema `date-time` format.
- JSON Schema validation does not validate legal basis, source truth, analytical validity, or human authorization.

## Change control

Breaking field or semantic changes require a major version and migration plan. Additive fields require compatibility testing against consumers. Contract owner and producer/consumer obligations must be approved before production use.
