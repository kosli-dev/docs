---
title: "kosli config"
description: "Config global Kosli flags values and store them in a config file, $HOME/.kosli.yml by default.  "
---

## Synopsis

```shell
kosli config [flags]
```

Config global Kosli flags values and store them in a config file, $HOME/.kosli.yml by default.  

Flag values are determined in the following order (highest precedence first):
- command line flags on each executed command.
- environment variables.
- custom config file provided with the --config-file flag or the KOSLI_CONFIG_FILE env var.
- default config file in $HOME/.kosli.yml

A config file in the directory a command runs from is never read unless it is named
with --config-file or KOSLI_CONFIG_FILE.

You can configure global Kosli flags (the ones that apply to all/most commands) using their dedicated
convenience flags (e.g. --org). 

The API token is stored encrypted in the config file, whether it is given with --api-token or with
--set API-TOKEN=value. Its encryption key is kept in the credentials manager on your machine.

Other Kosli flags can be configured using the --set flag which takes a comma-separated list of key=value pairs.
Keys correspond to the specific flag name, capitalized. For instance: --flow would be set using --set FLOW=value
Any other value given with --set is stored as given, in plain text.

Use --config-file or KOSLI_CONFIG_FILE to create or update a custom config file instead of the default
one. Its name must end in .yml or .yaml, and its directory must exist.

The config file is made readable by your user only each time this command writes it.


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for config |
| `--set` | stringToString | [optional] The key-value pairs to tag the resource with. The format is: key=value |
| `--unset` | strings | [optional] The list of tag keys to remove from the resource. |


## Flags inherited from parent commands
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-a`, `--api-token` | string | The Kosli API token. |
| `-c`, `--config-file` | string | [optional] The Kosli config file path. Config is read from this path or the default only, never implicitly from the current directory. (default "$HOME/.kosli.yml") |
| `--debug` | bool | [optional] Print debug logs to stdout. |
| `-H`, `--host` | string | [defaulted] The Kosli endpoint. Must start with https://, unless it is localhost or a loopback address such as 127.0.0.1. (default "https://app.kosli.com") |
| `--http-proxy` | string | [optional] The HTTP proxy URL including protocol and port number. e.g. `http://proxy-server-ip:proxy-port` |
| `-r`, `--max-api-retries` | int | [defaulted] How many times should API calls be retried when the API host is not reachable. (default 3) |
| `--org` | string | The Kosli organization. |
| `-q`, `--quiet` | bool | [optional] Suppress non-critical warning messages. Errors and normal output are not affected. If both `--quiet` and `--debug` are set, `--debug` wins. |


## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="configure global flags in your default config file">
```shell
kosli config --org=yourOrg 
	--api-token=yourAPIToken 
	--host=https://app.kosli.com 
	--debug=false 
	--max-api-retries=3 
	--http-proxy=http://192.0.0.1:8080

```
</Accordion>
<Accordion title="configure non-global flags in your default config file">
```shell
kosli config --set FLOW=yourFlowName

```
</Accordion>
<Accordion title="remove a key from the default config file">
```shell
kosli config --unset FLOW

```
</Accordion>
<Accordion title="create or update a custom config file">
```shell
kosli config --config-file=/path/to/kosli.yml 
	--org=yourOrg 
	--api-token=yourAPIToken
```
</Accordion>
</AccordionGroup>

