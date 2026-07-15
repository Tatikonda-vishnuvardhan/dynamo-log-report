# log-report — Harbor Task

A Terminal-Bench 2 (Harbor) task: parse an Apache-style access log and produce a JSON summary report.

## Task Structure

```
log-report/
├── task.toml              # TB2 Harbor TOML config
├── instruction.md         # Agent instructions
├── environment/
│   ├── Dockerfile         # Pinned base image, no leaked solution
│   └── access.log         # Input data for the agent
├── solution/
│   ├── solve.py           # Oracle reference solution
│   └── solve.sh           # Oracle entrypoint
└── tests/
    ├── test.sh            # Verifier entrypoint
    └── test_outputs.py    # Content-checking pytest tests
```

## Running

```bash
# Oracle (reference solution) — must PASS (reward = 1)
harbor run -p log-report -a oracle

# No-op agent — must FAIL (reward = 0)
harbor run -p log-report --agent nop
```

## Expected Output

The agent must write `/app/report.json`:

```json
{
  "total_requests": 6,
  "unique_ips": 3,
  "top_path": "/index.html"
}
```
