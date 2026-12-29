#!/usr/bin/env python3
"""Run a pinned external SysML v2 parser over every manifest package.

This is parser evidence only. MontiCore's parser/context-condition coverage is
not claimed to be a complete semantic conformance proof for OMG SysML v2.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ALLOWED_EXTERNAL_DEPENDENCIES = {"VerificationCases library"}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--jar", required=True, type=Path)
    parser.add_argument("--report-dir", required=True, type=Path)
    args = parser.parse_args()
    jar = args.jar.resolve()
    report = args.report_dir.resolve()
    report.mkdir(parents=True, exist_ok=True)
    manifest_path = ROOT / "sysml/model-manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    packages = manifest.get("packages", [])
    errors: list[str] = []
    results: list[dict[str, object]] = []

    names = [p.get("package") for p in packages]
    paths = [p.get("path") for p in packages]
    if len(names) != len(set(names)):
        errors.append("Duplicate package names in model manifest")
    if len(paths) != len(set(paths)):
        errors.append("Duplicate package paths in model manifest")

    declared_files: set[str] = set()
    package_names = set(names)
    for p in packages:
        package_name = p.get("package")
        relative = p.get("path")
        if not relative:
            errors.append(f"{package_name}: missing manifest path")
            continue
        source = ROOT / relative
        if not source.is_file():
            errors.append(f"{package_name}: missing source file {relative}")
            continue
        declared_files.add(relative)
        source_text = source.read_text(encoding="utf-8")
        declarations = re.findall(
            r"^\\s*package\\s+([A-Za-z_][A-Za-z0-9_]*)\\s*\\{",
            source_text,
            flags=re.MULTILINE,
        )
        if declarations != [package_name]:
            errors.append(
                f"{relative}: package declaration {declarations!r} does not match manifest {package_name!r}"
            )
        for dependency in p.get("dependsOn", []):
            if dependency not in package_names and dependency not in ALLOWED_EXTERNAL_DEPENDENCIES:
                errors.append(f"{package_name}: unresolved manifest dependency {dependency!r}")

    actual_files = {
        path.relative_to(ROOT).as_posix()
        for path in (ROOT / "sysml").rglob("*.sysml")
        if path.is_file()
    }
    unregistered = sorted(actual_files - declared_files)
    if unregistered:
        errors.append("Unregistered SysML files: " + ", ".join(unregistered))
    missing = sorted(declared_files - actual_files)
    if missing:
        errors.append("Manifest paths not found in SysML source tree: " + ", ".join(missing))
    if not jar.is_file():
        errors.append(f"Parser JAR not found: {jar}")

    if errors:
        (report / "preflight-errors.txt").write_text("\\n".join(errors) + "\\n", encoding="utf-8")
        print("\\n".join(errors), file=sys.stderr)
        return 2

    for index, p in enumerate(packages, start=1):
        relative = p["path"]
        source = ROOT / relative
        safe_name = re.sub(r"[^A-Za-z0-9_.-]", "_", p["package"])
        log_path = report / f"{index:02d}-{safe_name}.log"
        command = [
            "java", "-jar", str(jar),
            "-i", str(source),
            "-path", str(ROOT / "sysml"),
        ]
        completed = subprocess.run(
            command,
            cwd=ROOT,
            text=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            check=False,
        )
        log_path.write_text(completed.stdout, encoding="utf-8")
        result = {
            "package": p["package"],
            "path": relative,
            "returnCode": completed.returncode,
            "log": log_path.name,
            "status": "PASS" if completed.returncode == 0 else "FAIL",
        }
        results.append(result)
        print(f"{result['status']} {relative}")
    summary = {
        "tool": "MontiCore SysML v2 textual parser",
        "manifestVersion": manifest.get("version"),
        "packageCount": len(packages),
        "passed": sum(x["status"] == "PASS" for x in results),
        "failed": sum(x["status"] == "FAIL" for x in results),
        "scope": "Syntax/parser run only; not full normative semantic conformance.",
        "results": results,
    }
    (report / "summary.json").write_text(json.dumps(summary, indent=2) + "\\n", encoding="utf-8")
    if summary["failed"]:
        return 1
    print(f"PASS parser: {summary['passed']}/{summary['packageCount']} packages")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
