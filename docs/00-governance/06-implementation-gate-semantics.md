# Implementation Gate Semantics and Conformance Rules

- Document ID: `KAFIL-GOV-GATE-0001`
- Version: 0.1.0
- Status: Proposed engineering control; pending System Owner and security/privacy acceptance
- Applies to: Source modules, candidate services, module/service crosswalks, Edge allocation and SysML

## 1. Purpose

This document defines how a source-module implementation gate combines with a candidate service gate. It prevents a service-level label from widening source permissions, and it distinguishes exact gate matches from explicit service-level additional controls.

## 2. Governing invariant

The effective operational scope of a candidate service is the **intersection** of:
1. the permission ceiling of every mapped source module;
2. the service-level gate;
3. purpose, data-classification, privacy and authorization policy;
4. deployment/site-specific controls.

A service may narrow or further constrain source-module scope. It must never broaden it. If the combination cannot be demonstrated from the controlled registers, the service is not eligible for approval.

## 3. Gate semantics

| Gate | Minimum meaning |
|---|---|
| RESTRICTED_REDESIGN | Preserve source traceability only; no operational realization until a separately reviewed redesign and authority decision. |
| ALLOWED_WITH_GUARDS | Only the explicitly defined safe, lawful, purpose-bound scope with privacy, provenance and access controls. |
| GUARDED_HUMAN_GOVERNED | Human authorization, bounded workflow states, audit, HOLD/STOP and separation of duties are mandatory. |
| GUARDED_HIGH_LEVEL | Aggregate/system-level, non-operational analysis only; disclose assumptions and uncertainty. |
| AUTHORIZED_DEFENSIVE_ONLY | Defensive activity for owned assets or explicitly authorized scope only; no unauthorized third-party activity. |

These gates are not a single scalar severity scale. They constrain different dimensions: operational capability, human authority, defensive authorization, privacy/data scope and deployment mode. No global numeric ranking is inferred.

## 4. Typed conformance statuses

- `HOMOGENEOUS_GATE_MATCH`: every mapped module has the same gate as the service.
- `SERVICE_GATE_ADDS_CONTROL`: the module and service gates differ, but a specific stricter service-level control is documented and validated. This is permitted only with a non-empty control delta.
- `RESTRICTED_SOURCE_TRACE_ONLY`: all mapped modules and the service are restricted; no endpoints, ports, producer/consumer contracts, runtime or Edge allocation may be introduced.
- `MIXED_MODULE_GATES`: a service contains modules with different gates. The complete candidate service remains non-deployable until a reviewed split or complete rebaseline.
- `SERVICE_GATE_WEAKENING_OR_UNRESOLVED`: the service gate appears weaker than a source gate, or the relationship cannot be demonstrated. This is a conformance failure; approval and deployment are blocked.

## 5. Approved examples in the current candidate baseline

| Service | Module gate | Service gate | Status | Required control |
|---|---|---|---|---|
| DEC-01 | M7/M4-G: ALLOWED_WITH_GUARDS | GUARDED_HUMAN_GOVERNED | SERVICE_GATE_ADDS_CONTROL | Human review/sign-off and explicit authorization; no autonomous consequential decisions. |
| SIM-05 | M6-E: GUARDED_HIGH_LEVEL | RESTRICTED_REDESIGN | SERVICE_GATE_ADDS_CONTROL | Isolated benign simulation only; no adversarial optimization, operational use or deployable runtime. |
| OPS-02 | M7-B: GUARDED_HUMAN_GOVERNED | GUARDED_HUMAN_GOVERNED | HOMOGENEOUS_GATE_MATCH | Human-approved policy authoring/publication; signed versioned bundles; fail closed. |
| OPS-03 | M7-E: GUARDED_HUMAN_GOVERNED | GUARDED_HUMAN_GOVERNED | HOMOGENEOUS_GATE_MATCH | Role-scoped workspace; human-initiated transitions only; no direct domain writes. |
| OPS-04 | M7-G/M7-I: GUARDED_HUMAN_GOVERNED | GUARDED_HUMAN_GOVERNED | HOMOGENEOUS_GATE_MATCH | Human-reviewed append-only records; corrections are additive, not silent overwrites. |

## 6. Restricted placeholder rule

A restricted source-trace placeholder has no operational API, message publisher/subscriber, aggregate or write model, persistence store, worker, Edge placement or deployable SysML endpoint. Source event names may remain in traceability registers as held candidates, but they are not authorized integration contracts.

## 7. Automated enforcement

The validator checks:
- one conformance row for every candidate service;
- no mixed module-gate service;
- no service-level weakening or unresolved gate difference;
- exact expected counts for homogeneous, stronger-control and restricted-source classes;
- each stronger-control row has an explicit control statement and approved candidate service ID;
- all module gates remain unchanged in the source crosswalk.

Any change to service/module mappings must regenerate the conformance register and update service catalogue, operating profile, Edge allocation, dependency matrix, SysML and issue register in the same change set.

## 8. Current status

The latest proposed baseline contains 38 candidate services:
- 8 restricted source-trace placeholders;
- 28 exact service/module gate matches;
- 2 explicit service-level additional-control cases;
- 0 mixed-gate services;
- 0 weakening/unresolved cases.

These are static repository checks. They do not constitute owner approval, legal authorization, SysML parser validation, integration testing, deployment or operational qualification.
