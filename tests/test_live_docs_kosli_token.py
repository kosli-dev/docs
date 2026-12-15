import pytest

import live_docs_queries_data
from live_docs_fetch import fetch_cli_json, flow_in_latest_snapshot
from live_docs_helpers import stub_http_get, aws_prod_stub, StubResponseStatusCode

_TOKEN_UNSET = (
    "KOSLI_API_TOKEN_CYBER_DOJO is not set: it is needed to read"
    " the private cyber-dojo Kosli organization."
)

_KOSLI_CALLS = {
    "fetch_cli_json": lambda: fetch_cli_json(sorted(live_docs_queries_data._CLI_COMMANDS)[0]),
    "flow_in_latest_snapshot": lambda: flow_in_latest_snapshot("differ-ci"),
}


@pytest.mark.parametrize("kosli_call", _KOSLI_CALLS.values(), ids=_KOSLI_CALLS.keys())
def test_7c3e9101(monkeypatch, kosli_call):
    """Every Kosli API call exits naming KOSLI_API_TOKEN_CYBER_DOJO when it is unset, before any request."""
    monkeypatch.delenv("KOSLI_API_TOKEN_CYBER_DOJO", raising=False)
    http = stub_http_get(monkeypatch, [aws_prod_stub()])
    with pytest.raises(SystemExit) as exit_info:
        kosli_call()
    assert str(exit_info.value) == _TOKEN_UNSET
    assert http.index == 0


@pytest.mark.parametrize("kosli_call", _KOSLI_CALLS.values(), ids=_KOSLI_CALLS.keys())
def test_7c3e9102(monkeypatch, kosli_call):
    """Every Kosli API call sends the KOSLI_API_TOKEN_CYBER_DOJO token as its Bearer credential."""
    monkeypatch.setenv("KOSLI_API_TOKEN_CYBER_DOJO", "Xq7_reader-token-for-cyber-dojo")
    http = stub_http_get(monkeypatch, [aws_prod_stub()])
    kosli_call()
    assert [headers for _, headers in http.requests] == [
        {"Authorization": "Bearer Xq7_reader-token-for-cyber-dojo"}
    ]


@pytest.mark.parametrize("kosli_call", _KOSLI_CALLS.values(), ids=_KOSLI_CALLS.keys())
def test_7c3e9103(monkeypatch, kosli_call):
    """Every Kosli API call exits naming the URL, status and body when Kosli refuses it."""
    body = '{"message": "Invalid API token"}'
    http = stub_http_get(monkeypatch, [StubResponseStatusCode(401, body)])
    with pytest.raises(SystemExit) as exit_info:
        kosli_call()
    url = http.requests[0][0]
    assert str(exit_info.value) == f"Kosli API request failed: GET {url} -> HTTP 401\n{body}"
