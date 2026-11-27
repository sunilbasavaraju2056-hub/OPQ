#!/usr/bin/env python3
from pathlib import Path
import sys

root = Path(__file__).resolve().parents[1]
submission = root / "submission"

stages = [
    "source code management", "code quality", "application security",
    "build and testing", "containerization", "container security",
    "artifact management", "infrastructure security",
    "development and qa deployment", "staging and pre-production",
    "production deployment", "monitoring and observability",
]

files = [p for p in submission.iterdir() if p.is_file()] if submission.exists() else []
text = "\n".join(p.read_text(errors="ignore") for p in files)
lower = text.lower()
missing = [stage for stage in stages if stage not in lower]
required_concepts = ["input", "output", "failure", "progress", "security", "quality", "tool"]
missing_concepts = [concept for concept in required_concepts if concept not in lower]

if not files:
    print("FAIL: submission/ contains no submitted files")
    sys.exit(1)
if missing:
    print("FAIL: mandatory stages missing:", ", ".join(missing))
if missing_concepts:
    print("FAIL: required submission concepts missing:", ", ".join(missing_concepts))
if missing or missing_concepts:
    sys.exit(1)
print("PASS: submission text contains all mandatory stages and required design concepts")
