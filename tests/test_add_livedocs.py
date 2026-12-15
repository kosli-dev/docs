from add_livedocs import generate_cli_section
from live_docs_helpers import stub_http_get, StubResponseJson


def test_2d84b601(monkeypatch):
    """A CLI live-docs section shows the command and its output, with no token or org setup."""
    flows = [{"name": "differ-ci", "description": "Diff files from two traffic-lights"}]
    stub_http_get(monkeypatch, [StubResponseJson(flows)])
    assert generate_cli_section("kosli list flows") == (
        "## Live Example\n\n"
        "Here is `kosli list flows` run against the cyber-dojo Kosli organization:\n\n"
        "```shell\n"
        "kosli list flows --output=json\n"
        "```\n\n"
        '<Accordion title="View example output">\n'
        '<div style={{maxHeight: "50vh", overflowY: "auto"}}>\n\n'
        "```json\n"
        "[\n"
        "  {\n"
        '    "name": "differ-ci",\n'
        '    "description": "Diff files from two traffic-lights"\n'
        "  }\n"
        "]\n"
        "```\n\n"
        "</div>\n"
        "</Accordion>\n\n"
    )
