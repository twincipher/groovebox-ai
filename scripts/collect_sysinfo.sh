#!/usr/bin/env bash
set -euo pipefail
OUT=state/host_report_$(hostname)_$(date +%Y%m%d_%H%M%S).txt
mkdir -p state
{
  echo "Hostname: $(hostname)"
  echo "Date: $(date -Iseconds)"
  uname -a
  echo ""
  echo "CPU:"
  lscpu || true
  echo ""
  echo "Memory:"
  free -h || true
  echo ""
  echo "Disks:"
  lsblk || true
  echo ""
  echo "USB:"
  lsusb || true
  echo ""
  echo "Kernel params:"
  cat /proc/cmdline || true
} > "$OUT"
echo "Wrote $OUT"
