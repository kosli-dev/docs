---
title: "kosli auth logout"
description: "Log out of Kosli from the command line."
---

## Synopsis

```shell
kosli auth logout [flags]
```

Log out of Kosli from the command line.

The command ends the login that `kosli auth login` made for the host: it asks the host to revoke
the login, so that it can no longer be refreshed from anywhere, and then removes it from the
system credentials store.

An access token the login was given just before you log out still works until it expires,
a few minutes later. The command removes its own copy at once, so this matters only if the
token was copied somewhere else.

You log out of one host at a time: the one set with `--host`, `KOSLI_HOST` or
`kosli config --host`.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for logout |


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
<Accordion title="log out of Kosli">
```shell
kosli auth logout

```
</Accordion>
<Accordion title="log out of another Kosli host">
```shell
kosli auth logout --host https://app.us.kosli.com
```
</Accordion>
</AccordionGroup>

