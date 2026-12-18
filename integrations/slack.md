---
title: Slack
description: Send Kosli notifications to a Slack channel with a Slack incoming webhook.
---

Kosli can post a message to a Slack channel when something happens in your environments, for example when an environment becomes non-compliant. It posts through a Slack incoming webhook: a URL that Slack gives you, which posts into one channel.

<Note>
  The Kosli Slack app and its `/kosli` commands are being retired. Use an incoming webhook instead.
</Note>

<Steps>
  <Step title="Create an incoming webhook in Slack">
    Follow Slack's guide to [create an incoming webhook](https://api.slack.com/messaging/webhooks#create_a_webhook). You create a Slack app at [api.slack.com/apps](https://api.slack.com/apps), turn on **Incoming Webhooks**, and pick the channel to post to. Slack then gives you a webhook URL that starts with `https://hooks.slack.com/services/`.

    If your workspace restricts who can install apps, a Slack admin needs to approve it.

    <Warning>
      Anyone who has the webhook URL can post to your channel. Treat it like a password: don't commit it to source control or paste it in chat.
    </Warning>
  </Step>
  <Step title="Create an action in Kosli">
    In Kosli, open **Actions** in the **Control** group of the sidebar and click **New action**.

    1. Give the action a name.
    2. Choose the environments to watch, and the [triggers](/integrations/kosli_actions) that send a message.
    3. Set the target to **Slack Webhook**, and paste the URL into **Webhook URL**.
    4. Click **Send test action** and check that a message arrives in the channel.
    5. Click **Create**.
  </Step>
</Steps>

## Set up with Terraform

You can create the same action with the [`kosli_action`](/terraform-reference/resources/action) resource. Pass the webhook URL in `slack_webhooks`, and keep it in a sensitive variable or a secret store rather than in your Terraform files.

```hcl
variable "slack_webhook_url" {
  type      = string
  sensitive = true
}

resource "kosli_action" "production_alerts" {
  name           = "production-alerts"
  environments   = ["production"]
  triggers       = ["ON_NON_COMPLIANT_ENV", "ON_COMPLIANT_ENV"]
  slack_webhooks = [var.slack_webhook_url]
}
```
