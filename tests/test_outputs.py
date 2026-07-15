import json
from pathlib import Path


REPORT_PATH = Path("/app/report.json")


def test_report_exists():
    """The agent produced a report file at /app/report.json."""
    assert REPORT_PATH.exists(), "report.json not found at /app/report.json"


def test_report_valid_json():
    """The report file contains valid JSON."""
    try:
        data = json.loads(REPORT_PATH.read_text())
    except (json.JSONDecodeError, Exception) as exc:
        raise AssertionError(f"report.json is not valid JSON: {exc}")
    assert isinstance(data, dict), "report.json root must be a JSON object"


def test_report_required_keys():
    """The report JSON has all three required keys."""
    data = json.loads(REPORT_PATH.read_text())
    for key in ("total_requests", "unique_ips", "top_path"):
        assert key in data, f"Missing required key: '{key}'"


def test_report_total_requests():
    """total_requests equals 6 (the log has 6 non-empty lines)."""
    data = json.loads(REPORT_PATH.read_text())
    assert data["total_requests"] == 6, (
        f"Expected total_requests=6, got {data['total_requests']}"
    )


def test_report_unique_ips():
    """unique_ips equals 3 (192.168.0.1, 192.168.0.2, 10.0.0.5)."""
    data = json.loads(REPORT_PATH.read_text())
    assert data["unique_ips"] == 3, (
        f"Expected unique_ips=3, got {data['unique_ips']}"
    )


def test_report_top_path():
    """top_path equals /index.html (appears 3 times, more than any other path)."""
    data = json.loads(REPORT_PATH.read_text())
    assert data["top_path"] == "/index.html", (
        f"Expected top_path='/index.html', got {data['top_path']!r}"
    )
