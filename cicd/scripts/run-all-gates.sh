#!/usr/bin/env bash
set -euo pipefail

echo "==> Running Harness Suite..."
python3 tests/harness/run_all.py

echo "==> Checking ADRs & Architecture Invariants..."
python3 hooks/khook-check-adr.py

echo "==> CI Gates Passed Successfully."
