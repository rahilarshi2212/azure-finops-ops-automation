#!/usr/bin/env bash
set -euo pipefail

DISK_THRESHOLD="${1:-80}"
MEM_THRESHOLD="${2:-85}"

echo "=== Linux Host Health Check: $(hostname) ($(date -u '+%Y-%m-%d %H:%M:%S UTC')) ==="

DISK_USED="$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')"
echo "Root disk usage: ${DISK_USED}% (threshold: ${DISK_THRESHOLD}%)"
if [ "${DISK_USED}" -ge "${DISK_THRESHOLD}" ]; then
  echo "[WARN] Root disk usage exceeded threshold!"
fi

MEM_USED="$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')"
echo "Memory usage   : ${MEM_USED}% (threshold: ${MEM_THRESHOLD}%)"
if [ "${MEM_USED}" -ge "${MEM_THRESHOLD}" ]; then
  echo "[WARN] Memory usage exceeded threshold!"
fi

echo "Load average   : $(uptime | awk -F'load average:' '{print $2}' | xargs)"

for svc in sshd cron; do
  if command -v systemctl >/dev/null 2>&1; then
    if systemctl is-active --quiet "${svc}"; then
      echo "[PASS] Service ${svc} is active"
    else
      echo "[INFO] Service ${svc} is not active or not installed"
    fi
  fi
done
