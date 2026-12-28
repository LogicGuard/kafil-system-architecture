"""KNW-01 initial relational model."""

from alembic import op
import sqlalchemy as sa

revision = "0001_knw_analysis"
down_revision = None
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "analysis_cases",
        sa.Column("analysis_case_id", sa.String(128), primary_key=True),
        sa.Column("declared_purpose", sa.String(256), nullable=False),
        sa.Column("scope", sa.String(64), nullable=False),
        sa.Column("outcome_definition", sa.Text(), nullable=False),
        sa.Column("analysis_horizon", sa.String(256), nullable=False),
        sa.Column("classification", sa.String(128), nullable=False),
        sa.Column("purpose_authorization_reference", sa.String(512), nullable=False),
        sa.Column("retention_policy_reference", sa.String(512), nullable=False),
        sa.Column("requested_methods", sa.JSON(), nullable=False),
        sa.Column("created_by", sa.String(256), nullable=False),
        sa.Column("lifecycle_state", sa.String(64), nullable=False),
        sa.Column("hold_reason", sa.Text(), nullable=True),
        sa.Column("aggregate_version", sa.Integer(), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("updated_at", sa.DateTime(timezone=True), nullable=False),
    )
    op.create_index("ix_analysis_cases_declared_purpose", "analysis_cases", ["declared_purpose"])

    op.create_table(
        "evidence_bindings",
        sa.Column("binding_id", sa.String(128), primary_key=True),
        sa.Column("analysis_case_id", sa.String(128), sa.ForeignKey("analysis_cases.analysis_case_id"), nullable=False),
        sa.Column("evidence_package_reference", sa.String(1024), nullable=False),
        sa.Column("package_version", sa.Integer(), nullable=False),
        sa.Column("manifest_digest", sa.String(256), nullable=False),
        sa.Column("integrity_receipt_reference", sa.String(512), nullable=False),
        sa.Column("purpose_id", sa.String(256), nullable=False),
        sa.Column("classification", sa.String(128), nullable=False),
        sa.Column("retention_policy_reference", sa.String(512), nullable=False),
        sa.Column("verification_status", sa.String(64), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
        sa.UniqueConstraint("analysis_case_id", "evidence_package_reference", "package_version",
                            name="uq_case_evidence_version"),
    )
    op.create_index("ix_evidence_bindings_analysis_case_id", "evidence_bindings", ["analysis_case_id"])

    op.create_table(
        "hypothesis_candidates",
        sa.Column("hypothesis_record_id", sa.String(128), primary_key=True),
        sa.Column("hypothesis_id", sa.String(128), nullable=False),
        sa.Column("analysis_case_id", sa.String(128), sa.ForeignKey("analysis_cases.analysis_case_id"), nullable=False),
        sa.Column("version", sa.Integer(), nullable=False),
        sa.Column("statement", sa.Text(), nullable=False),
        sa.Column("falsifiable_implication", sa.Text(), nullable=False),
        sa.Column("supporting_evidence_references", sa.JSON(), nullable=False),
        sa.Column("contradicting_evidence_references", sa.JSON(), nullable=False),
        sa.Column("evidence_gaps", sa.JSON(), nullable=False),
        sa.Column("assumptions", sa.JSON(), nullable=False),
        sa.Column("alternative_explanations", sa.JSON(), nullable=False),
        sa.Column("testability", sa.String(64), nullable=False),
        sa.Column("evidence_coverage", sa.Float(), nullable=False),
        sa.Column("confidence_description", sa.Text(), nullable=False),
        sa.Column("uncertainty_description", sa.Text(), nullable=False),
        sa.Column("method_version", sa.String(128), nullable=False),
        sa.Column("model_version_reference", sa.String(512), nullable=True),
        sa.Column("review_state", sa.String(64), nullable=False),
        sa.Column("created_by", sa.String(256), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
        sa.UniqueConstraint("analysis_case_id", "hypothesis_id", "version", name="uq_hypothesis_case_version"),
    )
    op.create_index("ix_hypothesis_candidates_analysis_case_id", "hypothesis_candidates", ["analysis_case_id"])

    op.create_table(
        "method_run_requests",
        sa.Column("method_run_id", sa.String(128), primary_key=True),
        sa.Column("analysis_case_id", sa.String(128), sa.ForeignKey("analysis_cases.analysis_case_id"), nullable=False),
        sa.Column("method_type", sa.String(64), nullable=False),
        sa.Column("method_profile_reference", sa.String(512), nullable=False),
        sa.Column("method_profile_version", sa.String(64), nullable=False),
        sa.Column("dataset_readiness_reference", sa.String(512), nullable=False),
        sa.Column("model_version_reference", sa.String(512), nullable=False),
        sa.Column("model_approval_reference", sa.String(512), nullable=False),
        sa.Column("request_payload", sa.JSON(), nullable=False),
        sa.Column("execution_status", sa.String(128), nullable=False),
        sa.Column("profile_status", sa.String(64), nullable=False),
        sa.Column("model_approval_status", sa.String(64), nullable=False),
        sa.Column("dataset_readiness_status", sa.String(64), nullable=False),
        sa.Column("created_by", sa.String(256), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
    )
    op.create_index("ix_method_run_requests_analysis_case_id", "method_run_requests", ["analysis_case_id"])

    op.create_table(
        "review_decisions",
        sa.Column("review_decision_id", sa.String(128), primary_key=True),
        sa.Column("analysis_case_id", sa.String(128), sa.ForeignKey("analysis_cases.analysis_case_id"), nullable=False),
        sa.Column("reviewed_aggregate_version", sa.Integer(), nullable=False),
        sa.Column("reviewer_identity_reference", sa.String(256), nullable=False),
        sa.Column("decision", sa.String(64), nullable=False),
        sa.Column("rationale", sa.Text(), nullable=False),
        sa.Column("approved_purpose", sa.String(256), nullable=False),
        sa.Column("approved_consumer_scopes", sa.JSON(), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
    )
    op.create_index("ix_review_decisions_analysis_case_id", "review_decisions", ["analysis_case_id"])

    op.create_table(
        "analysis_packages",
        sa.Column("analysis_package_id", sa.String(128), primary_key=True),
        sa.Column("analysis_case_id", sa.String(128), sa.ForeignKey("analysis_cases.analysis_case_id"), nullable=False),
        sa.Column("package_version", sa.Integer(), nullable=False),
        sa.Column("reviewed_case_version", sa.Integer(), nullable=False),
        sa.Column("review_decision_reference", sa.String(128), sa.ForeignKey("review_decisions.review_decision_id"), nullable=False),
        sa.Column("approved_purpose", sa.String(256), nullable=False),
        sa.Column("classification", sa.String(128), nullable=False),
        sa.Column("retention_policy_reference", sa.String(512), nullable=False),
        sa.Column("payload_json", sa.Text(), nullable=False),
        sa.Column("published_at", sa.DateTime(timezone=True), nullable=False),
    )
    op.create_index("ix_analysis_packages_analysis_case_id", "analysis_packages", ["analysis_case_id"])

    op.create_table(
        "outbox_events",
        sa.Column("event_id", sa.String(128), primary_key=True),
        sa.Column("aggregate_type", sa.String(128), nullable=False),
        sa.Column("aggregate_id", sa.String(128), nullable=False),
        sa.Column("aggregate_version", sa.Integer(), nullable=False),
        sa.Column("event_type", sa.String(256), nullable=False),
        sa.Column("event_version", sa.String(16), nullable=False),
        sa.Column("occurred_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("payload_json", sa.Text(), nullable=False),
        sa.Column("correlation_id", sa.String(128), nullable=True),
        sa.Column("published_at", sa.DateTime(timezone=True), nullable=True),
    )
    op.create_index("ix_outbox_events_aggregate_id", "outbox_events", ["aggregate_id"])

    op.create_table(
        "idempotency_keys",
        sa.Column("idempotency_key", sa.String(256), primary_key=True),
        sa.Column("request_fingerprint", sa.String(64), nullable=False),
        sa.Column("resource_type", sa.String(64), nullable=False),
        sa.Column("resource_id", sa.String(128), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
    )


def downgrade() -> None:
    op.drop_table("idempotency_keys")
    op.drop_index("ix_outbox_events_aggregate_id", table_name="outbox_events")
    op.drop_table("outbox_events")
    op.drop_index("ix_analysis_packages_analysis_case_id", table_name="analysis_packages")
    op.drop_table("analysis_packages")
    op.drop_index("ix_review_decisions_analysis_case_id", table_name="review_decisions")
    op.drop_table("review_decisions")
    op.drop_index("ix_method_run_requests_analysis_case_id", table_name="method_run_requests")
    op.drop_table("method_run_requests")
    op.drop_index("ix_hypothesis_candidates_analysis_case_id", table_name="hypothesis_candidates")
    op.drop_table("hypothesis_candidates")
    op.drop_index("ix_evidence_bindings_analysis_case_id", table_name="evidence_bindings")
    op.drop_table("evidence_bindings")
    op.drop_index("ix_analysis_cases_declared_purpose", table_name="analysis_cases")
    op.drop_table("analysis_cases")
