from pathlib import Path
import sys
import yaml

root = Path(__file__).resolve().parents[1]
workflow = root / ".github/workflows/build-deploy.yml"
failures = []
text = workflow.read_text()

try:
    data = yaml.safe_load(text)
except Exception as exc:
    print(f"FAIL: workflow YAML parse error: {exc}")
    sys.exit(1)

triggers = data.get("on")
if isinstance(triggers, dict) and "main" in str(triggers):
    pass
else:
    failures.append("workflow trigger does not include main")

jobs = data.get("jobs", {})
required = {"test", "build", "deploy"}
if not required.issubset(jobs):
    failures.append("required jobs are missing")

if "pip install -r application/requirements.txt" not in text:
    failures.append("application requirements installation is not configured")
if "python -m pytest tests" not in text:
    failures.append("unit test command is incorrect")
if "docker build" not in text or "wrong-directory" in text:
    failures.append("Docker build context is incorrect")
if "artifact/application.zip" not in text or "does-not-exist.zip" in text:
    failures.append("artifact path is incorrect")
if jobs.get("build", {}).get("needs") != "test":
    failures.append("build must depend on test")
if "deploy" in jobs and jobs["deploy"].get("needs") != "build":
    failures.append("deploy must depend on build")
if "-p 5000:5000" not in text:
    failures.append("deployment port mapping is incorrect")

if failures:
    for failure in failures:
        print(f"FAIL: {failure}")
    sys.exit(1)
print("PASS: pipeline structure and seeded configuration checks")
