# AI-Powered DevOps Flow

```mermaid
flowchart LR
  Sources[Repositories, CI/CD, IaC, logs, metrics, traces] --> Collect[Normalize and correlate evidence]
  Collect --> Investigate[AI investigation and root-cause ranking]
  Investigate --> Action[Generate remediation, script, or pull request]
  Action --> Validate[Tests, policy, scanner, sandbox, or plan validation]
  Validate --> Decision{Risk and policy check}
  Decision -->|Human approval required| Human[Engineer or change manager approval]
  Decision -->|Pre-approved low-risk| Execute[Execute scoped remediation]
  Human -->|Approved| Execute
  Human -->|Rejected| Learn[Record rejection and improve knowledge]
  Execute --> Verify[Verify health, security, cost, or performance]
  Verify -->|Successful| Audit[Audit outcome and incident knowledge]
  Verify -->|Failed| Rollback[Stop automation, rollback, and alert]
  Rollback --> Learn
```

AI output never bypasses deterministic validation, least privilege, and human approval for risky production changes.
