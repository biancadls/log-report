import json
from pathlib import Path

EXPECTED = {
    "total_requests": 6,
    "unique_ips": 3,
    "top_path": "/index.html",
}

def test_report_exists():
    assert Path("/app/report.json").exists(), "no report.json found"

def test_report_contents():
    data = json.loads(Path("/app/report.json").read_text())
    assert data == EXPECTED
