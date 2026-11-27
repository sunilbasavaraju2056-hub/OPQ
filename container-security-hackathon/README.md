# Container Security Hackathon

Build, inspect, scan, remediate, and validate a Linux container hosting a small Python web service.

## Prerequisites

- Docker Engine or Docker Desktop
- Bash
- curl
- Trivy or Grype
- Optional: Docker Compose

## Application Endpoints

- `GET /health`
- `GET /info`
- `GET /api/orders`

## Local Commands

```bash
cd OPQ/container-security-hackathon
chmod +x scripts/*.sh

# STEP 1-2: Inspect and build the initial image
./scripts/build.sh

# STEP 3-5: Scan and investigate
IMAGE=container-security-hackathon:initial REPORT=reports/trivy-initial.json ./scripts/scan.sh

# STEP 6-8: Apply remediations, then rebuild with a final tag
IMAGE=container-security-hackathon:secure docker build --pull -t container-security-hackathon:secure .

# STEP 9: Scan the rebuilt image
IMAGE=container-security-hackathon:secure REPORT=reports/trivy-final.json ./scripts/scan.sh

# STEP 10: Run the service and validate
docker run --rm -d -p 8080:8080 container-security-hackathon:secure
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/info
curl -fsS http://127.0.0.1:8080/api/orders
docker ps
IMAGE=container-security-hackathon:secure ./scripts/validate.sh
```

Stop the demonstration container with `docker rm -f <container-name>`.

## Participant Workflow

1. Inspect the Dockerfile and application files.
2. Build the initial Docker image.
3. Scan the image using Trivy or Grype.
4. Identify vulnerabilities and classify severity.
5. Investigate the image and dependency root causes.
6. Fix the Dockerfile and dependencies.
7. Implement container hardening.
8. Rebuild the image.
9. Scan again and compare reports.
10. Demonstrate preserved application functionality and reduced risk.

## Submission

Submit the remediated Dockerfile and dependency files, initial and final reports, a before/after comparison, remediation documentation, and evidence of the running application. Use `docs/submission-guidelines.md` for details.

## Scanner Notes

Scanner databases and upstream packages change over time. Report actual findings rather than claiming zero vulnerabilities. Distinguish unfixed upstream findings from findings remediable in this repository. OS and language package false negatives or database lag are possible; include the exact scanner and database versions in the report.
