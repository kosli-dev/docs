---
title: "kosli snapshot path"
description: "Report a snapshot of a single artifact running in a specific filesystem path to Kosli.  "
---

## Synopsis

```shell
kosli snapshot path ENVIRONMENT-NAME [flags]
```

Report a snapshot of a single artifact running in a specific filesystem path to Kosli.  
You can report a directory or file artifact. For reporting multiple artifacts in one go, use "kosli snapshot paths".
`--path` is a literal path: glob patterns in it are not expanded.
You can exclude certain paths from the artifact fingerprint using `--exclude`, which takes literal paths or glob patterns.
The glob pattern syntax supported by `--exclude` is documented here: https://pkg.go.dev/path/filepath#Match ,
plus the ability to use recursive globs "**"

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

To specify paths in a directory artifact that should always be excluded from the SHA256 calculation, you can add a `.kosli_ignore` file to the root of the artifact.
Each line should specify a relative path or path glob to be ignored. You can include comments in this file, using `#`.
The `.kosli_ignore` file is always treated as part of the artifact: its own entries cannot exclude it, so the exclusion list cannot be changed without changing the fingerprint.
Paths the list already matches stay excluded whatever is later added there, so keep its entries as narrow as possible.
Excluding the file with `--exclude` keeps it out of the fingerprint but still applies the paths it lists, which lets a writable directory change the list again.
To drop the file from the fingerprint safely, move its entries to `--exclude` and delete it.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-D`, `--dry-run` | bool | [optional] Run in dry-run mode. When enabled, no data is sent to Kosli and the CLI exits with 0 exit code regardless of any errors. |
| `-x`, `--exclude` | strings | [optional] The comma-separated list of literal paths or glob patterns to exclude when fingerprinting the artifact. |
| `-h`, `--help` | bool | help for path |
| `--name` | string | The reported name of the artifact. |
| `--path` | string | The base path for the artifact to snapshot. |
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
<Accordion title="report one artifact running in a specific path in a filesystem">
```shell
kosli snapshot path yourEnvironmentName 
	--path path/to/your/artifact/dir/or/file 
	--name yourArtifactDisplayName 

```
</Accordion>
<Accordion title="report one artifact running in a specific path in a filesystem AND exclude certain path patterns">
```shell
kosli snapshot path yourEnvironmentName 
	--path path/to/your/artifact/dir 
	--name yourArtifactDisplayName 
	--exclude **/log,unwanted.txt,path/**/output.txt

```
</Accordion>
<Accordion title="report one artifact, then report again on every change until interrupted">
```shell
kosli snapshot path yourEnvironmentName 
	--path path/to/your/artifact/dir 
	--name yourArtifactDisplayName 
	--watch 

```
</Accordion>
<Accordion title="keep the watcher running with a systemd unit (KOSLI_API_TOKEN and KOSLI_ORG are set in the EnvironmentFile)">
```shell
[Unit]
Description=Kosli snapshot path watcher
Wants=network-online.target
After=network-online.target

[Service]
EnvironmentFile=/etc/kosli/kosli.env
ExecStart=/usr/local/bin/kosli snapshot path yourEnvironmentName --path /path/to/your/artifact/dir --name yourArtifactDisplayName --watch
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```
</Accordion>
</AccordionGroup>

