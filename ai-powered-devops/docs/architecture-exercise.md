# Architecture Exercise Guide

## Reference Components

- Source repositories and CI/CD platforms
- Container registries and artifact repositories
- Infrastructure-as-code repositories and policy engines
- Monitoring, logging, tracing, and incident platforms
- AI orchestration or agent platform
- Vector/search knowledge store, but not as the source of truth
- Tool connector gateway with scoped credentials
- Evidence and decision audit store
- Human approval interface
- Remediation action gateway

## Required Decision Logic

Every AI investigation should follow:

1. Detect and normalize an event.
2. Gather only authorized evidence.
3. Correlate deployment, repository, configuration, logs, traces, and prior incidents.
4. Rank hypotheses with confidence and evidence.
5. Generate candidate actions, never conceal uncertainty.
6. Validate in a sandbox, plan, policy engine, or test pipeline.
7. Apply by read-only recommendation or approved automation.
8. Verify health, security, cost, or performance outcomes.
9. Record the outcome and feed it into future retrieval, with no autonomous learning from untrusted results.

## Safe Remediation Levels

- **Advisory:** Explain findings and suggested commands or pull requests.
- **Approval-required:** Restart, rollback, configuration changes, infrastructure changes, scaling, dependency upgrades.
- **Policy-restricted:** Production secrets, IAM, identity, network boundaries, database destructive operations.

Default to human approval for production changes. Require two-person or on-call approval where policy defines it.
