# KAFIL DevSecOps and Software Supply-Chain Architecture

- Document ID: `KAFIL-ARCH-DEVSECOPS-0001`
- Version: 0.1.0
- Status: Proposed pipeline architecture; production CI/CD product not selected

## 1. Purpose

Define the secure software delivery lifecycle for the on-premises KAFIL platform. The GitHub Actions workflow currently in this repository validates architecture documents and source-catalogue integrity only. It is not the production build/deployment pipeline.

## 2. Pipeline stages

1. **Source control:** protected branches, signed commits where required, CODEOWNERS and reviewed changes.
2. **Static quality:** formatting, lint, type checks, unit tests and architecture conformance.
3. **Security analysis:** SAST, dependency and license scanning, secret detection, IaC/container scanning.
4. **Build:** reproducible build, pinned dependencies and isolated build runners.
5. **SBOM and provenance:** generate SBOM, record source commit, builder identity, dependencies and build parameters.
6. **Artifact signing:** sign image/package/model artifacts and publish digest/provenance.
7. **Integration and contract testing:** API/event schema validation, consumer/provider tests, data migrations and workflow-state tests.
8. **Security validation:** DAST and authorized security testing in controlled test environments.
9. **Staging acceptance:** deployment rehearsal, performance baseline, backup/restore and operator acceptance.
10. **Production promotion:** approval-gated, signed immutable artifact promotion; no rebuild of the same version between environments.
11. **Progressive rollout:** canary or blue/green only where safe; automatic rollback on declared health guardrails.
12. **Post-deployment verification:** service health, schema compatibility, audit completeness and user-journey checks.

## 3. Artifact trust

Every production artifact must bind:
- source repository and commit;
- build pipeline and builder identity;
- immutable image/package digest;
- dependency lock and SBOM;
- vulnerability and license scan results;
- test and verification evidence;
- signature and trusted signer;
- approval record and deployment target;
- rollback artifact reference.

Model artifacts require the additional model card, dataset lineage, evaluation and AI governance approval.

## 4. Environment promotion

DEV → TEST → STAGING → PROD is a promotion chain. Environments must not share mutable deployment artifacts or production credentials. Promotion uses the same immutable artifact digest and records the authorizing change/approval.

## 5. Deployment strategies

- Rolling: default where compatibility and availability permit.
- Blue/green: use when rollback requires a parallel environment and data compatibility supports it.
- Canary: use only with representative traffic, measurable guardrails and bounded blast radius.
- Feature flags: must be governed, time-bounded and audited; they are not access-control substitutes.

Database migrations must use expand/contract compatibility where a rolling service deployment spans schema versions. Destructive migrations require backup, recovery and explicit approval.

## 6. Pipeline identities and permissions

- Separate identities for source read, build, artifact signing, registry publish, deploy and runtime.
- No long-lived shared personal tokens.
- Signing key custody separated from untrusted build steps.
- Deploy credentials are environment-scoped and time-bounded.
- Production approval is separate from build execution.
- CI runners have no broad access to production data.

## 7. On-premises / disconnected mode

Where the site is disconnected:
- mirror source and dependency repositories;
- mirror signed base images and packages;
- verify signatures and checksums before import;
- scan and approve offline update bundles;
- record chain of custody;
- synchronize build attestations and audit evidence through an approved path;
- maintain a documented emergency patch process.

## 8. Candidate tools from source material

Source references include GitLab CI, Argo CD / GitOps, SBOM generation, Cosign-style signing, SAST/DAST and scanning tools. These remain candidates. The chosen stack must support on-premises operation, restricted egress, audit retention, approval gates, software provenance and recovery.

## 9. Metrics

Track deployment frequency, lead time for changes, change failure rate, time to restore service, vulnerability remediation time, SBOM coverage, signed-artifact coverage, policy-gate pass/fail and rollback success. Targets must be set after baseline measurement.

## 10. Architecture boundary

The platform delivery pipeline must not contain automatic workflows for unauthorized access, external disruption or offensive cyber operations. Security testing is limited to owned or explicitly authorized environments under documented rules of engagement.
