from __future__ import annotations

import hashlib
import json
import os
from datetime import datetime, timezone
from typing import Generator
from uuid import uuid4

from fastapi import Depends, FastAPI, Header, HTTPException, Request, Response, status
from pydantic import BaseModel, ConfigDict, Field, field_validator
from sqlalchemy import DateTime, Integer, String, Text, create_engine, select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import DeclarativeBase, Mapped, Session, mapped_column, sessionmaker
from sqlalchemy.pool import StaticPool


class Base(DeclarativeBase):
    pass


class SourceRecordRow(Base):
    __tablename__ = "source_records"
    source_record_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    source_system_id: Mapped[str] = mapped_column(String(256), nullable=False, index=True)
    source_reference: Mapped[str] = mapped_column(String(1024), nullable=False)
    collected_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
    received_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
    source_authorization_ref: Mapped[str] = mapped_column(String(512), nullable=False)
    content_digest: Mapped[str] = mapped_column(String(256), nullable=False)
    schema_version: Mapped[str] = mapped_column(String(32), nullable=False)
    classification: Mapped[str] = mapped_column(String(128), nullable=False)
    purpose_tag: Mapped[str] = mapped_column(String(256), nullable=False)
    quality_status: Mapped[str | None] = mapped_column(String(64), nullable=True)
    retention_policy_ref: Mapped[str | None] = mapped_column(String(512), nullable=True)
    created_by: Mapped[str] = mapped_column(String(256), nullable=False)


class OutboxEventRow(Base):
    __tablename__ = "outbox_events"
    event_id: Mapped[str] = mapped_column(String(128), primary_key=True)
    aggregate_type: Mapped[str] = mapped_column(String(128), nullable=False)
    aggregate_id: Mapped[str] = mapped_column(String(128), nullable=False, index=True)
    event_type: Mapped[str] = mapped_column(String(256), nullable=False)
    event_version: Mapped[int] = mapped_column(Integer, nullable=False, default=1)
    occurred_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
    payload_json: Mapped[str] = mapped_column(Text, nullable=False)
    correlation_id: Mapped[str | None] = mapped_column(String(128), nullable=True)
    published_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)


class IdempotencyRow(Base):
    __tablename__ = "idempotency_keys"
    idempotency_key: Mapped[str] = mapped_column(String(256), primary_key=True)
    request_fingerprint: Mapped[str] = mapped_column(String(64), nullable=False)
    resource_id: Mapped[str] = mapped_column(String(128), nullable=False)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)


class SourceRecordInput(BaseModel):
    model_config = ConfigDict(extra="forbid")
    sourceRecordId: str = Field(min_length=1, max_length=128)
    sourceSystemId: str = Field(min_length=1, max_length=256)
    sourceReference: str = Field(min_length=1, max_length=1024)
    collectedAt: datetime
    receivedAt: datetime
    sourceAuthorizationRef: str = Field(min_length=1, max_length=512)
    contentDigest: str = Field(min_length=1, max_length=256)
    schemaVersion: str = Field(pattern=r"^[0-9]+\.[0-9]+\.[0-9]+$")
    classification: str = Field(min_length=1, max_length=128)
    purposeTag: str = Field(min_length=1, max_length=256)
    qualityStatus: str | None = Field(default=None, max_length=64)
    retentionPolicyRef: str | None = Field(default=None, max_length=512)

    @field_validator("collectedAt", "receivedAt")
    @classmethod
    def require_timezone(cls, value: datetime) -> datetime:
        if value.tzinfo is None or value.utcoffset() is None:
            raise ValueError("timestamps must include a timezone")
        return value


class SourceRecordOutput(BaseModel):
    sourceRecordId: str
    sourceSystemId: str
    sourceReference: str
    collectedAt: datetime
    receivedAt: datetime
    sourceAuthorizationRef: str
    contentDigest: str
    schemaVersion: str
    classification: str
    purposeTag: str
    qualityStatus: str | None = None
    retentionPolicyRef: str | None = None


def make_engine(database_url: str) -> Engine:
    if database_url.startswith("sqlite") and ":memory:" in database_url:
        return create_engine(database_url, connect_args={"check_same_thread": False}, poolclass=StaticPool)
    if database_url.startswith("sqlite"):
        return create_engine(database_url, connect_args={"check_same_thread": False})
    return create_engine(database_url, pool_pre_ping=True)


def row_to_output(row: SourceRecordRow) -> SourceRecordOutput:
    return SourceRecordOutput(
        sourceRecordId=row.source_record_id, sourceSystemId=row.source_system_id,
        sourceReference=row.source_reference, collectedAt=row.collected_at,
        receivedAt=row.received_at, sourceAuthorizationRef=row.source_authorization_ref,
        contentDigest=row.content_digest, schemaVersion=row.schema_version,
        classification=row.classification, purposeTag=row.purpose_tag,
        qualityStatus=row.quality_status, retentionPolicyRef=row.retention_policy_ref,
    )


def authorization_context(
    principal: str | None = Header(default=None, alias="X-KAFIL-Principal"),
    scopes: str | None = Header(default=None, alias="X-KAFIL-Scopes"),
    purpose: str | None = Header(default=None, alias="X-KAFIL-Purpose"),
    authorization_ref: str | None = Header(default=None, alias="X-KAFIL-Authorization-Ref"),
) -> dict[str, str | set[str]]:
    # These are trusted-gateway claims, NOT cryptographic authentication.
    if not principal or not scopes or not purpose or not authorization_ref:
        raise HTTPException(status_code=401, detail="verified authorization context required")
    return {"principal": principal, "scopes": set(scopes.split()),
            "purpose": purpose, "authorization_ref": authorization_ref}


def require_scope(context: dict[str, str | set[str]], scope: str) -> None:
    if scope not in context["scopes"]:
        raise HTTPException(status_code=403, detail="required scope is missing")


def create_app(database_url: str | None = None, create_schema: bool = False) -> FastAPI:
    app = FastAPI(title="KAFIL Source Intake", version="0.1.0",
                  description="Authorized source metadata registration prototype; not a production auth boundary.")
    url = database_url or os.getenv("KAFIL_DATABASE_URL",
        "postgresql+psycopg://kafil:kafil@localhost:5432/kafil_source_intake")
    engine = make_engine(url)
    app.state.engine = engine
    app.state.session_factory = sessionmaker(bind=engine, autoflush=False, expire_on_commit=False)
    if create_schema:
        Base.metadata.create_all(engine)

    def get_session(request: Request) -> Generator[Session, None, None]:
        session = request.app.state.session_factory()
        try:
            yield session
        finally:
            session.close()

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

    @app.post("/v1/source-records", response_model=SourceRecordOutput,
              status_code=status.HTTP_201_CREATED, tags=["source-records"])
    def register_source_record(
        body: SourceRecordInput, response: Response,
        idempotency_key: str = Header(alias="Idempotency-Key", min_length=8, max_length=256),
        correlation_id: str | None = Header(default=None, alias="X-Correlation-ID"),
        context: dict[str, str | set[str]] = Depends(authorization_context),
        session: Session = Depends(get_session),
    ) -> SourceRecordOutput:
        require_scope(context, "source-record:write")
        if body.purposeTag != context["purpose"]:
            raise HTTPException(status_code=403, detail="record purpose does not match authorized purpose")
        if body.sourceAuthorizationRef != context["authorization_ref"]:
            raise HTTPException(status_code=403, detail="source authorization reference mismatch")

        canonical = json.dumps(body.model_dump(mode="json"), sort_keys=True, separators=(",", ":"))
        fingerprint = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
        existing_key = session.get(IdempotencyRow, idempotency_key)
        if existing_key:
            if existing_key.request_fingerprint != fingerprint:
                raise HTTPException(status_code=409, detail="idempotency key reused with different request")
            existing_record = session.get(SourceRecordRow, existing_key.resource_id)
            if existing_record is None:
                raise HTTPException(status_code=409, detail="idempotency receipt references missing resource")
            response.status_code = status.HTTP_200_OK
            return row_to_output(existing_record)

        if session.get(SourceRecordRow, body.sourceRecordId):
            raise HTTPException(status_code=409, detail="sourceRecordId already exists")

        now = datetime.now(timezone.utc)
        row = SourceRecordRow(
            source_record_id=body.sourceRecordId, source_system_id=body.sourceSystemId,
            source_reference=body.sourceReference, collected_at=body.collectedAt,
            received_at=body.receivedAt, source_authorization_ref=body.sourceAuthorizationRef,
            content_digest=body.contentDigest, schema_version=body.schemaVersion,
            classification=body.classification, purpose_tag=body.purposeTag,
            quality_status=body.qualityStatus, retention_policy_ref=body.retentionPolicyRef,
            created_by=str(context["principal"]),
        )
        event_payload = {
            "eventId": str(uuid4()), "eventType": "SourceRecordRegistered",
            "eventVersion": 1, "occurredAt": now.isoformat(),
            "sourceRecordId": body.sourceRecordId, "sourceSystemId": body.sourceSystemId,
            "schemaVersion": body.schemaVersion, "classification": body.classification,
            "purposeTag": body.purposeTag, "sourceAuthorizationRef": body.sourceAuthorizationRef,
            "createdBy": str(context["principal"]),
        }
        try:
            session.add(row)
            session.add(IdempotencyRow(idempotency_key=idempotency_key,
                request_fingerprint=fingerprint, resource_id=body.sourceRecordId, created_at=now))
            session.add(OutboxEventRow(
                event_id=event_payload["eventId"], aggregate_type="SourceRecord",
                aggregate_id=body.sourceRecordId, event_type="SourceRecordRegistered",
                event_version=1, occurred_at=now,
                payload_json=json.dumps(event_payload, sort_keys=True), correlation_id=correlation_id))
            session.commit()
        except Exception as exc:
            session.rollback()
            raise HTTPException(status_code=409, detail="source record conflict; review before retry") from exc

        if correlation_id:
            response.headers["X-Correlation-ID"] = correlation_id
        return row_to_output(row)

    @app.get("/v1/source-records/{source_record_id}", response_model=SourceRecordOutput,
             tags=["source-records"])
    def get_source_record(
        source_record_id: str,
        context: dict[str, str | set[str]] = Depends(authorization_context),
        session: Session = Depends(get_session),
    ) -> SourceRecordOutput:
        require_scope(context, "source-record:read")
        row = session.get(SourceRecordRow, source_record_id)
        if row is None:
            raise HTTPException(status_code=404, detail="source record not found")
        if row.purpose_tag != context["purpose"]:
            raise HTTPException(status_code=403, detail="record is outside authorized purpose")
        return row_to_output(row)

    return app


app = create_app(create_schema=os.getenv("KAFIL_AUTO_CREATE_SCHEMA", "false").lower() == "true")
