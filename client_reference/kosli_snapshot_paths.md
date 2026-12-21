---
title: "kosli snapshot paths"
description: "Report a snapshot of artifacts running in specific filesystem paths to Kosli.  "
---

## Synopsis

```shell
kosli snapshot paths ENVIRONMENT-NAME [flags]
```

Report a snapshot of artifacts running in specific filesystem paths to Kosli.  
You can report directory or file artifacts in one or more filesystem paths. 
Artifacts names and the paths to include and exclude when fingerprinting them can be 
defined in a paths file which can be provided using `--paths-file`.

With `--watch`, the command reports a snapshot once and then again after each change under a watched path.
A burst of changes is one report: it is sent once nothing has changed for the time set by `--watch-debounce` (2 seconds by default).
If the changes do not stop, a report is sent anyway once the first of them is ten times that old.

- It runs in the foreground and blocks until it is stopped with Ctrl+C or SIGTERM. It does not start a background process.
- Each invocation is independent. Running the command twice on the same path gives two watchers.
- The watcher does not survive a reboot. To keep it running, run it under a process supervisor such as systemd (see the examples).
- A change to a path that is left out of the fingerprint does not trigger a report. That covers the excluded paths and the paths a `.kosli_ignore` file lists.
- A failed report is logged and tried again after the next change, or after a wait that starts at 5 seconds and doubles on each further failure up to 5 minutes. The watcher keeps running.
- If the first report fails, the command exits with an error before it starts watching.
- A path that is, or goes through, a symbolic link is followed when the link is pointed at another target, as some deployments do with a `current` link: the new target is reported and from then on watched. The paths are checked for this every second. While a link is missing, the report fails and is tried again.
- A change to the paths file is picked up without a restart: the file is read again, added artifacts are watched and reported, and removed ones are dropped.
- If the changed paths file is invalid or names a path that does not exist, a warning is logged and the artifacts of the last valid paths file are still reported.
- A change under any watched path reports all artifacts in the paths file again.
- A new match of a glob pattern is reported and watched, and a match that is removed is dropped. For this, the directory the pattern is expanded under (`/opt/apps` for `/opt/apps/*`) is watched with everything below it, so keep the fixed part of a pattern as long as possible.
- While watching, a pattern that matches nothing is a warning: the match is reported once it appears. The directory the pattern is expanded under has to exist. If that directory is removed while watching, new matches are not noticed after it is created again: save the paths file again or restart the command. Two artifacts with the same name are a warning too, and the artifacts found before are still reported.

Paths files can be in YAML, JSON or TOML formats.
They specify a list of artifacts to fingerprint. For each artifact, the file specifies a base path to look for the artifact in (`path`)
and (optionally) a list of paths to exclude (`exclude`).  
`path` is a literal path or a glob pattern.  
`exclude` entries are relative to the artifact's `path` and can be literal paths or glob patterns.  
The glob pattern syntax supported by `path` and `exclude` is documented here: https://pkg.go.dev/path/filepath#Match ,
plus the ability to use recursive globs "**"

When `path` is a glob pattern:
- Each match of a pattern is reported as its own artifact, named after the base name of the match. The entry's name is then only a label.
- `exclude` applies to each match.
- Two artifacts with the same name are an error, whether they come from patterns or from entries with a literal path. A pattern whose matches share a base name, such as `/opt/*/current`, is not supported for that reason.
- A pattern matches a hidden path only when it names the leading dot, as in a shell: `/opt/apps/*` does not report `/opt/apps/.git`, and `/opt/*/app` reports nothing inside `/opt/.cache`. With `**`, hidden directories are skipped unless the pattern names one. With `--debug`, each hidden match that is left out is logged.
- A pattern that matches nothing is an error.
- A path that exists exactly as written is used as it is, even if its name contains pattern characters.

To specify paths in a directory artifact that should always be excluded from the SHA256 calculation, you can add a `.kosli_ignore` file to the root of the artifact.
Each line should specify a relative path or path glob to be ignored. You can include comments in this file, using `#`.
The `.kosli_ignore` file is always treated as part of the artifact: its own entries cannot exclude it, so the exclusion list cannot be changed without changing the fingerprint.
Paths the list already matches stay excluded whatever is later added there, so keep its entries as narrow as possible.
Excluding the file with `--exclude` keeps it out of the fingerprint but still applies the paths it lists, which lets a writable directory change the list again.
To drop the file from the fingerprint safely, move its entries to `--exclude` and delete it.

This is an example YAML paths spec file:
```yaml
version: 1
artifacts:
  artifact_name_a:
    path: dir1
    exclude: [subdir1, **/log]
```

This paths spec file reports each directory in `/opt/apps` as an artifact, such as `billing` for `/opt/apps/billing`:
```yaml
version: 1
artifacts:
  apps:
    path: /opt/apps/*
    exclude: [logs]
```

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-D`, `--dry-run` | bool | [optional] Run in dry-run mode. When enabled, no data is sent to Kosli and the CLI exits with 0 exit code regardless of any errors. |
| `-h`, `--help` | bool | help for paths |
| `--paths-file` | string | The path to a paths file in YAML/JSON/TOML format. Cannot be used together with `--path` . |
| `--watch` | bool | [optional] Watch the filesystem for changes and report snapshots of artifacts running in specific filesystem paths to Kosli. |
| `--watch-debounce` | duration | [optional] With `--watch`, how long the watched paths must be unchanged before a change is reported, so that a burst of changes is one report. A duration such as 500ms, 2s or 1m. (default 2s) |


## Flags inherited from parent commands
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-a`, `--api-token` | string | The Kosli API token. |
| `-A`, `--auto-environment` | bool | [optional] Create the environment (with the type inferred from the snapshot subcommand) if it does not already exist, before reporting the snapshot. |
| `-c`, `--config-file` | string | [optional] The Kosli config file path. Config is read from this path or the default only, never implicitly from the current directory. (default "$HOME/.kosli.yml") |
| `--debug` | bool | [optional] Print debug logs to stdout. |
| `--environment-description` | string | [optional] The environment description. |
| `--exclude-scaling` | bool | [optional] Exclude scaling events for snapshots. Snapshots with scaling changes will not result in new environment records. (DEPRECATED: this flag is deprecated and will be removed in a future version. Scaling events do not trigger new snapshots.) |
| `-H`, `--host` | string | [defaulted] The Kosli endpoint. Must start with https://, unless it is localhost or a loopback address such as 127.0.0.1. (default "https://app.kosli.com") |
| `--http-proxy` | string | [optional] The HTTP proxy URL including protocol and port number. e.g. `http://proxy-server-ip:proxy-port` |
| `--include-scaling` | bool | [optional] Include scaling events for snapshots. Snapshots with scaling changes will result in new environment records. (DEPRECATED: this flag is deprecated and will be removed in a future version. Scaling events do not trigger new snapshots.) |
| `-r`, `--max-api-retries` | int | [defaulted] How many times should API calls be retried when the API host is not reachable. (default 3) |
| `--org` | string | The Kosli organization. |
| `-q`, `--quiet` | bool | [optional] Suppress non-critical warning messages. Errors and normal output are not affected. If both `--quiet` and `--debug` are set, `--debug` wins. |


## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="report one or more artifacts running in a filesystem using a path spec file">
```shell
kosli snapshot paths yourEnvironmentName 
	--paths-file path/to/your/paths/file 

```
</Accordion>
<Accordion title="report the artifacts, then report again on every change until interrupted">
```shell
kosli snapshot paths yourEnvironmentName 
	--paths-file path/to/your/paths/file 
	--watch 

```
</Accordion>
<Accordion title="keep the watcher running with a systemd unit (KOSLI_API_TOKEN and KOSLI_ORG are set in the EnvironmentFile)">
```shell
[Unit]
Description=Kosli snapshot paths watcher
Wants=network-online.target
After=network-online.target

[Service]
EnvironmentFile=/etc/kosli/kosli.env
ExecStart=/usr/local/bin/kosli snapshot paths yourEnvironmentName --paths-file /etc/kosli/paths.yml --watch
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```
</Accordion>
</AccordionGroup>

