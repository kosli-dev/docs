import json

import live_docs_modifiers_data
from live_docs_fetch import yaml_url
from live_docs_helpers import (
    stub_http_get,
    StubResponseJson,
    StubResponseText,
    StubResponseStatusCode,
    head_sha_stub,
    pathed_test_data,
    aws_prod_stub,
)


def test_aefa1402(monkeypatch):
    """
    yaml_url returns backup-yaml-url when flow is NOT in aws-prod snapshot
    and main.yaml at HEAD does NOT contain the command.
    """
    command = "kosli attest artifact"
    assert live_docs_modifiers_data.has_command(command)
    for ci in live_docs_modifiers_data.cis_for(command):
        flow_name = live_docs_modifiers_data.flow_name(command, ci)
        diag = f"{ci} - {live_docs_modifiers_data.repo_name(command, ci)} - {command}"

        with open(pathed_test_data("cyber_dojo_aws_prod.json"), "rt") as file:
            aws_prod = json.loads(file.read())

        for artifact in aws_prod["artifacts"]:
            for flow in artifact["flows"]:
                if flow["flow_name"] == flow_name:
                    flow["flow_name"] = f"{flow_name}-doctored"

        stub_http_get(
            monkeypatch,
            [
                StubResponseJson(aws_prod),
                head_sha_stub(),
                StubResponseText("hello\nworld"),
            ],
        )
        actual_yaml_url = yaml_url(command, ci)
        assert actual_yaml_url == live_docs_modifiers_data.backup_yaml_url(
            command, ci
        ), diag


def test_aefa1405(monkeypatch):
    """
    When no yaml lines match the command, return backup-yaml-url.
    """
    ci = "github"
    command = "kosli attest snyk"
    stub_http_get(monkeypatch, [aws_prod_stub(), head_sha_stub(), StubResponseText("a\nb\nc\nd")])
    actual_yaml_url = yaml_url(command, ci)
    assert actual_yaml_url == live_docs_modifiers_data.backup_yaml_url(command, ci)


def test_aefa1406(monkeypatch):
    """
    yaml returns backup-yaml-url when main.yml response returns non-200.
    """
    ci = "github"
    command = "kosli attest snyk"
    stub_http_get(monkeypatch, [aws_prod_stub(), head_sha_stub(), StubResponseStatusCode(400)])
    actual_yaml_url = yaml_url(command, ci)
    assert actual_yaml_url == live_docs_modifiers_data.backup_yaml_url(command, ci)


def test_aefa1409(monkeypatch):
    """
    yaml returns backup-yaml-url when the HEAD SHA API returns non-200.
    """
    ci = "github"
    command = "kosli attest snyk"
    stub_http_get(monkeypatch, [aws_prod_stub(), StubResponseStatusCode(400)])
    actual_yaml_url = yaml_url(command, ci)
    assert actual_yaml_url == live_docs_modifiers_data.backup_yaml_url(command, ci)


def test_aefa1410(monkeypatch):
    """
    yaml_url returns backup-yaml-url when the GitLab HEAD SHA API returns non-200.
    """
    ci = "gitlab"
    command = "kosli assert artifact"
    stub_http_get(monkeypatch, [StubResponseStatusCode(400)])
    actual_yaml_url = yaml_url(command, ci)
    assert actual_yaml_url == live_docs_modifiers_data.backup_yaml_url(command, ci)
