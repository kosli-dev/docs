---
title: "kosli get artifact"
description: "Get artifact from a specified flow"
---

## Synopsis

```shell
kosli get artifact EXPRESSION [flags]
```

Get artifact from a specified flow
You can get an artifact by its fingerprint or by its git commit sha.
In case of using the git commit, it is possible to get multiple artifacts matching the git commit.

The expected argument is an expression to specify the artifact to get.
It has the format `FLOW_NAME``SEPARATOR``COMMIT_SHA1|ARTIFACT_FINGERPRINT` 

Expression can be specified as follows:
- flowName@`fingerprint`  artifact with a given fingerprint. The fingerprint can be short or complete.
- flowName:`commit_sha`   artifact with a given commit SHA. The commit sha can be short or complete.

Examples of valid expressions are:
- flow@184c799cd551dd1d8d5c5f9a5d593b2e931f5e36122ee5c793c1d08a19839cc0
- flow@184c7
- flow:110d048bf1fce72ba546cbafc4427fb21b958dee
- flow:110d0


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for artifact |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `-t`, `--trail` | string | [optional] The Kosli trail name. |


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


## JSON output

With `--output json`, this command prints the response of one of these API operations as the server returned it, depending on the flags and arguments given. The shape follows the server's published API spec, not the CLI version.

- [Get artifact by fingerprint](/api-reference/artifacts/get-artifact-by-fingerprint)
- [Get artifacts by commit SHA](/api-reference/artifacts/get-artifacts-by-commit-sha)

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="get an artifact with a given fingerprint from a flow">
```shell
kosli get artifact flowName@fingerprint 

```
</Accordion>
<Accordion title="get the latest artifact with a given fingerprint from a flow in a specific trail">
```shell
kosli get artifact flowName@fingerprint 

```
</Accordion>
<Accordion title="get an artifact with a given commit SHA from a flow">
```shell
kosli get artifact flowName:commitSHA 

```
</Accordion>
<Accordion title="get a list of artifacts with a given commit SHA from a flow in a particular trail">
```shell
kosli get artifact flowName:commitSHA 
```
</Accordion>
</AccordionGroup>

