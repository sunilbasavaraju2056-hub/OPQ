# Container Security Flow

```mermaid
flowchart LR
  A[Inspect Dockerfile and app] --> B[Build initial image]
  B --> C[Scan with Trivy or Grype]
  C --> D[Classify and investigate findings]
  D --> E[Remediate Dockerfile and dependencies]
  E --> F[Build hardened image]
  F --> G[Rebuild and rescan]
  G --> H[Run container]
  H --> I[Validate health and APIs]
```

This flow moves from evidence collection through remediation and verification.
