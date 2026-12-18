---
title: API authentication methods
description: How to authenticate to the Kosli API and CLI using bearer tokens or HTTP basic auth.
icon: "shield-halved"
---

The Kosli API supports two authentication methods:

| Method | Status | When to use |
|--------|--------|-------------|
| [Bearer token](#bearer-token) | **Recommended** | All new integrations. Works for API keys and for the access tokens of a CLI login. |
| [HTTP basic auth](#http-basic-auth) | Legacy | Fallback for tools that cannot send an `Authorization: Bearer` header. |

<Tip>
If you are integrating Kosli for the first time, use bearer tokens. Basic auth remains supported for backwards compatibility but is not the recommended path.
</Tip>

## Bearer token

Kosli accepts these bearer tokens:

| Credential | Lifetime | Use it for |
|---|---|---|
| Access token from [`kosli auth login`](/user/cli_login) | Short-lived: 5 minutes, renewed by the CLI until the login ends | Running the CLI yourself (recommended) |
| Access token from an [OIDC trust rule](/administration/authentication/oidc_trust_rules) | Short-lived: 5 minutes by default, an hour at most | CI/CD pipelines (recommended) |
| [Service account](/administration/authentication/service_accounts) API key | Long-lived | Runtime reporters, other automation, and CI systems that issue no OIDC token |
| [Personal](/user/personal_api_keys) API key | Long-lived | Not recommended. Prefer one of the three above. |

An organization admin can [refuse personal API keys](/administration/authentication/service_accounts#refuse-personal-api-keys). That organization then answers a personal API key, and an access token from `kosli auth login`, with HTTP `403`, so use a service account there, with a trust rule or an API key.

### In the CLI

When you run the CLI yourself, log in instead of passing a token:

```shell
kosli auth login
```

Commands then use your login whenever no API token is set. See [Log in from the command line](/user/cli_login).

In CI/CD pipelines and other automation, pass an API key, or the access token from an OIDC trust rule, to any `kosli` command using one of:

- The `--api-token` flag.
- The `KOSLI_API_TOKEN` environment variable.
- A config file passed via `--config-file` — see [Assigning flags via config files](/getting_started/install#assigning-flags-via-config-files).

An API token set in any of these ways takes precedence over a login.

### In API requests

Send the token in the `Authorization` header:

```shell
curl -H "Authorization: Bearer <<your-api-key>>" \
  https://app.kosli.com/api/v2/environments/<<your-org-name>>
```

## HTTP basic auth

<Note>
HTTP basic auth is a legacy method kept for backwards compatibility with tools that cannot send an `Authorization: Bearer` header. For all new integrations, use bearer tokens instead.
</Note>

Kosli accepts HTTP basic auth as an alternative to bearer tokens. The API key is sent as the **username**; the password is ignored.

```shell
curl -u "<<your-api-key>>:" \
  https://app.kosli.com/api/v2/environments/<<your-org-name>>
```

<Warning>
The trailing colon (`:`) is required. Without it, `curl` treats the whole string as a username with no password and **prompts interactively** for one — at which point the API key may already be visible in the prompt or shell history (especially when the key comes from an environment variable). The value after the colon can be anything, including empty; Kosli ignores it.
</Warning>

Equivalently, set the `Authorization` header directly with the base64-encoded `<<your-api-key>>:` string:

```shell
curl -H "Authorization: Basic $(printf '%s:' "<<your-api-key>>" | base64)" \
  https://app.kosli.com/api/v2/environments/<<your-org-name>>
```
