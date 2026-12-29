# ADR-012 — F0 as a Horizontal Data Fabric, Not a Domain Database

- Status: PROPOSED — SYS-PLT-001 OWNER / DOMAIN OWNER REVIEW REQUIRED
- Date: 2026-12-29
- Context: F0 spans L1–L7 and provides contracts, product catalogue, lineage, integrity references and controlled distribution. Domain systems require authoritative ownership of business facts and aggregate invariants.
- Decision proposal: Keep F0 horizontal. It may register product/event/schema metadata and mediate governed references, but it must not create or mutate domain business records or become a central writable data lake for all bounded contexts.
- Consequences: Domain contexts remain authoritative writers; F0 is a catalogue/contract/delivery fabric. Read projections are explicitly non-authoritative. SYS-PLT-002 owns identity/authorization, SYS-PLT-003 policy/classification/retention, SYS-PLT-004 model release, SYS-PLT-005 external mediation and SYS-PLT-006 runtime/technical audit.
- Alternatives considered: (A) central shared business database; rejected because it collapses aggregate ownership and cross-context consistency. (B) wholly decentralized metadata; deferred because common contract/lineage governance is required.
- Verification: Cross-context database-write tests, ownership register audit, product/event lineage and access-control tests.
- Open: ESV owner, source event inventory, data product owner assignment and exact schemas.
- Approval: TBD. This is not an accepted ADR yet.