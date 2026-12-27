"""Initial Source Intake persistence model.

Revision ID: 0001_initial
Revises:
"""
from alembic import op
import sqlalchemy as sa

revision = "0001_initial"
down_revision = None
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "source_records",
        sa.Column("source_record_id", sa.String(length=128), primary_key=True),
        sa.Column("source_system_id", sa.String(length=256), nullable=False),
        sa.Column("source_reference", sa.String(length=1024), nullable=False),
        sa.Column("collected_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("received_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("source_authorization_ref", sa.String(length=512), nullable=False),
        sa.Column("content_digest", sa.String(length=256), nullable=False),
        sa.Column("schema_version", sa.String(length=32), nullable=False),
        sa.Column("classification", sa.String(length=128), nullable=False),
        sa.Column("purpose_tag", sa.String(length=256), nullable=False),
        sa.Column("quality_status", sa.String(length=64), nullable=True),
        sa.Column("retention_policy_ref", sa.String(length=512), nullable=True),
        sa.Column("created_by", sa.String(length=256), nullable=False),
    )
    op.create_index("ix_source_records_source_system_id", "source_records", ["source_system_id"])
    op.create_table(
        "idempotency_keys",
        sa.Column("idempotency_key", sa.String(length=256), primary_key=True),
        sa.Column("request_fingerprint", sa.String(length=64), nullable=False),
        sa.Column("resource_id", sa.String(length=128), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
    )
    op.create_table(
        "outbox_events",
        sa.Column("event_id", sa.String(length=128), primary_key=True),
        sa.Column("aggregate_type", sa.String(length=128), nullable=False),
        sa.Column("aggregate_id", sa.String(length=128), nullable=False),
        sa.Column("event_type", sa.String(length=256), nullable=False),
        sa.Column("event_version", sa.Integer(), nullable=False),
        sa.Column("occurred_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("payload_json", sa.Text(), nullable=False),
        sa.Column("correlation_id", sa.String(length=128), nullable=True),
        sa.Column("published_at", sa.DateTime(timezone=True), nullable=True),
    )
    op.create_index("ix_outbox_events_aggregate_id", "outbox_events", ["aggregate_id"])


def downgrade() -> None:
    op.drop_index("ix_outbox_events_aggregate_id", table_name="outbox_events")
    op.drop_table("outbox_events")
    op.drop_table("idempotency_keys")
    op.drop_index("ix_source_records_source_system_id", table_name="source_records")
    op.drop_table("source_records")
