# End-to-End DevSecOps Pipeline Flow

```mermaid
flowchart LR
  A[Developer commit] --> B[Branch protection and PR]
  B --> C[Code quality]
  C --> D[Application security]
  D --> E[Build and test]
  E --> F[Container build]
  F --> G[Image scan, SBOM, signing]
  G --> H[Immutable artifact registry]
  H --> I[IaC validation and policy]
  I --> J[Development and QA]
  J --> K[Staging, E2E, DAST, performance]
  K --> L[Release approval]
  L --> M[Canary or blue-green production]
  M --> N[Monitor, log, trace, alert]
  N -->|Healthy| O[Promote and improve]
  N -->|Unhealthy| P[Rollback and recover]
```
