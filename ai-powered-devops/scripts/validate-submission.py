#!/usr/bin/env python3
from pathlib import Path
import sys

root = Path(__file__).resolve().parents[1]
submission = root / "submission"
files = [p for p in submission.iterdir() if p.is_file()] if submission.exists() else []
text = "\n".join(p.read_text(errors="ignore") for p in files).lower()
required = [
    "architecture", "ci/cd", "code", "security", "infrastructure",
    "monitoring", "remediation", "approval", "validation", "governance",
]
missing = [item for item in required if item not in text]
if not files:
    print("FAIL: submission/ contains no files")
    sys.exit(1)
if missing:
    print("FAIL: missing concepts:", ", ".join(missing))
    sys.exit(1)
print("PASS: submission contains the required AI-powered DevOps design concepts")
