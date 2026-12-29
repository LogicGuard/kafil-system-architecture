# KAFIL Security Architecture, Trust Boundaries and Threat Model

- Document ID: KAFIL-SEC-ARCH-0001
- Version: 0.1.0
- Date: 2026-12-29
- Status: PROPOSED THREAT MODEL — SECURITY OWNER REVIEW REQUIRED
- Repository baseline: 4f9d8869d3417cd9bfe8b287a9503f51868d1e76

## 1. Security design principles

Security authority is separated from domain business logic. SYS-PLT-002 owns identity and authorization decision context; SYS-PLT-003 owns governance policy, classification, purpose, privacy, retention and obligations; enforcement points exist at service and data boundaries. SYS-PLT-006 supplies runtime and technical audit protections. No system may authorize itself, widen its implementation gate or interpret an analytical result as permission to act.

Trust is explicit, contextual and revocable. A valid identity alone is insufficient: authorization also binds audience, resource, operation, purpose, classification, destination, policy version, time and obligations.

## 2. Principal trust boundaries

| Boundary | Assets and flows | Principal threats (STRIDE categories) | Baseline controls | Verification |
|---|---|---|---|---|
| TB-01 User ↔ UI/API ingress | Sessions, user requests, approval screens | Spoofing, tampering, repudiation, information disclosure | Strong auth, session binding, CSRF/replay controls, output encoding, accessible confirmation, backend authorization | Session theft/replay, stale approval, privilege escalation tests |
| TB-02 External source ↔ integration perimeter | Source feeds, files, webhooks, partner APIs | Spoofing, tampering, repudiation, DoS, information disclosure | Allow-listed connectors, source identity, schema/digest validation, quarantine, rate/size limit, egress policy | Forged source, malformed schema, oversized/replayed payload |
| TB-03 Integration perimeter ↔ domain services | Validated source envelopes and contracts | Tampering, elevation of privilege, data leakage | Typed contracts, workload identity, purpose/classification metadata, bounded queues, no direct DB access | Wrong audience/purpose and contract mismatch |
| TB-04 Domain service ↔ domain persistence | Aggregate state, evidence, decisions | Tampering, repudiation, information disclosure, DoS | Per-context write owner, least privilege, encryption, append/audit, transaction boundary, backup/restore | Cross-context write denied; restore/integrity test |
| TB-05 Domain ↔ F0 data fabric | Events, data products, lineage | Spoofing, tampering, repudiation, replay, information disclosure | Signed/verified producer identity, versioned schema, outbox/inbox, idempotency, authorized replay, lineage | Duplicate, reorder, replay, schema downgrade, unauthorized subscription |
| TB-06 Service ↔ IAM/Governance | Authorization and policy decisions | Spoofing, elevation, fail-open behavior, stale policy | Central PDP, trusted PEP, signed policy bundle, freshness/expiry, fail closed | PDP unavailable, revoked grant, stale policy, policy conflict |
| TB-07 Model author ↔ model registry/runtime | Model artifacts, data, prompts/config, model releases | Supply-chain tampering, model substitution, data leakage, unintended use | Artifact digest/signature, SBOM, model card, intended-use, evaluation, release approval, sandbox and egress controls | Artifact swap, model rollback, purpose mismatch, model revocation |
| TB-08 Simulation worker ↔ data/artifact stores | Simulation data, result artefacts, compute quota | Tampering, data exfiltration, resource exhaustion, false result | Isolated worker, no-egress default, immutable inputs, quotas, seed/config capture, independent stop | Quota exhaustion, network egress denial, reproducibility |
| TB-09 Operator/admin ↔ management plane | Secrets, deployment, policy and system configuration | Privilege escalation, repudiation, insider misuse, tampering | Separate admin zone, privileged elevation, dual control, signed changes, immutable audit, break-glass review | Self-approval, emergency change and rollback exercise |
| TB-10 Central ↔ Edge site | Signed releases, policy leases, sync batches, node identity | Spoofing, replay, tampering, rollback, lost connectivity | Hardware-backed identity where qualified, measured boot, signed audience-bound lease, monotonic sequence, anti-rollback, quarantine | Stale lease, clock drift, sequence gap, key compromise recovery |

## 3. Threat analysis method

Perform threat modeling for each service/data-flow change using asset, actor, trust boundary, entry point, data class, misuse case, security property, control, residual risk, owner and verification evidence. STRIDE is a categorization aid, not a substitute for privacy, safety, misuse, insider and availability analysis.

No threat scenario grants a permission to conduct testing against third-party or production systems. Validation is performed with synthetic fixtures or explicitly authorized isolated environments.

## 4. Security invariants

1. All protected operations require current identity, purpose, classification and policy decision.
2. Unknown, conflicting or expired authorization/policy fails closed.
3. The most restrictive implementation gate across module, service, system, destination and environment governs.
4. No cross-context database writes; no direct Edge database connectivity.
5. Secrets never enter source code, images, event payloads or ordinary logs.
6. Events are immutable facts; commands are requests; replay is authorized and audited.
7. Domain event records and technical audit transport have separate owners.
8. Model candidate, evaluation and release are distinct states; only SYS-PLT-004 signs/promotes releases.
9. Simulation output is advisory and never changes real-world state.
10. Human approvals bind to exact object digests, valid authority and separation-of-duties evidence.
11. Protected Edge work stops on expired lease, uncertain trusted time or revocation.
12. Restricted/excluded module gates remain enforced by CI/CD, API, event and runtime admission controls.

## 5. Key management and cryptographic lifecycle

Define key classes, owners, generation, storage, rotation, revocation, backup, recovery and compromise response for user signing, workload identity, artifact signing, policy signing, Edge device identity, event integrity and encrypted data. Exact algorithms, HSM/KMS products, key lengths and certificate policies require security ADR and standards review. No algorithm is selected by this conceptual document.

## 6. Privacy and data protection

Data protection follows purpose limitation, minimization, classification, aggregation thresholds, access logging, retention and deletion/legal-hold policy. Derived products inherit constraints from source lineage. A product being aggregated does not automatically eliminate re-identification risk. Cross-border transfer and recipient disclosure require an explicit approved policy and legal review.

## 7. Incident handling

Security incident states: DETECTED → TRIAGED → CONTAINED → INVESTIGATING → RECOVERING → VERIFIED → CLOSED, with REOPENED and UNKNOWN evidence states. Containment must preserve evidence, isolate affected identities/artifacts/nodes, revoke compromised grants, and prevent unreviewed rejoin. Closure requires owner and independent reviewer evidence; dashboards alone do not prove resolution.

## 8. Open security decisions

- Threat-model owner and independent reviewer for each service.
- Assurance level for user, workload and Edge identities.
- Key-management/HSM architecture and cryptographic policy.
- Approved classification taxonomy and privacy impact process.
- Supply-chain assurance and build isolation standard.
- Security logging retention, tamper-evidence and access control.
- Incident severity, response authority, notification and evidence handling.
- Penetration/security test scope and authorized environment.
- Residual risk acceptance authority and review interval.

## 9. Maturity

PROPOSED_SECURITY_ARCHITECTURE. Not a penetration-test result, compliance claim or production security acceptance.
