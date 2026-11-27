# Terraform Security Flow

```mermaid
flowchart LR
  A[Inspect Terraform architecture] --> B[terraform fmt -check]
  B --> C[terraform init]
  C --> D[terraform validate]
  D --> E[Checkov, TFLint, Trivy]
  E --> F[Remediate IAM, network, storage, EC2, logs, tags]
  F --> G[Re-run static validation]
  G --> H[terraform plan -refresh=false]
```

No Terraform apply or real cloud provisioning is used.
