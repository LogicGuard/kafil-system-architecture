"""Explicit trust-boundary adapter ports for the KNW-01 prototype.

Production implementations must validate cryptographic identity, policy decisions,
and authoritative references. The included deny-all adapters are the only defaults.
The header adapter exists solely for local tests and isolated development.
"""
from __future__ import annotations

from typing import Any, Protocol


class AuthorizationContextAdapter(Protocol):
    def resolve(
        self,
        *,
        principal: str | None,
        scopes: str | None,
        purpose: str | None,
        authorization_reference: str | None,
    ) -> dict[str, Any] | None: ...


class DenyAllAuthorizationContextAdapter:
    """Fail-closed default: unverified request headers never establish identity."""

    def resolve(
        self,
        *,
        principal: str | None,
        scopes: str | None,
        purpose: str | None,
        authorization_reference: str | None,
    ) -> dict[str, Any] | None:
        return None


class PrototypeHeaderAuthorizationContextAdapter:
    """UNTRUSTED test/development adapter. Never configure at a production ingress."""

    def resolve(
        self,
        *,
        principal: str | None,
        scopes: str | None,
        purpose: str | None,
        authorization_reference: str | None,
    ) -> dict[str, Any] | None:
        if not all((principal, scopes, purpose, authorization_reference)):
            return None
        parsed_scopes = {value.strip() for value in (scopes or "").split() if value.strip()}
        if not parsed_scopes:
            return None
        return {
            "principal": principal,
            "scopes": parsed_scopes,
            "purpose": purpose,
            "authorization_ref": authorization_reference,
            "authentication_assurance": "UNTRUSTED_PROTOTYPE_HEADERS",
        }


class EvidencePackageVerifier(Protocol):
    def verify(self, reference: Any) -> bool: ...


class DenyAllEvidencePackageVerifier:
    """Fail-closed until a trusted FUS-05 integrity/authority adapter is configured."""

    def verify(self, reference: Any) -> bool:
        return False


class MethodProfileApprovalVerifier(Protocol):
    def verify(self, profile_reference: str, profile_version: str, purpose: str) -> bool: ...


class ModelApprovalVerifier(Protocol):
    def verify(
        self,
        model_version_reference: str,
        approval_reference: str,
        profile_reference: str,
        purpose: str,
        classification: str,
    ) -> bool: ...


class DatasetReadinessVerifier(Protocol):
    def verify(
        self,
        readiness_reference: str,
        dataset_reference: str | None,
        analysis_scope: str,
        purpose: str,
        classification: str,
    ) -> bool: ...


class DenyAllMethodProfileApprovalVerifier:
    def verify(self, profile_reference: str, profile_version: str, purpose: str) -> bool:
        return False


class DenyAllModelApprovalVerifier:
    def verify(
        self,
        model_version_reference: str,
        approval_reference: str,
        profile_reference: str,
        purpose: str,
        classification: str,
    ) -> bool:
        return False


class DenyAllDatasetReadinessVerifier:
    def verify(
        self,
        readiness_reference: str,
        dataset_reference: str | None,
        analysis_scope: str,
        purpose: str,
        classification: str,
    ) -> bool:
        return False


def safe_adapter_verify(adapter: Any, *args: Any, **kwargs: Any) -> bool:
    """Adapter exceptions and malformed responses always resolve to DENY."""
    try:
        verify = getattr(adapter, "verify")
        result = verify(*args, **kwargs)
        return result is True
    except Exception:
        return False
