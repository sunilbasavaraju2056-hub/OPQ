# Example Error-to-Solution Workflows

Teams should present at least five workflows. One example follows.

## Pipeline Dependency Failure

1. CI runner emits dependency-install failure and normalized error ID.
2. AI correlates lockfile, commit diff, package registry, prior failures, and test matrix.
3. AI ranks likely causes and cites evidence.
4. AI proposes a lockfile update or registry configuration correction.
5. Conventional dependency and test tooling validate it.
6. The change becomes a pull request.
7. Human review approves and CI re-runs.
8. Successful merge and deployment close the incident; the outcome is recorded.

## Failed Deployment

1. Deploy canary fails health or SLO checks.
2. AI correlates release, code diff, resource metrics, logs, traces, and recent changes.
3. AI recommends stop rollout or rollback.
4. Policy checks confirm the action is reversible and authorized.
5. Human approval may be pre-authorized for a low-risk rollback policy.
6. Rollback executes and health is verified.
7. A post-incident summary and pull request are generated.

Design similar workflows for Docker build, IaC drift, container vulnerability, alert correlation, dependency upgrade, and Kubernetes resource adjustment.
