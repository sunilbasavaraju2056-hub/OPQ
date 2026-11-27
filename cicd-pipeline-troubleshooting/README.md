# THE BROKEN DEPLOYMENT PIPELINE

## Find It. Fix It. Deploy It.

### Business Scenario

An organization has an existing Flask application and CI/CD pipeline. Recent configuration failures prevent builds, tests, artifact publication, and deployment. Restore the complete process.

### Participant Instructions

1. Clone the repository.
2. Review the application source code.
3. Review the GitHub Actions workflow.
4. Execute the pipeline.
5. Analyze failed pipeline stages.
6. Investigate logs and configurations.
7. Identify root causes.
8. Fix the pipeline and application configuration.
9. Execute the pipeline again.
10. Verify unit tests.
11. Verify Docker image generation.
12. Verify artifact publishing.
13. Verify local deployment.
14. Verify application health.

### Setup

```bash
cd cicd-pipeline-troubleshooting
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install -r application/requirements.txt
```

### Local Commands

```bash
APP_ENV=test python3 -m pytest -q tests
./scripts/validate-pipeline.py
./scripts/validate-application.sh
docker build -t hackathon-app:latest .
docker run -d --name hackathon-app -p 5000:5000 hackathon-app:latest
curl -fsS http://localhost:5000/health
curl -fsS http://localhost:5000/api/info
curl -fsS http://localhost:5000/api/products
./scripts/validate-docker.sh
./scripts/validate-deployment.sh
```

Stop and remove:

```bash
docker rm -f hackathon-app
# Or run:
./cleanup.sh
```

GitHub Actions is intentionally the implementation target. Push your corrected branch and open a pull request to trigger the workflow after fixing its trigger and jobs.

## Pipeline Sequence

Checkout, install dependencies, test, build Docker, generate artifact, upload artifact, deploy locally or in the runner, and verify health.
