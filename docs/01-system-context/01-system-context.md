# KAFIL System Context

- Document ID: KAFIL-ARCH-CONTEXT-0001
- Version: 0.1.0
- Status: Engineering baseline — external actor inventory incomplete

## 1. System of interest

The system of interest is the KAFIL platform: an on-premises, microservice-based platform with seven functional layers and a horizontal common data fabric.

## 2. Boundary statement

Inside the platform boundary:
- L1 Collection
- L2 Fusion
- L3 Knowledge
- L4 Decision
- L5 Planning
- L6 Simulation
- L7 Command & Control
- F0 Common Data Fabric
- Identity, security, governance, integration, AI/ML engineering, platform operations, and user experience capabilities

Outside the platform boundary (logical external context; concrete instances to be baselined):
- Human users and accountable decision authorities
- Approved source systems and data providers
- Enterprise identity provider, where externally managed
- External enterprise applications and systems of record
- Infrastructure and hardware management interfaces
- Regulatory, audit, and assurance stakeholders

The list is a context inventory, not an assertion that any specific external vendor or provider has been selected.

## 3. Primary human roles

Initial role concepts carried forward from source material:
- Analyst
- Senior Analyst
- Operations Officer
- Authorized Decision Authority / Commander role
- Observer / Auditor
- Platform Administrator
- Defensive Security Tester, restricted to authorized testing environments

Role names, permissions, separation of duties, and organizational mapping require a controlled role-permission specification.

## 4. Context interactions

| Interaction | Direction | Control |
|---|---|---|
| Approved source data | External → L1 / ingestion boundary | Source authorization, provenance, schema validation, rate and purpose controls |
| Analytical products | L1 → L2 → L3 | Evidence lineage, quality, access policy |
| Decision-support products | L3 → L4 → L5 / L6 | Explainability, uncertainty, policy checks |
| Human review and authorization | Human ↔ governed platform workflows | MFA, RBAC/ABAC, approval, audit, override |
| Command/status/feedback | L7 → lower layers and platform services | Explicit authorization, bounded command contracts, stop/hold |
| Audit and assurance evidence | Platform → authorized audit boundary | Tamper-evident records, controlled disclosure |
| Administrative control | Authorized administrators ↔ platform operations | Privileged access management, separation of duties |

## 5. Trust boundaries

The detailed trust-zone model is deferred to the security architecture. At minimum, the design shall distinguish:
- User access boundary
- External integration / ingestion boundary
- Application service boundary
- Data persistence boundary
- Administrative management boundary
- Model development and model-serving boundary
- Backup / recovery boundary

All cross-boundary flows require an identified owner, protocol, authentication method, authorization policy, data classification, logging policy, and failure behavior.

## 6. Context constraints

- Production baseline is on-premises.
- External data acquisition is limited to authorized, lawful sources and declared purposes.
- Sensitive personal data requires explicit legal basis, minimization, access controls, retention limits, and audit.
- Decision support remains explainable and human-governed.
- Red-team activity is limited to authorized defensive testing and tabletop exercises.

## 7. Open items

1. Confirm actual external actors and organizational role names.
2. Inventory approved external systems and integration endpoints.
3. Establish data classification and trust-zone policy.
4. Define identity-provider ownership and federation requirements.
5. Define approved inbound and outbound data exchange patterns.
6. Establish operational authority and escalation ownership.
