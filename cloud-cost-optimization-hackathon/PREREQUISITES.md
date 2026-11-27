# Prerequisites

- VS Code
- Git
- Python 3.10+
- Terraform 1.5+
- Optional Docker

Install Python dependencies:

```bash
python3 -m pip install pytest
```

Terraform offline initialization uses a pinned AWS provider. It does not create infrastructure.

Verify:

```bash
git --version
python3 --version
terraform version
```
