---
title: Service accounts
description: Create and manage service accounts for machine-to-machine access to Kosli, with OIDC trust rules or API keys.
icon: "user-gear"
---

A **service account** is a machine user. Use service accounts for any non-human caller — CI pipelines, runtime reporters, scripts, and other automation — so that credentials and audit trails are tied to a system rather than a person.

A caller acts as a service account in one of two ways:

| Credential | Lifetime | Use it for |
|---|---|---|
| [OIDC trust rule](/administration/authentication/oidc_trust_rules) (recommended) | Short-lived: the pipeline gets an access token that lasts 5 minutes by default, and an hour at most. Nothing is stored. | CI/CD pipelines whose CI system issues OIDC identity tokens, such as GitHub Actions |
| [API key](#use-an-api-key-instead) | Long-lived: until it expires or you rotate it | Runtime reporters, scripts, and CI systems that issue no identity token |

<Warning>
Service accounts are only available in shared organizations.
</Warning>

## Create a service account

<Steps>
  <Step title="Open the organization's settings">
    Sign in to Kosli and select the organization where the service account should live.
    Navigate to **Settings → Service accounts**.
  </Step>
  <Step title="Add the service account">
    Click **Add new service account**, give it a descriptive name (e.g. `ci-github-actions`), and click **Add**.
  </Step>
  <Step title="Add a trust rule">
    A trust rule says which pipeline jobs may act as the service account. You need to be an admin
    of the organization to add one.

    Open the service account's menu and choose **Add trust rule**. Enter the **Issuer** of your CI
    system's identity tokens and the **Claims** a job's token must carry, then click
    **Add trust rule**. For the `main` branch of a GitHub repository:

    | Field | Value |
    |---|---|
    | Issuer | `https://token.actions.githubusercontent.com` |
    | Claim `sub` | `repo:my-org/my-repo:ref:refs/heads/main` |
    | Claim `repository_owner_id` | The numeric id of `my-org` on GitHub |

    One rule can cover many branches or repositories: a claim value that ends in `*` matches any
    value that starts with what comes before it. See
    [OIDC trust rules](/administration/authentication/oidc_trust_rules#write-the-sub-claim) for
    what to write in `sub`, and for why a GitHub rule names an id.
  </Step>
  <Step title="Get a token in the pipeline">
    The job exchanges its identity token for a short-lived Kosli access token. In GitHub Actions,
    give the job `id-token: write` and add the
    [`kosli-dev/configure-kosli-credentials`](https://github.com/kosli-dev/configure-kosli-credentials)
    action before the steps that call Kosli:

    ```yaml
    permissions:
      id-token: write
      contents: read
    steps:
      - uses: kosli-dev/setup-cli-action@v5

      - uses: kosli-dev/configure-kosli-credentials@ac98db7276f728abb270d9a2205015d8900fe929 # v0.1.0
        with:
          org: my-org
          service-account: ci-github-actions

      - run: kosli list environments
    ```

    The action exports `KOSLI_API_TOKEN`, `KOSLI_HOST`, and `KOSLI_ORG` for the steps after it.
    There is no secret to store.
  </Step>
</Steps>

The full guide, including other CI systems, token lifetimes, and troubleshooting, is in
[OIDC trust rules](/administration/authentication/oidc_trust_rules).

## Use an API key instead

An API key is a long-lived secret: it works for anyone who holds it until it expires or you
revoke it, so it has to be stored safely and [rotated](#rotate-or-revoke-keys). Use one where a
trust rule does not fit: a runtime reporter, a script on a server, or a CI system that issues no
OIDC identity token. See
[When to use an API key instead](/administration/authentication/oidc_trust_rules#when-to-use-an-api-key-instead).

<Steps>
  <Step title="Generate an API key">
    In **Settings → Service accounts**, open the service account's menu and choose
    **Add API Key**. Choose a Time-To-Live (TTL), add a label that identifies where the key will be used, and click **Add**.
  </Step>
  <Step title="Copy the key immediately">
    Kosli stores only a cryptographic hash of the token. The original value is shown once and cannot be retrieved later — paste it directly into your secret store.
  </Step>
</Steps>

A service account can have trust rules and API keys at the same time, which lets you move
pipelines from one to the other without downtime.

## Assign a role

Service accounts have the same role model as users: **Admin**, **Member**, **Snapshotter**, or **Reader**. The role determines what the service account can do in the organization. Pick the least-privileged role that fits the workload.

See [Roles in Kosli](/administration/managing_users/roles_in_kosli) for the full permissions matrix. As a starting point:

- **Member** — CI/CD systems that report attestations, manage flows, and create resources.
- **Snapshotter** — runtime reporters that record environment snapshots and create and tag environments (for example, CLI callers using `--auto-environment`).
- **Reader** — read-only systems such as dashboards or query tooling.
- **Admin** — rarely needed; reserve for automation that manages users, roles, or organization-wide settings (for example, Terraform-driven org bootstrap).

A member or snapshotter who created a service account can manage it and its API keys only while its role is no higher than their own. Once an admin raises the service account above that role, only admins can manage it.

Kosli refuses to raise a service account's role in two cases:

- One of its unexpired API keys was created or last rotated by someone with a lower role than the new one.
- A rotated key's previous secret is still in its grace period.

The error names the keys. Deleting them works right away. Otherwise, wait for any grace period to end. If a key was created or last rotated by someone with a lower role, rotate it yourself first, then wait for the grace period that the rotation starts.

## Manage service accounts with the CLI

You can create and manage service accounts and their API keys with the Kosli CLI instead of the UI. The CLI does not manage trust rules: add those in the Kosli app or [with the API](/administration/authentication/oidc_trust_rules#with-the-api). These commands assume that `--api-token` and `--org` are [set](/getting_started/install#assigning-flags-via-environment-variables), and the API token belongs to a user or service account allowed to manage service accounts.

Create a service account with `--privilege` set to `admin`, `member`, `snapshotter`, or `reader`:

```shell
kosli create service-account ci-github-actions \
    --privilege member \
    --description "CI pipeline in GitHub Actions"
```

API keys are created separately. The key value is shown only once, so store it in your secret store straight away. Without `--expires-at`, the key gets the maximum allowed lifetime.

```shell
kosli create api-key \
    --service-account ci-github-actions \
    --description "key for CI" \
    --expires-at <YYYY-MM-DD>
```

To inspect, change, or remove service accounts:

```shell
kosli list service-accounts
kosli get service-account ci-github-actions
kosli update service-account ci-github-actions --privilege reader
kosli delete service-account ci-github-actions --assume-yes
```

To list a service account's API keys, or revoke one:

```shell
kosli list api-keys --service-account ci-github-actions
kosli delete api-key <key-id> --service-account ci-github-actions --assume-yes
```

`kosli list api-keys` shows each active key's metadata, including its ID, but never the key value. `kosli delete api-key` revokes the key immediately and also deletes every key that was created with it.

`kosli update service-account` changes only the flags you pass. `kosli delete service-account` permanently deletes the service account and its API keys. It asks for confirmation, so pass `--assume-yes` in CI or other non-interactive shells.

See the reference pages for all flags: [`kosli create service-account`](/client_reference/kosli_create_service-account), [`kosli list service-accounts`](/client_reference/kosli_list_service-accounts), [`kosli get service-account`](/client_reference/kosli_get_service-account), [`kosli update service-account`](/client_reference/kosli_update_service-account), [`kosli delete service-account`](/client_reference/kosli_delete_service-account), [`kosli create api-key`](/client_reference/kosli_create_api-key), [`kosli list api-keys`](/client_reference/kosli_list_api-keys), and [`kosli delete api-key`](/client_reference/kosli_delete_api-key).

## Manage service accounts with Terraform

The Kosli Terraform provider manages service accounts with the [`kosli_service_account`](/terraform-reference/resources/service_account) resource and their API keys with the [`kosli_service_account_api_key`](/terraform-reference/resources/service_account_api_key) resource:

```terraform
resource "kosli_service_account" "ci" {
  name        = "ci-github-actions"
  description = "CI pipeline in GitHub Actions"
  privilege   = "member"
}

resource "kosli_service_account_api_key" "ci_key" {
  service_account_name = kosli_service_account.ci.name
  description          = "key for CI"
}

output "ci_api_key" {
  value     = kosli_service_account_api_key.ci_key.key
  sensitive = true
}
```

The raw `key` is returned only when Terraform creates the key, and is stored in Terraform state as a sensitive value, so protect your state. API keys are immutable: changing `description`, `expires_at`, or `service_account_name` revokes the key and creates a new one. To read an existing service account without managing it, use the [`kosli_service_account` data source](/terraform-reference/data-sources/service_account).

## Refuse personal API keys

By default, an organization accepts both service account API keys and members' [personal API keys](/user/personal_api_keys). An admin can make the organization accept only service account API keys. The organization then also refuses members' logins from [`kosli auth login`](/user/cli_login), because a login is a personal credential too. This applies to shared organizations only.

<Steps>
  <Step title="Open the general settings">
    Sign in to Kosli as an admin and select the organization.
    Navigate to **Settings → General**.
  </Step>
  <Step title="Refuse personal keys">
    In the **API keys** panel, set **Personal API keys** to **Refused**.
  </Step>
  <Step title="Confirm">
    In the **Refuse personal API keys?** dialog, click **Refuse personal keys**.
  </Step>
</Steps>

The change takes effect immediately. Kosli rejects every request to the organization made with a personal API key, including from admins, with HTTP `403` and this message:

```text
Personal API keys are turned off for organization '<org>'. Use a service account API key instead.
```

Before you refuse personal keys, move the CLI, CI pipelines and scripts that use them to a service account, with a [trust rule](/administration/authentication/oidc_trust_rules) or a service account key. Personal keys keep working in the member's other organizations, and signing in to the Kosli app in a browser is not affected. To accept personal keys again, set **Personal API keys** back to **Accepted**, and in the **Accept personal API keys?** dialog, click **Accept personal keys**.

The setting restricts which type of key works, not who holds one. A member who is allowed to manage service accounts can still create one and an API key for it.

To read or change the setting through the API, send `GET` or `PATCH` to `/api/v2/organizations/<org>/settings` with an API key that has the Admin role. Once personal keys are refused, that must be a service account key. The `refuse_personal_api_keys` field is a boolean:

```shell
curl -X PATCH \
  -H "Authorization: Bearer <<your-api-key>>" \
  -H "Content-Type: application/json" \
  -d '{"refuse_personal_api_keys": true}' \
  https://app.kosli.com/api/v2/organizations/<<your-org-name>>/settings
```

## Refuse old personal API keys

Instead of refusing all personal API keys, an admin can refuse only those issued before a cut-off. For example, ask members to create new keys, then set a cut-off so the old keys stop working in the organization. This applies to shared organizations only. Set the cut-off in one of two ways:

- **Issued on or after a date**: Kosli accepts keys issued from 00:00 UTC on that date. The date can be at most 60 days in the past.
- **Issued no more than a number of days ago**: Kosli accepts keys issued within the last 1 to 3650 days. Each key stops working that many days after it was issued. Members then need to create a new key, or regenerate one, from their **Profile** page: rotating a key from the CLI keeps its issue date.

<Steps>
  <Step title="Open the general settings">
    Sign in to Kosli as an admin and select the organization.
    Navigate to **Settings → General**.
  </Step>
  <Step title="Turn the cut-off on">
    In the **API keys** panel, set **Oldest personal key accepted** to **On**.
  </Step>
  <Step title="Set the cut-off and confirm">
    In the **Turn on the cut-off?** dialog, choose **Issued on or after a date** or **Issued no more than a number of days ago**, and enter the date or number of days. The dialog opens on the saved cut-off, if there is one. Click **Save and turn on**.
  </Step>
</Steps>

The cut-off takes effect immediately, including for the CLI and CI pipelines. Kosli rejects a request to the organization made with a personal API key issued before the cut-off with HTTP `403` and a message that says when the key was issued and asks the member to create a new key in the Kosli web app. Kosli also refuses a personal API key with no recorded issue date while the cut-off is on.

A key's issue date is when its secret was issued:

- A key you create or regenerate from your **Profile** page is issued at that moment.
- A key created or rotated with another API key, for example with `kosli create api-key --personal` or `kosli rotate api-key --personal`, counts as issued when that API key was. An old key can't create a fresh key that gets past the cut-off.
- During a rotation's grace period, the replaced secret keeps its own issue date.

Service account keys, logins from [`kosli auth login`](/user/cli_login), and signing in to the Kosli app in a browser are not affected. To change the cut-off, click **Edit** next to **Oldest personal key accepted**, enter the new date or number of days, and click **Save**. While the cut-off is on, confirm the change in the **Apply this cut-off?** dialog by clicking **Apply cut-off**. To stop applying the cut-off, set **Oldest personal key accepted** to **Off**, and in the **Turn off the cut-off?** dialog, click **Turn off**. The saved cut-off stays and applies again when you turn it back on. If you also [refuse all personal API keys](#refuse-personal-api-keys), that setting takes precedence.

To set the cut-off through the API, send `PATCH` to `/api/v2/organizations/<org>/settings` with an API key that has the Admin role. Set `personal_api_key_cutoff` to an object with exactly one of `issued_on_or_after` (a `YYYY-MM-DD` date) or `issued_within_days` (a whole number), and `personal_api_key_cutoff_enabled` to `true` or `false`. Fields you leave out keep their saved values. The API can replace a saved cut-off but not clear it, so send `"personal_api_key_cutoff_enabled": false` to stop applying it.

```shell
curl -X PATCH \
  -H "Authorization: Bearer <<your-api-key>>" \
  -H "Content-Type: application/json" \
  -d '{"personal_api_key_cutoff": {"issued_within_days": 90}, "personal_api_key_cutoff_enabled": true}' \
  https://app.kosli.com/api/v2/organizations/<<your-org-name>>/settings
```

## Rotate or revoke keys

For zero-downtime rotation and the API-driven flow, see:

- [API key rotation (reference)](/administration/authentication/api_key_rotation)
- [Rotating API keys (tutorial)](/tutorials/rotating_api_keys)
