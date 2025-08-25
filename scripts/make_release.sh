#!/usr/bin/env bash
set -euo pipefail
TAG=${1:-}
if [ -z "$TAG" ]; then
  echo "Usage: $0 v0.0.1"
  exit 1
fi
git tag -a "$TAG" -m "Release $TAG"
git push origin "$TAG"
echo "Tagged $TAG"
