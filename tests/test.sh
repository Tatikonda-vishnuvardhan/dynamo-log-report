#!/bin/bash
# Do NOT use -e: we need to capture pytest's exit code even when tests fail,
# then write the reward file before exiting.
set -uo pipefail

# Ensure the reward/CTRF output directory exists (Harbor spec: /logs/verifier/)
mkdir -p /logs/verifier

# Run pytest with CTRF JSON output.
# pytest-json-ctrf plugin writes CTRF format via --ctrf <path>
pytest /tests/test_outputs.py \
    --ctrf /logs/verifier/ctrf.json \
    -rA \
    -v
EXIT_CODE=$?

# Write reward to /logs/verifier/reward.txt (Harbor spec path)
if [ "$EXIT_CODE" -eq 0 ]; then
    echo 1 > /logs/verifier/reward.txt
else
    echo 0 > /logs/verifier/reward.txt
fi

# Exit with pytest's code so Harbor sees pass/fail correctly
exit "$EXIT_CODE"

