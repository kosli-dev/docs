---
title: "kosli list artifacts"
description: "List artifacts in a flow or repo. "
---

## Synopsis

```shell
kosli list artifacts [flags]
```

List artifacts in a flow or repo. The results are paginated and ordered from latest to oldest.
By default, the page limit is 15 artifacts per page.


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-f`, `--flow` | string | The Kosli flow name. |
| `-h`, `--help` | bool | help for artifacts |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `--page` | int | [defaulted] The page number of a response. (default 1) |
| `-n`, `--page-limit` | int | [defaulted] The number of elements per page. (default 15) |
| `--repo` | string | [optional] The name of a git repo as it is registered in Kosli. e.g kosli-dev/cli |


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

With `--output json`, this command prints the response of the [List artifacts](/api-reference/artifacts/list-artifacts) API operation as the server returned it. The shape follows the server's published API spec, not the CLI version.

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="list the last 15 artifacts for a flow">
```shell
kosli list artifacts 

```
</Accordion>
<Accordion title="list the last 15 artifacts for a repo">
```shell
kosli list artifacts 
	--repo yourRepoName 

```
</Accordion>
<Accordion title="list the last 30 artifacts for a flow">
```shell
kosli list artifacts 
	--page-limit 30 

```
</Accordion>
<Accordion title="list the last 30 artifacts for a flow (in JSON)">
```shell
kosli list artifacts 
	--page-limit 30 
	--output json
```
</Accordion>
</AccordionGroup>

