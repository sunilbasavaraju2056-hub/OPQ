#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 -m pip install -r application/requirements.txt
export APP_ENV="local"
export APP_PORT="5000"
python3 application/app.py
