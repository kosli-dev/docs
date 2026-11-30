---
title: "kosli status"
description: "Check the status of a Kosli server.  "
---

## Synopsis

```shell
kosli status [flags]
```

Check the status of a Kosli server.  
The status is logged and the command always exits with 0 exit code.  
If you like to assert the Kosli server status, you can use the `--assert` flag or the "kosli assert status" command.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--assert` | bool | [optional] Exit with non-zero code if Kosli server is not responding. |
| `-h`, `--help` | bool | help for status |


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


