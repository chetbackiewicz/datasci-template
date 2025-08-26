#!/usr/bin/env bash
set -euo pipefail

# Upgrade base tooling
pip install --no-cache-dir --upgrade pip setuptools wheel

# Install repo dependencies if present
if [ -f "requirements.txt" ]; then
  pip install --no-cache-dir -r requirements.txt
elif [ -f "pyproject.toml" ]; then
  # Try editable install for modern Python projects
  pip install --no-cache-dir -e . || true
fi

# Ensure a dedicated kernel for this repo
python -m ipykernel install --user --name repo --display-name "Python (repo)"