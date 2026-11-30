---
title: "kosli get api-key"
description: "Get an API key's metadata for a service account, or one of your own personal API keys."
---

## Synopsis

```shell
kosli get api-key KEY-ID [flags]
```

Get an API key's metadata for a service account, or one of your own personal API keys.

Only the metadata of the API key is returned; the key value itself is never
returned (it is only shown once, at creation or rotation time).

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for api-key |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `--personal` | bool | Manage your own personal API keys instead of a service account's. `--org` is not needed. Either this or `--service-account` is required. |
| `-s`, `--service-account` | string | The name of the service account whose API keys are managed. Either this or `--personal` is required. |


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

- [Get an API key for a service account](/api-reference/service-accounts/get-an-api-key-for-a-service-account)
- [Get a personal API key](/api-reference/user/get-a-personal-api-key)

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="get the metadata of an API key">
```shell
kosli get api-key yourApiKeyID 
	--service-account yourServiceAccountName 

```
</Accordion>
<Accordion title="get the metadata of one of your own personal API keys">
```shell
kosli get api-key yourApiKeyID 
	--personal 
```
</Accordion>
</AccordionGroup>

