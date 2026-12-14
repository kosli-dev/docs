---
title: "Flows"
description: "Learn about Kosli Flows, how to create and manage them."
icon: "wave-sine"
---

A Kosli Flow represents a business or software process that requires change tracking. It allows you to monitor changes across all steps within a process or focus specifically on a subset of critical steps.

<Note>
In all the commands below we skip the `--org` flag for brevity, and assume you have [logged in with `kosli auth login`](/user/cli_login). In CI, set `--org` and `--api-token` as described [here](/getting_started/install#assigning-flags-via-environment-variables).
</Note>

## Create a flow

To create a Flow, you can run:

```shell
kosli create flow process-a --description "My SW delivery process" \
    --use-empty-template
```

## Flow template

When creating a Flow, you can optionally provide a `Flow Template`. This template defines the necessary steps within the business or software process represented by a Kosli Flow. The compliance of Flow trails and artifacts will be assessed using the template.

A Flow template is a YAML file following the syntax outlined in the [flow template spec](/template-reference/flow_template).

Here is an example:

```yml sw-delivery-template.yml
# yaml-language-server: $schema=https://docs.kosli.com/schemas/flow-template/v1.json
version: 1
trail:
  attestations:
  - name: jira-ticket
    type: jira
  artifacts:
  - name: backend
    attestations:
    - name: unit-tests
      type: junit
```

### Create a Flow with a template

To create a Flow with a template, you can run:

```shell {.command}
kosli create flow process-a --description "My SW delivery process" \
 --template-file sw-delivery-template.yml
```

## Update a Flow

Rerunning the command with different description or template file will update the Flow.

See [kosli create flow](/client_reference/kosli_create_flow/) for more details.
