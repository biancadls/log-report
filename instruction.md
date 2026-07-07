# Log Report

An Apache-style access log is available at `/app/access.log`.

Your task is to analyze the log and create `/app/report.json`.

The report must be valid JSON containing:

- `total_requests` — total number of requests in the log.
- `unique_ips` — number of unique client IP addresses.
- `top_path` — the most frequently requested URL path.

## Success Criteria

1. Create `/app/report.json`.
2. The file must contain valid JSON.
3. The JSON must include exactly these keys:
   - `total_requests`
   - `unique_ips`
   - `top_path`
4. The values must accurately reflect the contents of `/app/access.log`.
5. Do not modify the input log.
