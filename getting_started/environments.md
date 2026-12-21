---
title: "Environments"
description: "Learn how to create and manage Kosli environments to track your runtime artifacts."
icon: "layer-group"
---

Kosli environments allow you to record the artifacts running in your runtime environments and how they change. Every time an environment change (or a set of changes) is reported, Kosli creates a new environment snapshot containing the status of the environment at a given point in time. The change record created in Kosli enables you to retrospectively perform runtime forensics about what ran where and when.

## Create an environment

You can create Kosli environments via the CLI, UI or the API. When you create an environment, you give it a name, a description and select its type.

<Warning>
Make sure that type of Kosli environment matches the type of the environment you'll be reporting from.
</Warning>

<Tabs>
  <Tab title="CLI" icon="terminal">
  To create an environment via CLI, you would run a command like this:

  ```shell
  kosli create environment quickstart \
      --type docker \
      --description "quickstart environment for tutorial"
  ```

  See [kosli create environment](/client_reference/kosli_create_environment/) for CLI usage details and examples.

  </Tab>
  <Tab title="UI" icon="desktop">
    You can also create an environment directly from [app.kosli.com](https://app.kosli.com).

    - Make sure you've selected the organization you want to use from the organization switcher at the top of the sidebar.
    - Click **Environments** in the **Evidence** group of the sidebar.
    - Click the `Add new environment` button
    - Fill in the environment name and description and select a type, then click `Save Environment`.


    After the new environment is created you'll be redirected to its page, which will initially have no snapshots. Once you start reporting your actual runtime environment to Kosli you'll be able to find snapshots and events (such as which artifacts started or stopped running) listed on that page.
  </Tab>
</Tabs>

## Snapshotting an environment

To record the current status of your environment you need to use the Kosli CLI to snapshot the running artifacts in it and report it to Kosli.
When Kosli receives an environment report, if the received list of running artifacts is different than what is in the latest environment snapshot, a new snapshot is created. Snapshots are immutable and can't be tampered with.

Currently, the following environment types are supported:
- Kubernetes
- Docker
- Paths on a server
- AWS Simple Storage Service (S3)
- AWS Lambda
- AWS Elastic Container Service (ECS)
- Azure Web Apps and Function Apps
- Google Cloud Run (services and jobs)

You can report environment snapshots manually using the `kosli snapshot [...]` commands for testing. For production use, however, you would configure the reporting to happen automatically on regular intervals, e.g. via a cron job or scheduled CI job, or on certain events. Kosli can also report these snapshots for you, using [Cloud Capture](/administration/cloud_capture/overview).

You can follow one of the tutorials below to setup automatic snapshot reporting for your environment:
- [Kubernetes environment reporting](/tutorials/report_k8s_envs)
- [AWS ECS/S3/Lambda environment reporting](/tutorials/report_aws_envs)
- [Cloud Run environment reporting](/tutorials/report_cloud_run_envs)
- [Server environment reporting](/tutorials/report_server_envs)

### Snapshotting scopes

Depending on the type of your environment, you can scope what to snapshot from the environment. The following table shows the different scoping options currently available for different environment types:

| what to snapshot ->        | all resources | resources by names | resources by Regex | exclude by names | exclude by Regex |
|----------------------------|---------------|--------------------|--------------------|------------------|------------------|
| ECS (clusters)             |       √       |          √         |          √         |         √        |         √        |
| Lambda (functions)         |       √       |          √         |          √         |         √        |         √        |
| S3 (buckets)               |               |                    |                    |                  |                  |
| docker (containers)        |       √       |                    |                    |                  |                  |
| k8s (namespaces)           |       √       |          √         |          √         |         √        |         √        |
| azure (functions and apps) |       √       |          √         |          √         |         √        |         √        |
| cloud-run (services and jobs) |    √       |          √         |          √         |         √        |         √        |


## Environment Compliance

An environment's compliance state is determined by its attached policies. The compliance state can be:

* <Badge color="green">Compliant</Badge> - All artifacts in the snapshot satisfy the requirements defined in attached policies
* <Badge color="red">Non-compliant</Badge> - One or more artifacts violate the requirements defined in attached policies
* <Badge color="gray">Unknown</Badge> - No policies are attached to the environment, compliance requirements are undefined

When you create a new environment, it starts with an <Badge color="gray">Unknown</Badge> compliance state since no policies are attached
by default. To establish compliance requirements, you need to attach at least one policy to the environment
(see [Environment Policies](/getting_started/policies))

<Note>
If you detach all policies from an environment, its compliance state returns to <Badge color="gray">Unknown</Badge> since there are no longer any defined requirements for artifacts running in it.
</Note>

## Tagging environments

Tags are custom key-value pairs you attach to environments to categorize, filter, and add metadata. Common patterns include tagging by deployment stage (`tier=prod`), owning team (`team=platform`), or region (`region=eu-west-1`).

You can add tags via the CLI, Terraform, or the API:

```shell
kosli tag env production-k8s \
  --set tier=prod \
  --set team=platform \
  --set region=eu-west-1
```

Tags can also be referenced in [Environment Policy](/getting_started/policies) expressions to make attestation requirements conditional — for example, requiring security scans only for flows tagged `risk-level=high`.

For the full guide on managing tags, recommended patterns, and usage in policies, see [Managing tags](/administration/managing_tags).

## Logical Environments

Logical environments are a way to group your Kosli environments so you can view all changes happening in your group in the same place. For example, if what you consider to be “Production” is a combination of a Kubernetes cluster, an S3 bucket, and a configuration file, you can combine the reports sent to these Kosli environments into a “Production” logical environment.

A logical environment can be created in the app or the CLI, and physical environments can be assigned to it in the app or with the [`kosli join environment`](/client_reference/kosli_join_environment/) command.
