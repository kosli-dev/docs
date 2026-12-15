import os
import sys

import pytest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'scripts'))


@pytest.fixture(autouse=True)
def kosli_api_token_cyber_dojo(monkeypatch):
    """Give every test a throwaway cyber-dojo token, so stubbed Kosli calls get past the token check."""
    monkeypatch.setenv("KOSLI_API_TOKEN_CYBER_DOJO", "throwaway-test-token-3f9a1c")
