# ADR-016 — Identity, Policy Authority and Governance Enforcement Separation

- Status: Proposed — pending System Owner, security, privacy and domain-owner acceptance
- Date: 2026-12-29
- Decision class: Platform / identity / governance / data authorization

## Context

The architecture previously had an ownership conflict: OPS-02, the L7 Policy & Guardrail Runtime, was associated with PolicyBundle while F0/Edge architecture already required central policy authoring, signing and revocation. This blurred four different responsibilities: identity, policy governance, policy evaluation and enforcement.

## Proposed decision

1. SYS-PLT-002 is the central identity/trust system for human federation, workload/device identity, authentication assurance, attribute resolution, authorization context and central PDP integration.
2. SYS-PLT-003 is the central governance authority system for policy/control catalogue, processing purposes, classification, privacy/minimization, retention/legal hold, human approvals, exceptions and assurance evidence.
3. GOV-C10 in SYS-PLT-003 compiles and publishes immutable signed PolicyBundle versions only after required human approvals. The private key remains within an approved PKI/HSM boundary integrated through SYS-PLT-002.
4. IDT-C08 in SYS-PLT-002 evaluates signed, versioned policy bundles and returns permit/deny/hold with decision ID, bundle digest/version, expiry and mandatory obligations.
5. PEPs at F0-C06, API gateways, domain service boundaries, event subscribers and Edge gateways must enforce the full decision and all obligations. They must fail closed if an obligation cannot be enforced.
6. OPS-02 remains an L7 workflow policy evaluator. It consumes signed governance bundles and records PolicyDecisionReceipt; it does not own or publish PolicyBundle, issue credentials, set enterprise classification or grant organizational authority.
7. SYS-PLT-006 operates the protected telemetry/audit pipeline; SYS-PLT-003 defines audit policy and evidence requirements; domain systems remain accountable for originating business facts and domain records.
8. Purpose, classification, legal authority, retention and privacy constraints must propagate to objects, properties, events, derived products, indexes, caches, exports and Edge replicas. Read-time filtering alone is not sufficient.
9. No enterprise IdP, PDP engine, SPIFFE issuer implementation, PKI/HSM, policy catalogue or governance workflow product is selected by this ADR.

## Consequences

- SYS-PLT-002 and SYS-PLT-003 now have proposed logical definitions with 10 components and 12 interface classes each.
- The system-level interface register expands from 10 to 13 records to capture signed policy distribution, authorization query/decision and processing-governance registration.
- OPS-02 ownership changes from PolicyBundle to PolicyDecisionReceipt; PolicyBundle becomes a cross-cutting SYS-PLT-003 governance product.
- Existing OPS-02 candidate consumer mapping to PolicyBundlePublished remains a logical integration dependency; no live publisher, API endpoint or broker contract is implied.
- The design uses OIDC, RFC 9700, SPIFFE/SPIRE, NIST SP 800-63-4, NIST CSF 2.0, NIST Privacy Framework 1.1 and NIST SP 800-53 5.2.0 as reference patterns; products remain unselected.
- All system definitions, component and interface records remain proposed, not accepted or deployed.

## Acceptance criteria

Acceptance requires:
- explicit identity, policy, privacy, data-classification, records and security authority RACI;
- threat model covering IdP compromise, token replay, workload spoofing, attribute poisoning, policy rollback, key compromise, offline Edge and revocation delay;
- review of the proposed component and interface registers;
- approved policy bundle lifecycle and signing ceremony;
- measurable revocation, authentication, PDP and PEP SLI/SLO definitions;
- end-to-end negative tests at API, service, F0, event, data product, export and Edge boundaries;
- evidence that derived-product and export markings/retention obligations propagate;
- agreement among system decomposition, DDD, service profiles, OpenAPI/AsyncAPI, SysML and verification artefacts.
