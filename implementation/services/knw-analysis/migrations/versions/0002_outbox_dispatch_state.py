"""Add durable transactional-outbox dispatch state."""

from alembic import op
import sqlalchemy as sa

revision = "0002_outbox_dispatch_state"
down_revision = "0001_knw_analysis"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.add_column(
        "outbox_events",
        sa.Column("dispatch_status", sa.String(32), nullable=False, server_default="PENDING"),
    )
    op.add_column(
        "outbox_events",
        sa.Column("dispatch_attempts", sa.Integer(), nullable=False, server_default="0"),
    )
    op.add_column("outbox_events", sa.Column("next_attempt_at", sa.DateTime(timezone=True), nullable=True))
    op.add_column("outbox_events", sa.Column("lease_expires_at", sa.DateTime(timezone=True), nullable=True))
    op.add_column("outbox_events", sa.Column("lease_owner", sa.String(128), nullable=True))
    op.add_column("outbox_events", sa.Column("last_dispatch_error", sa.Text(), nullable=True))
    op.create_index(
        "ix_outbox_events_dispatch_status_next_attempt",
        "outbox_events",
        ["dispatch_status", "next_attempt_at"],
    )


def downgrade() -> None:
    op.drop_index("ix_outbox_events_dispatch_status_next_attempt", table_name="outbox_events")
    op.drop_column("outbox_events", "last_dispatch_error")
    op.drop_column("outbox_events", "lease_owner")
    op.drop_column("outbox_events", "lease_expires_at")
    op.drop_column("outbox_events", "next_attempt_at")
    op.drop_column("outbox_events", "dispatch_attempts")
    op.drop_column("outbox_events", "dispatch_status")
