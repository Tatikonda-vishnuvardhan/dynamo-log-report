#!/bin/bash
# Do NOT use -e: pytest exits with code 1 on test failure, which would abort
# the script before reward.txt is written. We capture the exit code manually.
set -uo pipefail

# Ensure the reward/CTRF output directory exists (Harbor spec: /logs/verifier/)
mkdir -p /logs/verifier

# Run pytest with CTRF JSON output for Harbor.
# pytest-json-ctrf plugin uses: --ctrf <output_path>
pytest /tests/test_outputs.py \
    --ctrf /logs/verifier/ctrf.json \
    -rA \
    -v || true   # prevent set -o pipefail from aborting before reward write

EXIT_CODE=$?

# Write reward to the correct Harbor path: /logs/verifier/reward.txt
if [ $EXIT_CODE -eq 0 ]; then
    echo 1 > /logs/verifier/reward.txt
else
    echo 0 > /logs/verifier/reward.txt
fi

exit $EXIT_CODE
