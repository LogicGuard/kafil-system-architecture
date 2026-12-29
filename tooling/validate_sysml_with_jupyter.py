#!/usr/bin/env python3
"""Parse every manifest-registered SysML v2 source with the pinned Jupyter SysML kernel.

This is a pilot-parser parse/load report, not formal OMG conformance certification,
architecture approval or requirement verification.
"""
from __future__ import annotations

import json
import os
import sys
import time
from collections import deque
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from jupyter_client import KernelManager

ROOT = Path(__file__).resolve().parents[1]
MANIFEST_PATH = ROOT / "sysml" / "model-manifest.json"
REPORT_PATH = ROOT / os.getenv("SYSML_VALIDATION_REPORT", "artifacts/sysml-validation/report.json")
EXTERNAL_DEPENDENCIES = {"VerificationCases library"}
KERNEL_NAME = os.getenv("SYSML_KERNEL_NAME", "sysml")
PER_FILE_TIMEOUT_SECONDS = int(os.getenv("SYSML_FILE_TIMEOUT_SECONDS", "300"))


def load_and_order_manifest() -> tuple[dict[str, Any], list[dict[str, Any]], list[str]]:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    packages = manifest.get("packages", [])
    by_name = {item["package"]: item for item in packages}
    errors: list[str] = []

    if len(by_name) != len(packages):
        errors.append("Duplicate package identifiers found in sysml/model-manifest.json.")

    registered_paths = [item["path"] for item in packages]
    if len(set(registered_paths)) != len(registered_paths):
        errors.append("Duplicate SysML source paths found in the model manifest.")

    actual_paths = {
        path.relative_to(ROOT).as_posix()
        for path in (ROOT / "sysml").rglob("*.sysml")
    }
    missing_from_manifest = sorted(actual_paths - set(registered_paths))
    missing_on_disk = sorted(set(registered_paths) - actual_paths)
    if missing_from_manifest:
        errors.append("Unregistered SysML source files: " + ", ".join(missing_from_manifest))
    if missing_on_disk:
        errors.append("Manifest SysML files missing on disk: " + ", ".join(missing_on_disk))

    indegree = {name: 0 for name in by_name}
    dependents = {name: [] for name in by_name}
    manifest_index = {item["package"]: index for index, item in enumerate(packages)}

    for item in packages:
        for dependency in item.get("dependsOn", []):
            if dependency in by_name:
                indegree[item["package"]] += 1
                dependents[dependency].append(item["package"])
            elif dependency not in EXTERNAL_DEPENDENCIES:
                errors.append(
                    f"{item['package']} references unregistered dependency {dependency!r}."
                )

    ready = deque(sorted(
        (name for name, count in indegree.items() if count == 0),
        key=manifest_index.__getitem__,
    ))
    ordered_names: list[str] = []
    while ready:
        name = ready.popleft()
        ordered_names.append(name)
        for dependent in sorted(dependents[name], key=manifest_index.__getitem__):
            indegree[dependent] -= 1
            if indegree[dependent] == 0:
                ready.append(dependent)

    if len(ordered_names) != len(packages):
        unresolved = sorted(name for name, count in indegree.items() if count > 0)
        errors.append("SysML package dependency cycle or unresolved order: " + ", ".join(unresolved))
    ordered = [by_name[name] for name in ordered_names]
    return manifest, ordered, errors


def execute_source(client: Any, source: str, package_name: str) -> dict[str, Any]:
    message_id = client.execute(source, store_history=False, allow_stdin=False)
    started = time.monotonic()
    diagnostics: list[dict[str, Any]] = []
    stdout: list[str] = []
    stderr: list[str] = []
    idle_seen = False

    while not idle_seen:
        remaining = PER_FILE_TIMEOUT_SECONDS - (time.monotonic() - started)
        if remaining <= 0:
            raise TimeoutError(
                f"Parser did not become idle for package {package_name} "
                f"within {PER_FILE_TIMEOUT_SECONDS} seconds."
            )
        message = client.get_iopub_msg(timeout=max(1, int(remaining)))
        if message.get("parent_header", {}).get("msg_id") != message_id:
            continue
        message_type = message.get("msg_type")
        content = message.get("content", {})
        if message_type == "error":
            diagnostics.append({
                "type": "error",
                "ename": content.get("ename"),
                "evalue": content.get("evalue"),
                "traceback": content.get("traceback", [])[-12:],
            })
        elif message_type == "stream":
            target = stdout if content.get("name") == "stdout" else stderr
            target.append(content.get("text", ""))
        elif message_type in {"display_data", "execute_result"}:
            data = content.get("data", {})
            plain = data.get("text/plain")
            if plain:
                stdout.append(str(plain))
        elif message_type == "status" and content.get("execution_state") == "idle":
            idle_seen = True

    reply = None
    reply_deadline = time.monotonic() + 60
    while reply is None and time.monotonic() < reply_deadline:
        candidate = client.get_shell_msg(timeout=max(1, int(reply_deadline - time.monotonic())))
        if candidate.get("parent_header", {}).get("msg_id") == message_id:
            reply = candidate
        # Ignore and drain stale kernel_info/execute replies left by client startup or prior cells.
    if reply is None:
        diagnostics.append({
            "type": "protocol_error",
            "message": "No matching execute_reply was received for this SysML source cell.",
            "expectedMessageId": message_id,
        })
    else:
        reply_content = reply.get("content", {})
        if reply_content.get("status") != "ok":
            diagnostics.append({
                "type": "execute_reply",
                "status": reply_content.get("status"),
                "ename": reply_content.get("ename"),
                "evalue": reply_content.get("evalue"),
            })
    stderr_text = "".join(stderr)
    if stderr_text.strip():
        diagnostics.append({
            "type": "sysml_parser_validation_diagnostics",
            "message": "The SysML kernel emitted syntax/semantic diagnostics on stderr.",
            "stderr": stderr_text[-12000:],
        })
    return {
        "package": package_name,
        "status": "FAILED" if diagnostics else "PARSED",
        "diagnostics": diagnostics,
        "stdout": "".join(stdout)[-12000:],
        "stderr": stderr_text[-12000:],
        "elapsedSeconds": round(time.monotonic() - started, 3),
    }


def main() -> int:
    manifest, packages, manifest_errors = load_and_order_manifest()
    report: dict[str, Any] = {
        "reportId": "KAFIL-SYSML-PARSER-VALIDATION",
        "createdAt": datetime.now(timezone.utc).isoformat(),
        "commitSha": os.getenv("GITHUB_SHA", "LOCAL_UNPINNED"),
        "toolchain": {
            "implementation": "Systems-Modeling/SysML-v2-Pilot-Implementation",
            "release": "2026-10",
            "releaseCommit": "82d26f18a72569263f1971e1156c0f5f100e0b05",
            "jupyterKernel": "0.64.0",
            "java": os.getenv("JAVA_VERSION", "21"),
        },
        "manifestId": manifest.get("manifestId"),
        "manifestVersion": manifest.get("version"),
        "manifestPackageCount": len(manifest.get("packages", [])),
        "loadOrder": [item.get("package") for item in packages],
        "status": "FAILED" if manifest_errors else "NOT_STARTED",
        "manifestDiagnostics": manifest_errors,
        "packageResults": [],
        "limitations": [
            "The pinned OMG pilot/reference parser is not an OMG conformance certification.",
            "A parser pass does not prove architecture correctness, requirement satisfaction or stakeholder acceptance.",
            "External VerificationCases library availability is supplied by the kernel distribution and must be confirmed by resolution diagnostics.",
        ],
    }

    if manifest_errors:
        report["status"] = "FAILED"
        finish_report(report)
        print("SysML manifest validation failed:")
        for error in manifest_errors:
            print(f"- {error}")
        print(f"Diagnostic report: {REPORT_PATH}")
        return 1

    manager = KernelManager(kernel_name=KERNEL_NAME)
    client = None
    try:
        manager.start_kernel()
        client = manager.client()
        client.start_channels()
        client.wait_for_ready(timeout=180)

        for item in packages:
            source_path = ROOT / item["path"]
            source = source_path.read_text(encoding="utf-8")
            try:
                result = execute_source(client, source, item["package"])
            except Exception as exc:
                result = {
                    "package": item["package"],
                    "status": "FAILED",
                    "diagnostics": [{
                        "type": "runner_error",
                        "ename": type(exc).__name__,
                        "evalue": str(exc),
                    }],
                    "stdout": "",
                    "stderr": "",
                    "elapsedSeconds": None,
                }
            result["path"] = item["path"]
            report["packageResults"].append(result)
            if result["status"] == "FAILED":
                # Continue parsing later packages to collect a complete diagnostics set.
                continue

        failed = [item for item in report["packageResults"] if item["status"] != "PARSED"]
        report["status"] = "FAILED" if failed else "PARSER_PASSED_NOT_ENGINEERING_ACCEPTED"
        report["passedPackages"] = len(report["packageResults"]) - len(failed)
        report["failedPackages"] = len(failed)
    except Exception as exc:
        report["status"] = "FAILED"
        report["runnerError"] = {"type": type(exc).__name__, "message": str(exc)}
    finally:
        if client is not None:
            try:
                client.stop_channels()
            except Exception:
                pass
        try:
            manager.shutdown_kernel(now=True)
        except Exception:
            pass

    finish_report(report)
    failed_packages = [
        {
            "package": item.get("package"),
            "path": item.get("path"),
            "diagnostics": item.get("diagnostics", []),
        }
        for item in report.get("packageResults", [])
        if item.get("status") != "PARSED"
    ]
    print(json.dumps({
        "status": report["status"],
        "manifestVersion": report.get("manifestVersion"),
        "manifestPackageCount": report.get("manifestPackageCount"),
        "passedPackages": report.get("passedPackages", 0),
        "failedPackages": report.get("failedPackages", len(report.get("manifestDiagnostics", []))),
        "manifestDiagnostics": report.get("manifestDiagnostics", []),
        "runnerError": report.get("runnerError"),
        "packageFailures": failed_packages,
        "reportPath": str(REPORT_PATH),
    }, indent=2))
    return 0 if report["status"] == "PARSER_PASSED_NOT_ENGINEERING_ACCEPTED" else 1


def finish_report(report: dict[str, Any]) -> None:
    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


if __name__ == "__main__":
    sys.exit(main())
