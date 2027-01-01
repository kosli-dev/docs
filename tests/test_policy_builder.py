import json
import re
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


def test_policy_builder_offers_all_builtin_attestation_types():
    schema = json.loads((ROOT / "schemas/policy/v1.json").read_text())
    rule = schema["$defs"]["RequiredAttestationRule"]
    choices = rule["properties"]["type"]["anyOf"]
    expected = {name for choice in choices for name in choice.get("enum", [])}

    builder = (ROOT / "snippets/policy-builder.jsx").read_text()
    options = re.search(r"const BUILTIN_TYPES\s*=\s*\[([^]]*)\]", builder)
    assert options
    assert set(re.findall(r"""["']([^"']+)["']""", options.group(1))) == expected
