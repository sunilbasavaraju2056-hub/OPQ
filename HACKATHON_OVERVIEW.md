# DEVSECOPS & CLOUD HACKATHON

## Participant Agenda • Mission Booklet

**Seven hands-on challenges**  |  **Local, safe, and credential-free**  |  **Team-based problem solving**

### Welcome

Organizations are under pressure to deliver software faster, operate securely, control cloud expenditure, and recover quickly when automation fails. In this hackathon, your team will investigate a realistic technical scenario, explain the root cause, apply remediation, and prove that the solution works.

**Your mission:** Analyze evidence. Improve the system. Protect functionality. Submit verifiable results.

---

## Challenge 1 — Harden the Container

**Repository:** `OPQ/container-security-hackathon`

**Mission briefing:** A Python web service is being delivered through a container image that may contain vulnerable packages, weak runtime settings, unnecessary services, and insecure build choices.

**Problem:** Inspect the Dockerfile and application, build the initial image, and identify security weaknesses. Remediate the image without changing application behavior.

**Your solution should include:**

- Updated Dockerfile and Python dependencies
- Initial and final vulnerability scan reports
- Root-cause and before/after findings
- Hardening evidence for user, ports, permissions, health, and metadata
- A running application with successful health and API responses

**Tools:** Docker, Dockerfile, Python, Trivy or Grype

---

## Challenge 2 — Secure the Terraform Platform

**Repository:** `OPQ/terraform-security-hackathon`

**Mission briefing:** An AWS-style infrastructure design contains security weaknesses across network, identity, storage, compute, logging, and tagging controls.

**Problem:** Inspect the infrastructure definitions and identify misconfigurations that could expose data or increase attack risk. Fix the design using static validation only.

**Your solution should include:**

- Corrected Terraform files
- Initial and final configuration scan reports
- Remediation notes and architecture diagram
- Evidence for IAM, network, encryption, logging, and tagging improvements

**Tools:** Terraform, Checkov, TFLint, Trivy

**Important:** Do not run `terraform apply` or use real AWS credentials.

---

## Challenge 3 — Clean the Git Repository

**Repository:** `OPQ/git-repository-security-hackathon`

**Mission briefing:** A small application repository contains synthetic secrets in current files and historical commits. Some sensitive files have already been deleted, but their data may still be discoverable.

**Problem:** Remove exposed values from source and history, protect the repository from recurrence, and preserve a usable application.

**Your solution should include:**

- Environment-based configuration
- Updated `.gitignore` and dependencies
- History-cleanup evidence
- Preventive GitHub Actions secret scanning
- Initial/final scan reports and before/after comparison

**Tools:** Git, Gitleaks, TruffleHog, git-filter-repo, Semgrep

**Important:** Do not publish secrets or force-push to a shared repository.

# Page 2 — Delivery and Cost Challenges

## Challenge 4 — Repair the Deployment Pipeline

**Repository:** `OPQ/cicd-pipeline-troubleshooting`

**Mission briefing:** A Flask application is ready, but the organization’s GitHub Actions pipeline is failing. Builds, tests, artifacts, and deployment stages can no longer complete reliably.

**Problem:** Investigate the pipeline and application configuration, identify the root causes, and restore the complete delivery process.

**Your solution should include:**

- Correct workflow triggers and job dependencies
- Successful dependency installation and unit tests
- Docker image build and local container deployment
- Generated and published application artifact
- Passing health and business API checks

**Tools:** GitHub Actions, Python, Flask, pytest, Docker

**Suggested delivery sequence:** Checkout → install → validate → test → build → publish artifact → deploy → verify health.

---

## Challenge 5 — Optimize the Cloud Cost

**Repository:** `OPQ/cloud-cost-optimization-hackathon`

**Mission briefing:** ACME Technologies has rising simulated cloud expenditure. Billing, utilization, inventory, architecture, and Terraform information identify where infrastructure may be over-sized or inefficient.

**Problem:** Determine which costs are avoidable or reducible, correlate each finding with evidence, and calculate safe monthly and annual savings.

**Your solution should include:**

- Cost and utilization analysis
- Evidence for every recommendation
- Root-cause and risk assessment
- Updated Terraform only where appropriate
- Proposed and optimized monthly cost figures
- Implementation priority and financial impact

**Tools:** Terraform, Python, CSV analysis, pytest

**Important:** The pricing data is simulated. Do not provision infrastructure or treat the estimates as actual AWS pricing.

---

## Challenge 6 — Design an End-to-End DevSecOps Pipeline

**Repository:** `OPQ/end-to-end-devsecops-pipeline`

**Mission briefing:** The organization wants to replace manual development, testing, and deployment coordination with a standardized, secure, and reliable software-delivery lifecycle.

**Problem:** Produce a complete architecture from developer commit through production deployment and monitoring. Explain quality, security, build, container, artifact, infrastructure, deployment, approval, rollback, and observability responsibilities for every stage.

**Your solution should include:**

- One complete end-to-end architecture diagram
- Stage-by-stage inputs, outputs, responsibilities, checks, tools, and failures
- Security and quality gates
- Immutable artifact promotion and environment approvals
- Production deployment and rollback strategy
- Monitoring, feedback, and recovery flow

**Tools:** GitHub/GitLab/Bitbucket, SonarQube, Semgrep, Gitleaks, Docker, Trivy, Terraform, artifact registries, Kubernetes/Argo CD, OWASP ZAP, and observability tools

**Important:** This is an architecture and design challenge only. Do not write pipeline implementation files, scripts, Jenkinsfiles, or application code.

---

## Challenge 7 — Build an AI-Powered DevOps Strategy

**Repository:** `OPQ/ai-powered-devops`

**Mission briefing:** A mature DevOps organization wants AI to investigate failures, correlate telemetry, propose fixes, automate safe operations, and accelerate incident resolution without giving an AI uncontrolled production access.

**Problem:** Design an end-to-end AI integration strategy across CI/CD, code and security, infrastructure, monitoring, incidents, and remediation. Explain data collection, root-cause analysis, correction generation, validation, human approval, verification, rollback, audit, and governance.

**Your solution should include:**

- AI-powered DevOps architecture diagram
- Tool, model, and integration selections
- CI/CD, security, infrastructure, and incident workflows
- A matrix of advisory, approval-required, and restricted actions
- Human governance and access-control design
- Validation, verification, rollback, and feedback mechanisms
- Expected business benefits and operational risks

**Tools:** GitHub/GitLab/Bitbucket, CI/CD platforms, Semgrep, Gitleaks, Trivy, Terraform tools, Kubernetes, monitoring and observability platforms, an AI model or agent platform, and secure connector infrastructure

**Important:** This is a strategy and architecture challenge. Do not implement a production AI platform or write executable pipeline remediation code.

**Flow reference:** Use `OPQ/REPOSITORY_FLOW_DIAGRAMS.md` for a visual flow of this challenge and all other repositories.

# Participant Flow

| Step | Activity | Evidence to Keep |
|---|---|---|
| 1 | Read the scenario and prerequisites | Environment and tool versions |
| 2 | Inspect the repository | Findings and selected files |
| 3 | Establish the baseline | Initial scan, test, or cost report |
| 4 | Investigate root causes | Commands, logs, and supporting data |
| 5 | Implement remediation | Updated source and configuration |
| 6 | Re-run validation | Final scans, tests, plans, or calculations |
| 7 | Demonstrate functionality | Running application or corrected design |
| 8 | Prepare the submission | Summary, risks, and before/after evidence |

# Rules of Engagement

- Work locally and keep changes inside the assigned repository.
- Do not use real credentials, private keys, production systems, or paid services.
- Do not run Terraform `apply` or publish synthetic secrets.
- Verify dependencies before recommending deletion or shutdown.
- Do not claim zero vulnerabilities or guaranteed cloud savings.
- Distinguish local validation from GitHub Actions or real-world validation.
- Do not force-push or modify shared repositories.

# Submission Package

Each team should submit:

1. Remediated files or configuration.
2. Initial and final evidence where the challenge requires scanning.
3. Test, validation, or planning output.
4. Root-cause analysis and remediation summary.
5. Before-and-after comparison.
6. Operational risks and rollback considerations.
7. Short live or recorded demonstration.

**Judging priorities:** technical accuracy, evidence, functionality, risk awareness, reproducibility, and quality of explanation.

**Team name:** ______________________________  
**Repository/challenge:** ______________________________  
**Team members:** ______________________________  
**Submission location:** ______________________________
