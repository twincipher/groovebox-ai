#!/usr/bin/env bash
set -euo pipefail

echo "[setup] Creating Python venv (.venv)"
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r ml/requirements.txt || true

echo "[setup] Installing tooling"
if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y cmake build-essential clang-format shellcheck
fi

echo "[setup] Pre-commit hooks (optional)"
pip install pre-commit || true
pre-commit install || true

echo "[setup] Done."
