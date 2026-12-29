#!/usr/bin/env python3
"""Validate every registered KAFIL SysML v2 source with the pinned MontiCore CLI.

The pinned CLI accepts one input file per invocation (-i <file>); it does not
support the former directory-wide --log_parser_results invocation. This
validator therefore parses each registered source independently and records
per-file output and parser reports. A clean parse is not full OMG semantic
conformance or proof of all cross-package/context conditions.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SYSML_ROOT = ROOT / "sysml"
ALLOWED_EXTERNAL_DEPENDENCIES = {"VerificationCases library"}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--jar", required=True, type=Path)
    ap.add_argument("--report-dir", required=True, type=Path)
    ap.add_argument("--library-dir", required=True, type=Path)
    ap.add_argument("--timeout-seconds", type=int, default=180)
    args = ap.parse_args()

    jar = args.jar.resolve()
    library = args.library_dir.resolve()
    report = args.report_dir.resolve()
    report.mkdir(parents=True, exist_ok=True)

    manifest_path = SYSML_ROOT / "model-manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    packages = manifest.get("packages", [])
    errors: list[str] = []

    names = [p.get("package") for p in packages]
    paths = [p.get("path") for p in packages]
    if len(names) != len(set(names)):
        errors.append("Duplicate package names in model manifest")
    if len(paths) != len(set(paths)):
        errors.append("Duplicate package paths in model manifest")

    package_names = set(names)
    declared_files: set[str] = set()
    sources: list[tuple[str, Path]] = []
    for package in packages:
        name, relative = package.get("package"), package.get("path")
        if not relative:
            errors.append(f"{name}: missing manifest path")
            continue
        source = ROOT / relative
        if not source.is_file():
            errors.append(f"{name}: missing source file {relative}")
            continue
        declared_files.add(relative)
        sources.append((relative, source))
        source_text = source.read_text(encoding="utf-8")
        declarations = re.findall(
            r"^\\s*package\\s+([A-Za-z_][A-Za-z0-9_]*)\\s*\\{",
            source_text,
            flags=re.MULTILINE,
        )
        if declarations != [name]:
            errors.append(f"{relative}: package declaration {declarations!r} != {name!r}")
        for dependency in package.get("dependsOn", []):
            if dependency not in package_names and dependency not in ALLOWED_EXTERNAL_DEPENDENCIES:
                errors.append(f"{name}: unresolved manifest dependency {dependency!r}")

    actual_files = {
        path.relative_to(ROOT).as_posix()
        for path in SYSML_ROOT.rglob("*.sysml")
        if path.is_file()
    }
    for path in sorted(actual_files - declared_files):
        errors.append(f"Unregistered SysML source: {path}")
    for path in sorted(declared_files - actual_files):
        errors.append(f"Manifest path absent from SysML source tree: {path}")
    if not jar.is_file():
        errors.append(f"Parser JAR not found: {jar}")
    if not library.is_dir():
        errors.append(f"SysML standard-library directory not found: {library}")
    if not packages:
        errors.append("Manifest contains no SysML packages")

    if errors:
        (report / "preflight-errors.txt").write_text("\\n".join(errors) + "\\n", encoding="utf-8")
        print("\\n".join(errors), file=sys.stderr)
        return 2

    results: list[dict[str, object]] = []
    search_path = str(SYSML_ROOT) + " " + str(library)
    for relative, source in sorted(sources):
        safe_name = re.sub(r"[^A-Za-z0-9_.-]+", "_", relative)
        per_file_report = report / "parser-reports" / safe_name
        per_file_report.mkdir(parents=True, exist_ok=True)
        command = [
            "java", "-jar", str(jar),
            "-i", str(source),
            "-path", search_path,
            "-r", str(per_file_report),
        ]
        try:
            completed = subprocess.run(
                command,
                cwd=ROOT,
                text=True,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                check=False,
                timeout=args.timeout_seconds,
            )
            output = completed.stdout
            return_code = completed.returncode
        except subprocess.TimeoutExpired as exc:
            raw = exc.stdout or ""
            output = raw.decode("utf-8", errors="replace") if isinstance(raw, bytes) else raw
            output += "\\nPARSER_TIMEOUT\\n"
            return_code = 124

        (report / (safe_name + ".log")).write_text(output, encoding="utf-8")
        status = "PASS" if return_code == 0 else "FAIL"
        results.append({
            "path": relative,
            "parserStatus": status,
            "exitCode": return_code,
            "reportDirectory": str(per_file_report.relative_to(report)),
        })
        if return_code != 0:
            errors.append(f"{relative}: parser exited with code {return_code}")

    summary = {
        "tool": "MontiCore SysML v2 textual parser",
        "parserCommit": "MontiCore/sysmlv2@00d13755facef44d63921312efc0c9c3609d73bd",
        "manifestVersion": manifest.get("version"),
        "packageCount": len(packages),
        "sysmlFileCount": len(actual_files),
        "parserInvocations": len(results),
        "syntaxPassed": sum(x["parserStatus"] == "PASS" for x in results),
        "syntaxFailed": sum(x["parserStatus"] == "FAIL" for x in results),
        "wholeModelStatus": "PASS" if not errors else "FAIL",
        "scope": "Each registered SysML source parsed independently using the documented MontiCore CLI (-i file, -path, -r). This validates parser acceptance per file; it is not a global symbol-resolution run, full normative OMG semantic conformance, or model verification.",
        "results": results,
        "errors": errors,
    }
    (report / "summary.json").write_text(json.dumps(summary, indent=2) + "\\n", encoding="utf-8")

    if errors:
        print("FAIL registered SysML source validation")
        for error in errors:
            print("- " + error, file=sys.stderr)
        return 1

    print(f"PASS registered SysML source validation: {summary['syntaxPassed']}/{summary['sysmlFileCount']} files")
    print("Each registered source was accepted by the pinned MontiCore parser; global semantic validation remains a separate gate.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
