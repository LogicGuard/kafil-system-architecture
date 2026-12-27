# KAFIL Operational Responsibility Matrix

- Document ID: `KAFIL-ARCH-OPS-0004`
- Version: 0.1.0
- Status: Proposed RACI; organizational identities to be assigned

Legend: R = Responsible, A = Accountable, C = Consulted, I = Informed. Each row should have exactly one A in the approved organization-specific version.

| Activity | Primary On-call | Service Owner | Incident Coordinator | Security Lead | Decision Authority | Auditor |
|---|---|---|---|---|---|---|
| Alert acknowledgement | R | A | I | C | I | I |
| Service triage | R | A | C | C | I | I |
| Incident declaration | C | R | A | C | I | I |
| Security incident classification | C | C | R | A | I | I |
| Severity / impact approval | R | C | A | C | C | I |
| User/service communication | I | C | R/A* | C | I | I |
| Reversible diagnostics | R | A | C | C | I | I |
| Production change approval | R | A | C | C | I | I |
| Cross-domain consequential decision | C | C | R | C | A | I |
| Recovery acceptance | R | A | C | C | I | I |
| Evidence integrity review | I | C | C | R | I | A |
| Post-incident review | R | R | A | C | I | C |
| Corrective action tracking | R | A | R | C | I | I |

*The communications accountable role must be selected by the organization; the matrix row is intentionally unresolved in the proposed model.

## Role separation constraints

- The person proposing a high-impact change should not be its sole approver.
- Security incident evidence access is restricted and logged.
- Platform administrators do not automatically receive business decision authority.
- Auditors are read-only by default.
- Human approval must be separately authenticated from the service identity.
- Role membership and delegated authority require periodic review.
