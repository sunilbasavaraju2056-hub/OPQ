# Governance and Controls

## Security Controls

- Least-privilege, short-lived connector identities.
- Read-only discovery credentials unless an approved remediation flow is active.
- Secret-manager integration; never place secrets in prompts or model context.
- Prompt and tool-call injection defenses.
- Tenant/data classification and regional compliance controls.
- Signed artifacts and protected audit logs.
- Explicit allowlists for automation tools and commands.

## Reliability Controls

- Ground AI recommendations in retrieved evidence and source links.
- Require confidence and uncertainty presentation.
- Use deterministic validation tools as the final authority.
- Store AI outputs but do not allow unreviewed model output to execute directly.
- Circuit-breaker and kill-switch support.
- Canary AI actions and automatic rollback.
- Human approval for destructive, irreversible, security-sensitive, or production changes.

## Knowledge Controls

- Separate trusted runbooks, verified incident outcomes, and untrusted documents.
- Prevent feedback loops from amplifying one bad incident.
- Record why a recommendation was accepted or rejected.
- Periodically evaluate recommendation accuracy, time-to-resolution, false actions, and unsafe suggestions.
