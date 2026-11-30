---
title: "kosli rename flow"
description: "Rename a Kosli flow."
---

## Synopsis

```shell
kosli rename flow OLD_NAME NEW_NAME [flags]
```

Rename a Kosli flow.

After renaming, the old name still resolves to this flow for both reads and writes:
`kosli get flow`, `kosli list trails` and similar queries return it, and `kosli begin trail`
and `kosli attest` commands that still use the old name record into it rather than
auto-creating a new flow.
The only operation that requires the current name is a further rename.

The old name stops resolving once another flow is created with, or renamed to, that name.
From then on, commands using the old name act on the new flow.


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-D`, `--dry-run` | bool | [optional] Run in dry-run mode. When enabled, no data is sent to Kosli and the CLI exits with 0 exit code regardless of any errors. |
| `-h`, `--help` | bool | help for flow |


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
<Accordion title="rename a Kosli flow">
```shell
kosli rename flow oldName newName 
```
</Accordion>
</AccordionGroup>

