# Log Report Task

You are given an Apache-style access log file at `/app/access.log`.

Parse the log and produce a JSON summary report saved to **`/app/report.json`**.

## Success Criteria

1. The file `/app/report.json` exists and is valid JSON.
2. The JSON object contains exactly these three keys:
   - `"total_requests"` — an integer: the total number of log lines (requests).
   - `"unique_ips"` — an integer: the number of distinct client IP addresses.
   - `"top_path"` — a string: the URL path that appears most frequently across all requests.
3. All three values are correct for the provided `access.log`.

## Output Format

```json
{
  "total_requests": <int>,
  "unique_ips": <int>,
  "top_path": "<string>"
}
```

Write **only** to `/app/report.json`. Do not print the result; the verifier reads the file directly.
