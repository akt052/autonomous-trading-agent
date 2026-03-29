#!/usr/bin/env bash
set -u

echo "[tp-time] Container started"
echo "[tp-time] Working directory: $(pwd)"
echo "[tp-time] Launching python run_DRL.py"

python run_DRL.py
exit_code=$?

if [ "$exit_code" -eq 0 ]; then
  echo "[tp-time] run_DRL.py finished successfully"
else
  echo "[tp-time] run_DRL.py failed with exit code $exit_code"
fi

if [ "${KEEP_ALIVE_ON_EXIT:-0}" = "1" ]; then
  echo "[tp-time] KEEP_ALIVE_ON_EXIT=1, keeping container alive for debugging"
  tail -f /dev/null
fi

exit "$exit_code"
