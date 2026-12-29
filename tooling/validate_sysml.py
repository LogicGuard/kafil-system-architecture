#!/usr/bin/env python3
"""Validate the complete KAFIL SysML v2 model in one global parser context.

The parser run checks syntax, package symbol tables, cross-package references
and the parser implementation's default context conditions. It is not a full
normative OMG semantic-conformance certification.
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
PARSER_LOG_PATTERN = re.compile(r"\[PARSER_LOG\](.+)::(true|false)\s*$")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--jar", required=True, type=Path)
    ap.add_argument("--report-dir", required=True, type=Path)
    ap.add_argument("--library-dir", required=True, type=Path)
    ap.add_argument("--timeout-seconds", type=int, default=900)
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

    declared_files: set[str] = set()
    package_names = set(names)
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
        source_text = source.read_text(encoding="utf-8")
        declarations = re.findall(
            r"^\s*package\s+([A-Za-z_][A-Za-z0-9_]*)\s*\{",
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
        (report / "preflight-errors.txt").write_text("\n".join(errors) + "\n", encoding="utf-8")
        print("\n".join(errors), file=sys.stderr)
        return 2

    # Parse the complete directory in one invocation. MontiCore builds all
    # package symbol tables before completing imports and cross-package types.
    library_path = str(SYSML_ROOT) + " " + str(library)
    command = [
        "java", "-jar", str(jar),
        "-i", str(SYSML_ROOT),
        "-path", library_path,
        "--log_parser_results",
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
        parser_output = completed.stdout
        return_code = completed.returncode
    except subprocess.TimeoutExpired as exc:
        parser_output = (exc.stdout or "") + "\nPARSER_TIMEOUT\n"
        return_code = 124

    combined_log = report / "combined-model.log"
    combined_log.write_text(parser_output, encoding="utf-8")

    parsed: dict[str, str] = {}
    for line in parser_output.splitlines():
        match = PARSER_LOG_PATTERN.search(line.strip())
        if not match:
            continue
        raw_path, status = match.group(1).strip(), match.group(2)
        candidate = Path(raw_path)
        if not candidate.is_absolute():
            candidate = ROOT / candidate
        try:
            relative = candidate.resolve().relative_to(ROOT).as_posix()
        except ValueError:
            errors.append(f"Parser reported a file outside repository root: {raw_path}")
            continue
        parsed[relative] = status.upper()

    missing_parser_records = sorted(actual_files - set(parsed))
    unexpected_parser_records = sorted(set(parsed) - actual_files)
    if missing_parser_records:
        errors.append("Parser did not report these SysML files: " + ", ".join(missing_parser_records))
    if unexpected_parser_records:
        errors.append("Parser reported unexpected files: " + ", ".join(unexpected_parser_records))
    syntax_failed = sorted(path for path, status in parsed.items() if status != "TRUE")
    if syntax_failed:
        errors.append("Parser syntax failures: " + ", ".join(syntax_failed))
    if return_code != 0:
        errors.append(f"Whole-model parser returned exit code {return_code}")

    results = [
        {"path": path, "syntaxStatus": parsed.get(path, "NOT_REPORTED")}
        for path in sorted(actual_files)
    ]
    summary = {
        "tool": "MontiCore SysML v2 textual parser",
        "parserCommit": "MontiCore/sysmlv2@00d13755facef44d63921312efc0c9c3609d73bd",
        "manifestVersion": manifest.get("version"),
        "packageCount": len(packages),
        "sysmlFileCount": len(actual_files),
        "parserReportedFileCount": len(parsed),
        "syntaxPassed": sum(x["syntaxStatus"] == "TRUE" for x in results),
        "syntaxFailed": sum(x["syntaxStatus"] == "FALSE" for x in results),
        "wholeModelExitCode": return_code,
        "wholeModelStatus": "PASS" if not errors else "FAIL",
        "scope": "One global parser invocation; syntax, symbol-table completion, cross-package references and parser-supported default context conditions. Not full normative OMG semantic conformance.",
        "results": results,
        "errors": errors,
    }
    (report / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")

    if errors:
        print("FAIL whole-model SysML validation")
        for error in errors:
            print("- " + error, file=sys.stderr)
        return 1

    print(f"PASS whole-model SysML validation: {summary['syntaxPassed']}/{summary['sysmlFileCount']} source files")
    print("All package symbol tables, imports and parser-supported default context checks completed in one model context.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
