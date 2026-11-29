#!/usr/bin/env bash
# Single verify entry point. The step scripts run OCR/LLM/DB calls at import time and the repo has
# no tests, so the check is a syntax compile only; --fast and full are identical (nothing needs network).
set -euo pipefail
cd "$(dirname "$0")/.."

for a in "$@"; do
  case "$a" in
    --fast) ;;
    *) echo "usage: scripts/check.sh [--fast]" >&2; exit 2 ;;
  esac
done

trap 'rc=$?; [ "$rc" -eq 0 ] || echo "GATE: FAIL"' EXIT

PY=python3
[ -x venv/bin/python ] && PY=venv/bin/python
echo "==> compileall"
"$PY" -m compileall -q step1_ocr.py step2_llm.py step3_db.py test_db_connection.py

echo "GATE: PASS"
