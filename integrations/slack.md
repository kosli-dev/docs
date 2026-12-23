---
title: Slack
description: Send Kosli notifications to a Slack channel with the Add to Slack button, or with a Slack incoming webhook.
---

Kosli can post a message to a Slack channel when something happens in your environments, for example when an environment becomes non-compliant. You connect a channel from Kosli with the **Add to Slack** button.

<Note>
  The Kosli Slack app is being retired. Its `/kosli` commands no longer work, and the notifications it posts stop at the end of January 2027. If you have notifications that the app made, [move them](#move-a-notification-made-by-the-kosli-slack-app) before then.
</Note>

## Connect a channel with Add to Slack

You need the Admin or Member role in Kosli, and a Slack account that's allowed to install apps in your workspace. If your workspace restricts who can install apps, ask a Slack admin to do this step or to approve it.

<Steps>
  <Step title="Start a new action">
    In Kosli, open **Actions** in the **Control** group of the sidebar and click **New action**. Leave the target set to **Slack Webhook**, and click **Add to Slack**.
  </Step>
  <Step title="Pick the channel in Slack">
    Slack asks which channel Kosli should post to. Pick the channel and click **Allow**. Slack sends you back to Kosli.
  </Step>
  <Step title="Choose what to send">
    Kosli has created an action named after the channel, for example `Slack #production-alerts`, and opens it for you. It sends nothing until you finish these steps.

    1. Choose the environments to watch, and the [triggers](/integrations/kosli_actions) that send a message.
    2. Change the action's name if you want to.
    3. Click **Send test action** and check that a message arrives in the channel.
    4. Click **Save changes**.
  </Step>
</Steps>

To send an existing action to a different channel, open its three-dot menu, click **Update**, and click **Add to Slack**. The button shows when the target is **Slack Webhook**, and the channel you pick replaces the action's current target.

## Move a notification made by the Kosli Slack app

A notification that was set up from Slack with the Kosli Slack app stops at the end of January 2027. Before then, either reconnect it to Slack or delete it. You do both from **Actions**, in the notification's three-dot menu. You can't update one of these notifications until you've reconnected it.

To keep the notification:

1. Open the three-dot menu. It names the channel the Slack app posts the notification to.
2. Click **Reconnect to Slack**.
3. In Slack, pick that same channel and click **Allow**.

Kosli posts a short message to the channel to check that it can. If Slack accepts the message, the notification becomes an ordinary action that you update and delete in Kosli. It keeps its name, environments and triggers. If Slack doesn't accept it, or you cancel, nothing changes and you can try again.

If you pick a different channel, the notification moves to that channel and Kosli warns you that it did. You can't move a notification back to the Slack app.

To remove a notification you no longer need, click **Delete** in the same menu.

## Use a webhook URL instead

If you'd rather create the Slack incoming webhook yourself, you can paste its URL into an action.

<Steps>
  <Step title="Create an incoming webhook in Slack">
    Follow Slack's guide to [create an incoming webhook](https://api.slack.com/messaging/webhooks#create_a_webhook). You create a Slack app at [api.slack.com/apps](https://api.slack.com/apps), turn on **Incoming Webhooks**, and pick the channel to post to. Slack then gives you a webhook URL that starts with `https://hooks.slack.com/services/`.

    <Warning>
      Anyone who has the webhook URL can post to your channel. Treat it like a password: don't commit it to source control or paste it in chat.
    </Warning>
  </Step>
  <Step title="Create an action in Kosli">
    In Kosli, open **Actions** in the **Control** group of the sidebar and click **New action**.

    1. Give the action a name.
    2. Choose the environments to watch, and the [triggers](/integrations/kosli_actions) that send a message.
    3. Leave the target set to **Slack Webhook**, and paste the URL into **Webhook URL**.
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
