#!/usr/bin/env python3
"""
Fetch live JSON from app.kosli.com and save as stub files for live-docs unit tests.

Run from the repo root whenever _MODIFIERS changes (new commands, renamed flows),
with KOSLI_API_TOKEN_CYBER_DOJO set to a token that can read the cyber-dojo org:
  python3 scripts/generate_live_docs_test_data.py
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import live_docs_modifiers_data
from live_docs_fetch import fetch_latest_snapshot

_OUT_DIR = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "..",
    "tests",
    "testdata",
    "live_docs",
)


def save(filename, data):
    """Write data as pretty-printed JSON to the test data directory."""
    os.makedirs(_OUT_DIR, exist_ok=True)
    path = os.path.join(_OUT_DIR, filename)
    with open(path, "wt") as f:
        f.write(json.dumps(data, indent=2))
    print(f"  saved: {filename}")


def flow_names_from_modifiers():
    """Return the set of flow names referenced in _MODIFIERS."""
    names = set()
    for command, ci in live_docs_modifiers_data.all_entries():
        fn = live_docs_modifiers_data.flow_name(command, ci)
        if fn:
            names.add(fn)
    return names


def flow_names_in_snapshot(snapshot):
    """Return the set of flow names that have an artifact running in snapshot."""
    return {
        flow["flow_name"]
        for artifact in snapshot["artifacts"]
        for flow in artifact["flows"]
    }


if __name__ == "__main__":
    print("Fetching aws-prod snapshot...")
    snapshot = fetch_latest_snapshot()
    save("cyber_dojo_aws_prod.json", snapshot)

    missing = flow_names_from_modifiers() - flow_names_in_snapshot(snapshot)
    if missing:
        print(f"WARNING: flows not found in snapshot: {missing}", file=sys.stderr)

    print("Done.")
