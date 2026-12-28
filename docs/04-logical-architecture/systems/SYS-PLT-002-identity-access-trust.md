# SYS-PLT-002 — Identity, Access & Trust Services

- System ID: KAFIL-SYS-PLT-002
- Document ID: KAFIL-SYS-PLT-002-SDD-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED SYSTEM DEFINITION DRAFT — OWNER / SECURITY REVIEW REQUIRED
- System of Interest: KAFIL Platform, on-premises and centrally governed Edge federation
- Component register: system-catalog/SYS-PLT-002-component-register.csv
- Interface register: system-catalog/SYS-PLT-002-interface-register.csv
- Companion SysML package: sysml/02-structure/07_Identity_Trust_Architecture.sysml

## 1. Mission and system boundary

SYS-PLT-002 establishes and validates the identity and trust context for people, services, workloads and enrolled devices. It provides authentication integration, credential lifecycle, workload/device trust, authorization-context resolution, a central policy decision interface and revocation propagation.

It is not the enterprise identity proofing authority, not the governance policy owner and not the business workflow authority. Enterprise IdPs remain authoritative for human identity proofing and upstream employment/contractor status. SYS-PLT-003 owns the policy catalogue, purpose, classification, privacy and retention decisions. Domain services own business facts and their write models. F0-C06 and other Policy Enforcement Points (PEPs) enforce decisions; they do not issue identity or author policy.

### 1.1 Included

1. Human identity federation and principal normalization.
2. Identity lifecycle synchronization and privileged entitlement change control.
3. Authentication assurance and secure user/session integration.
4. Workload identity for service-to-service and job execution.
5. Node/device attestation and trust posture for centrally enrolled Edge sites.
6. Attribute and delegated-authority resolution.
7. Authorization context construction and central Policy Decision Point (PDP) integration.
8. Credential/certificate/key lifecycle integration.
9. Revocation, expiry, trust-state and protected audit event propagation.

### 1.2 Excluded

- Local password database or independent human identity proofing.
- Authoring, approving, signing or broadening policy bundles.
- Legal-basis creation or data-classification authority.
- Domain workflow state or human approval authority.
- Self-issued trust at Edge sites, unaudited privilege elevation or implicit network-based trust.
- Any assumption that authentication implies permission to access a resource, data product or purpose.

## 2. System context and trust boundaries

The trust architecture has five distinct trust subjects:

| Subject | Authoritative source | KAFIL representation | Trust proof |
|---|---|---|---|
| Human user | Enterprise IdP / authoritative directory | Principal and session reference | Federated assertion, authenticator assurance and session binding |
| Service/workload | Approved service registry and deployment identity | Workload principal | Short-lived workload identity, attestation and mutual TLS |
| Device/Edge node | Central fleet inventory and hardware trust source | Device identity and site-bound posture | Enrolment, attestation, signed site profile and validity lease |
| Delegated actor | Accountable authority registry in SYS-PLT-003 | Actor + subject + delegation reference | Authenticated actor plus exact, unexpired delegated authority |
| External provider | Enterprise/source identity integration | Provider principal / source identity | Allow-listed issuer, certificate or approved interface credential |

Network location, subnet, IP address, DNS name, user-agent string or a payload field is never sufficient proof of identity. Device posture and principal identity are separate attributes; a valid certificate does not by itself prove a device is currently healthy.

### 2.1 Plane separation

- **Federation plane:** receives upstream human identity assertions and lifecycle changes.
- **Workload trust plane:** attests workloads and nodes and issues short-lived workload identity.
- **Authorization plane:** resolves attributes and submits a typed request to the PDP.
- **Enforcement plane:** API gateway, service middleware, F0-C06, event backbone subscribers, product-serving paths and Edge gateways enforce the decision and every obligation.
- **Trust telemetry plane:** handles expiry, suspension, revocation, posture drift and audit references.

Control-plane policy authority is central. A data-plane PEP cannot change a policy or self-issue trust.

## 3. Logical component architecture

The ten components below are logical responsibilities, not a mandatory ten-process deployment:

| ID | Component | Primary responsibility | Authoritative state / output |
|---|---|---|---|
| IDT-C01 | Human Identity Federation Adapter | Validate enterprise IdP assertions and map subjects | External principal mapping and normalized context |
| IDT-C02 | Identity Lifecycle & Provisioning | Joiner/mover/leaver lifecycle and entitlement reconciliation | Lifecycle state and revocation request |
| IDT-C03 | Human Authentication & Session Assurance | Authentication result, step-up, session expiry and revocation | Session and assurance receipt |
| IDT-C04 | Workload Identity Authority Integration | SPIFFE-compatible workload identity and mTLS trust | SVID lifecycle reference |
| IDT-C05 | Device & Edge Attestation / Posture | Enrollment, attestation, site binding and posture | Device trust state |
| IDT-C06 | Attribute & Entitlement Resolver | Resolve authoritative attributes and provenance | Typed attributes with source, valid-time and TTL |
| IDT-C07 | Authorization Context Resolver | Build subject/action/resource/environment/purpose context | Canonical AuthorizationRequest |
| IDT-C08 | Central Authorization Decision Point Adapter | Evaluate signed policy and return obligations | AuthorizationDecision receipt |
| IDT-C09 | Credential, Certificate & Key Lifecycle Adapter | Integrate PKI/HSM/KMS without exporting keys | Key/certificate handles and status |
| IDT-C10 | Trust State, Revocation & Audit Adapter | Propagate expiry, disablement, revocation and posture change | Revocation receipt and audit reference |

OPS-02 remains a guarded L7 workflow policy evaluator. It does not own the platform-wide policy catalogue or signed bundle. KAFIL-F0-SVC-07 remains a candidate identity/policy enforcement integration capability; neither candidate is approved for deployment.

## 4. Human identity and authentication

### 4.1 Federation

- Enterprise IdP is the upstream authority for identity proofing and account lifecycle.
- OIDC is the preferred human federation candidate. SAML may be supported only for a documented legacy federation requirement.
- Authorization Code flow with PKCE is the preferred browser-client pattern.
- Issuer, audience, signature, nonce, state, expiry, authentication time and required assurance context must be validated.
- An ID token is not used as a resource API authorization token.
- Access tokens are audience/resource-bound and short-lived; refresh-token rotation and session revocation are required where refresh tokens are used.
- Do not persist passwords or authenticator secrets in KAFIL.

NIST SP 800-63-4 (final, July 2025) provides the current identity proofing, authentication and federation reference. KAFIL delegates proofing to the approved enterprise IdP and records the assurance level and evidence needed for access decisions. OIDC Core 1.0 is the protocol reference; OAuth 2.0 Security BCP RFC 9700 is the baseline security guidance. OAuth 2.1 remains a draft in December 2026 and is not treated as an approved final standard.

### 4.2 Session security

A session is bound to the authenticated principal, client, issuer, authentication time, assurance level, session identifier and expiry. Session changes and logout/revocation must reach protected PEPs within a measured propagation objective. Exact TTLs, refresh lifetimes and step-up thresholds remain TBD pending threat modelling and usability testing.

High-impact actions require fresh step-up authentication and a new authorization decision. A previous authenticated session or earlier approval does not grant evergreen authority.

## 5. Workload and device identity

### 5.1 Workload identity

Use a SPIFFE-compatible trust-domain model as the reference pattern:

- Workload identity is issued to a measured/attested workload, not copied from an application configuration field.
- X.509 SVID with mutual TLS is the preferred candidate for service-to-service identity; JWT-SVID is a constrained alternative where transport topology requires it.
- Certificates are short-lived and rotated automatically; service secrets are not reused as identity.
- Workload selectors must bind to approved deployment metadata, service ID, namespace and runtime identity.
- A workload identity proves which workload is calling; it does not authorize business access.

SPIRE is a candidate implementation of SPIFFE APIs, not a selected product. The on-prem trade study must compare attestation methods, HA, upgrade, trust-domain federation, air-gap behavior and recovery.

### 5.2 Edge device trust

An Edge node is enrolled centrally, bound to a site profile and approved hardware identity. Posture evidence may include secure boot/TPM measurement, software inventory, patch/configuration baseline and signed deployment manifest where hardware allows. The final set is subject to site hardware qualification.

- Nodes do not mint central trust or broaden local policy.
- Credentials and policy leases are scoped to one node/site and have a bounded validity period.
- A cloned, tampered, stale or mismatched node is quarantined.
- Offline operation cannot exceed the last approved signed lease; expired authority results in HOLD or safe degraded mode.
- Rejoining requires fresh attestation, revocation check, sequence reconciliation and human/central release where the quarantine policy requires it.

## 6. Authorization architecture

KAFIL uses a Zero Trust pattern with a central PDP and distributed PEPs. Authentication, authorization and policy authoring are separate operations.

### 6.1 Authorization request

Every protected decision is built from:

- Subject principal (human, service, workload or device).
- Actor/delegation context where one party acts on behalf of another.
- Requested action (read, write, update, export, replay, approve, publish, administer).
- Resource scope (system, service, data product, object, relationship, property or event channel).
- Environment (site, time, session assurance, device/workload posture).
- Processing purpose and legal/authority reference.
- Data classification and handling marks.
- Source/contract restrictions and consumer allow-list.
- Exact policy-bundle version and validity.

### 6.2 Decision result

A PDP result contains:

- decision ID and request/correlation ID;
- PERMIT, DENY or HOLD;
- policy bundle ID, version and digest;
- decision time and expiry;
- reason codes and minimum diagnostic evidence;
- mandatory obligations (mask fields, redact, aggregate threshold, watermark, restrict export, apply retention, log access, require step-up, require human approval);
- policy engine/version and enforcement target reference.

A permit without all required obligations is invalid. If a PEP cannot enforce an obligation, it must deny or hold. Reasons and evidence are minimized to avoid logging protected payload values.

### 6.3 Enforcement points

PEPs are required at:
1. Human UI/API gateway.
2. Service-to-service API and domain command boundary.
3. Database/repository boundary for protected data access.
4. F0 event publish/subscribe and authorized replay.
5. F0 data-product registration, read-serving and export.
6. PLT-005 integration gateway and all external egress.
7. Edge gateway and site workload/data sync.

Read-time object/property checks are insufficient if data can later be exported or transformed. Classification, purpose and policy obligations must propagate through lineage to derived products, caches, exports and downstream consumers. This extends the granular object/property permission pattern demonstrated in public Palantir Foundry documentation with explicit downstream marking and egress enforcement.

### 6.4 Default decision semantics

- Missing or stale principal, purpose, classification, legal authority, policy or resource attributes => DENY/HOLD.
- Unknown policy engine or unsupported obligation => DENY/HOLD.
- Expired/revoked policy bundle => DENY/HOLD.
- PEP failure to validate the decision or enforce obligations => DENY/HOLD.
- No implicit fail-open path for protected operations.
- Cached permit is bounded by the shortest applicable token, attribute, policy and purpose validity window.

## 7. Data model

| Entity / record | Key attributes | Ownership |
|---|---|---|
| Principal | principal ID, issuer, external subject ref, principal type, lifecycle status | SYS-PLT-002 |
| SessionReference | session ID, principal, client, assurance, auth time, expiry, revocation state | SYS-PLT-002 |
| WorkloadIdentity | workload ID, service ID, trust domain, selector, attestation ref, SVID ref, expiry | SYS-PLT-002 |
| DeviceIdentity | node ID, site ID, hardware identity ref, posture ref, trust state, lease expiry | SYS-PLT-002 |
| AttributeAssertion | name/value reference, source, issuer, valid-time, observed-time, TTL and provenance | SYS-PLT-002 |
| DelegationReference | actor, subject, scope, authority ref, approver, validity, revocation | SYS-PLT-003 authority; SYS-PLT-002 resolves |
| AuthorizationRequest | principal, action, resource, purpose, classification, environment, correlation | Requesting PEP |
| AuthorizationDecision | decision, policy digest/version, reasons, obligations, expiry, decision ID | SYS-PLT-002 PDP |
| CredentialLifecycleReceipt | cert/key handle ref, issuer, status, expiry, revocation and rotation evidence | SYS-PLT-002 |
| TrustStateTransition | prior/new state, reason, evidence ref, actor/system, timestamp | SYS-PLT-002 |

No table in this system becomes a global business-data store.

## 8. State models

### 8.1 Human principal lifecycle

PENDING → ACTIVE → SUSPENDED → REVOKED → RETIRED

- Activation requires upstream identity validity, mapped role and required approval.
- Mover events trigger entitlement reconciliation and may require session revocation.
- Suspension/revocation takes precedence over stale provisioning updates.
- RETIRED identities cannot be reactivated by ordinary lifecycle events.

### 8.2 Workload lifecycle

REGISTERED → ATTESTED → SVID_ISSUED → ROTATING → REVOKED / QUARANTINED → RETIRED

### 8.3 Device lifecycle

UNKNOWN → ENROLLED → ATTESTED → TRUSTED → DEGRADED → QUARANTINED → REVOKED

The exact transitions depend on hardware/site profiles. No automatic transition from QUARANTINED to TRUSTED is allowed without fresh evidence and authorized release.

### 8.4 Authorization request lifecycle

RECEIVED → CONTEXT_VALIDATED → POLICY_EVALUATED → DECISION_ISSUED → ENFORCED / REJECTED / HELD → AUDIT_RECEIPT_RECORDED

The decision state does not perform the requested business action. The owning domain or PEP remains responsible for the action and its transaction.

## 9. Failure and recovery semantics

| Failure | Required behaviour |
|---|---|
| Enterprise IdP unavailable | Existing unexpired sessions may continue only within approved policy; new sessions/step-up are denied or held |
| User disabled or moved | Revoke/expire sessions and entitlements; no stale activation |
| Workload attestation fails | Do not issue SVID; quarantine workload/node |
| PDP unavailable | Protected operation denied/held; no fail-open |
| Policy bundle invalid/expired | Reject bundle; no new decision against it |
| Attribute service unavailable | Deny/hold when required attribute cannot be proven |
| Revocation propagation delayed | Bounded leases expire; raise control-plane alert; isolate affected PEP if required |
| HSM/PKI unavailable | No signing or trust-root change; fail protected cryptographic operation closed |
| Edge disconnect | Last signed policy lease only within validity; expired lease => HOLD/safe degraded mode |
| Clock skew beyond accepted bound | Reject time-sensitive credentials/policies until clock trust is restored |

## 10. Candidate technology patterns — not selected

| Capability | Candidate pattern | Decision still required |
|---|---|---|
| Human federation | OIDC Authorization Code + PKCE; enterprise IdP | IdP compatibility, assurance, high availability and on-prem federation |
| Identity assurance | NIST SP 800-63-4 mapping | Local assurance target and authenticator policy |
| Workload identity | SPIFFE/SPIRE; X.509 SVID; mTLS | Attestation plugins, HA, trust-domain layout, air-gap rejoin |
| Policy decision | OPA/Rego is a candidate PDP engine | Benchmark Rego, policy testability, bundle signing, distribution and latency |
| API security | RFC 9700 security practices; OIDC Core | Token profile, revocation and gateway/service enforcement integration |
| PKI/secret signing | HSM-backed PKI/KMS/PKCS#11 integration | Vendor/open-source stack, key ceremony, backup, recovery and algorithm agility |
| Authorization model | RBAC for coarse roles + ABAC for context; explicit relationship/ownership constraints where needed | Attribute authority, policy test corpus, explanation and obligation semantics |

No technology is currently selected, provisioned, configured or qualified.

## 11. Verification strategy

1. Federation: valid/invalid issuer, audience, signature, nonce, expiry and assurance tests.
2. Lifecycle: joiner/mover/leaver ordering, stale event, suspension and revocation tests.
3. Session: PKCE, refresh rotation, replay, logout, session fixation and step-up tests.
4. Workload: selector spoofing, attestation failure, certificate rotation, mTLS peer mismatch and revoked SVID tests.
5. Device: wrong-site node, cloned identity, stale boot measurement, signed configuration mismatch and expired offline lease tests.
6. Authorization: positive/negative matrix for subject × action × resource × purpose × classification × environment.
7. Obligations: field mask, aggregation, export block, retention and audit obligations must all be enforced or the PEP denies.
8. PDP: bundle signature, digest, version, rollback, engine compatibility, expiry and revocation tests.
9. Revocation: measured propagation under broker/network failure; bounded cached permit behaviour.
10. Audit: correlation across principal, request, decision, PEP enforcement and owning domain transaction.
11. Resilience: IdP, directory, PDP, HSM, clock, F0 and Edge disconnect; recovery and quarantine.
12. Performance: latency/throughput measured with the declared on-prem hardware and realistic policy/data complexity before any SLO is accepted.

All verification is NOT_RUN until evidence is attached to the repository and reviewer acceptance is recorded.

## 12. Standards and external architecture references

- NIST SP 800-63-4, final July 2025: https://csrc.nist.gov/pubs/sp/800/63/4/final
- NIST SP 800-207 Zero Trust Architecture: https://www.nist.gov/publications/zero-trust-architecture
- OAuth 2.0 Security BCP, RFC 9700 (January 2025): https://datatracker.ietf.org/doc/html/rfc9700
- OpenID Connect Core 1.0: https://openid.net/specs/openid-connect-core-1_0.html
- SPIFFE concepts and SVID: https://spiffe.io/docs/latest/spiffe-about/spiffe-concepts/
- SPIRE architecture: https://spiffe.io/docs/latest/spire-about/spire-concepts/
- Open Policy Agent documentation: https://www.openpolicyagent.org/docs

Public competitor reference patterns:
- Palantir Foundry documents permissions at ontology resource and object/property levels; its documentation also warns that read-time controls do not by themselves protect downstream exports. KAFIL adopts this as a design prompt and adds mandatory classification/obligation propagation to exports and derived products.
- Anduril Lattice SDK publicly describes open data models, REST/gRPC APIs and distributed application/hardware integrations. KAFIL adopts open versioned contracts and portable interfaces, while keeping external actuation outside the authority of this identity subsystem.

## 13. Open decisions

- Enterprise IdP and account lifecycle source.
- Assurance levels, step-up triggers and authenticator policy.
- SPIFFE trust-domain and SPIRE high-availability/attestation design.
- Device hardware root and measured-boot evidence profile per Edge site.
- PDP engine and policy-bundle compatibility.
- Attribute authority and conflict-resolution policy.
- PKI/HSM/KMS product, key ceremonies and recovery.
- Offline trust lease and revocation-propagation objectives.
- Resource/object/property marking model and PEP coverage.
- Service owners, SLO, capacity, backup/recovery and operator runbooks.

## 14. Decision status

This is a proposed logical system definition with component/interface registers. It is not owner-accepted, does not select products, does not create production identities, and does not prove security or standards compliance.
