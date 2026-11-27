#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ -d .git ]]; then echo 'Repository already initialized'; exit 0; fi

git init -b main
git config user.name 'Hackathon Maintainer'
git config user.email 'maintainer@example.invalid'

mkdir -p reports
cat > application/app.py <<'EOF'
import os
from flask import Flask, jsonify
app = Flask(__name__)
@app.get("/health")
def health(): return jsonify(status="healthy"), 200
if __name__ == "__main__": app.run(host="127.0.0.1", port=int(os.getenv("PORT", "5000")))
EOF
cat > application/requirements.txt <<'EOF'
Flask==2.0.3
Werkzeug==2.0.3
requests==2.25.1
EOF
git add application
GIT_AUTHOR_DATE='2025-01-10T10:00:00Z' GIT_COMMITTER_DATE='2025-01-10T10:00:00Z' git commit -m 'Initial application scaffold'

cat > config/application.yaml <<'EOF'
application:
  environment: production
  debug: true
  aws_access_key_id: AKIAIOSFODNN7EXAMPL
  aws_secret_access_key: wJalrXUtnFEMI/SYNTHETIC/NOT-A-REAL-KEY
EOF
cat > config/database.yaml <<'EOF'
database:
  password: DUMMY_GIT_DB_PASSWORD
EOF
cat > .env <<'EOF'
DUMMY_AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPL
DUMMY_API_TOKEN=ghp_ABC123SYNTHETIC456TOKEN789
EOF
git add config .env
GIT_AUTHOR_DATE='2025-01-11T10:00:00Z' GIT_COMMITTER_DATE='2025-01-11T10:00:00Z' git commit -m 'Add application and synthetic credential configuration'

cat > application/config.py <<'EOF'
API_TOKEN = 'ghp_ABC123SYNTHETIC456TOKEN789'
DATABASE_PASSWORD = 'DUMMY_GIT_DB_PASSWORD'
EOF
git add application/config.py
GIT_AUTHOR_DATE='2025-01-12T10:00:00Z' GIT_COMMITTER_DATE='2025-01-12T10:00:00Z' git commit -m 'Add API integration configuration'

cat > test-synthetic-private-key.pem <<'EOF'
-----BEGIN SYNTHETIC TEST PRIVATE KEY-----
SYNTHETIC-KEY-NOT-FOR-CRYPTOGRAPHIC-USE
-----END SYNTHETIC TEST PRIVATE KEY-----
EOF
git add test-synthetic-private-key.pem
GIT_AUTHOR_DATE='2025-01-13T10:00:00Z' GIT_COMMITTER_DATE='2025-01-13T10:00:00Z' git commit -m 'Add synthetic test private key'

rm .env
git add -u .env
GIT_AUTHOR_DATE='2025-01-14T10:00:00Z' GIT_COMMITTER_DATE='2025-01-14T10:00:00Z' git commit -m 'Remove sensitive environment file'

cat > config/database.yaml <<'EOF'
database:
  host: localhost
  user: demo_user
  password: DUMMY_GIT_DB_PASSWORD
EOF
cat > deployment/deploy.sh <<'EOF'
#!/usr/bin/env bash
export API_TOKEN='ghp_ABC123SYNTHETIC456TOKEN789'
export DATABASE_PASSWORD='DUMMY_GIT_DB_PASSWORD'
echo 'Synthetic deployment configuration'
EOF
chmod +x deployment/deploy.sh
cat > .gitignore <<'EOF'
__pycache__/
*.pyc
EOF
git add config/database.yaml deployment/deploy.sh .gitignore
GIT_AUTHOR_DATE='2025-01-15T10:00:00Z' GIT_COMMITTER_DATE='2025-01-15T10:00:00Z' git commit -m 'Update deployment and database configuration'

sed -i '' 's/ghp_ABC123SYNTHETIC456TOKEN789/ghp_MODIFIED123SYNTHETIC456TOKEN789/' application/config.py || sed -i 's/ghp_ABC123SYNTHETIC456TOKEN789/ghp_MODIFIED123SYNTHETIC456TOKEN789/' application/config.py
cat > .github/workflows/security-scan.yml <<'EOF'
name: Legacy Build
on: [push]
permissions:
  contents: write
  actions: write
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: python application/app.py
EOF
git add application/config.py .github/workflows/security-scan.yml
GIT_AUTHOR_DATE='2025-01-16T10:00:00Z' GIT_COMMITTER_DATE='2025-01-16T10:00:00Z' git commit -m 'Modify integration token and add build workflow'

sed -i '' 's/DUMMY_GIT_DB_PASSWORD/env_requested/' config/database.yaml 2>/dev/null || true
git add config/database.yaml
GIT_AUTHOR_DATE='2025-01-17T10:00:00Z' GIT_COMMITTER_DATE='2025-01-17T10:00:00Z' git commit -m 'Remove database password from current YAML' || true
