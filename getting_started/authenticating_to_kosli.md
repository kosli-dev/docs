---
title: Authenticating to Kosli
description: How to authenticate to Kosli from the CLI, CI/CD pipelines, and the API, and which credential to use for each.
icon: "key"
---

Most interactions with Kosli, from the CLI, the API, or CI/CD pipelines, need a credential. Which one depends on what is calling Kosli. This page helps you pick, covers the quickest path for each, and points to the deeper documentation.

## Pick how to authenticate

| What is calling Kosli | How to authenticate | Credential lifetime |
|---|---|---|
| You, running the CLI at a terminal | [`kosli auth login`](/user/cli_login) (recommended) | Short-lived: a login lasts 8 hours by default |
| CI/CD pipelines, runtime reporters, other automation | [Service account](/administration/authentication/service_accounts) API key | Long-lived: until it expires or you rotate it |
| Your own scripts calling the API directly | [Service account](/administration/authentication/service_accounts) API key, or a [personal API key](/user/personal_api_keys) (not recommended) | Long-lived |
| An AI assistant, through the [Kosli MCP server](/integrations/mcp_server) | API key | Long-lived |

<Tip>
Prefer short-lived credentials wherever they are available. A long-lived API key is a secret that works for anyone who holds it until it expires, so it has to be stored safely and rotated. At a terminal, `kosli auth login` replaces it with access tokens that last minutes and that the CLI renews for you.
</Tip>

Personal API keys are not recommended. They inherit your permissions across every organization you belong to, and an organization can [refuse them](/administration/authentication/service_accounts#refuse-personal-api-keys) altogether. Log in with `kosli auth login` when you run the CLI yourself, and use a service account for anything automated.

## Log in from the command line

<Steps>
  <Step title="Log in">
    ```shell
    kosli auth login
    ```

    Approve the login in the browser page that opens. To log in to the US instance, add `--host https://app.us.kosli.com`.
  </Step>
  <Step title="Run a command">
    Commands use your login when no API token is set:

    ```shell
    kosli list environments --org <your-org>
    ```
  </Step>
</Steps>

See [Log in from the command line](/user/cli_login) for logging in over SSH, how long a login lasts, logging out, and what is stored on your computer.

## Get an API key for automation

Pipelines and other unattended systems can't approve a login in a browser, so they authenticate with an API key.

<Steps>
  <Step title="Sign in to Kosli">
    Open the Kosli web app and sign in:

    - EU: [app.kosli.com](https://app.kosli.com)
    - US: [app.us.kosli.com](https://app.us.kosli.com)

    Depending on how your organization is set up, you'll sign in with single sign-on, [Magic Link](/administration/authentication/magic_link) or [GitHub](/administration/authentication/github_login).
  </Step>
  <Step title="Create a key">
    Follow [Service accounts](/administration/authentication/service_accounts) to create a service account and generate its first API key.

    Service accounts are only available in shared organizations. In your personal organization, create a [personal API key](/user/personal_api_keys) instead.
  </Step>
  <Step title="Copy the key immediately">
    Kosli stores only a hash of the token, so the original is shown once and cannot be retrieved later. Paste it straight into your secret store.
  </Step>
</Steps>

## Use the token

In the CLI, set the API key with the `KOSLI_API_TOKEN` environment variable or the `--api-token` flag. An API token takes precedence over a login from `kosli auth login`.

Pass the API key as a bearer token when calling the API directly:

```shell
curl -H "Authorization: Bearer <<your-api-key>>" \
  https://app.kosli.com/api/v2/environments/<<your-org-name>>
```

For basic auth and full examples, see [API authentication methods](/administration/authentication/api_authentication_methods).

## See also

- [Log in from the command line](/user/cli_login): [`kosli auth login`](/client_reference/kosli_auth_login), [`kosli auth whoami`](/client_reference/kosli_auth_whoami), and [`kosli auth logout`](/client_reference/kosli_auth_logout).
- [Single sign-on](/administration/authentication/single_sign_on): configure sign-in through your identity provider.
- [Magic Link](/administration/authentication/magic_link): sign in with an emailed link, without an identity provider.
- [GitHub sign-in](/administration/authentication/github_login): sign in with a GitHub account, including GitHub IP allow lists.
- [Service accounts](/administration/authentication/service_accounts): admin lifecycle for machine credentials.
- [API key rotation](/administration/authentication/api_key_rotation): how rotation works, with a [step-by-step tutorial](/tutorials/rotating_api_keys).
- [Roles in Kosli](/administration/managing_users/roles_in_kosli): what users and service accounts can do at each role.
