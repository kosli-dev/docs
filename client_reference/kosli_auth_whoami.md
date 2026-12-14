---
title: "kosli auth whoami"
description: "Show who you are logged in to Kosli as."
---

## Synopsis

```shell
kosli auth whoami [flags]
```

Show who you are logged in to Kosli as.

The command shows the login that `kosli auth login` stored for the host: who it acts as, and when
it ends. A login lasts a fixed time from when you logged in, however often it is refreshed;
after it ends, run `kosli auth login` again.

It reads the login from the system credentials store and asks the host nothing. It never
shows a token.

When an API token is set, with `--api-token`, `KOSLI_API_TOKEN` or `kosli config`, commands
use the API token and not the login, and the command says so.

It shows the login to one host at a time: the one set with `--host`, `KOSLI_HOST` or
`kosli config --host`.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for whoami |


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
<Accordion title="show who you are logged in to Kosli as">
```shell
kosli auth whoami

```
</Accordion>
<Accordion title="show who you are logged in to another Kosli host as">
```shell
kosli auth whoami --host https://app.us.kosli.com
```
</Accordion>
</AccordionGroup>

