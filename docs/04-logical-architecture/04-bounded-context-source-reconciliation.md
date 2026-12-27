# Bounded Context and F0 Source Reconciliation

- Document ID: `KAFIL-ARCH-DDD-RECON-0001`
- Version: 0.1.0
- Status: Source conflict register and proposed resolution work

## 1. Bounded-context source variants

The project records two distinct six-context models:

| Source ID | Contexts | Interpretation |
|---|---|---|
| DA1 | Collection, Fusion, Knowledge, Decision, Planning, Simulation | Conceptual data-domain grouping |
| DM1 | Collection, Fusion, Causal, Decision/DMDU, Digital Twin, Mosaic C2 | Alternative DDD/domain grouping |

The two models are not equivalent. A term-to-term substitution would alter domain ownership and ubiquitous language. Both are preserved in `source-register/ddd-context-source-variants.json`.

## 2. Candidate seven-context decomposition

The current working proposal separates responsibilities that appear to be grouped together in DM1:
- Collection
- Fusion
- Knowledge
- Decision Governance
- Planning
- Simulation
- Operations & Coordination

The seven-context candidate model is useful for mapping the accepted functional layers L1–L7. It remains proposed until aggregate roots, authoritative write models, invariants, domain events and context ownership are specified and approved.

## 3. F0 source variants

F0 has three separately preserved descriptions:
1. Two explicit legacy components: F0-A Event Streaming Bus and F0-B Entity-State Store.
2. A source-described six-engine-plus-ledger model whose exact six engine names remain unrecovered.
3. Eight candidate cross-cutting capability slices in the current working decomposition.

See `source-register/f0-source-variants.json`. The two-component, seven-component and eight-capability counts are not to be added together or treated as one approved canonical count.

## 4. Required decisions

| Decision | Required evidence |
|---|---|
| Causal as separate BC or Knowledge subdomain | Ubiquitous language, transaction/invariant boundaries, domain ownership |
| DMDU within Decision or Planning | Source use cases, data ownership, decision-vs-plan state invariants |
| Digital Twin as BC or Simulation subdomain | Model lifecycle ownership, independent data lifecycle, deployment needs |
| Mosaic C2 as BC or Operations layer | Workflow state ownership, role model, API/event contracts, audit responsibilities |
| ESV owner | Snapshot lifecycle, update authority, schema stewardship, consumer requirements |
| F0 decomposition | Capability overlap analysis, failure domains, on-prem technology selection, SLO and owner |

## 5. Acceptance gate for a bounded context

A context cannot be baselined until it has:
- name, definition and ubiquitous language;
- domain owner and operational owner;
- aggregate roots and consistency invariants;
- authoritative write model and persistence boundary;
- incoming/outgoing commands, queries and domain events;
- anti-corruption layer and external schema mapping;
- privacy/classification/retention policy;
- service decomposition and deployment rationale;
- requirements and verification traceability.

## 6. Modeling consequence

SysML and architecture diagrams must not hard-code the seven-context candidate grouping as an accepted domain fact. The current model marks it as candidate architecture. A later context decision requires synchronized updates to the context map, service catalogue, SysML application package, data contracts, traceability and ADRs.
