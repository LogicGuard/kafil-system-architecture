#!/usr/bin/env python3
"""Render all Mermaid source diagrams to SVG and retain per-file diagnostics."""
from __future__ import annotations
import argparse
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--mmdc", required=True)
    ap.add_argument("--output-dir", required=True, type=Path)
    ap.add_argument("--puppeteer-config", required=True, type=Path)
    args = ap.parse_args()
    out = args.output_dir.resolve()
    out.mkdir(parents=True, exist_ok=True)
    sources = sorted((ROOT / "docs/diagrams").glob("*.mmd"))
    results = []
    for source in sources:
        target = out / (source.stem + ".svg")
        cmd = [args.mmdc, "-i", str(source), "-o", str(target),
               "-b", "transparent", "-t", "neutral",
               "-p", str(args.puppeteer_config)]
        run = subprocess.run(cmd, cwd=ROOT, text=True,
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        (out / (source.stem + ".log")).write_text(run.stdout, encoding="utf-8")
        results.append({"source": source.relative_to(ROOT).as_posix(),
                        "svg": target.name, "returnCode": run.returncode,
                        "status": "PASS" if run.returncode == 0 else "FAIL"})
        print(f"{results[-1]['status']} {source.name}")
    summary = {"renderer": "Mermaid CLI 12.2.0",
               "sourceCount": len(sources),
               "passed": sum(x["status"] == "PASS" for x in results),
               "failed": sum(x["status"] == "FAIL" for x in results),
               "results": results}
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\\n", encoding="utf-8")
    return 0 if summary["failed"] == 0 and sources else 1

if __name__ == "__main__":
    raise SystemExit(main())
