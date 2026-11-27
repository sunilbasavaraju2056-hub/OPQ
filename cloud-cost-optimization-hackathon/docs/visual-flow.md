# Cloud Cost Optimization Flow

```mermaid
flowchart LR
  A[Review architecture] --> B[Read billing CSVs]
  B --> C[Correlate resource IDs]
  C --> D[Analyze utilization]
  D --> E[Identify cost opportunities]
  E --> F[Review Terraform safely]
  F --> G[Document assumptions and risks]
  G --> H[Calculate monthly and annual savings]
  H --> I[Create cost optimization report]
```

All costs and savings are simulated estimates and require evidence.
