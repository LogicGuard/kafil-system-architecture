#!/usr/bin/env python3
"""Validate the registered KAFIL SysML v2 model in one global symbol context.

The pinned MontiCore SysML v2 CLI accepts a directory as input. It parses all
SysML files into ASTs, creates all artifact symbol tables, and only then runs
symbol completion and consistency checks. This is required for cross-package
imports and references. The result is parser/tool validation evidence, not
formal OMG conformance, complete engineering-semantic acceptance, or owner
approval.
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
    ap.add_argument("--timeout-seconds", type=int, default=900)
    args = ap.parse_args()

    jar = args.jar.resolve()
    library = args.library_dir.resolve()
    report = args.report_dir.resolve()
    report.mkdir(parents=True, exist_ok=True)

    manifest = json.loads((SYSML_ROOT / "model-manifest.json").read_text(encoding="utf-8"))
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
    source_records: list[dict[str, str]] = []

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
        source_records.append({"package": name, "path": relative})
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
        p.relative_to(ROOT).as_posix()
        for p in SYSML_ROOT.rglob("*.sysml")
        if p.is_file()
    }
    for missing in sorted(actual_files - declared_files):
        errors.append(f"Unregistered SysML source: {missing}")
    for missing in sorted(declared_files - actual_files):
        errors.append(f"Manifest path absent from SysML source tree: {missing}")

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

    # Important: pass the complete directory, not each file independently.
    # SysMLv2Tool builds all artifact scopes before completing references.
    search_path = str(SYSML_ROOT) + " " + str(library)
    command = [
        "java", "-jar", str(jar),
        "-i", str(SYSML_ROOT),
        "-path", search_path,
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
        output += "\nPARSER_TIMEOUT\n"
        return_code = 124

    (report / "global-model.log").write_text(output, encoding="utf-8")

    parser_status = "PASS" if return_code == 0 else "FAIL"
    results = [
        {
            "package": record["package"],
            "path": record["path"],
            "globalContextStatus": parser_status,
        }
        for record in sorted(source_records, key=lambda item: item["path"])
    ]

    if return_code != 0:
        errors.append(f"Global SysML model parser exited with code {return_code}")

    summary = {
        "tool": "MontiCore SysML v2 textual parser",
        "parserCommit": "MontiCore/sysmlv2@00d13755facef44d63921312efc0c9c3609d73bd",
        "manifestVersion": manifest.get("version"),
        "packageCount": len(packages),
        "sysmlFileCount": len(actual_files),
        "parserInvocations": 1,
        "parserMode": "GLOBAL_DIRECTORY_CONTEXT",
        "globalModelStatus": parser_status,
        "exitCode": return_code,
        "scope": (
            "The complete SysML source directory was parsed in one CLI invocation. "
            "The CLI creates symbol tables for all parsed artifacts before running "
            "symbol completion and CoCos, enabling cross-package resolution. This "
            "is parser/tool evidence only; it is not formal OMG conformance, complete "
            "engineering-semantic validation, requirement verification, visual "
            "conformance, or stakeholder/owner acceptance."
        ),
        "results": results,
        "errors": errors,
    }
    (report / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")

    if errors:
        print("FAIL global SysML model validation")
        for error in errors:
            print("- " + error, file=sys.stderr)
        return 1

    print(f"PASS global SysML model parser: {len(actual_files)} source files in one symbol context")
    print("Parser acceptance does not imply semantic engineering approval or owner acceptance.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
