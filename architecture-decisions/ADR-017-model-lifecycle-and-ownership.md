# ADR-017 — Model Registry Authority and Controlled AI/ML Lifecycle

- Status: Proposed — pending System Owner, AI/ML Model Owner, Security, Privacy and domain-owner acceptance
- Date: 2026-12-29
- Decision class: Platform / data governance / AI lifecycle

## Context

SIM-01 previously treated ModelVersion and ModelCard as owned domain data and published ModelVersionPublished, while the platform decomposition already assigned model inventory, model cards, evaluation, signing, release, monitoring and rollback to SYS-PLT-004. This blurred domain-specific calibration evidence, platform model registry authority and central/Edge inference execution.

## Proposed decision

1. SYS-PLT-004 owns the platform ModelRegistry and immutable ModelVersion release lifecycle. MLG-C01 registers model version identity and artifact references; MLG-C02 owns versioned model card/intended-use metadata; MLG-C07/08/09 govern human approval, signing and release.
2. SIM-01 remains the domain owner for CalibrationRun, CalibrationEvidence and CalibratedModelCandidate. It submits a candidate to SYS-PLT-004 and does not publish the canonical ModelVersionPublished event.
3. SYS-PLT-004 MLG-C09 is the system-level candidate publisher of ModelVersionPublished. It is not a service event and is not included in the 38 service-profile produced-event inventory.
4. SYS-PLT-004 does not own model-serving compute. SYS-PLT-006 and SYS-EDG-001/002 operate central/Edge deployment execution and serving runtimes under a signed model release manifest.
5. Model release requires exact artifact digest, model card, dataset/build provenance, SBOM, evaluation/security reports, privacy and purpose scope, human approvals, signer evidence, runtime compatibility, site scope, policy bundle reference and validity.
6. No autonomous model training/promotion/release. Automated signals can HOLD, quarantine, or trigger review; they cannot authorize a new version. Model output never grants authority or triggers consequential action without an approved human workflow.
7. Edge deployments require central signature, site binding, compatibility, bounded lease and anti-rollback evidence. Offline Edge cannot extend model or policy authority.
8. M6-E/SIM-05 remains restricted; registry entry cannot override source/service gate constraints.

## Consequences

- SYS-PLT-004 now has a proposed 10-component and 12-interface logical architecture.
- SIM-01 owns CalibrationRun/CalibrationEvidence/CalibratedModelCandidate; ModelVersion and release state move to SYS-PLT-004.
- ModelVersionPublished becomes a candidate system-level producer event from MLG-C09 and is not counted as service-produced.
- The system-level interface SYS-IF-005 is refined to the model lifecycle boundary.
- Model runtime/serving, orchestrator, registry, artifact store, signing, evaluation and monitoring technologies remain unselected.
- All model releases, approvals and deployments remain proposals; no model is approved or running by this ADR.

## Acceptance criteria

Acceptance requires:
- model ownership RACI between SYS-PLT-004, SIM services and domain model owners;
- model registration/model-card/release schemas and immutable artifact strategy;
- dataset/source/purpose/classification/retention approval and lineage;
- reproducible build, SBOM and provenance attestation;
- benchmark/evaluation, safety/security and privacy review requirements;
- human approval, signing ceremony and key custody;
- site/runtime compatibility, canary/HOLD/rollback/retirement controls;
- on-prem and disconnected Edge verification evidence;
- updates to DDD, service profiles, event register, AsyncAPI, OpenAPI, SysML and test traceability.
