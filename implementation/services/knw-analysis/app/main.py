from __future__ import annotations

import hashlib
import json
import os
from datetime import datetime, timezone
from typing import Any, Callable, Generator
from uuid import uuid4

from fastapi import Depends, FastAPI, Header, HTTPException, Request, Response
from pydantic import BaseModel, ConfigDict, Field, field_validator
from sqlalchemy import DateTime, Float, ForeignKey, Integer, JSON, String, Text, UniqueConstraint, create_engine, event, select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import DeclarativeBase, Mapped, Session, mapped_column, sessionmaker
from sqlalchemy.pool import StaticPool

from .adapters import (
    AuthorizationContextAdapter,
    DatasetReadinessVerifier,
    DenyAllAuthorizationContextAdapter,
    DenyAllDatasetReadinessVerifier,
    DenyAllEvidencePackageVerifier,
    DenyAllMethodProfileApprovalVerifier,
    DenyAllModelApprovalVerifier,
    EvidencePackageVerifier,
    MethodProfileApprovalVerifier,
    ModelApprovalVerifier,
    PrototypeHeaderAuthorizationContextAdapter,
    safe_adapter_verify,
)


class Base(DeclarativeBase):
    pass


METHOD_PROFILE_METHOD_TYPES = {
    "KNW-M3A-ABDUCTIVE-001": "ABDUCTIVE_HYPOTHESIS",
    "KNW-M3B-PC-001": "CAUSAL_DISCOVERY",
    "KNW-M3B-FCI-001": "CAUSAL_DISCOVERY",
    "KNW-M3B-GES-001": "CAUSAL_DISCOVERY",
    "KNW-M3J-GFORMULA-001": "COUNTERFACTUAL_ASSESSMENT",
    "KNW-M3J-DR-001": "COUNTERFACTUAL_ASSESSMENT",
}
METHOD_PROFILE_VERSION = "0.1.0"
METHOD_EXECUTION_STATUS = "RECORDED_NOT_EXECUTABLE_WORKER_NOT_IMPLEMENTED"


class AnalysisCaseRow(Base):
    __tablename__ = "analysis_cases"
    analysis_case_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    declared_purpose: Mapped[str] = mapped_column(String(256), nullable=False, index=True)
    scope: Mapped[str] = mapped_column(String(64), nullable=False)
    outcome_definition: Mapped[str] = mapped_column(Text, nullable=False)
    analysis_horizon: Mapped[str] = mapped_column(String(256), nullable=False)
    classification: Mapped[str] = mapped_column(String(128), nullable=False)
    purpose_authorization_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    retention_policy_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    requested_methods: Mapped[list[str]] = mapped_column(JSON, nullable=False)
    created_by: Mapped[str] = mapped_column(String(256), nullable=False)
    lifecycle_state: Mapped[str] = mapped_column(String(64), nullable=False)
    hold_reason: Mapped[str | None] = mapped_column(Text, nullable=True)
    aggregate_version: Mapped[int] = mapped_column(Integer, nullable=False, default=1)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class EvidenceBindingRow(Base):
    __tablename__ = "evidence_bindings"
    __table_args__ = (UniqueConstraint("analysis_case_id", "evidence_package_reference", "package_version",
                                      name="uq_case_evidence_version"),)
    binding_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    analysis_case_id: Mapped[str] = mapped_column(String(128), ForeignKey("analysis_cases.analysis_case_id"), nullable=False, index=True)
    evidence_package_reference: Mapped[str] = mapped_column(String(1024), nullable=False)
    package_version: Mapped[int] = mapped_column(Integer, nullable=False)
    manifest_digest: Mapped[str] = mapped_column(String(256), nullable=False)
    integrity_receipt_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    purpose_id: Mapped[str] = mapped_column(String(256), nullable=False)
    classification: Mapped[str] = mapped_column(String(128), nullable=False)
    retention_policy_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    verification_status: Mapped[str] = mapped_column(String(64), nullable=False)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class HypothesisCandidateRow(Base):
    __tablename__ = "hypothesis_candidates"
    __table_args__ = (UniqueConstraint("analysis_case_id", "hypothesis_id", "version", name="uq_hypothesis_case_version"),)
    hypothesis_record_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    hypothesis_id: Mapped[str] = mapped_column(String(128), nullable=False)
    analysis_case_id: Mapped[str] = mapped_column(String(128), ForeignKey("analysis_cases.analysis_case_id"), nullable=False, index=True)
    version: Mapped[int] = mapped_column(Integer, nullable=False)
    statement: Mapped[str] = mapped_column(Text, nullable=False)
    falsifiable_implication: Mapped[str] = mapped_column(Text, nullable=False)
    supporting_evidence_references: Mapped[list[str]] = mapped_column(JSON, nullable=False)
    contradicting_evidence_references: Mapped[list[str]] = mapped_column(JSON, nullable=False)
    evidence_gaps: Mapped[list[str]] = mapped_column(JSON, nullable=False)
    assumptions: Mapped[list[str]] = mapped_column(JSON, nullable=False)
    alternative_explanations: Mapped[list[str]] = mapped_column(JSON, nullable=False)
    testability: Mapped[str] = mapped_column(String(64), nullable=False)
    evidence_coverage: Mapped[float] = mapped_column(Float, nullable=False)
    confidence_description: Mapped[str] = mapped_column(Text, nullable=False)
    uncertainty_description: Mapped[str] = mapped_column(Text, nullable=False)
    method_version: Mapped[str] = mapped_column(String(128), nullable=False)
    model_version_reference: Mapped[str | None] = mapped_column(String(512), nullable=True)
    review_state: Mapped[str] = mapped_column(String(64), nullable=False)
    created_by: Mapped[str] = mapped_column(String(256), nullable=False)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class MethodRunRequestRow(Base):
    __tablename__ = "method_run_requests"
    method_run_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    analysis_case_id: Mapped[str] = mapped_column(String(128), ForeignKey("analysis_cases.analysis_case_id"), nullable=False, index=True)
    method_type: Mapped[str] = mapped_column(String(64), nullable=False)
    method_profile_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    method_profile_version: Mapped[str] = mapped_column(String(64), nullable=False)
    dataset_readiness_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    model_version_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    model_approval_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    request_payload: Mapped[dict[str, Any]] = mapped_column(JSON, nullable=False)
    execution_status: Mapped[str] = mapped_column(String(128), nullable=False)
    profile_status: Mapped[str] = mapped_column(String(64), nullable=False)
    model_approval_status: Mapped[str] = mapped_column(String(64), nullable=False)
    dataset_readiness_status: Mapped[str] = mapped_column(String(64), nullable=False)
    created_by: Mapped[str] = mapped_column(String(256), nullable=False)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class ReviewDecisionRow(Base):
    __tablename__ = "review_decisions"
    review_decision_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    analysis_case_id: Mapped[str] = mapped_column(String(128), ForeignKey("analysis_cases.analysis_case_id"), nullable=False, index=True)
    reviewed_aggregate_version: Mapped[int] = mapped_column(Integer, nullable=False)
    reviewer_identity_reference: Mapped[str] = mapped_column(String(256), nullable=False)
    decision: Mapped[str] = mapped_column(String(64), nullable=False)
    rationale: Mapped[str] = mapped_column(Text, nullable=False)
    approved_purpose: Mapped[str] = mapped_column(String(256), nullable=False)
    approved_consumer_scopes: Mapped[list[str]] = mapped_column(JSON, nullable=False)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class AnalysisPackageRow(Base):
    __tablename__ = "analysis_packages"
    analysis_package_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    analysis_case_id: Mapped[str] = mapped_column(String(128), ForeignKey("analysis_cases.analysis_case_id"), nullable=False, index=True)
    package_version: Mapped[int] = mapped_column(Integer, nullable=False)
    reviewed_case_version: Mapped[int] = mapped_column(Integer, nullable=False)
    review_decision_reference: Mapped[str] = mapped_column(String(128), ForeignKey("review_decisions.review_decision_id"), nullable=False)
    approved_purpose: Mapped[str] = mapped_column(String(256), nullable=False)
    classification: Mapped[str] = mapped_column(String(128), nullable=False)
    retention_policy_reference: Mapped[str] = mapped_column(String(512), nullable=False)
    payload_json: Mapped[str] = mapped_column(Text, nullable=False)
    published_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class OutboxEventRow(Base):
    __tablename__ = "outbox_events"
    event_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    aggregate_type: Mapped[str] = mapped_column(String(128), nullable=False)
    aggregate_id: Mapped[str] = mapped_column(String(128), nullable=False, index=True)
    aggregate_version: Mapped[int] = mapped_column(Integer, nullable=False)
    event_type: Mapped[str] = mapped_column(String(256), nullable=False)
    event_version: Mapped[str] = mapped_column(String(16), nullable=False)
    occurred_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
    payload_json: Mapped[str] = mapped_column(Text, nullable=False)
    correlation_id: Mapped[str | None] = mapped_column(String(128), nullable=True)
    published_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    dispatch_status: Mapped[str] = mapped_column(String(32), nullable=False, default="PENDING", server_default="PENDING")
    dispatch_attempts: Mapped[int] = mapped_column(Integer, nullable=False, default=0, server_default="0")
    next_attempt_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    lease_expires_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    lease_owner: Mapped[str | None] = mapped_column(String(128), nullable=True)
    last_dispatch_error: Mapped[str | None] = mapped_column(Text, nullable=True)


class IdempotencyRow(Base):
    __tablename__ = "idempotency_keys"
    idempotency_key: Mapped[str] = mapped_column(String(256), primary_key=True)
    request_fingerprint: Mapped[str] = mapped_column(String(64), nullable=False)
    resource_type: Mapped[str] = mapped_column(String(64), nullable=False)
    resource_id: Mapped[str] = mapped_column(String(128), nullable=False)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class EvidencePackageReferenceInput(BaseModel):
    model_config = ConfigDict(extra="forbid")
    evidencePackageReference: str = Field(min_length=1, max_length=1024)
    packageVersion: int = Field(ge=1)
    manifestDigest: str = Field(min_length=1, max_length=256)
    integrityReceiptReference: str = Field(min_length=1, max_length=512)
    purposeId: str = Field(min_length=1, max_length=256)
    classification: str = Field(min_length=1, max_length=128)
    retentionPolicyReference: str = Field(min_length=1, max_length=512)


class AnalysisCaseInput(BaseModel):
    model_config = ConfigDict(extra="forbid")
    declaredPurpose: str = Field(min_length=1, max_length=256)
    scope: str = Field(pattern=r"^(aggregate_economic|enterprise_system|infrastructure_resilience|public_policy|service_resilience)$")
    outcomeDefinition: str = Field(min_length=1, max_length=2048)
    analysisHorizon: str = Field(min_length=1, max_length=256)
    evidencePackageReferences: list[EvidencePackageReferenceInput] = Field(min_length=1, max_length=100)
    requestedMethods: list[str] = Field(min_length=1, max_length=3)
    classification: str = Field(min_length=1, max_length=128)
    purposeAuthorizationReference: str = Field(min_length=1, max_length=512)
    retentionPolicyReference: str = Field(min_length=1, max_length=512)

    @field_validator("requestedMethods")
    @classmethod
    def validate_methods(cls, value: list[str]) -> list[str]:
        allowed = {"ABDUCTIVE_HYPOTHESIS", "CAUSAL_DISCOVERY", "COUNTERFACTUAL_ASSESSMENT"}
        if not value or len(set(value)) != len(value) or not set(value) <= allowed:
            raise ValueError("requestedMethods contains an unsupported or duplicate method")
        return value


class HypothesisCandidateInput(BaseModel):
    model_config = ConfigDict(extra="forbid")
    hypothesisId: str = Field(min_length=1, max_length=128)
    statement: str = Field(min_length=1, max_length=4000)
    falsifiableImplication: str = Field(min_length=1, max_length=2000)
    supportingEvidenceReferences: list[str] = Field(min_length=1, max_length=100)
    contradictingEvidenceReferences: list[str] = Field(default_factory=list, max_length=100)
    evidenceGaps: list[str] = Field(default_factory=list, max_length=100)
    assumptions: list[str] = Field(min_length=1, max_length=100)
    alternativeExplanations: list[str] = Field(default_factory=list, max_length=100)
    testability: str = Field(pattern=r"^(TESTABLE|PARTIALLY_TESTABLE|NOT_TESTABLE|INSUFFICIENT_EVIDENCE)$")
    evidenceCoverage: float = Field(ge=0, le=1)
    confidenceDescription: str = Field(min_length=1, max_length=1000)
    uncertaintyDescription: str = Field(min_length=1, max_length=2000)
    methodVersion: str = Field(min_length=1, max_length=128)
    modelVersionReference: str | None = Field(default=None, max_length=512)


class MethodRunInput(BaseModel):
    model_config = ConfigDict(extra="forbid")
    methodType: str = Field(pattern=r"^(ABDUCTIVE_HYPOTHESIS|CAUSAL_DISCOVERY|COUNTERFACTUAL_ASSESSMENT)$")
    methodProfileReference: str = Field(min_length=1, max_length=512)
    methodProfileVersion: str = Field(pattern=r"^[0-9]+\.[0-9]+\.[0-9]+$")
    datasetReadinessReference: str = Field(min_length=1, max_length=512)
    modelVersionReference: str = Field(min_length=1, max_length=512)
    modelApprovalReference: str = Field(min_length=1, max_length=512)
    requestPayload: dict[str, Any] = Field(default_factory=dict)

    @field_validator("requestPayload")
    @classmethod
    def limit_request_payload(cls, value: dict[str, Any]) -> dict[str, Any]:
        allowed = {"datasetReference", "variableDictionaryReference", "causalQuestion", "causalModelAssessmentReference", "estimand", "timeWindow", "outcomeVariable", "contrast", "aggregateScope", "timeHorizon", "unit"}
        if len(value) > 20 or not set(value) <= allowed:
            raise ValueError("requestPayload contains unsupported keys")
        for item in value.values():
            if isinstance(item, str) and len(item) > 512:
                raise ValueError("requestPayload string exceeds 512 characters")
            if isinstance(item, dict) and (len(item) > 10 or any(not isinstance(v, (str, int, float, bool)) for v in item.values())):
                raise ValueError("requestPayload nested values must be bounded scalar fields")
        return value


class ReviewDecisionInput(BaseModel):
    model_config = ConfigDict(extra="forbid")
    reviewedAggregateVersion: int = Field(ge=1)
    decision: str = Field(pattern=r"^(ACCEPT_FOR_PUBLICATION|REJECT|HOLD)$")
    rationale: str = Field(min_length=1, max_length=4000)
    approvedPurpose: str = Field(min_length=1, max_length=256)
    approvedConsumerScopes: list[str] = Field(default_factory=list, max_length=10)
    reviewerIdentityReference: str = Field(min_length=1, max_length=256)

    @field_validator("approvedConsumerScopes")
    @classmethod
    def validate_consumer_scopes(cls, value: list[str]) -> list[str]:
        allowed = {"DECISION_SUPPORT", "PLANNING_ANALYSIS", "ENTERPRISE_REVIEW"}
        if len(set(value)) != len(value) or not set(value) <= allowed:
            raise ValueError("unsupported or duplicate consumer scope")
        return value


def make_engine(database_url: str) -> Engine:
    if database_url.startswith("sqlite") and ":memory:" in database_url:
        engine = create_engine(database_url, connect_args={"check_same_thread": False}, poolclass=StaticPool)
    elif database_url.startswith("sqlite"):
        engine = create_engine(database_url, connect_args={"check_same_thread": False})
    else:
        return create_engine(database_url, pool_pre_ping=True)

    @event.listens_for(engine, "connect")
    def enable_sqlite_foreign_keys(dbapi_connection: Any, _connection_record: Any) -> None:
        cursor = dbapi_connection.cursor()
        cursor.execute("PRAGMA foreign_keys=ON")
        cursor.close()

    return engine


def authorization_context(
    request: Request,
    principal: str | None = Header(default=None, alias="X-KAFIL-Principal"),
    scopes: str | None = Header(default=None, alias="X-KAFIL-Scopes"),
    purpose: str | None = Header(default=None, alias="X-KAFIL-Purpose"),
    authorization_ref: str | None = Header(default=None, alias="X-KAFIL-Authorization-Ref"),
) -> dict[str, Any]:
    adapter = request.app.state.authorization_context_adapter
    try:
        context = adapter.resolve(
            principal=principal, scopes=scopes, purpose=purpose,
            authorization_reference=authorization_ref,
        )
    except Exception:
        context = None
    required = {"principal", "scopes", "purpose", "authorization_ref"}
    if not isinstance(context, dict) or not required <= context.keys():
        raise HTTPException(status_code=401, detail="trusted authorization adapter did not verify the request")
    principal_value = context.get("principal")
    purpose_value = context.get("purpose")
    authorization_value = context.get("authorization_ref")
    scopes_value = context.get("scopes")
    if not all(isinstance(value, str) and value.strip() for value in
               (principal_value, purpose_value, authorization_value)):
        raise HTTPException(status_code=401, detail="trusted authorization context is incomplete")
    if isinstance(scopes_value, str):
        scopes_set = {value.strip() for value in scopes_value.split() if value.strip()}
    elif isinstance(scopes_value, (set, frozenset, list, tuple)):
        scopes_set = {value for value in scopes_value if isinstance(value, str) and value.strip()}
    else:
        scopes_set = set()
    if not scopes_set:
        raise HTTPException(status_code=401, detail="trusted authorization context contains no scopes")
    return {**context, "principal": principal_value, "scopes": scopes_set,
            "purpose": purpose_value, "authorization_ref": authorization_value}


def require_scope(context: dict[str, Any], scope: str) -> None:
    if scope not in context["scopes"]:
        raise HTTPException(status_code=403, detail="required scope is missing")


def request_fingerprint(payload: dict[str, Any]) -> str:
    canonical = json.dumps(payload, sort_keys=True, separators=(",", ":"), ensure_ascii=False)
    return hashlib.sha256(canonical.encode("utf-8")).hexdigest()


def replay_idempotency(session: Session, key: str, fingerprint: str, resource_type: str) -> str | None:
    existing = session.get(IdempotencyRow, key)
    if existing is None:
        return None
    if existing.request_fingerprint != fingerprint or existing.resource_type != resource_type:
        raise HTTPException(status_code=409, detail="idempotency key reused for a different request")
    return existing.resource_id


def store_idempotency(session: Session, key: str, fingerprint: str, resource_type: str,
                      resource_id: str, now: datetime) -> None:
    session.add(IdempotencyRow(idempotency_key=key, request_fingerprint=fingerprint,
                               resource_type=resource_type, resource_id=resource_id, created_at=now))


def verify_evidence_reference(app: FastAPI, reference: EvidencePackageReferenceInput) -> bool:
    # A configured FUS-05 adapter must explicitly return True; exceptions fail closed.
    verifier = app.state.evidence_verifier
    try:
        if callable(verifier):
            return verifier(reference) is True
        return verifier.verify(reference) is True
    except Exception:
        return False


def evidence_key(reference: str, version: int) -> str:
    return f"{reference}@{version}"


def case_to_output(session: Session, row: AnalysisCaseRow) -> dict[str, Any]:
    bindings = session.execute(select(EvidenceBindingRow).where(
        EvidenceBindingRow.analysis_case_id == row.analysis_case_id)).scalars().all()
    hypotheses = session.execute(select(HypothesisCandidateRow).where(
        HypothesisCandidateRow.analysis_case_id == row.analysis_case_id)).scalars().all()
    runs = session.execute(select(MethodRunRequestRow).where(
        MethodRunRequestRow.analysis_case_id == row.analysis_case_id)).scalars().all()
    return {
        "analysisCaseId": row.analysis_case_id, "schemaVersion": "1.0.0",
        "aggregateVersion": row.aggregate_version, "ownerContext": "BC-KNW",
        "declaredPurpose": row.declared_purpose, "scope": row.scope,
        "outcomeDefinition": row.outcome_definition, "analysisHorizon": row.analysis_horizon,
        "evidencePackageReferences": [
            {"evidencePackageReference": b.evidence_package_reference, "packageVersion": b.package_version,
             "manifestDigest": b.manifest_digest, "integrityReceiptReference": b.integrity_receipt_reference,
             "verificationStatus": b.verification_status, "purposeId": b.purpose_id,
             "classification": b.classification, "retentionPolicyReference": b.retention_policy_reference}
            for b in bindings
        ],
        "requestedMethods": row.requested_methods, "classification": row.classification,
        "purposeAuthorizationReference": row.purpose_authorization_reference,
        "retentionPolicyReference": row.retention_policy_reference, "state": row.lifecycle_state,
        "holdReason": row.hold_reason, "createdBy": row.created_by,
        "createdAt": row.created_at, "updatedAt": row.updated_at,
        "hypothesisCandidates": [{"hypothesisId": h.hypothesis_id, "version": h.version,
                                  "statement": h.statement, "falsifiableImplication": h.falsifiable_implication,
                                  "supportingEvidenceReferences": h.supporting_evidence_references,
                                  "contradictingEvidenceReferences": h.contradicting_evidence_references,
                                  "evidenceGapReferences": h.evidence_gaps, "assumptions": h.assumptions,
                                  "alternativeExplanations": h.alternative_explanations,
                                  "testability": h.testability, "evidenceCoverage": h.evidence_coverage,
                                  "confidenceDescription": h.confidence_description,
                                  "uncertaintyDescription": h.uncertainty_description,
                                  "methodVersion": h.method_version,
                                  "modelVersionReference": h.model_version_reference,
                                  "reviewState": h.review_state, "provenanceReference": f"analysis-case:{row.analysis_case_id}"} for h in hypotheses],
        "methodRunRequests": [{"methodRunId": x.method_run_id, "methodType": x.method_type,
                               "methodProfileReference": x.method_profile_reference,
                               "methodProfileVersion": x.method_profile_version,
                               "datasetReadinessReference": x.dataset_readiness_reference,
                               "modelVersionReference": x.model_version_reference,
                               "modelApprovalReference": x.model_approval_reference,
                               "executionStatus": x.execution_status, "profileStatus": x.profile_status,
                               "modelApprovalStatus": x.model_approval_status,
                               "datasetReadinessStatus": x.dataset_readiness_status} for x in runs],
    }


def all_evidence_verified(session: Session, app: FastAPI, case_id: str) -> bool:
    bindings = session.execute(select(EvidenceBindingRow).where(
        EvidenceBindingRow.analysis_case_id == case_id)).scalars().all()
    if not bindings:
        return False
    valid = True
    for binding in bindings:
        reference = EvidencePackageReferenceInput(
            evidencePackageReference=binding.evidence_package_reference,
            packageVersion=binding.package_version, manifestDigest=binding.manifest_digest,
            integrityReceiptReference=binding.integrity_receipt_reference, purposeId=binding.purpose_id,
            classification=binding.classification, retentionPolicyReference=binding.retention_policy_reference,
        )
        verified = verify_evidence_reference(app, reference)
        binding.verification_status = "VERIFIED_BY_CONFIGURED_ADAPTER" if verified else "PENDING_VERIFICATION"
        valid = valid and verified
    return valid


def create_app(
    database_url: str | None = None,
    create_schema: bool = False,
    evidence_verifier: Callable[[EvidencePackageReferenceInput], bool] | EvidencePackageVerifier | None = None,
    authorization_context_adapter: AuthorizationContextAdapter | None = None,
    method_profile_verifier: MethodProfileApprovalVerifier | None = None,
    model_approval_verifier: ModelApprovalVerifier | None = None,
    dataset_readiness_verifier: DatasetReadinessVerifier | None = None,
) -> FastAPI:
    app = FastAPI(title="KAFIL KNW-01 Analysis", version="0.1.0",
                  description="Governed analysis workflow prototype; no AI/causal worker or production trust adapter is included.")
    url = database_url or os.getenv("KAFIL_DATABASE_URL",
        "postgresql+psycopg://kafil:kafil@localhost:5432/kafil_knw")
    engine = make_engine(url)
    app.state.engine = engine
    app.state.session_factory = sessionmaker(bind=engine, autoflush=False, expire_on_commit=False)
    app.state.evidence_verifier = evidence_verifier or DenyAllEvidencePackageVerifier()
    app.state.authorization_context_adapter = authorization_context_adapter or DenyAllAuthorizationContextAdapter()
    app.state.method_profile_verifier = method_profile_verifier or DenyAllMethodProfileApprovalVerifier()
    app.state.model_approval_verifier = model_approval_verifier or DenyAllModelApprovalVerifier()
    app.state.dataset_readiness_verifier = dataset_readiness_verifier or DenyAllDatasetReadinessVerifier()

    if create_schema:
        Base.metadata.create_all(engine)

    def get_session(request: Request) -> Generator[Session, None, None]:
        session = request.app.state.session_factory()
        try:
            yield session
        finally:
            session.close()

    def get_case(session: Session, case_id: str) -> AnalysisCaseRow:
        row = session.execute(select(AnalysisCaseRow).where(AnalysisCaseRow.analysis_case_id == case_id).with_for_update()).scalar_one_or_none()
        if row is None:
            raise HTTPException(status_code=404, detail="AnalysisCase not found")
        return row

    def authorize_case(context: dict[str, Any], row: AnalysisCaseRow, scope: str) -> None:
        require_scope(context, scope)
        if row.declared_purpose != context["purpose"]:
            raise HTTPException(status_code=403, detail="AnalysisCase is outside authorized purpose")
        owner_only_scopes = {
            "analysis-case:revalidate", "hypothesis:write", "method-run:request", "analysis-case:submit"
        }
        if scope in owner_only_scopes and row.created_by != str(context["principal"]):
            raise HTTPException(status_code=403, detail="only the AnalysisCase owner may perform this operation")

    @app.get("/health/live", tags=["health"])
    def liveness() -> dict[str, str]:
        return {"status": "alive"}

    @app.get("/health/ready", tags=["health"])
    def readiness(session: Session = Depends(get_session)) -> dict[str, str]:
        try:
            session.execute(select(1))
        except Exception as exc:
            raise HTTPException(status_code=503, detail="database unavailable") from exc
        return {"status": "ready"}

    @app.post("/v1/analysis-cases", tags=["analysis-cases"])
    def create_case(body: AnalysisCaseInput, response: Response,
                    idempotency_key: str = Header(alias="Idempotency-Key", min_length=8, max_length=256),
                    context: dict[str, Any] = Depends(authorization_context),
                    session: Session = Depends(get_session)) -> dict[str, Any]:
        require_scope(context, "analysis-case:write")
        if body.declaredPurpose != context["purpose"] or body.purposeAuthorizationReference != context["authorization_ref"]:
            raise HTTPException(status_code=403, detail="purpose or authorization reference mismatch")
        if any(x.purposeId != body.declaredPurpose or
               x.classification != body.classification or
               x.retentionPolicyReference != body.retentionPolicyReference
               for x in body.evidencePackageReferences):
            raise HTTPException(status_code=403, detail="evidence purpose/classification mismatch")
        payload = body.model_dump(mode="json")
        fingerprint = request_fingerprint(payload)
        replay = replay_idempotency(session, idempotency_key, fingerprint, "AnalysisCase")
        if replay:
            existing = session.get(AnalysisCaseRow, replay)
            if existing is None:
                raise HTTPException(status_code=409, detail="idempotency receipt references missing AnalysisCase")
            if existing.created_by != str(context["principal"]) or existing.declared_purpose != context["purpose"]:
                raise HTTPException(status_code=403, detail="idempotent AnalysisCase replay is not visible to this principal")
            response.status_code = 200
            return case_to_output(session, existing)

        now, case_id = datetime.now(timezone.utc), str(uuid4())
        verification = [verify_evidence_reference(app, x) for x in body.evidencePackageReferences]
        verified_all = all(verification)
        row = AnalysisCaseRow(
            analysis_case_id=case_id, declared_purpose=body.declaredPurpose, scope=body.scope,
            outcome_definition=body.outcomeDefinition, analysis_horizon=body.analysisHorizon,
            classification=body.classification, purpose_authorization_reference=body.purposeAuthorizationReference,
            retention_policy_reference=body.retentionPolicyReference, requested_methods=body.requestedMethods,
            created_by=str(context["principal"]), lifecycle_state="EVIDENCE_BOUND" if verified_all else "HOLD",
            hold_reason=None if verified_all else "FUS-05 verification adapter unavailable or evidence reference not verified",
            aggregate_version=1, created_at=now, updated_at=now,
        )
        try:
            session.add(row)
            for ref, verified in zip(body.evidencePackageReferences, verification, strict=True):
                session.add(EvidenceBindingRow(
                    binding_id=str(uuid4()), analysis_case_id=case_id,
                    evidence_package_reference=ref.evidencePackageReference, package_version=ref.packageVersion,
                    manifest_digest=ref.manifestDigest, integrity_receipt_reference=ref.integrityReceiptReference,
                    purpose_id=ref.purposeId, classification=ref.classification,
                    retention_policy_reference=ref.retentionPolicyReference,
                    verification_status="VERIFIED_BY_CONFIGURED_ADAPTER" if verified else "PENDING_VERIFICATION",
                    created_at=now,
                ))
            store_idempotency(session, idempotency_key, fingerprint, "AnalysisCase", case_id, now)
            session.commit()
        except Exception as exc:
            session.rollback()
            raise HTTPException(status_code=409, detail="AnalysisCase conflict; reconcile before retry") from exc
        response.status_code = 201 if verified_all else 202
        return case_to_output(session, row)

    @app.post("/v1/analysis-cases/{analysis_case_id}/revalidate-evidence", status_code=202, tags=["analysis-cases"])
    def revalidate_evidence(
        analysis_case_id: str,
        idempotency_key: str = Header(alias="Idempotency-Key", min_length=8, max_length=256),
        context: dict[str, Any] = Depends(authorization_context),
        session: Session = Depends(get_session),
    ) -> dict[str, Any]:
        row = get_case(session, analysis_case_id)
        authorize_case(context, row, "analysis-case:revalidate")
        if row.created_by != str(context["principal"]):
            raise HTTPException(status_code=403, detail="only the AnalysisCase owner may request evidence revalidation")
        if row.lifecycle_state not in {"HOLD", "EVIDENCE_BOUND"}:
            raise HTTPException(status_code=409, detail="evidence revalidation is not available in the current case state")
        fingerprint = request_fingerprint({"analysisCaseId": analysis_case_id, "action": "REVALIDATE_EVIDENCE"})
        replay = replay_idempotency(session, idempotency_key, fingerprint, "EvidenceRevalidation")
        if replay:
            return case_to_output(session, row)
        verified = all_evidence_verified(session, app, analysis_case_id)
        now = datetime.now(timezone.utc)
        row.aggregate_version += 1
        row.updated_at = now
        if verified:
            row.lifecycle_state = "EVIDENCE_BOUND"
            row.hold_reason = None
        else:
            row.lifecycle_state = "HOLD"
            row.hold_reason = "FUS-05 evidence authority/integrity verification remains unresolved"
        store_idempotency(session, idempotency_key, fingerprint, "EvidenceRevalidation", analysis_case_id, now)
        session.commit()
        return case_to_output(session, row)

    @app.get("/v1/analysis-cases/{analysis_case_id}", tags=["analysis-cases"])
    def read_case(analysis_case_id: str, context: dict[str, Any] = Depends(authorization_context),
                  session: Session = Depends(get_session)) -> dict[str, Any]:
        row = get_case(session, analysis_case_id)
        authorize_case(context, row, "analysis-case:read")
        return case_to_output(session, row)

    @app.post("/v1/analysis-cases/{analysis_case_id}/hypotheses", status_code=201, tags=["hypotheses"])
    def add_hypothesis(analysis_case_id: str, body: HypothesisCandidateInput, response: Response,
                       idempotency_key: str = Header(alias="Idempotency-Key", min_length=8, max_length=256),
                       context: dict[str, Any] = Depends(authorization_context),
                       session: Session = Depends(get_session)) -> dict[str, Any]:
        row = get_case(session, analysis_case_id)
        authorize_case(context, row, "hypothesis:write")
        if row.lifecycle_state not in {"EVIDENCE_BOUND", "DRAFT"}:
            raise HTTPException(status_code=409, detail="AnalysisCase is not accepting hypothesis candidates")
        if not all_evidence_verified(session, app, analysis_case_id):
            row.lifecycle_state, row.hold_reason = "HOLD", "EvidencePackage verification did not pass"
            row.aggregate_version += 1
            row.updated_at = datetime.now(timezone.utc)
            session.commit()
            raise HTTPException(status_code=423, detail="FUS-05 evidence verification required")
        bindings = session.execute(select(EvidenceBindingRow).where(
            EvidenceBindingRow.analysis_case_id == analysis_case_id)).scalars().all()
        allowed = {evidence_key(x.evidence_package_reference, x.package_version) for x in bindings}
        refs = set(body.supportingEvidenceReferences + body.contradictingEvidenceReferences)
        if not refs or not refs <= allowed:
            raise HTTPException(status_code=422, detail="hypothesis references must resolve to this case's immutable evidence bindings")
        payload = body.model_dump(mode="json")
        fingerprint = request_fingerprint(payload)
        replay = replay_idempotency(session, idempotency_key, fingerprint, "HypothesisCandidate")
        if replay:
            existing = session.execute(select(HypothesisCandidateRow).where(
                HypothesisCandidateRow.hypothesis_record_id == replay,
                HypothesisCandidateRow.analysis_case_id == analysis_case_id)).scalar_one_or_none()
            if existing is None:
                raise HTTPException(status_code=409, detail="idempotency receipt references missing hypothesis")
            response.status_code = 200
            return {"hypothesisId": existing.hypothesis_id, "version": existing.version,
                    "reviewState": existing.review_state}
        versions = session.execute(select(HypothesisCandidateRow).where(
            HypothesisCandidateRow.analysis_case_id == analysis_case_id,
            HypothesisCandidateRow.hypothesis_id == body.hypothesisId)).scalars().all()
        now, version = datetime.now(timezone.utc), max((x.version for x in versions), default=0) + 1
        candidate = HypothesisCandidateRow(
            hypothesis_record_id=str(uuid4()), hypothesis_id=body.hypothesisId,
            analysis_case_id=analysis_case_id, version=version,
            statement=body.statement, falsifiable_implication=body.falsifiableImplication,
            supporting_evidence_references=body.supportingEvidenceReferences,
            contradicting_evidence_references=body.contradictingEvidenceReferences,
            evidence_gaps=body.evidenceGaps, assumptions=body.assumptions,
            alternative_explanations=body.alternativeExplanations,
            testability=body.testability, evidence_coverage=body.evidenceCoverage,
            confidence_description=body.confidenceDescription, uncertainty_description=body.uncertaintyDescription,
            method_version=body.methodVersion, model_version_reference=body.modelVersionReference,
            review_state="PENDING_REVIEW",
            created_by=str(context["principal"]), created_at=now,
        )
        try:
            session.add(candidate)
            row.aggregate_version += 1
            row.updated_at = now
            store_idempotency(session, idempotency_key, fingerprint, "HypothesisCandidate", candidate.hypothesis_record_id, now)
            session.commit()
        except Exception as exc:
            session.rollback()
            raise HTTPException(status_code=409, detail="hypothesis candidate conflict") from exc
        return {"hypothesisId": candidate.hypothesis_id, "version": candidate.version,
                "reviewState": candidate.review_state}

    @app.get("/v1/analysis-cases/{analysis_case_id}/hypotheses", tags=["hypotheses"])
    def list_hypotheses(analysis_case_id: str,
                        context: dict[str, Any] = Depends(authorization_context),
                        session: Session = Depends(get_session)) -> dict[str, Any]:
        row = get_case(session, analysis_case_id)
        authorize_case(context, row, "analysis-case:read")
        items = session.execute(select(HypothesisCandidateRow).where(
            HypothesisCandidateRow.analysis_case_id == analysis_case_id
        ).order_by(HypothesisCandidateRow.hypothesis_id, HypothesisCandidateRow.version)).scalars().all()
        return {"items": [
            {"hypothesisId": h.hypothesis_id, "version": h.version, "analysisCaseReference": analysis_case_id,
             "statement": h.statement, "scope": row.scope, "falsifiableImplication": h.falsifiable_implication,
             "supportingEvidenceReferences": h.supporting_evidence_references,
             "contradictingEvidenceReferences": h.contradicting_evidence_references,
             "evidenceGapReferences": h.evidence_gaps, "assumptions": h.assumptions,
             "alternativeExplanations": h.alternative_explanations, "testability": h.testability,
             "evidenceCoverage": h.evidence_coverage, "confidenceDescription": h.confidence_description,
             "uncertaintyDescription": h.uncertainty_description, "methodVersion": h.method_version,
             "modelVersionReference": h.model_version_reference, "reviewState": h.review_state,
             "provenanceReference": f"analysis-case:{analysis_case_id}", "createdAt": h.created_at} for h in items
        ]}

    @app.post("/v1/analysis-cases/{analysis_case_id}/method-runs", status_code=202, tags=["method-runs"])
    def record_method_run(analysis_case_id: str, body: MethodRunInput,
                          idempotency_key: str = Header(alias="Idempotency-Key", min_length=8, max_length=256),
                          context: dict[str, Any] = Depends(authorization_context),
                          session: Session = Depends(get_session)) -> dict[str, str]:
        row = get_case(session, analysis_case_id)
        authorize_case(context, row, "method-run:request")
        expected_method_type = METHOD_PROFILE_METHOD_TYPES.get(body.methodProfileReference)
        if expected_method_type is None:
            raise HTTPException(status_code=422, detail="method profile is not present in the governed KNW method catalogue")
        if expected_method_type != body.methodType or body.methodProfileVersion != METHOD_PROFILE_VERSION:
            raise HTTPException(status_code=422, detail="method profile family or exact version does not match the request")
        if body.methodType not in row.requested_methods:
            raise HTTPException(status_code=403, detail="method was not declared in the AnalysisCase")
        if row.lifecycle_state not in {"EVIDENCE_BOUND", "DRAFT"} or not all_evidence_verified(session, app, analysis_case_id):
            raise HTTPException(status_code=423, detail="evidence and case must be verified before method request")
        payload = body.model_dump(mode="json")
        fingerprint = request_fingerprint(payload)
        replay = replay_idempotency(session, idempotency_key, fingerprint, "MethodRunRequest")
        if replay:
            existing = session.get(MethodRunRequestRow, replay)
            if existing is None or existing.analysis_case_id != analysis_case_id:
                raise HTTPException(status_code=409, detail="idempotency receipt references missing method request")
            return {"methodRunId": existing.method_run_id, "executionStatus": existing.execution_status,
                    "profileStatus": existing.profile_status, "modelApprovalStatus": existing.model_approval_status,
                    "datasetReadinessStatus": existing.dataset_readiness_status}
        now, run_id = datetime.now(timezone.utc), str(uuid4())
        profile_approved = safe_adapter_verify(
            app.state.method_profile_verifier,
            body.methodProfileReference, body.methodProfileVersion, row.declared_purpose,
        )
        model_approved = safe_adapter_verify(
            app.state.model_approval_verifier,
            body.modelVersionReference, body.modelApprovalReference,
            body.methodProfileReference, row.declared_purpose, row.classification,
        )
        dataset_reference = body.requestPayload.get("datasetReference")
        dataset_ready = safe_adapter_verify(
            app.state.dataset_readiness_verifier,
            body.datasetReadinessReference, dataset_reference,
            row.scope, row.declared_purpose, row.classification,
        )
        run = MethodRunRequestRow(
            method_run_id=run_id, analysis_case_id=analysis_case_id, method_type=body.methodType,
            method_profile_reference=body.methodProfileReference, method_profile_version=body.methodProfileVersion,
            dataset_readiness_reference=body.datasetReadinessReference,
            model_version_reference=body.modelVersionReference, model_approval_reference=body.modelApprovalReference, request_payload=body.requestPayload,
            execution_status=METHOD_EXECUTION_STATUS,
            profile_status="APPROVED_BY_SYS_PLT_003" if profile_approved else "PROPOSED_NOT_APPROVED",
            model_approval_status="VERIFIED_BY_SYS_PLT_004" if model_approved else "UNVERIFIED_BY_SYS_PLT_004",
            dataset_readiness_status="READY_BY_TRUSTED_DATASET_GATE" if dataset_ready else "REFERENCE_ONLY_NOT_ASSESSED",
            created_by=str(context["principal"]), created_at=now,
        )
        session.add(run)
        store_idempotency(session, idempotency_key, fingerprint, "MethodRunRequest", run_id, now)
        session.commit()
        return {"methodRunId": run_id, "executionStatus": run.execution_status,
                "profileStatus": run.profile_status, "modelApprovalStatus": run.model_approval_status,
                "datasetReadinessStatus": run.dataset_readiness_status}

    @app.post("/v1/analysis-cases/{analysis_case_id}/submit-for-review", status_code=202, tags=["review"])
    def submit_for_review(analysis_case_id: str, idempotency_key: str = Header(alias="Idempotency-Key", min_length=8, max_length=256),
                          context: dict[str, Any] = Depends(authorization_context),
                          session: Session = Depends(get_session)) -> dict[str, Any]:
        row = get_case(session, analysis_case_id)
        authorize_case(context, row, "analysis-case:submit")
        fp = request_fingerprint({"analysisCaseId": analysis_case_id, "action": "SUBMIT_FOR_REVIEW"})
        replay = replay_idempotency(session, idempotency_key, fp, "SubmitForReview")
        if replay:
            return case_to_output(session, row)
        if row.lifecycle_state not in {"EVIDENCE_BOUND", "DRAFT"}:
            raise HTTPException(status_code=409, detail="AnalysisCase cannot be submitted from this state")
        if not all_evidence_verified(session, app, analysis_case_id):
            row.lifecycle_state, row.hold_reason = "HOLD", "EvidencePackage verification did not pass"
            row.aggregate_version += 1
            row.updated_at = datetime.now(timezone.utc)
            session.commit()
            raise HTTPException(status_code=423, detail="FUS-05 evidence verification required")
        hypotheses = session.execute(select(HypothesisCandidateRow).where(
            HypothesisCandidateRow.analysis_case_id == analysis_case_id)).scalars().all()
        if not hypotheses:
            raise HTTPException(status_code=409, detail="at least one hypothesis candidate is required")
        now = datetime.now(timezone.utc)
        row.lifecycle_state, row.hold_reason = "HUMAN_REVIEW", None
        row.aggregate_version += 1
        row.updated_at = now
        store_idempotency(session, idempotency_key, fp, "SubmitForReview", analysis_case_id, now)
        session.commit()
        return case_to_output(session, row)

    @app.post("/v1/analysis-cases/{analysis_case_id}/review-decisions", status_code=202, tags=["review"])
    def review_case(analysis_case_id: str, body: ReviewDecisionInput, response: Response,
                    idempotency_key: str = Header(alias="Idempotency-Key", min_length=8, max_length=256),
                    correlation_id: str | None = Header(default=None, alias="X-Correlation-ID"),
                    context: dict[str, Any] = Depends(authorization_context),
                    session: Session = Depends(get_session)) -> dict[str, Any]:
        row = get_case(session, analysis_case_id)
        authorize_case(context, row, "analysis-case:review")
        if body.reviewerIdentityReference != str(context["principal"]) or body.reviewerIdentityReference == row.created_by:
            raise HTTPException(status_code=403, detail="reviewer identity mismatch or author/reviewer separation-of-duties violation")
        payload = body.model_dump(mode="json")
        fingerprint = request_fingerprint({"analysisCaseId": analysis_case_id, **payload})
        replay = replay_idempotency(session, idempotency_key, fingerprint, "ReviewDecision")
        if replay:
            package = session.execute(select(AnalysisPackageRow).where(
                AnalysisPackageRow.review_decision_reference == replay)).scalar_one_or_none()
            return {"reviewDecisionReference": replay,
                    "analysisPackageId": package.analysis_package_id if package else None,
                    "state": row.lifecycle_state}
        if row.lifecycle_state != "HUMAN_REVIEW" or body.reviewedAggregateVersion != row.aggregate_version:
            raise HTTPException(status_code=409, detail="review must target exact current aggregate version")
        if body.approvedPurpose != row.declared_purpose or body.approvedPurpose != context["purpose"]:
            raise HTTPException(status_code=403, detail="approved purpose mismatch")
        if body.decision == "ACCEPT_FOR_PUBLICATION" and not body.approvedConsumerScopes:
            raise HTTPException(status_code=422, detail="publication requires named consumer scopes")
        if body.decision == "ACCEPT_FOR_PUBLICATION":
            if not all_evidence_verified(session, app, analysis_case_id):
                raise HTTPException(status_code=423, detail="FUS-05 evidence verification required before publication")
            hypotheses = session.execute(select(HypothesisCandidateRow).where(
                HypothesisCandidateRow.analysis_case_id == analysis_case_id)).scalars().all()
            if not hypotheses:
                raise HTTPException(status_code=409, detail="no hypothesis candidates are available")

        now, decision_id = datetime.now(timezone.utc), str(uuid4())
        decision = ReviewDecisionRow(
            review_decision_id=decision_id, analysis_case_id=analysis_case_id,
            reviewed_aggregate_version=body.reviewedAggregateVersion,
            reviewer_identity_reference=body.reviewerIdentityReference, decision=body.decision,
            rationale=body.rationale, approved_purpose=body.approvedPurpose,
            approved_consumer_scopes=body.approvedConsumerScopes, created_at=now,
        )
        package: AnalysisPackageRow | None = None
        try:
            session.add(decision)
            # Materialize the review receipt before creating a package that references it.
            session.flush()
            row.aggregate_version += 1
            row.updated_at = now
            if body.decision == "ACCEPT_FOR_PUBLICATION":
                bindings = session.execute(select(EvidenceBindingRow).where(
                    EvidenceBindingRow.analysis_case_id == analysis_case_id)).scalars().all()
                hypotheses = session.execute(select(HypothesisCandidateRow).where(
                    HypothesisCandidateRow.analysis_case_id == analysis_case_id)).scalars().all()
                package_id = str(uuid4())
                package_payload = {
                    "analysisPackageId": package_id, "schemaVersion": "1.0.0",
                    "analysisCaseReference": analysis_case_id, "ownerContext": "BC-KNW",
                    "claimReferences": [],
                    "hypothesisReferences": [f"{h.hypothesis_id}@{h.version}" for h in hypotheses],
                    "causalModelAssessmentReferences": [], "counterfactualAssessmentReferences": [],
                    "evidencePackageReferences": [evidence_key(b.evidence_package_reference, b.package_version) for b in bindings],
                    "methodVersionReferences": sorted({h.method_version for h in hypotheses}),
                    "modelVersionReferences": sorted({h.model_version_reference for h in hypotheses if h.model_version_reference}),
                    "assumptions": sorted({a for h in hypotheses for a in h.assumptions}),
                    "contradictionsAndEvidenceGaps": sorted({r for h in hypotheses for r in h.contradicting_evidence_references + h.evidence_gaps}),
                    "confidenceSummary": "Analyst-authored description; not a calibrated probability.",
                    "uncertaintySummary": "See hypothesis-level uncertainty; no calibration claim is implied.",
                    "limitations": [
                        "This vertical slice does not execute LLM, causal-discovery or counterfactual workers.",
                        "Causal and counterfactual assessments remain pending approved method runtimes.",
                    ],
                    "provenanceReference": f"analysis-case:{analysis_case_id}@{body.reviewedAggregateVersion}",
                    "reviewState": "ACCEPTED_FOR_ANALYTICAL_USE",
                    "reviewDecisionReference": decision_id, "approvedPurpose": body.approvedPurpose,
                    "approvedConsumerScopes": body.approvedConsumerScopes, "classification": row.classification,
                    "retentionPolicyReference": row.retention_policy_reference, "publishedAt": now.isoformat(),
                }
                package = AnalysisPackageRow(
                    analysis_package_id=package_id, analysis_case_id=analysis_case_id,
                    package_version=1, reviewed_case_version=body.reviewedAggregateVersion,
                    review_decision_reference=decision_id, approved_purpose=body.approvedPurpose,
                    classification=row.classification, retention_policy_reference=row.retention_policy_reference,
                    payload_json=json.dumps(package_payload, sort_keys=True), published_at=now,
                )
                session.add(package)
                row.lifecycle_state = "PUBLISHED"
                event_id = str(uuid4())
                event_payload = {
                    "eventId": event_id, "eventType": "AnalysisPackagePublished", "eventVersion": "1.0",
                    "producerServiceId": "KAFIL-SVC-KNW-01", "aggregateId": analysis_case_id,
                    "aggregateVersion": row.aggregate_version, "schemaRef": "urn:kafil:schema:knw-analysis-event:1.0.0",
                    "authorizationReceiptReference": row.purpose_authorization_reference,
                    "purposeId": row.declared_purpose, "classification": row.classification,
                    "retentionPolicyReference": row.retention_policy_reference,
                    "occurredAt": now.isoformat(),
                    "correlationId": correlation_id or analysis_case_id, "causationId": None,
                    "idempotencyKey": idempotency_key, "partitionKey": analysis_case_id,
                    "lineageReference": package_payload["provenanceReference"],
                    "reviewDecisionReference": decision_id, "payloadReference": f"analysis-package:{package_id}@1",
                }
                session.add(OutboxEventRow(
                    event_id=event_id, aggregate_type="AnalysisCase", aggregate_id=analysis_case_id,
                    aggregate_version=row.aggregate_version, event_type="AnalysisPackagePublished",
                    event_version="1.0", occurred_at=now, payload_json=json.dumps(event_payload, sort_keys=True),
                    correlation_id=correlation_id,
                ))
            elif body.decision == "REJECT":
                row.lifecycle_state = "REJECTED"
            else:
                row.lifecycle_state, row.hold_reason = "HOLD", body.rationale
            store_idempotency(session, idempotency_key, fingerprint, "ReviewDecision", decision_id, now)
            session.commit()
        except Exception as exc:
            session.rollback()
            raise HTTPException(status_code=409, detail="review decision conflict; no publication was committed") from exc
        if correlation_id:
            response.headers["X-Correlation-ID"] = correlation_id
        return {"reviewDecisionReference": decision_id,
                "analysisPackageId": package.analysis_package_id if package else None,
                "state": row.lifecycle_state, "aggregateVersion": row.aggregate_version}

    @app.get("/v1/analysis-packages/{analysis_package_id}", tags=["analysis-packages"])
    def read_analysis_package(analysis_package_id: str,
                              context: dict[str, Any] = Depends(authorization_context),
                              session: Session = Depends(get_session)) -> dict[str, Any]:
        package = session.get(AnalysisPackageRow, analysis_package_id)
        if package is None:
            raise HTTPException(status_code=404, detail="AnalysisPackage not found")
        require_scope(context, "analysis-package:read")
        if package.approved_purpose != context["purpose"]:
            raise HTTPException(status_code=403, detail="AnalysisPackage is outside authorized purpose")
        package_payload = json.loads(package.payload_json)
        approved_scopes = package_payload.get("approvedConsumerScopes", [])
        claimed_consumer_scopes = {f"consumer-scope:{scope}" for scope in approved_scopes}
        if not (claimed_consumer_scopes & context["scopes"]):
            raise HTTPException(status_code=403, detail="no approved consumer scope is present in the caller authorization context")
        return package_payload

    return app


_allow_local_untrusted_headers = (
    os.getenv("KAFIL_ENVIRONMENT", "production").lower() == "development"
    and os.getenv("KAFIL_ALLOW_UNTRUSTED_TEST_HEADERS", "false").lower() == "true"
)
app = create_app(
    create_schema=os.getenv("KAFIL_AUTO_CREATE_SCHEMA", "false").lower() == "true",
    authorization_context_adapter=(
        PrototypeHeaderAuthorizationContextAdapter() if _allow_local_untrusted_headers else None
    ),
)
