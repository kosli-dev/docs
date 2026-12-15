"""HTTP fetch functions and URL resolution logic for live-docs.

Results are memoized in-process to avoid redundant HTTP calls within a single run.
"""
import json
import os
import sys
import requests
from functools import lru_cache
from urllib import parse

import live_docs_modifiers_data
import live_docs_queries_data

_KOSLI_API_BASE = "https://app.kosli.com/api/v2"


def _kosli_get(path):
    """Return the JSON body of a GET of path under the Kosli API.

    cyber-dojo is a private Kosli organization, so every request carries the
    token from KOSLI_API_TOKEN_CYBER_DOJO, and none is sent without it. A
    refused request exits with its URL, status and body, so a run can never
    publish pages built from data it failed to read.
    """
    token = os.environ.get("KOSLI_API_TOKEN_CYBER_DOJO")
    if not token:
        sys.exit(
            "KOSLI_API_TOKEN_CYBER_DOJO is not set: it is needed to read"
            " the private cyber-dojo Kosli organization."
        )
    url = f"{_KOSLI_API_BASE}/{path}"
    response = requests.get(url, headers={"Authorization": f"Bearer {token}"})
    if response.status_code != 200:
        sys.exit(f"Kosli API request failed: GET {url} -> HTTP {response.status_code}\n{response.text}")
    return response.json()


@lru_cache(maxsize=None)
def yaml_lines(command, ci, commit_sha):
    """Fetch the raw workflow YAML for command/ci at commit_sha and return it as a list of lines."""
    url = live_docs_modifiers_data.raw_yaml_url(command, ci, commit_sha)
    response = requests.get(url)
    if response.status_code != 200:
        return []
    return response.text.split("\n")


@lru_cache(maxsize=None)
def resolve_head_sha(command, ci):
    """Return the HEAD commit SHA for the repo of command/ci, or None on failure."""
    if ci == "github":
        repo = live_docs_modifiers_data.repo_name(command, ci)
        url = f"https://api.github.com/repos/cyber-dojo/{repo}/commits/HEAD"
        response = requests.get(url)
        if response.status_code != 200:
            return None
        return response.json().get("sha")
    if ci == "gitlab":
        repo = live_docs_modifiers_data.repo_name(command, ci)
        encoded = parse.quote(f"cyber-dojo/{repo}", safe="")
        url = f"https://gitlab.com/api/v4/projects/{encoded}/repository/commits/HEAD"
        response = requests.get(url)
        if response.status_code != 200:
            return None
        return response.json().get("id")
    return None


@lru_cache(maxsize=1)
def fetch_latest_snapshot():
    """Return the latest aws-prod snapshot JSON."""
    return _kosli_get("snapshots/cyber-dojo/aws-prod/@{now}")


def flow_in_latest_snapshot(flow_name):
    """Return the flow entry for flow_name from the latest aws-prod snapshot, or None if it is not running there."""
    snapshot = fetch_latest_snapshot()
    for artifact in snapshot["artifacts"]:
        for flow in artifact["flows"]:
            if flow["flow_name"] == flow_name:
                return flow
    return None


def yaml_url(command, ci):
    """Return a URL to the exact line in a CI workflow file containing command.

    Falls back to backup_yaml_url when the live flow or commit cannot be resolved.
    """
    backup = live_docs_modifiers_data.backup_yaml_url(command, ci)

    if live_docs_modifiers_data.has_trail_event(command, ci):
        flow = flow_in_latest_snapshot(live_docs_modifiers_data.flow_name(command, ci))
    else:
        flow = None

    if flow and live_docs_modifiers_data.repo_directly_corresponds_to_flow(command, ci):
        commit_sha = flow["git_commit"]
    else:
        commit_sha = resolve_head_sha(command, ci)
        if commit_sha is None:
            return backup

    for n, line in enumerate(yaml_lines(command, ci, commit_sha), 1):
        if command in line and not line.lstrip().startswith("#"):
            return live_docs_modifiers_data.lined_yaml_url(command, ci, n, commit_sha)

    return backup


@lru_cache(maxsize=None)
def fetch_cli_json(command):
    """Return the Kosli API response for command as pretty-printed JSON."""
    full_cmd = live_docs_queries_data.full_command(command)
    path = live_docs_queries_data.api_path(full_cmd)
    return json.dumps(_kosli_get(path), indent=2)
