---
title: "kosli get environment"
description: "Get an environment's metadata."
---

## Synopsis

```shell
kosli get environment ENVIRONMENT-NAME [flags]
```

Get an environment's metadata.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for environment |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |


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

With `--output json`, this command prints the response of the [Get environment](/api-reference/environments/get-environment) API operation as the server returned it. The shape follows the server's published API spec, not the CLI version.

## Live Example

To view a live example of 'kosli get environment' you can run the command below (for the [cyber-dojo](https://app.kosli.com/cyber-dojo) demo organization).

```shell
export KOSLI_ORG=cyber-dojo
# The API token below is read-only
export KOSLI_API_TOKEN=Pj_XT2deaVA6V1qrTlthuaWsmjVt4eaHQwqnwqjRO3A
kosli get environment aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
{
  "org": "cyber-dojo",
  "name": "aws-prod",
  "type": "ECS",
  "description": "The ECS cluster for production cyber-dojo",
  "last_modified_at": 1796821680.3038676,
  "last_reported_at": 1796821680.3038676,
  "last_changed_at": 1796732760.2800906,
  "state": true,
  "include_scaling": false,
  "tags": {
    "url": "https://cyber-dojo.org/"
  },
  "policies": [
    "production-promotion",
    "provenance",
    "pull-request",
    "snyk-scan-aws-prod",
    "trail-compliance-aws-prod"
  ],
  "included_environments": null,
  "archived_at": null,
  "archived_by": null
}
```

</div>
</Accordion>

