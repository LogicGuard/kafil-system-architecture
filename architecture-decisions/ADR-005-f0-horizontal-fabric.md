# ADR-005 — F0 as a Horizontal Common Data Fabric

- Status: Accepted
- Date: 2026-12-27

## Context

KAFIL source material contains several F0 decompositions, including a two-module model and other descriptions of multiple engines plus evidence-ledger functions. The platform baseline explicitly positions F0 as shared horizontal infrastructure.

## Decision

1. F0 is horizontal and cross-cutting across L1–L7.
2. F0 is not an eighth functional layer.
3. F0 does not own every domain's authoritative business data.
4. F0 capability slices require explicit technical and operational ownership.
5. Source-level F0 variants are preserved and reconciled; the eight capability slices in the candidate service catalogue are not yet approved as the final decomposition.

## Candidate capability slices

- Event backbone
- Schema registry
- Data catalog and lineage
- Entity-State Vector data product
- Evidence integrity ledger
- API and integration gateway
- Identity and policy integration
- Observability and audit pipeline

## Consequences

- Domain contexts retain their write-model ownership.
- F0 exposes shared infrastructure and governed immutable data products.
- Direct cross-context writes remain prohibited.
- ESV ownership remains subject to ADR-003.
- F0 technology and topology selection remains open.
