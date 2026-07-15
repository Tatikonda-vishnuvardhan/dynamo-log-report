#!/bin/bash
set -euo pipefail

# Ensure the reward/CTRF output directory exists (Harbor spec: /logs/verifier/)
mkdir -p /logs/verifier

# Run pytest with CTRF JSON output for Harbor
# pytest-json-ctrf is installed in the environment image
pytest /tests/test_outputs.py \
    --json-report \
    --json-report-file=/logs/verifier/ctrf.json \
    -rA \
    -v

EXIT_CODE=$?

# Write reward to the correct Harbor path: /logs/verifier/reward.txt
if [ $EXIT_CODE -eq 0 ]; then
    echo 1 > /logs/verifier/reward.txt
else
    echo 0 > /logs/verifier/reward.txt
fi

exit $EXIT_CODE
