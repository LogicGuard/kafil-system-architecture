# KAFIL Traceability and Digital Thread

## Primary traceability registers

| Register | Artifact | Scope |
|---|---|---|
| System requirement to architecture | `requirements-to-architecture.csv` | 17 top-level KAFIL-SYS requirements |
| System requirement verification | `verification-requirements.csv` | 17 top-level verification allocations |
| General derived requirements | `derived-requirements-verification.csv` | 16 general architecture-derived requirements |
| Edge derived requirements | `edge-requirements-verification.csv` | 16 Edge-derived requirements |
| Unified requirement digital thread | `requirement-digital-thread.csv` | 49 system and derived requirements |
| Stakeholder needs to requirements | `stakeholder-needs-to-requirements.csv` | 10 stakeholder needs and allocated requirements |
| Module to service | `module-to-service-crosswalk.csv` | 69 source modules, 26 candidate services |
| Service dependencies | `service-dependency-matrix.csv` | Candidate service dependency references |
| Service SLI/SLO | `service-slo-register.csv` | 26 service SLO placeholders; unmeasured/unapproved |
| Edge service allocation | `edge-service-allocation.csv` | Edge eligibility of all 26 candidate services |

## Digital thread rule

A requirement is not complete because it exists in a CSV or SysML file. It must connect to:
1. stakeholder need or source origin;
2. parent requirement / derived rationale;
3. architecture element and interface;
4. implementation / deployment item;
5. verification case and measurable evidence;
6. validation scenario and stakeholder acceptance where appropriate.

Missing links remain visible as open traceability debt. Verification and validation results are never inferred from design presence.
