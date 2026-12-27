# KAFIL Verification and Validation Package

## Controlled documents

| ID | Artifact | Purpose |
|---|---|---|
| VV-01 | [01-architecture-validation-plan.md](01-architecture-validation-plan.md) | Architecture baseline checks and verification status |
| VV-02 | [02-verification-cases-and-evidence.md](02-verification-cases-and-evidence.md) | System verification cases and evidence rules |
| VV-03 | [03-quality-attribute-baseline.md](03-quality-attribute-baseline.md) | Quality attribute and SLI/SLO framework |
| VV-04 | [04-service-slo-design-template.md](04-service-slo-design-template.md) | Per-service SLI/SLO design |
| VV-05 | [05-system-verification-validation-strategy.md](05-system-verification-validation-strategy.md) | System lifecycle V&V strategy |
| EDGE-VV | [06-edge-verification-test-campaign.md](06-edge-verification-test-campaign.md) | 30 Edge trust, offline, model, sync and site tests |

## Evidence discipline

- SysML parsing, structural checks, requirement verification and stakeholder validation are distinct.
- All test cases start as `NOT_RUN`.
- Test evidence must reference exact code/model/policy/model-artifact versions and test environment.
- A successful CI run verifies only the controls it actually executes.
- No hardware or production SLO is considered verified without representative measurements.
