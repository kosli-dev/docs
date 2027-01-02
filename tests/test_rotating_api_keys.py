"""Check the new key captured by each rotation example."""

import json
import re
import shutil
import subprocess
from pathlib import Path

import pytest

TUTORIAL = Path(__file__).resolve().parents[1] / "tutorials/rotating_api_keys.mdx"


@pytest.mark.skipif(not shutil.which("jq"), reason="jq is not installed")
@pytest.mark.parametrize(
    "command, response",
    [
        ("kosli rotate api-key", [{"key": "sk_one"}]),
        ("curl", {"key": "sk_one"}),
    ],
)
def test_capture_rotated_key(command, response):
    example = TUTORIAL.read_text().split(f"NEW_KEY=$({command}", 1)[1].split("```", 1)[0]
    selector = re.search(r"jq -r '([^']+)'", example).group(1)
    key = subprocess.check_output(["jq", "-r", selector], input=json.dumps(response), text=True)
    assert key.strip() == "sk_one"
