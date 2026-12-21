---
title: "Report server environments to Kosli"
sidebarTitle: "Server"
description: "Learn how to report the files and directories running on a server to Kosli — once from the CLI, on a schedule, or continuously with a watcher that reports every change."
---

By the end of this tutorial, you will have reported a snapshot of the artifacts on a server to Kosli, and set up a watcher that reports again whenever one of them changes.

On a server, an artifact is a file or a directory. Kosli identifies it by a fingerprint of its content, so a changed file inside a directory gives the directory a new fingerprint.

## Prerequisites

* [Install Kosli CLI](/getting_started/install) v2.66.0 or later. Glob patterns, and the watcher as this page describes it, need that version.
* Create a Kosli environment of type `server` named `server-tutorial`:

  ```shell
  kosli create environment server-tutorial --type server
  ```

  See [Create an environment](/getting_started/environments#create-an-environment) for the UI alternative.
* [Get a Kosli API token](/getting_started/authenticating_to_kosli). Use a [service account](/administration/authentication/service_accounts) for anything that runs unattended.

The examples assume that `KOSLI_API_TOKEN` and `KOSLI_ORG` are set in the environment.

## Set up a directory to report

You can follow this tutorial on any Linux or macOS machine, without root. Create a directory that stands in for a server's applications:

```shell
mkdir -p ~/kosli-tutorial/apps/billing ~/kosli-tutorial/apps/portal ~/kosli-tutorial/bin
cd ~/kosli-tutorial
echo "billing v1" > apps/billing/app
echo "portal v1" > apps/portal/app
echo "backup-tool v1" > bin/backup-tool
```

Run the rest of the commands from `~/kosli-tutorial`. The paths in them are relative to the directory you run `kosli` in.

## Report a single path

Use [`kosli snapshot path`](/client_reference/kosli_snapshot_path) to report one file or directory as one artifact:

```shell
kosli snapshot path server-tutorial \
    --path apps/billing \
    --name billing
```

To leave paths out of the fingerprint, such as logs that change all the time, pass them to `--exclude`. They are relative to `--path`:

```shell
kosli snapshot path server-tutorial \
    --path apps/billing \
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

Save this as `paths.yml` in `~/kosli-tutorial`:

```yaml
version: 1
artifacts:
  billing:
    path: apps/billing
    exclude: [logs]
  portal:
    path: apps/portal
    exclude: [logs]
  backup-tool:
    path: bin/backup-tool
```

Each entry is one artifact. Its key is the name it is reported under, `path` is the file or directory, and `exclude` lists paths relative to `path` to leave out of the fingerprint.

A paths file can also be written in JSON or TOML.

</Step>
<Step title="Report the snapshot">

```shell
kosli snapshot paths server-tutorial \
    --paths-file paths.yml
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

When artifacts sit side by side in one directory, a glob pattern in `path` saves you from listing each one, and picks up new ones without a change to the paths file. Replace the two application entries in `paths.yml` with one pattern:

```yaml
version: 1
artifacts:
  apps:
    path: apps/*
    exclude: [logs]
  backup-tool:
    path: bin/backup-tool
```

Report again with the same command. The snapshot still lists `billing`, `portal` and `backup-tool`: each match of the pattern is its own artifact, named after the last part of its path, and `exclude` applies to each of them.

Keep these rules in mind:

* **The entry's key is only a label.** No artifact is named `apps` in the example above.
* **Names must be unique.** Two artifacts with the same name are an error. A pattern whose matches end in the same name, such as `/opt/*/current`, is not supported for that reason.
* **Hidden paths are skipped** unless the pattern names the leading dot, as in a shell. `apps/*` does not report `apps/.git`, and `*/app` reports nothing inside `.cache`. Add `--debug` to see each hidden match that is left out.
* **A pattern that matches nothing is an error** when you report once. With `--watch` it is a warning, and the match is reported when it appears.

The pattern syntax is the one of Go's [`filepath.Match`](https://pkg.go.dev/path/filepath#Match), plus `**` for any number of directories.

## Watch for changes

A single report is out of date as soon as something is deployed. With `--watch`, the command reports once, then stays running and reports again after each change under a watched path.

<Steps>
<Step title="Start the watcher">

```shell
kosli snapshot paths server-tutorial \
    --paths-file paths.yml \
    --watch
```

It keeps running in this terminal. Add `--debug` to see each file event and why it was or was not reported.

</Step>
<Step title="Change an artifact">

In a second terminal, change a file and add an application:

```shell
cd ~/kosli-tutorial
echo "billing v2" > apps/billing/app
mkdir apps/search
echo "search v1" > apps/search/app
```

About two seconds after each change, the watcher sends a report. `billing` has a new fingerprint, and `search` is reported because it matches `apps/*`. You did not have to edit the paths file.

</Step>
<Step title="Stop the watcher">

Press Ctrl+C in the first terminal.

</Step>
</Steps>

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

To notice new matches, the watcher watches the directory the pattern is expanded under, with everything below it: `/opt/apps` for `/opt/apps/*`, which is why `apps/search` was reported above. Keep the fixed part of a pattern as long as you can, so that it does not watch more than it needs to. That directory has to exist when the watcher starts.

## Run it on a server

On a real server, write the paths file with absolute paths to the directories your applications are deployed to, such as `/opt/apps/*`, and keep it where your configuration management puts configuration.

### As a long-running service

Run the watcher under the process supervisor you already use, such as [systemd](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html), so that it starts at boot and is restarted if it stops. The command is the one you ran above:

```shell
kosli snapshot paths <environment> --paths-file <absolute-path-to-paths-file> --watch
```

This is what the supervisor needs to provide, and what it can rely on:

* **Credentials in the environment.** Set `KOSLI_API_TOKEN` and `KOSLI_ORG` for the service. Keep the token in a file that only the service's user can read, not in the service definition itself.
* **Restart on exit.** The command exits with an error when the first report fails, for example on a server that boots before its network is up. Once it is watching, a failed report does not end it.
* **A user that can read the artifacts.** The command reads every file it fingerprints.
* **A clean stop.** The command stops on SIGTERM and exits with status 0.
* **Logs on standard output and standard error.** The command writes no log file of its own.

You do not need to restart the service on a deployment, or when the paths file changes.

### On a schedule

If you prefer not to run a long-lived process, run the same command without `--watch` from a scheduler such as cron. A change is then visible in Kosli after the next run, not right away.

Kosli creates a new snapshot only when the reported artifacts differ from the latest snapshot, so frequent reports of an unchanged server do not add snapshots.

## Running multiple watchers

<Warning>
A single Kosli environment must have exactly one reporter feeding it. Every report describes the whole environment, so two watchers on the same environment take turns replacing each other's view, and the environment history shows artifacts stopping and starting with every report.
</Warning>

To report several paths on one server to one environment, put them all in one paths file and run one `kosli snapshot paths` watcher. Use separate environments when two servers, or two sets of paths, should be tracked on their own.

## Clean up

Remove the tutorial directory when you are done:

```shell
rm -r ~/kosli-tutorial
```

## What you've accomplished

You have reported the artifacts on a server to Kosli and set up reporting that follows every change. Kosli now tracks what runs on the server and records each change as a new snapshot.

From here you can:
* Query your environment with [`kosli list snapshots`](/client_reference/kosli_list_snapshots) and [`kosli get snapshot`](/client_reference/kosli_get_snapshot)
* [Compare snapshots to see what changed](/client_reference/kosli_diff_snapshots)
* Trace a running artifact back to its git commit with the [From commit to production](/tutorials/following_a_git_commit_to_runtime_environments) tutorial
