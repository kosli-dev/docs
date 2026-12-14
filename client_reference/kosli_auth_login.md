---
title: "kosli auth login"
description: "Log in to Kosli from the command line."
---

## Synopsis

```shell
kosli auth login [flags]
```

Log in to Kosli from the command line.

The command opens a page on the Kosli host in your browser. Sign in to Kosli there if you
are not signed in, and approve the login: the browser is then sent back to a port of this
computer (`127.0.0.1`) that the command listens on until then, so there is nothing to
copy or type. The command gives up if you have not approved within five minutes.

That only works when the browser is on the computer the command runs on. With
`--device-code` the command shows a one-time code and the address of a page on the Kosli
host instead. Open the page in a browser on any device, type the code into the page, and
approve the login. Only type a code that `kosli auth login` showed you yourself. At a terminal
the command offers to open the page for you; with `--no-browser` it uses a one-time code
and only prints the address.

The command uses a one-time code by itself where a browser on this computer would not do:
where there is no terminal, in an SSH session, on Linux with no display, and on a Kosli
host that does not offer the login through the browser alone. It says so when it does.

The command waits until you approve, and then keeps your login in the system credentials
store (Keychain on macOS, Credential Manager on Windows, the Secret Service on Linux) for
the host you logged in to. Nothing is kept if you refuse the login in the browser, the
wait or the code runs out, or you interrupt the command.

The login lasts 8 hours, or as long as `--duration` says, from 1 hour to 12 hours.
After that, log in again. Like any flag, `--duration` can also be set with an environment
variable, `KOSLI_DURATION`, or as `duration` in the Kosli config file.

You log in to one host at a time: the one set with `--host`, `KOSLI_HOST` or
`kosli config --host`.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--device-code` | bool | [optional] Log in with a one-time code that you type into a page on the Kosli host, in a browser on any device, instead of in the browser on this computer. |
| `-d`, `--duration` | duration | [defaulted] How long the login lasts before you have to log in again, from 1h to 12h: for example 2h, 90m or 1h30m. (default 8h0m0s) |
| `-h`, `--help` | bool | help for login |
| `--no-browser` | bool | [optional] Open no browser, and do not offer to. Log in with a one-time code, and only print it and the address to open. |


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
<Accordion title="log in to Kosli, in the browser on this computer">
```shell
kosli auth login

```
</Accordion>
<Accordion title="log in to another Kosli host">
```shell
kosli auth login --host https://app.us.kosli.com

```
</Accordion>
<Accordion title="log in with a one-time code, when your browser is on another computer">
```shell
kosli auth login --device-code

```
</Accordion>
<Accordion title="log in from a machine with no browser, such as one reached over SSH">
```shell
kosli auth login --no-browser

```
</Accordion>
<Accordion title="log in for two hours only">
```shell
kosli auth login --duration 2h
```
</Accordion>
</AccordionGroup>

