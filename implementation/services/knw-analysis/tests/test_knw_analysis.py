from __future__ import annotations

import json
from pathlib import Path

from fastapi.testclient import TestClient
from jsonschema import Draft202012Validator, FormatChecker
from sqlalchemy import select

from app.adapters import PrototypeHeaderAuthorizationContextAdapter
from app.main import AnalysisPackageRow, OutboxEventRow, create_app


PURPOSE = "aggregate-resilience-analysis"
ANALYST = {
    "X-KAFIL-Principal": "analyst-01",
    "X-KAFIL-Scopes": "analysis-case:write analysis-case:read hypothesis:write analysis-case:submit method-run:request",
    "X-KAFIL-Purpose": PURPOSE,
    "X-KAFIL-Authorization-Ref": "AUTH-KNW-001",
}
REVIEWER = {
    "X-KAFIL-Principal": "reviewer-02",
    "X-KAFIL-Scopes": "analysis-case:read analysis-case:review analysis-package:read consumer-scope:ENTERPRISE_REVIEW",
    "X-KAFIL-Purpose": PURPOSE,
    "X-KAFIL-Authorization-Ref": "AUTH-KNW-REVIEW-001",
}
EVIDENCE = {
    "evidencePackageReference": "FUS5:PACKAGE-0001",
    "packageVersion": 3,
    "manifestDigest": "sha256:example-manifest-digest",
    "integrityReceiptReference": "FUS5:INTEGRITY-RECEIPT-001",
    "purposeId": PURPOSE,
    "classification": "INTERNAL",
    "retentionPolicyReference": "RET-KNW-001",
}
CASE = {
    "declaredPurpose": PURPOSE,
    "scope": "infrastructure_resilience",
    "outcomeDefinition": "Aggregate service continuity indicator",
    "analysisHorizon": "2026-Q4",
    "evidencePackageReferences": [EVIDENCE],
    "requestedMethods": ["ABDUCTIVE_HYPOTHESIS", "CAUSAL_DISCOVERY"],
    "classification": "INTERNAL",
    "purposeAuthorizationReference": "AUTH-KNW-001",
    "retentionPolicyReference": "RET-KNW-001",
}
HYPOTHESIS = {
    "hypothesisId": "HYP-0001",
    "statement": "A change in the aggregate reporting period is associated with a change in the continuity indicator.",
    "falsifiableImplication": "The relationship is absent in a time-matched comparison dataset.",
    "supportingEvidenceReferences": ["FUS5:PACKAGE-0001@3"],
    "contradictingEvidenceReferences": [],
    "assumptions": ["The reporting-period definition is stable across observations."],
    "alternativeExplanations": ["A change in reporting coverage may explain the observed association."],
    "testability": "TESTABLE",
    "evidenceCoverage": 0.8,
    "confidenceDescription": "Analyst-authored preliminary assessment; not a calibrated probability.",
    "uncertaintyDescription": "Coverage and confounding limitations remain.",
    "methodVersion": "manual-review-draft-1.0",
}


def client(verifier=None) -> TestClient:
    app = create_app(
        "sqlite+pysqlite:///:memory:",
        create_schema=True,
        evidence_verifier=verifier or (lambda _reference: True),
        authorization_context_adapter=PrototypeHeaderAuthorizationContextAdapter(),
    )
    return TestClient(app)


def create_case(c: TestClient) -> dict:
    response = c.post(
        "/v1/analysis-cases",
        json=CASE,
        headers={**ANALYST, "Idempotency-Key": "idem-case-0001"},
    )
    assert response.status_code == 201
    return response.json()


def test_create_case_and_bind_immutable_evidence_references() -> None:
    with client() as c:
        response = c.post(
            "/v1/analysis-cases",
            json=CASE,
            headers={**ANALYST, "Idempotency-Key": "idem-case-create-01"},
        )
        assert response.status_code == 201
        body = response.json()
        assert body["state"] == "EVIDENCE_BOUND"
        assert body["aggregateVersion"] == 1
        assert body["evidencePackageReferences"][0]["evidencePackageReference"] == EVIDENCE["evidencePackageReference"]
        assert body["evidencePackageReferences"][0]["packageVersion"] == 3
        assert body["evidencePackageReferences"][0]["verificationStatus"] == "VERIFIED_BY_CONFIGURED_ADAPTER"


def test_create_case_fails_closed_when_fus05_verifier_is_missing() -> None:
    with client(verifier=lambda _reference: False) as c:
        response = c.post(
            "/v1/analysis-cases",
            json=CASE,
            headers={**ANALYST, "Idempotency-Key": "idem-case-hold-01"},
        )
        assert response.status_code == 202
        assert response.json()["state"] == "HOLD"
        assert response.json()["evidencePackageReferences"][0]["verificationStatus"] == "PENDING_VERIFICATION"


def test_create_case_requires_trusted_gateway_context_contract() -> None:
    with client() as c:
        response = c.post(
            "/v1/analysis-cases",
            json=CASE,
            headers={"Idempotency-Key": "idem-case-noauth"},
        )
        assert response.status_code == 401


def test_create_case_rejects_purpose_and_classification_mismatch() -> None:
    with client() as c:
        changed = {**CASE, "declaredPurpose": "different-purpose"}
        response = c.post(
            "/v1/analysis-cases",
            json=changed,
            headers={**ANALYST, "Idempotency-Key": "idem-case-purpose"},
        )
        assert response.status_code == 403

        changed = {**CASE, "evidencePackageReferences": [{**EVIDENCE, "classification": "RESTRICTED"}]}
        response = c.post(
            "/v1/analysis-cases",
            json=changed,
            headers={**ANALYST, "Idempotency-Key": "idem-case-class"},
        )
        assert response.status_code == 403


def test_case_creation_idempotency_replays_original_case() -> None:
    with client() as c:
        headers = {**ANALYST, "Idempotency-Key": "idem-case-replay-001"}
        first = c.post("/v1/analysis-cases", json=CASE, headers=headers)
        replay = c.post("/v1/analysis-cases", json=CASE, headers=headers)
        assert first.status_code == 201
        assert replay.status_code == 200
        assert replay.json()["analysisCaseId"] == first.json()["analysisCaseId"]


def test_hypothesis_requires_case_bound_evidence_references() -> None:
    with client() as c:
        case = create_case(c)
        bad = {**HYPOTHESIS, "supportingEvidenceReferences": ["OTHER-PACKAGE@1"]}
        response = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
            json=bad,
            headers={**ANALYST, "Idempotency-Key": "idem-hypothesis-bad"},
        )
        assert response.status_code == 422


def test_hypothesis_candidate_preserves_support_and_contradiction_fields() -> None:
    with client() as c:
        case = create_case(c)
        payload = {**HYPOTHESIS, "contradictingEvidenceReferences": ["FUS5:PACKAGE-0001@3"]}
        response = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
            json=payload,
            headers={**ANALYST, "Idempotency-Key": "idem-hypothesis-good"},
        )
        assert response.status_code == 201
        assert response.json()["reviewState"] == "PENDING_REVIEW"
        fetched = c.get(f"/v1/analysis-cases/{case['analysisCaseId']}", headers=ANALYST)
        assert fetched.status_code == 200
        assert fetched.json()["aggregateVersion"] == 2


def test_method_run_request_is_recorded_but_never_executed_by_prototype() -> None:
    with client() as c:
        case = create_case(c)
        request = {
            "methodType": "CAUSAL_DISCOVERY",
            "methodProfileReference": "KNW-M3B-PC-001",
            "methodProfileVersion": "0.1.0",
            "datasetReadinessReference": "readiness:case-001@1",
            "modelVersionReference": "MODEL-REF-01",
            "modelApprovalReference": "SYS-PLT-004-APPROVAL-REF-TBD",
            "requestPayload": {"datasetReference": "aggregate-dataset@1", "causalQuestion": "test"},
        }
        response = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/method-runs",
            json=request,
            headers={**ANALYST, "Idempotency-Key": "idem-method-run-01"},
        )
        assert response.status_code == 202
        assert response.json()["executionStatus"] == "RECORDED_NOT_EXECUTABLE_WORKER_NOT_IMPLEMENTED"
        assert response.json()["profileStatus"] == "PROPOSED_NOT_APPROVED"
        assert response.json()["modelApprovalStatus"] == "UNVERIFIED_BY_SYS_PLT_004"
        assert response.json()["datasetReadinessStatus"] == "REFERENCE_ONLY_NOT_ASSESSED"


def test_review_publication_requires_separate_human_authority_and_exact_version() -> None:
    with client() as c:
        case = create_case(c)
        candidate = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
            json=HYPOTHESIS,
            headers={**ANALYST, "Idempotency-Key": "idem-hypothesis-review"},
        )
        assert candidate.status_code == 201
        submitted = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/submit-for-review",
            headers={**ANALYST, "Idempotency-Key": "idem-submit-review-01"},
        )
        assert submitted.status_code == 202
        current_version = submitted.json()["aggregateVersion"]
        review = {
            "reviewedAggregateVersion": current_version,
            "decision": "ACCEPT_FOR_PUBLICATION",
            "rationale": "Evidence references, testability and limitations reviewed.",
            "approvedPurpose": PURPOSE,
            "approvedConsumerScopes": ["ENTERPRISE_REVIEW"],
            "reviewerIdentityReference": "reviewer-02",
        }
        same_author = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/review-decisions",
            json={**review, "reviewerIdentityReference": "analyst-01"},
            headers={**ANALYST, "X-KAFIL-Scopes": ANALYST["X-KAFIL-Scopes"] + " analysis-case:review", "Idempotency-Key": "idem-review-author"},
        )
        assert same_author.status_code == 403

        stale = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/review-decisions",
            json={**review, "reviewedAggregateVersion": current_version - 1},
            headers={**REVIEWER, "Idempotency-Key": "idem-review-stale"},
        )
        assert stale.status_code == 409

        accepted = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/review-decisions",
            json=review,
            headers={**REVIEWER, "Idempotency-Key": "idem-review-accepted-01", "X-Correlation-ID": "corr-knw-001"},
        )
        assert accepted.status_code == 202
        assert accepted.json()["state"] == "PUBLISHED"
        package_id = accepted.json()["analysisPackageId"]
        assert package_id

        package_response = c.get(f"/v1/analysis-packages/{package_id}", headers=REVIEWER)
        assert package_response.status_code == 200
        package = package_response.json()
        assert package["reviewState"] == "ACCEPTED_FOR_ANALYTICAL_USE"
        assert package["reviewDecisionReference"] == accepted.json()["reviewDecisionReference"]
        assert package["approvedConsumerScopes"] == ["ENTERPRISE_REVIEW"]
        assert "does not execute LLM" in " ".join(package["limitations"])

        from app.main import OutboxEventRow
        with c.app.state.session_factory() as session:
            events = session.execute(select(OutboxEventRow)).scalars().all()
            assert len(events) == 1
            assert events[0].event_type == "AnalysisPackagePublished"
            event = json.loads(events[0].payload_json)
            assert event["reviewDecisionReference"] == accepted.json()["reviewDecisionReference"]
            assert "publishedAt" not in event
            assert events[0].published_at is None


def test_rejected_review_does_not_publish_event() -> None:
    with client() as c:
        case = create_case(c)
        c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
               json=HYPOTHESIS, headers={**ANALYST, "Idempotency-Key": "idem-hypothesis-reject"})
        submitted = c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/submit-for-review",
                           headers={**ANALYST, "Idempotency-Key": "idem-submit-reject"})
        review = {
            "reviewedAggregateVersion": submitted.json()["aggregateVersion"],
            "decision": "REJECT",
            "rationale": "Evidence coverage is insufficient for publication.",
            "approvedPurpose": PURPOSE,
            "approvedConsumerScopes": [],
            "reviewerIdentityReference": "reviewer-02",
        }
        rejected = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/review-decisions",
            json=review,
            headers={**REVIEWER, "Idempotency-Key": "idem-review-reject"},
        )
        assert rejected.status_code == 202
        assert rejected.json()["state"] == "REJECTED"
        with c.app.state.session_factory() as session:
            events = session.execute(select(OutboxEventRow)).scalars().all()
            packages = session.execute(select(AnalysisPackageRow)).scalars().all()
            assert events == []
            assert packages == []


def test_published_package_matches_json_schema() -> None:
    with client() as c:
        case = create_case(c)
        c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
               json=HYPOTHESIS, headers={**ANALYST, "Idempotency-Key": "idem-hyp-schema"})
        submitted = c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/submit-for-review",
                           headers={**ANALYST, "Idempotency-Key": "idem-sub-schema"})
        review = {
            "reviewedAggregateVersion": submitted.json()["aggregateVersion"],
            "decision": "ACCEPT_FOR_PUBLICATION",
            "rationale": "Human review accepted the exact version.",
            "approvedPurpose": PURPOSE,
            "approvedConsumerScopes": ["ENTERPRISE_REVIEW"],
            "reviewerIdentityReference": "reviewer-02",
        }
        accepted = c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/review-decisions",
                          json=review, headers={**REVIEWER, "Idempotency-Key": "idem-review-schema"})
        package = c.get(f"/v1/analysis-packages/{accepted.json()['analysisPackageId']}",
                        headers=REVIEWER).json()
        root = Path(__file__).resolve().parents[4]
        schema = json.loads((root / "interfaces/json-schema/knw-analysis-package.schema.json").read_text())
        Draft202012Validator.check_schema(schema)
        Draft202012Validator(schema, format_checker=FormatChecker()).validate(package)
        event_schema = json.loads((root / "interfaces/json-schema/knw-analysis-event.schema.json").read_text())
        Draft202012Validator.check_schema(event_schema)
        with c.app.state.session_factory() as session:
            event_row = session.execute(select(OutboxEventRow)).scalar_one()
            event_payload = json.loads(event_row.payload_json)
        Draft202012Validator(event_schema, format_checker=FormatChecker()).validate(event_payload)


def test_published_package_is_not_visible_outside_approved_purpose() -> None:
    with client() as c:
        case = create_case(c)
        c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
               json=HYPOTHESIS, headers={**ANALYST, "Idempotency-Key": "idem-hyp-purpose"})
        submitted = c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/submit-for-review",
                           headers={**ANALYST, "Idempotency-Key": "idem-sub-purpose"})
        review = {
            "reviewedAggregateVersion": submitted.json()["aggregateVersion"],
            "decision": "ACCEPT_FOR_PUBLICATION",
            "rationale": "Approved for enterprise review.",
            "approvedPurpose": PURPOSE,
            "approvedConsumerScopes": ["ENTERPRISE_REVIEW"],
            "reviewerIdentityReference": "reviewer-02",
        }
        accepted = c.post(f"/v1/analysis-cases/{case['analysisCaseId']}/review-decisions",
                          json=review, headers={**REVIEWER, "Idempotency-Key": "idem-review-purpose"})
        other = {**REVIEWER, "X-KAFIL-Purpose": "other-purpose"}
        denied = c.get(f"/v1/analysis-packages/{accepted.json()['analysisPackageId']}", headers=other)
        assert denied.status_code == 403

def test_owner_can_revalidate_held_case_after_fus05_verifier_is_available() -> None:
    verifier_state = {"allowed": False}
    app = create_app(
        "sqlite+pysqlite:///:memory:",
        create_schema=True,
        evidence_verifier=lambda _reference: verifier_state["allowed"],
        authorization_context_adapter=PrototypeHeaderAuthorizationContextAdapter(),
    )
    with TestClient(app) as c:
        created = c.post(
            "/v1/analysis-cases",
            json=CASE,
            headers={**ANALYST, "Idempotency-Key": "idem-revalidate-create"},
        )
        assert created.status_code == 202
        case_id = created.json()["analysisCaseId"]
        assert created.json()["state"] == "HOLD"
        assert created.json()["aggregateVersion"] == 1

        verifier_state["allowed"] = True
        revalidation_headers = {
            **ANALYST,
            "X-KAFIL-Scopes": ANALYST["X-KAFIL-Scopes"] + " analysis-case:revalidate",
            "Idempotency-Key": "idem-revalidate-evidence-01",
        }
        revalidated = c.post(
            f"/v1/analysis-cases/{case_id}/revalidate-evidence",
            headers=revalidation_headers,
        )
        assert revalidated.status_code == 202
        assert revalidated.json()["state"] == "EVIDENCE_BOUND"
        assert revalidated.json()["aggregateVersion"] == 2
        assert revalidated.json()["evidencePackageReferences"][0]["verificationStatus"] == "VERIFIED_BY_CONFIGURED_ADAPTER"

        hypothesis = c.post(
            f"/v1/analysis-cases/{case_id}/hypotheses",
            json=HYPOTHESIS,
            headers={**ANALYST, "Idempotency-Key": "idem-revalidate-hypothesis"},
        )
        assert hypothesis.status_code == 201


def test_published_package_requires_named_consumer_scope() -> None:
    with client() as c:
        case = create_case(c)
        candidate = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
            json=HYPOTHESIS,
            headers={**ANALYST, "Idempotency-Key": "idem-hyp-scope-gate"},
        )
        assert candidate.status_code == 201
        submitted = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/submit-for-review",
            headers={**ANALYST, "Idempotency-Key": "idem-submit-scope-gate"},
        )
        review = {
            "reviewedAggregateVersion": submitted.json()["aggregateVersion"],
            "decision": "ACCEPT_FOR_PUBLICATION",
            "rationale": "Approved for enterprise review only.",
            "approvedPurpose": PURPOSE,
            "approvedConsumerScopes": ["ENTERPRISE_REVIEW"],
            "reviewerIdentityReference": "reviewer-02",
        }
        accepted = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/review-decisions",
            json=review,
            headers={**REVIEWER, "Idempotency-Key": "idem-review-scope-gate"},
        )
        assert accepted.status_code == 202
        package_id = accepted.json()["analysisPackageId"]
        no_scope = dict(REVIEWER)
        no_scope["X-KAFIL-Scopes"] = "analysis-package:read"
        denied = c.get(f"/v1/analysis-packages/{package_id}", headers=no_scope)
        assert denied.status_code == 403


def test_only_case_owner_can_add_hypothesis_or_submit_for_review() -> None:
    with client() as c:
        case = create_case(c)
        collaborator = {
            "X-KAFIL-Principal": "analyst-03",
            "X-KAFIL-Scopes": ANALYST["X-KAFIL-Scopes"],
            "X-KAFIL-Purpose": PURPOSE,
            "X-KAFIL-Authorization-Ref": "AUTH-KNW-COLLAB",
        }
        hypothesis = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/hypotheses",
            json=HYPOTHESIS,
            headers={**collaborator, "Idempotency-Key": "idem-nonowner-hypothesis"},
        )
        assert hypothesis.status_code == 403
        submitted = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/submit-for-review",
            headers={**collaborator, "Idempotency-Key": "idem-nonowner-submit"},
        )
        assert submitted.status_code == 403


def test_evidence_retention_policy_must_match_case_contract() -> None:
    with client() as c:
        changed = {
            **CASE,
            "evidencePackageReferences": [
                {**EVIDENCE, "retentionPolicyReference": "RET-OTHER"}
            ],
        }
        response = c.post(
            "/v1/analysis-cases",
            json=changed,
            headers={**ANALYST, "Idempotency-Key": "idem-retention-mismatch"},
        )
        assert response.status_code == 403



def test_method_run_rejects_unregistered_profile_and_mismatched_family() -> None:
    with client() as c:
        case = create_case(c)
        base = {
            "methodType": "CAUSAL_DISCOVERY",
            "methodProfileReference": "KNW-M3B-FCI-001",
            "methodProfileVersion": "0.1.0",
            "datasetReadinessReference": "readiness:case-001@1",
            "modelVersionReference": "MODEL-REF-01",
            "modelApprovalReference": "SYS-PLT-004-APPROVAL-REF-TBD",
            "requestPayload": {"datasetReference": "aggregate-data@1", "causalQuestion": "bounded aggregate question"},
        }
        unknown = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/method-runs",
            json={**base, "methodProfileReference": "UNREGISTERED-PROFILE"},
            headers={**ANALYST, "Idempotency-Key": "idem-method-unknown-profile"},
        )
        assert unknown.status_code == 422

        mismatch = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/method-runs",
            json={**base, "methodType": "COUNTERFACTUAL_ASSESSMENT"},
            headers={**ANALYST, "Idempotency-Key": "idem-method-family-mismatch"},
        )
        assert mismatch.status_code == 422




def test_untrusted_gateway_headers_are_rejected_without_an_authorization_adapter() -> None:
    app = create_app(
        "sqlite+pysqlite:///:memory:",
        create_schema=True,
        evidence_verifier=lambda _reference: True,
    )
    with TestClient(app) as c:
        response = c.post(
            "/v1/analysis-cases",
            json=CASE,
            headers={**ANALYST, "Idempotency-Key": "idem-no-trusted-auth-adapter"},
        )
        assert response.status_code == 401


def test_method_governance_adapters_are_fail_closed_and_never_execute_a_worker() -> None:
    class AllowProfile:
        def verify(self, profile_reference: str, profile_version: str, purpose: str) -> bool:
            return profile_reference == "KNW-M3B-PC-001" and profile_version == "0.1.0" and purpose == PURPOSE

    class AllowModel:
        def verify(self, model_version_reference: str, approval_reference: str,
                   profile_reference: str, purpose: str, classification: str) -> bool:
            return model_version_reference == "MODEL-REF-01" and approval_reference == "MODEL-APPROVAL-01"

    class AllowDataset:
        def verify(self, readiness_reference: str, dataset_reference: str | None,
                   analysis_scope: str, purpose: str, classification: str) -> bool:
            return readiness_reference == "readiness:case-001@1" and dataset_reference == "aggregate-data@1"

    app = create_app(
        "sqlite+pysqlite:///:memory:",
        create_schema=True,
        evidence_verifier=lambda _reference: True,
        authorization_context_adapter=PrototypeHeaderAuthorizationContextAdapter(),
        method_profile_verifier=AllowProfile(),
        model_approval_verifier=AllowModel(),
        dataset_readiness_verifier=AllowDataset(),
    )
    with TestClient(app) as c:
        case = create_case(c)
        request = {
            "methodType": "CAUSAL_DISCOVERY",
            "methodProfileReference": "KNW-M3B-PC-001",
            "methodProfileVersion": "0.1.0",
            "datasetReadinessReference": "readiness:case-001@1",
            "modelVersionReference": "MODEL-REF-01",
            "modelApprovalReference": "MODEL-APPROVAL-01",
            "requestPayload": {"datasetReference": "aggregate-data@1", "causalQuestion": "bounded aggregate question"},
        }
        response = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/method-runs",
            json=request,
            headers={**ANALYST, "Idempotency-Key": "idem-governance-adapters-pass"},
        )
        assert response.status_code == 202
        result = response.json()
        assert result["profileStatus"] == "APPROVED_BY_SYS_PLT_003"
        assert result["modelApprovalStatus"] == "VERIFIED_BY_SYS_PLT_004"
        assert result["datasetReadinessStatus"] == "READY_BY_TRUSTED_DATASET_GATE"
        assert result["executionStatus"] == "RECORDED_NOT_EXECUTABLE_WORKER_NOT_IMPLEMENTED"


def test_method_governance_adapter_exceptions_fail_closed() -> None:
    class BrokenVerifier:
        def verify(self, *args: object, **kwargs: object) -> bool:
            raise RuntimeError("authority endpoint unavailable")

    app = create_app(
        "sqlite+pysqlite:///:memory:",
        create_schema=True,
        evidence_verifier=lambda _reference: True,
        authorization_context_adapter=PrototypeHeaderAuthorizationContextAdapter(),
        method_profile_verifier=BrokenVerifier(),
        model_approval_verifier=BrokenVerifier(),
        dataset_readiness_verifier=BrokenVerifier(),
    )
    with TestClient(app) as c:
        case = create_case(c)
        request = {
            "methodType": "CAUSAL_DISCOVERY",
            "methodProfileReference": "KNW-M3B-FCI-001",
            "methodProfileVersion": "0.1.0",
            "datasetReadinessReference": "readiness:case-001@1",
            "modelVersionReference": "MODEL-REF-02",
            "modelApprovalReference": "MODEL-APPROVAL-02",
            "requestPayload": {"datasetReference": "aggregate-data@1", "causalQuestion": "bounded aggregate question"},
        }
        response = c.post(
            f"/v1/analysis-cases/{case['analysisCaseId']}/method-runs",
            json=request,
            headers={**ANALYST, "Idempotency-Key": "idem-governance-adapters-error"},
        )
        assert response.status_code == 202
        result = response.json()
        assert result["profileStatus"] == "PROPOSED_NOT_APPROVED"
        assert result["modelApprovalStatus"] == "UNVERIFIED_BY_SYS_PLT_004"
        assert result["datasetReadinessStatus"] == "REFERENCE_ONLY_NOT_ASSESSED"
        assert result["executionStatus"] == "RECORDED_NOT_EXECUTABLE_WORKER_NOT_IMPLEMENTED"
