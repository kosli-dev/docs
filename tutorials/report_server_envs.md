---
title: "Report server environments to Kosli"
sidebarTitle: "Server"
description: "Learn how to report the files and directories running on a server to Kosli — once from the CLI, on a schedule, or continuously with a watcher that reports every change."
---

By the end of this tutorial, you will have reported a snapshot of the artifacts on a server to Kosli, and set up a watcher that reports again whenever one of them changes.

On a server, an artifact is a file or a directory. Kosli identifies it by a fingerprint of its content, so a changed file inside a directory gives the directory a new fingerprint.

## Prerequisites

* Have shell access to the server.
* [Install Kosli CLI](/getting_started/install) v2.66.0 or later on the server. Glob patterns, and the watcher as this page describes it, need that version.
* Create a Kosli environment of type `server` named `server-tutorial`:

  ```shell
  kosli create environment server-tutorial --type server
  ```

  See [Create an environment](/getting_started/environments#create-an-environment) for the UI alternative.
* [Get a Kosli API token](/getting_started/authenticating_to_kosli). Use a [service account](/administration/authentication/service_accounts) for anything that runs unattended.

The examples assume that `KOSLI_API_TOKEN` and `KOSLI_ORG` are set in the environment.

## Report a single path

Use [`kosli snapshot path`](/client_reference/kosli_snapshot_path) to report one file or directory as one artifact:

```shell
kosli snapshot path server-tutorial \
    --path /opt/apps/billing \
    --name billing
```

To leave paths out of the fingerprint, such as logs that change all the time, pass them to `--exclude`. They are relative to `--path`:

```shell
kosli snapshot path server-tutorial \
    --path /opt/apps/billing \
    --name billing \
    --exclude logs
```

<Tip>
A directory artifact can also carry its own exclusion list in a `.kosli_ignore` file at its root. See [`kosli snapshot paths`](/client_reference/kosli_snapshot_paths) for the rules.
</Tip>

## Report several paths with a paths file

A server usually runs more than one artifact. List them in a paths file and report them together with [`kosli snapshot paths`](/client_reference/kosli_snapshot_paths).

<Steps>
<Step title="Create the paths file">

Create a directory for the Kosli configuration. Writing under `/etc` needs root:

```shell
sudo install -d -m 755 /etc/kosli
```

Save this as `/etc/kosli/paths.yml`:

```yaml
version: 1
artifacts:
  billing:
    path: /opt/apps/billing
    exclude: [logs]
  portal:
    path: /opt/apps/portal
    exclude: [logs]
  backup-tool:
    path: /usr/local/bin/backup-tool
```

Each entry is one artifact. Its key is the name it is reported under, `path` is the file or directory, and `exclude` lists paths relative to `path` to leave out of the fingerprint.

A paths file can also be written in JSON or TOML.

</Step>
<Step title="Report the snapshot">

```shell
kosli snapshot paths server-tutorial \
    --paths-file /etc/kosli/paths.yml
```

</Step>
<Step title="Check the result">

```shell
kosli get snapshot server-tutorial
```

The snapshot lists `billing`, `portal` and `backup-tool`, each with its fingerprint.

</Step>
</Steps>

## Match several directories with a glob pattern

When artifacts sit side by side in one directory, a glob pattern in `path` saves you from listing each one, and picks up new ones without a change to the paths file:

```yaml
version: 1
artifacts:
  apps:
    path: /opt/apps/*
    exclude: [logs]
```

With `/opt/apps/billing` and `/opt/apps/portal` on the server, this reports two artifacts named `billing` and `portal`. Each match is its own artifact, named after the last part of its path, and `exclude` applies to each of them.

Keep these rules in mind:

* **The entry's key is only a label.** No artifact is named `apps` in the example above.
* **Names must be unique.** Two artifacts with the same name are an error. A pattern whose matches end in the same name, such as `/opt/*/current`, is not supported for that reason.
* **Hidden paths are skipped** unless the pattern names the leading dot, as in a shell. `/opt/apps/*` does not report `/opt/apps/.git`, and `/opt/*/app` reports nothing inside `/opt/.cache`. Add `--debug` to see each hidden match that is left out.
* **A pattern that matches nothing is an error** when you report once. With `--watch` it is a warning, and the match is reported when it appears.

The pattern syntax is the one of Go's [`filepath.Match`](https://pkg.go.dev/path/filepath#Match), plus `**` for any number of directories.

## Keep the environment up to date

A single report is out of date as soon as something is deployed. Choose one of these to keep reporting.

<Tabs>
<Tab title="Watcher as a service (recommended)">

With `--watch`, the command reports once, then stays running and reports again after each change under a watched path. Run it under a process supervisor, so that it starts at boot and is restarted if it stops. The steps below use <Tooltip tip="The service manager on most Linux distributions. It starts services at boot and restarts them when they exit.">systemd</Tooltip>.

1. Create an empty file that only root can read, so that the token is never readable by others:

```shell
sudo install -m 600 /dev/null /etc/kosli/kosli.env
```

Then open `/etc/kosli/kosli.env` as root and add the credentials:

```ini
KOSLI_API_TOKEN=<your-api-token-here>
KOSLI_ORG=<your-kosli-org-name>
```

2. Create the unit file `/etc/systemd/system/kosli-watcher.service`:

```ini
[Unit]
Description=Kosli snapshot paths watcher
Wants=network-online.target
After=network-online.target

[Service]
EnvironmentFile=/etc/kosli/kosli.env
ExecStart=/usr/local/bin/kosli snapshot paths server-tutorial --paths-file /etc/kosli/paths.yml --watch
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

3. Start the service and enable it at boot:

```shell
sudo systemctl daemon-reload
sudo systemctl enable --now kosli-watcher
```

4. Follow what it reports:

```shell
journalctl -u kosli-watcher -f
```

<Note>
If the first report fails, the command exits before it starts watching. `Restart=always` makes systemd try again, so a server that boots without network still ends up with a running watcher.
</Note>

</Tab>
<Tab title="Scheduled report">

If you prefer not to run a long-lived process, report on a schedule without `--watch`. A change is then visible in Kosli after the next run, not right away.

This <Tooltip tip="A table of commands that the cron service runs at fixed times.">crontab</Tooltip> entry reports every five minutes. It reads the credentials from `/etc/kosli/kosli.env`, created as in the watcher tab, which only root can read. Add the entry to root's crontab with `sudo crontab -e`:

```shell
*/5 * * * * . /etc/kosli/kosli.env && export KOSLI_API_TOKEN KOSLI_ORG && /usr/local/bin/kosli snapshot paths server-tutorial --paths-file /etc/kosli/paths.yml
```

Kosli creates a new snapshot only when the reported artifacts differ from the latest snapshot, so frequent reports of an unchanged server do not add snapshots.

</Tab>
<Tab title="Kosli CLI (testing only)">

<Warning>
This approach is for trying the watcher out. It stops when you close the terminal and does not survive a reboot.
</Warning>

```shell
kosli snapshot paths server-tutorial \
    --paths-file /etc/kosli/paths.yml \
    --watch
```

Change a file under one of the paths and a new report follows about two seconds later. Stop the watcher with Ctrl+C.

Add `--debug` to see each file event and why it was or was not reported.

</Tab>
</Tabs>

## How the watcher behaves

| When | The watcher |
| :--- | :--- |
| Many files change at once, as in a deployment | Sends one report, once nothing has changed for two seconds. Change the wait with `--watch-debounce`. |
| Files keep changing without a pause, such as a log that is not excluded | Sends a report anyway once the first change is ten times the wait old: 20 seconds by default. |
| A file changes under an excluded path | Sends nothing. The fingerprint is unchanged. |
| A report fails, for example because the network is down | Logs a warning and tries again after the next change, or after a wait that starts at 5 seconds and doubles up to 5 minutes. It keeps running. |
| You edit the paths file | Reads it again. Added artifacts are reported and watched, removed ones are dropped. |
| The edited paths file is invalid | Logs a warning and keeps reporting the artifacts of the last valid file. Save a corrected file to load it. |
| A glob pattern gets a new match, or loses one | Reports the new artifact and watches it, or drops the one that is gone. |
| A symbolic link on a path is pointed at another target | Reports the new target and watches it from then on. |
| It receives SIGTERM or Ctrl+C | Stops and exits with status 0. |

### Deployments that switch a symbolic link

Some deployments keep each release in its own directory and switch a `current` link to the new one:

```
/srv/app/current -> releases/v1     # before the deployment
/srv/app/current -> releases/v2     # after
```

Name the link as the artifact's path:

```yaml
version: 1
artifacts:
  app:
    path: /srv/app/current
```

The artifact's fingerprint is that of the directory the link leads to. The watcher checks the link every second, so it notices the switch within a few seconds, reports the fingerprint of the new release, and watches the new release directory. While the link is missing, the report fails and is tried again.

### Watching a glob pattern

To notice new matches, the watcher watches the directory the pattern is expanded under, with everything below it: `/opt/apps` for `/opt/apps/*`. Keep the fixed part of a pattern as long as you can, so that it does not watch more than it needs to. That directory has to exist when the watcher starts.

## Running multiple watchers

<Warning>
A single Kosli environment must have exactly one reporter feeding it. Every report describes the whole environment, so two watchers on the same environment take turns replacing each other's view, and the environment history shows artifacts stopping and starting with every report.
</Warning>

To report several paths on one server to one environment, put them all in one paths file and run one `kosli snapshot paths` watcher. Use separate environments when two servers, or two sets of paths, should be tracked on their own.

## What you've accomplished

You have reported the artifacts on a server to Kosli and set up reporting that follows every change. Kosli now tracks what runs on the server and records each change as a new snapshot.

From here you can:
* Query your environment with [`kosli list snapshots`](/client_reference/kosli_list_snapshots) and [`kosli get snapshot`](/client_reference/kosli_get_snapshot)
* [Compare snapshots to see what changed](/client_reference/kosli_diff_snapshots)
* Trace a running artifact back to its git commit with the [From commit to production](/tutorials/following_a_git_commit_to_runtime_environments) tutorial
