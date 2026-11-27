# Hackathon Repository Flow Diagrams

## 1. Container Security

```mermaid
flowchart LR
  Inspect[Inspect Dockerfile and app] --> Build[Build initial image]
  Build --> Scan[Trivy or Grype scan]
  Scan --> RCA[Classify findings and root cause]
  RCA --> Fix[Harden Dockerfile and dependencies]
  Fix --> Rebuild[Build secure image]
  Rebuild --> Rescan[Scan final image]
  Rescan --> Run[Run container on localhost]
  Run --> Validate[Health/API and configuration checks]
```

## 2. Terraform Security

```mermaid
flowchart LR
  Read[Inspect Terraform] --> Fmt[terraform fmt]
  Fmt --> Init[terraform init offline]
  Init --> Validate[terraform validate]
  Validate --> Scan[Checkov, TFLint, Trivy]
  Scan --> Remediate[Fix network, IAM, storage, EC2, logs, tags]
  Remediate --> Rescan[Re-run static scanners]
  Rescan --> Plan[terraform plan -refresh=false]
```

## 3. Git Repository Security

```mermaid
flowchart LR
  Tree[Inspect working tree] --> Current[Scan current files]
  History[Inspect Git history] --> Secrets[Identify synthetic secrets]
  Current --> Secrets
  Secrets --> Remediate[Environment configuration and .gitignore]
  Remediate --> Rewrite[Rewrite reachable history]
  Rewrite --> CI[Add Gitleaks and dependency controls]
  CI --> Final[Final current and history validation]
```

## 4. CI/CD Troubleshooting

```mermaid
flowchart LR
  Trigger[Review workflow trigger] --> Checkout[Checkout]
  Checkout --> Install[Install dependencies]
  Install --> Test[Unit and application tests]
  Test --> Build[Build Docker image]
  Build --> Artifact[Generate artifact]
  Artifact --> Publish[Upload artifact]
  Publish --> Deploy[Local deployment]
  Deploy --> Health[Health and API verification]
```

## 5. Cloud Cost Optimization

```mermaid
flowchart LR
  Data[Billing and utilization CSV] --> Analyze[Correlate cost and resource IDs]
  Analyze --> Find[Identify 10 cost opportunities]
  Find --> Infra[Review Terraform and architecture]
  Infra --> Safe[Document assumptions and risks]
  Safe --> Savings[Calculate monthly and annual savings]
  Savings --> Report[Create optimization report]
```

## 6. End-to-End DevSecOps Pipeline

```mermaid
flowchart LR
  Commit[Developer commit] --> PR[Branch protection and PR]
  PR --> Quality[Code quality]
  Quality --> AppSec[Application security]
  AppSec --> Build[Build and test]
  Build --> Container[Containerize]
  Container --> ImgSec[Scan and sign image]
  ImgSec --> Registry[Immutable artifact registry]
  Registry --> IaC[Terraform and policy validation]
  IaC --> QA[Development and QA]
  QA --> Stage[Staging and DAST]
  Stage --> Approval[Production approval]
  Approval --> Prod[Blue-green or canary production]
  Prod --> Observe[Monitor, log, trace, alert]
  Observe -->|Unhealthy| Rollback[Rollback]
  Observe -->|Healthy| Feedback[Promote and improve]
```

## 7. AI-Powered DevOps

```mermaid
flowchart LR
  Events[Pipeline, repository, IaC, logs, metrics] --> Collect[Normalize and correlate evidence]
  Collect --> AI[AI investigation and RCA]
  AI --> Hypothesis[Rank hypotheses and confidence]
  Hypothesis --> Fix[Generate pull request, script, or rollback recommendation]
  Fix --> Validate[Tests, policy, scan, and sandbox validation]
  Validate --> Approval{Human approval required?}
  Approval -->|Yes| Human[Human review]
  Approval -->|Pre-authorized low-risk| Execute[Execute approved remediation]
  Human -->|Approved| Execute
  Execute --> Verify[Verify health and outcome]
  Verify --> Audit[Audit and incident knowledge update]
  Verify -->|Failed| Rollback[Rollback or stop automation]
