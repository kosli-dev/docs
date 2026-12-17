---
title: Log in from the command line
sidebarTitle: CLI login
description: Log in to Kosli from the CLI with kosli auth login, which uses short-lived access tokens instead of a stored API key.
icon: "right-to-bracket"
---

`kosli auth login` logs you in to Kosli from your terminal. You approve the login in your browser, and the CLI then acts as you with short-lived access tokens that it renews by itself. There is no API key to create, copy, store, or rotate.

Use it whenever you run the CLI yourself. It is the recommended way to authenticate at a terminal, in place of a [personal API key](/user/personal_api_keys).

<Warning>
`kosli auth login` needs a person to approve it in a browser, so it does not work in CI/CD pipelines or anything else that runs unattended. Use a [service account](/administration/authentication/service_accounts) there, with an [OIDC trust rule](/administration/authentication/oidc_trust_rules) or an API key. API keys are not being withdrawn.
</Warning>

## Log in

<Steps>
  <Step title="Run the command">
    ```shell
    kosli auth login
    ```

    To log in to an instance other than `https://app.kosli.com`, name it with `--host`:

    ```shell
    kosli auth login --host https://app.us.kosli.com
    ```

    `kosli auth` needs Kosli CLI v2.65.0 or later. If the CLI does not know the `auth` command, [upgrade it](/getting_started/install).
  </Step>
  <Step title="Approve the login in your browser">
    The CLI opens a page on Kosli in your browser. Sign in to Kosli if you are not signed in already, then approve the login. Your browser is sent back to the CLI, so there is nothing to copy or type.

    The CLI waits five minutes for you to approve. If no browser opens, open the address the CLI printed in a browser on the same computer.
  </Step>
  <Step title="Check who you are logged in as">
    ```shell
    kosli auth whoami
    ```

    ```plaintext
    Logged in to https://app.kosli.com as <your-username>.
    The login ends at 2026-12-14 17:30 CET, in 7h59m.
    ```
  </Step>
  <Step title="Run commands without an API token">
    Commands now use your login when no API token is set:

    ```shell
    kosli list environments --org <your-org>
    ```
  </Step>
</Steps>

<Note>
An API token takes precedence over a login. If `--api-token`, `KOSLI_API_TOKEN`, or an API token saved with `kosli config` is set, commands use it and ignore your login, and `kosli auth whoami` says so. Unset it to use your login.
</Note>

## Log in over SSH or without a browser

The browser has to be on the computer the CLI runs on for it to be sent back to the CLI. When it is not, log in with a one-time code:

```shell
kosli auth login --device-code
```

The CLI shows a one-time code and the address of a page on Kosli. Open the page in a browser on any device, sign in, enter the code, and approve the login. The CLI waits while you do. A code works once and expires after 10 minutes.

<Warning>
Only enter a code that `kosli auth login` showed you in your own terminal. Never enter a code that someone sent you: approving it would log their CLI in as you.
</Warning>

The CLI switches to a one-time code by itself, and says so, when a browser on the same computer would not work:

- In an SSH session.
- On Linux with no display.
- When there is no terminal.

At a terminal, the CLI offers to open the page when you press Enter. To stop it from opening or offering a browser at all, use `--no-browser`. It logs you in with a one-time code and only prints the code and the address.

## How long a login lasts

A login lasts 8 hours by default. The CLI renews its access in the background during that time, and you do nothing. When the login ends, commands fail with:

```plaintext
Error: your Kosli login has expired. Run `kosli auth login`
```

Log in again to continue. Choose a different length, from 1 hour to 12 hours, with `--duration`:

```shell
kosli auth login --duration 2h
```

The length is fixed when you log in. Renewing access does not extend it. `kosli auth whoami` shows when the login ends.

## Log out

```shell
kosli auth logout
```

Logging out asks Kosli to revoke the login, so that it can no longer be renewed from anywhere, and removes it from your computer.

You can also end a login from the Kosli app, for example for a computer you no longer have. Open **Profile** from the user menu and click **End** next to the login in the **CLI logins** section. The section appears when you have at least one active login.

<Info>
Ending a login is not instant. From the moment you log out, or end the login in the app, it can't be renewed, but an access token that was already issued keeps working until it expires, at most 5 minutes later. `kosli auth logout` removes its own copy at once, so this matters only if the token was copied somewhere else.
</Info>

## Use more than one Kosli instance

You log in to one instance at a time, and each instance has its own login. Pass `--host` to `kosli auth login`, `kosli auth whoami`, and `kosli auth logout` to choose which one, or set `KOSLI_HOST`. Commands use the login for the host they are sent to.

## What is stored on your computer

The CLI keeps the login in your system credentials store:

| Operating system | Credentials store |
|---|---|
| macOS | Keychain |
| Windows | Credential Manager |
| Linux | Secret Service, for example GNOME Keyring |

A login is two tokens:

- An **access token** that the CLI sends with each request. It lasts 5 minutes.
- A **refresh token** that the CLI uses to get the next access token. Each refresh token works once and is then replaced.

Nothing is written to the Kosli config file, and no command shows a token. Nothing is stored if you refuse the login, the code expires, or you interrupt the command.

If there is no credentials store, as on some Linux servers and containers, `kosli auth login` stops before you approve anything and tells you to use an API token instead.

## What a login can't do

A login acts as you, with your role in each organization you belong to. Two things differ from signing in to the Kosli app:

- **An organization that refuses personal API keys also refuses your login.** When an admin has set the organization to [refuse personal API keys](/administration/authentication/service_accounts#refuse-personal-api-keys), commands that name that organization get HTTP `403`. Logging in still succeeds, and your login keeps working in your other organizations. Use a service account for that organization.
- **A login can't create credentials that outlast it.** Requests that create, rotate, or delete API keys get HTTP `403` when made with a login. Use the Kosli app, or an API key, to manage API keys.

## When to use an API key instead

| Where the CLI runs | Use |
|---|---|
| Your terminal, with you present | `kosli auth login` |
| CI/CD pipelines, runtime reporters, scheduled jobs, and other unattended automation | A [service account API key](/administration/authentication/service_accounts) |
| A machine with no system credentials store | An API key |
| Direct calls to the [Kosli API](/api-reference/overview), for example with `curl` | An API key |

## For security teams

- **Access tokens are signed JWTs.** They follow the [RFC 9068](https://www.rfc-editor.org/rfc/rfc9068) profile, are signed with RS256, and last 5 minutes. Kosli does not store them, which is why one can't be canceled before it expires.
- **The signing keys are published.** Verify a token against the keys at `https://app.kosli.com/oauth/jwks`. On other instances, replace the host: `https://app.us.kosli.com/oauth/jwks` or `https://<your-kosli-domain>/oauth/jwks`.
- **The server metadata is published** at `/.well-known/oauth-authorization-server` on each instance, as [RFC 8414](https://www.rfc-editor.org/rfc/rfc8414) describes.
- **Refresh tokens are single-use.** Each is replaced when it is used, and Kosli stores only its hash.
- **A login is bounded.** It lasts 12 hours at most, however often it is renewed, and the person can end it at any time from the CLI or the app.
- **A token can't be turned into a lasting credential.** A token from `kosli auth login` can't create an API key.
- **The standard flows are used.** Logging in through the browser is the OAuth authorization code flow with PKCE, redirecting to `127.0.0.1`. Logging in with a one-time code is the OAuth device authorization flow ([RFC 8628](https://www.rfc-editor.org/rfc/rfc8628)).

## See also

- [`kosli auth login`](/client_reference/kosli_auth_login): every flag, including `--device-code`, `--no-browser`, and `--duration`.
- [`kosli auth whoami`](/client_reference/kosli_auth_whoami)
- [`kosli auth logout`](/client_reference/kosli_auth_logout)
