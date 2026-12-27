# KAFIL Security, Privacy and Safety Governance

## Controlled documents

| ID | Artifact | Purpose |
|---|---|---|
| SEC-01 | [01-security-architecture-principles.md](01-security-architecture-principles.md) | Identity, authorization, audit and platform security |
| SEC-02 | [02-threat-model-stride.md](02-threat-model-stride.md) | Central platform STRIDE threat model |
| EDGE-SEC | [03-edge-security-and-trust-architecture.md](03-edge-security-and-trust-architecture.md) | Edge Zero Trust, hardware trust and compromise containment |
| EDGE-FMEA | [04-edge-failure-modes-and-effects.md](04-edge-failure-modes-and-effects.md) | Edge FMEA and priority controls |

## Security baseline

- Zero Trust: no implicit trust based on network or site location.
- Unique node and workload identities; human identity remains separate.
- Hardware-backed trust is evaluated per site/hardware capability.
- Policy, model, workload and update packages are signed and scoped.
- Edge disconnected operation is bounded by the signed policy/model lease.
- Quarantine blocks normal workload activation and export.
- Security tests are limited to owned or explicitly authorized environments.
- Privacy/purpose controls apply before data enters local analytics or inference.
