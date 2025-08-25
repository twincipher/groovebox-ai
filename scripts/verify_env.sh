#!/usr/bin/env bash
set -euo pipefail

echo "== Groovebox-AI Env Check =="
python3 --version || true
pip --version || true
cmake --version || true
clang-format --version || true || echo "clang-format not installed"
shellcheck --version || true || echo "shellcheck not installed"

echo "Python packages:"
python3 - <<'PY'
import sys, pkgutil
print("\n".join(sorted([m.name for m in pkgutil.iter_modules()]))) 
PY
