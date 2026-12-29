#!/usr/bin/env python3
"""Run a pinned external SysML v2 parser over every manifest package.

This is parser evidence only. MontiCore parser/context-condition coverage is
not claimed to be complete normative semantic conformance for OMG SysML v2.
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
    ap = argparse.ArgumentParser()
    ap.add_argument("--jar", required=True, type=Path)
    ap.add_argument("--report-dir", required=True, type=Path)
    ap.add_argument("--library-dir", required=True, type=Path)
    args = ap.parse_args()
    jar = args.jar.resolve()
    report = args.report_dir.resolve()
    library = args.library_dir.resolve()
    report.mkdir(parents=True, exist_ok=True)
    manifest = json.loads((ROOT / "sysml/model-manifest.json").read_text(encoding="utf-8"))
    packages = manifest.get("packages", [])
    errors: list[str] = []
    results: list[dict[str, object]] = []
    names = [p.get("package") for p in packages]
    paths = [p.get("path") for p in packages]
    if len(names) != len(set(names)):
        errors.append("Duplicate package names in model manifest")
    if len(paths) != len(set(paths)):
        errors.append("Duplicate package paths in model manifest")
    declared: set[str] = set()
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
        declared.add(relative)
        text = source.read_text(encoding="utf-8")
        declarations = re.findall(
            r"^\s*package\s+([A-Za-z_][A-Za-z0-9_]*)\s*\{",
            text,
            flags=re.MULTILINE,
        )
        if declarations != [name]:
            errors.append(f"{relative}: package declaration {declarations!r} != {name!r}")
        for dependency in package.get("dependsOn", []):
            if dependency not in package_names and dependency not in ALLOWED_EXTERNAL_DEPENDENCIES:
                errors.append(f"{name}: unresolved manifest dependency {dependency!r}")
    actual = {
        p.relative_to(ROOT).as_posix()
        for p in (ROOT / "sysml").rglob("*.sysml") if p.is_file()
    }
    for path in sorted(actual - declared):
        errors.append(f"Unregistered SysML source: {path}")
    for path in sorted(declared - actual):
        errors.append(f"Manifest path absent from SysML source tree: {path}")
    if not jar.is_file():
        errors.append(f"Parser JAR not found: {jar}")
    if not library.is_dir():
        errors.append(f"SysML standard-library directory not found: {library}")
    if errors:
        (report / "preflight-errors.txt").write_text("\n".join(errors) + "\n", encoding="utf-8")
        print("\n".join(errors), file=sys.stderr)
        return 2
    for index, package in enumerate(packages, start=1):
        source = ROOT / package["path"]
        safe = re.sub(r"[^A-Za-z0-9_.-]", "_", package["package"])
        log = report / f"{index:02d}-{safe}.log"
        cmd = ["java", "-jar", str(jar), "-i", str(source), "-path", str(ROOT / "sysml") + " " + str(library)]
        run = subprocess.run(cmd, cwd=ROOT, text=True, stdout=subprocess.PIPE,
                             stderr=subprocess.STDOUT, check=False)
        log.write_text(run.stdout, encoding="utf-8")
        results.append({"package": package["package"], "path": package["path"],
                        "returnCode": run.returncode, "log": log.name,
                        "status": "PASS" if run.returncode == 0 else "FAIL"})
        print(f"{results[-1]['status']} {package['path']}")
    summary = {
        "tool": "MontiCore SysML v2 textual parser",
        "manifestVersion": manifest.get("version"),
        "packageCount": len(packages),
        "passed": sum(x["status"] == "PASS" for x in results),
        "failed": sum(x["status"] == "FAIL" for x in results),
        "scope": "Syntax/parser run only; not full normative semantic conformance.",
        "results": results,
    }
    (report / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    if summary["failed"]:
        return 1
    print(f"PASS parser: {summary['passed']}/{summary['packageCount']} packages")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
