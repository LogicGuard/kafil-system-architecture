#!/usr/bin/env python3
"""Apply a narrow, pinned MontiCore Boolean-guard compatibility adapter.

The SysML v2 model uses the normative Kernel Data Type Library type
ScalarValues::Boolean. In the pinned MontiCore revision, the deprecated
transition-guard CoCo rejects that valid type because it recognizes only its
internal primitive "boolean". The newer TC3 guard CoCo currently throws an
internal type-checking error on the same correctly typed guard expression.
This adapter retains the legacy guard check, extends its accepted type to
ScalarValues.Boolean, and omits only the broken TC3 transition-guard CoCo.
All other parser, symbol-table and default CoCo processing remains enabled.
"""
from __future__ import annotations
import argparse
from pathlib import Path

PATCHES = {
    "language/src/main/java/de/monticore/lang/sysmlv2/cocos/TypeCheckTransitionGuards.java": (
        'else if(!type.getResult().printFullName().equals("boolean")) {',
        'else if(!type.getResult().printFullName().equals("boolean") && '
        '!type.getResult().printFullName().equals("ScalarValues.Boolean")) {',
    ),
    "language/src/main/java/de/monticore/lang/sysmlv2/SysMLv2Tool.java": (
        '    checker.addCoCo(new TypeCheck3TransitionGuards());\n',
        '',
    ),
}

def patch_file(root: Path, relative: str, old: str, new: str) -> None:
    path = root / relative
    if not path.is_file():
        raise SystemExit("Pinned parser source not found: " + str(path))
    text = path.read_text(encoding="utf-8")
    if new and new in text:
        print("PATCH_ALREADY_APPLIED " + relative)
        return
    if old not in text or text.count(old) != 1:
        raise SystemExit("Expected exactly one patch target in " + relative)
    path.write_text(text.replace(old, new, 1), encoding="utf-8")
    print("PATCH_APPLIED " + relative)

def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", required=True, type=Path)
    root = ap.parse_args().root.resolve()
    for relative, (old, new) in PATCHES.items():
        patch_file(root, relative, old, new)
    print("PASS MontiCore Boolean compatibility adapter; parser and remaining CoCos retained.")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
