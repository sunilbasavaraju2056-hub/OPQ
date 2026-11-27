# Git Repository Security Hackathon

This exercise contains synthetic credentials and sensitive-looking data in an intentionally vulnerable Git history. Never publish or use the secrets outside this isolated repository.

## Prerequisites

- Git
- Python 3.11+
- Optional: Gitleaks, TruffleHog, Semgrep, pip-audit
- Optional: git-filter-repo

## Application

```bash
cd OPQ/git-repository-security-hackathon
python3 -m venv .venv
source .venv/bin/activate
pip install -r application/requirements.txt
python3 application/app.py
curl -fsS http://127.0.0.1:5000/health
```

Stop the application with Ctrl+C.

## Participant Workflow

1. Clone the repository.
2. Inspect the current working tree.
3. Scan the repository using Gitleaks.
4. Investigate Git commit history.
5. Run historical secret scanning.
6. Identify sensitive files, credentials, and insecure configurations.
7. Remove secrets from current files.
8. Replace hardcoded secrets with environment variables.
9. Record rotation/revoke actions for exposed credentials where applicable.
10. Rewrite Git history using `git-filter-repo` or an equivalent approved tool.
11. Configure `.gitignore` and preventive controls.
12. Add Gitleaks to GitHub Actions.
13. Perform final repository scanning.
14. Demonstrate removal from current files and rewritten history.

## Example Local Commands

```bash
# Current and historical scan
./scripts/scan-current.sh
./scripts/scan-history.sh

# Gitleaks directly
 gitleaks detect --source . --no-git --report-format json --report-path reports/gitleaks-current.json
 gitleaks git --report-format json --report-path reports/gitleaks-history.json .

# Inspect history
 git log --oneline --decorate --graph --all
 git grep -n 'AKIAIOSFODNN7EXAMPL' $(git rev-list --all)
 git log --all -- .env

# Example approved history cleanup
 git filter-repo --replace-text replacements.txt

# Validate
./scripts/validate-cleanup.sh
```

## Git History Guidance

Deleting a secret from the latest commit does not remove it from earlier commits or objects. Rewriting history changes all subsequent commit hashes. Exposed credentials must be rotated or revoked in their real systems. Collaborators must re-clone or carefully resynchronize after a rewrite. Check branches, tags, remotes, and the object database for remaining references. Do not force-push to shared production repositories; use an isolated submission fork.

## Submission

Submit remediated source, configuration, `.gitignore`, cleaned history, secret/dependency reports, secure CI/CD workflow, before/after comparison, and remediation documentation.
