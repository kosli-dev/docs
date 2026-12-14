---
title: Personal API keys
description: Create and manage personal API keys tied to your Kosli user account.
icon: "key"
---

A personal API key authenticates as **you**. It inherits your permissions across every organization you belong to, unless an organization refuses personal API keys.

<Warning>
Personal API keys are not recommended. They are long-lived secrets that act as you wherever they end up.

- When you run the CLI yourself, [log in with `kosli auth login`](/user/cli_login) instead. It uses short-lived access tokens, with no key to store or rotate.
- For CI/CD pipelines and any other automation, use a [service account](/administration/authentication/service_accounts) instead. Service account keys are scoped to a single organization, have an explicit role, and produce cleaner audit trails.

A personal API key is still the right choice where neither fits: automation in a personal organization, which has no service accounts, and managing your own API keys from the CLI.
</Warning>

An organization admin can [refuse personal API keys](/administration/authentication/service_accounts#refuse-personal-api-keys). Your personal keys then get HTTP `403` in that organization and keep working in your other organizations. A login from `kosli auth login` is refused there in the same way. Use a service account API key there instead.

An admin can also [refuse personal API keys issued before a cut-off](/administration/authentication/service_accounts#refuse-old-personal-api-keys), such as a date or a number of days ago. Your older keys then get HTTP `403` in that organization, so create a new key from your **Profile** page.

## Create a personal API key

<Steps>
  <Step title="Open your profile">
    From the user menu in the top-right corner of the Kosli app, click **Profile**:

    - EU: [app.kosli.com/settings/profile](https://app.kosli.com/settings/profile)
    - US: [app.us.kosli.com/settings/profile](https://app.us.kosli.com/settings/profile)
  </Step>
  <Step title="Add an API key">
    In the **API keys** section, click **Add API key**. Choose a Time-To-Live (TTL), add a descriptive label, and click **Add**.
  </Step>
  <Step title="Copy the key immediately">
    Kosli stores only a cryptographic hash of the token. The original value is shown once and cannot be retrieved later.
  </Step>
</Steps>

## Use the key

The same usage applies as for service account keys — see [Authenticating to Kosli](/getting_started/authenticating_to_kosli#use-the-token).

## Rotate a key

To replace a personal API key without downtime, regenerate it. Kosli issues a new key and keeps the old one valid for a grace period, as described in [API key rotation](/administration/authentication/api_key_rotation).

1. Open **Profile**, and in the **API keys** section open the menu of the key you want to replace.
2. Click **Regenerate**.
3. Choose when the new key expires and how many hours the current key stays valid (24 by default), then click **Regenerate**.
4. Copy the new key immediately and update everything that uses the old one.

## Delete a key

To delete a personal API key, open **Profile → API keys**, open the key's menu, and click **Delete**. The key stops working immediately.

## Manage keys from the CLI

The `kosli` API key commands manage your own personal keys when you pass `--personal` instead of `--service-account`. Personal keys belong to you, not to an organization, so `--org` is not needed. You can't combine `--personal` with `--service-account`.

These commands need an API key. A login from [`kosli auth login`](/user/cli_login) can list your keys, but it gets HTTP `403` when it tries to create, rotate, or delete one, so that a short-lived login can't be turned into a credential that outlasts it.

```shell
# list your personal API keys
kosli list api-keys --personal --api-token "$KOSLI_API_TOKEN"

# create a new personal API key
kosli create api-key --personal --description "my laptop" --api-token "$KOSLI_API_TOKEN"

# rotate a key, keeping the old one valid for 48 hours
kosli rotate api-key <key-id> --personal --grace-period-hours 48 --api-token "$KOSLI_API_TOKEN"

# delete a key
kosli delete api-key <key-id> --personal --api-token "$KOSLI_API_TOKEN"
```

When `--api-token` is itself a personal API key, these limits apply:

- A key you create with it expires no later than that key, and is deleted along with it.
- You can only rotate or delete that key and the keys created with it.
- A key you create or rotate with it counts as issued when that key was, so it doesn't get past an organization's [personal key cut-off](/administration/authentication/service_accounts#refuse-old-personal-api-keys).

To get a key that outlives the one you are using, create it from your **Profile** page. See [`kosli create api-key`](/client_reference/kosli_create_api-key), [`kosli rotate api-key`](/client_reference/kosli_rotate_api-key), [`kosli list api-keys`](/client_reference/kosli_list_api-keys), [`kosli get api-key`](/client_reference/kosli_get_api-key), and [`kosli delete api-key`](/client_reference/kosli_delete_api-key) for every flag.

Service accounts can't manage personal API keys. Use the service account key commands for them.
