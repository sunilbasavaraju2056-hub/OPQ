# Architecture Exercise Guide

## Objective

Produce a professional architecture that demonstrates the complete software delivery journey from a developer commit to a monitored, recoverable production deployment.

## Architecture Expectations

Your diagram must show:

- Developers and source control.
- Pull request and branch protection gates.
- Quality and security validation stages.
- Build, test, image, and artifact repositories.
- Infrastructure-as-code validation and policy enforcement.
- Development/QA, staging, and production environments.
- Promotion and approval boundaries.
- Deployment strategy and traffic control.
- Monitoring, feedback, rollback, and recovery.

## Stage Analysis

For each mandatory stage, explain:

1. Activity.
2. Primary DevOps responsibility.
3. Quality checks.
4. Security checks.
5. Tool selection.
6. Input.
7. Output.
8. Failure handling.
9. Conditions for proceeding.

## Good Architecture Characteristics

- Artifact identity is preserved from build through production.
- Promotions do not rebuild the application or container image.
- Security findings have explicit ownership and severity thresholds.
- Production changes require controlled approvals.
- Rollback is automated or documented with a measurable trigger.
- Monitoring includes application, infrastructure, logs, traces, alerts, and SLOs.
- Secrets are supplied by a secret manager and are never embedded in source or logs.

## Submission Advice

Keep the diagram readable. Add a legend for quality gates, security gates, approvals, and feedback paths. Follow the diagram with a traceable stage table or narrative.
