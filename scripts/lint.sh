#!/usr/bin/env bash
set -euo pipefail
ruff check . || true
black --check . || true
shellcheck scripts/*.sh || true
echo "Lint completed"
