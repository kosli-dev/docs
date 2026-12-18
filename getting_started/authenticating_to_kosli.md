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
| A CI/CD pipeline | OIDC token for a [service account](/administration/authentication/service_accounts), through an [OIDC trust rule](/administration/authentication/oidc_trust_rules) (recommended) | Short-lived: 5 minutes by default, an hour at most |
| Runtime reporters, other automation, and CI systems that issue no OIDC token | [Service account](/administration/authentication/service_accounts#use-an-api-key-instead) API key | Long-lived: until it expires or you rotate it |
| Your own scripts calling the API directly | [Service account](/administration/authentication/service_accounts) API key, or a [personal API key](/user/personal_api_keys) (not recommended) | Long-lived |
| An AI assistant, through the [Kosli MCP server](/integrations/mcp_server) | API key | Long-lived |

<Tip>
Prefer short-lived credentials wherever they are available. A long-lived API key is a secret that works for anyone who holds it until it expires, so it has to be stored safely and rotated. At a terminal, `kosli auth login` creates access tokens that last minutes and that the CLI renews for you, so there is no need for a long-lived API key. In a pipeline, an OIDC trust rule lets each job get an access token for itself, which expires minutes later, so the pipeline has no secret to store.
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

## Authenticate a pipeline with OIDC

Pipelines and other unattended systems can't approve a login in a browser. A pipeline whose CI
system issues OIDC identity tokens, such as GitHub Actions, doesn't need a stored secret either:
the job presents its identity token and Kosli gives it an access token that lasts minutes.

<Warning>
OIDC trust rules are in beta. To try them, email [support@kosli.com](mailto:support@kosli.com) and
we'll enable them for your organization.
</Warning>

<Steps>
  <Step title="Create a service account">
    In the Kosli web app, go to **Settings → Service accounts** and add a
    [service account](/administration/authentication/service_accounts) for the pipeline.
  </Step>
  <Step title="Add a trust rule">
    Open the service account's menu and choose **Add trust rule**. The rule names the issuer of
    your CI system's identity tokens and the claims a job's token must carry, such as the
    repository and branch it runs for. See
    [OIDC trust rules](/administration/authentication/oidc_trust_rules) for what to enter.
  </Step>
  <Step title="Get a token in the job">
    In GitHub Actions, give the job `id-token: write` and run the
    [`kosli-dev/configure-kosli-credentials`](https://github.com/kosli-dev/configure-kosli-credentials)
    action before the steps that call Kosli. It sets `KOSLI_API_TOKEN` for them:

    ```yaml
    - uses: kosli-dev/configure-kosli-credentials@ac98db7276f728abb270d9a2205015d8900fe929 # v0.1.0
      with:
        org: <your-org>
        service-account: <service-account-name>
    ```
  </Step>
</Steps>

Service accounts are only available in shared organizations.

## Get an API key for automation

Runtime reporters, scripts, and pipelines whose CI system issues no OIDC identity token
authenticate with an API key.

<Steps>
  <Step title="Sign in to Kosli">
    Open the Kosli web app and sign in:

    - EU: [app.kosli.com](https://app.kosli.com)
    - US: [app.us.kosli.com](https://app.us.kosli.com)

    Depending on how your organization is set up, you'll sign in with single sign-on, [Magic Link](/administration/authentication/magic_link) or [GitHub](/administration/authentication/github_login).
  </Step>
  <Step title="Create a key">
    Follow [Service accounts](/administration/authentication/service_accounts#use-an-api-key-instead) to create a service account and generate an API key for it.

    Service accounts are only available in shared organizations. In your personal organization, create a [personal API key](/user/personal_api_keys) instead.
  </Step>
  <Step title="Copy the key immediately">
    Kosli stores only a hash of the token, so the original is shown once and cannot be retrieved later. Paste it straight into your secret store.
  </Step>
</Steps>

## Use the token

In the CLI, set the API key with the `KOSLI_API_TOKEN` environment variable or the `--api-token` flag. An API token takes precedence over a login from `kosli auth login`. The access token a pipeline gets through a trust rule is used the same way, and the `configure-kosli-credentials` action sets `KOSLI_API_TOKEN` for you.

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
- [OIDC trust rules](/administration/authentication/oidc_trust_rules): let pipelines act as a service account without a stored API key.
- [API key rotation](/administration/authentication/api_key_rotation): how rotation works, with a [step-by-step tutorial](/tutorials/rotating_api_keys).
- [Roles in Kosli](/administration/managing_users/roles_in_kosli): what users and service accounts can do at each role.
