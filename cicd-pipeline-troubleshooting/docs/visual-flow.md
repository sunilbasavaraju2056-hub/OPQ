# CI/CD Troubleshooting Flow

```mermaid
flowchart LR
  A[Review trigger] --> B[Checkout source]
  B --> C[Install dependencies]
  C --> D[Run unit and application tests]
  D --> E[Build Docker image]
  E --> F[Generate application artifact]
  F --> G[Publish artifact]
  G --> H[Deploy application]
  H --> I[Verify health and APIs]
```

A failed stage stops progression and provides a deterministic remediation point.
