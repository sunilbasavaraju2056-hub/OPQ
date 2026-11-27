# HACKATHON CHALLENGE: DESIGN AN END-TO-END DEVSECOPS PIPELINE

## Business Scenario

Your organization is modernizing software delivery. Developers currently write application code, execute testing manually, and coordinate deployments with operations. Management needs a standardized, automated, secure, and reliable CI/CD process from source commit through production.

You are assigned as a DevOps Engineer to design the complete pipeline architecture.

## Your Challenge

Create an end-to-end DevSecOps architecture that explains what a DevOps team must do at each stage to deliver, secure, deploy, observe, recover, and continuously improve an application.

## Mandatory Stages

1. Source Code Management
2. Code Quality
3. Application Security
4. Build and Testing
5. Containerization
6. Container Security
7. Artifact Management
8. Infrastructure Security
9. Development and QA Deployment
10. Staging and Pre-production
11. Production Deployment
12. Monitoring and Observability

For every stage, document:

- Activity
- Primary DevOps responsibility
- Quality checks
- Security checks
- Tools
- Input
- Output
- Failure handling
- Progress conditions

## Submission

Submit the following inside `submission/`:

1. One complete end-to-end architecture diagram.
2. Stage-by-stage pipeline explanation.
3. Tool selections.
4. Security and quality gates.
5. Failure handling and approval flow.
6. Artifact movement from build to production.
7. Production deployment and rollback approach.
8. Monitoring and feedback mechanism.

Use a diagram tool of your choice: Draw.io, Lucidchart, Miro, Excalidraw, Visio, PowerPoint, Mermaid, PlantUML, or another tool.

## Important Rules

- Do not write Jenkinsfiles.
- Do not write GitHub Actions or other pipeline YAML.
- Do not write pipeline scripts.
- Do not develop an application.
- Do not implement a pipeline.

This is an architecture and design challenge only.

## Tool Examples

GitHub/GitLab/Bitbucket; GitHub Actions/GitLab CI/Jenkins; SonarQube/SonarCloud; Semgrep; Gitleaks; dependency scanners; pytest/JUnit/Postman; Docker/Podman; Trivy/Grype; Syft/Cosign; Terraform/Checkov/TFLint; Harbor/Nexus/JFrog; Kubernetes/Helm/Argo CD; OWASP ZAP/JMeter/k6; Prometheus/Grafana/ELK/OpenTelemetry.

These examples are suggestions, not requirements.

## Repository Guide

- `docs/architecture-exercise.md` — exercise guidance.
- `docs/evaluation-rubric.md` — judging rubric.
- `templates/pipeline-stage-template.md` — required stage-analysis format.
- `templates/submission-checklist.md` — submission checklist.
- `submission/` — place only your team’s final design artifacts here.

## Getting Started

```bash
git clone <participant-repository-url>
cd end-to-end-devsecops-pipeline
```

Review the files in `docs/` and `templates/`. Create your architecture diagram and stage analysis, then place them in `submission/`.

The repository does not require cloud accounts, infrastructure, application code, or working pipeline implementations.
