---
title: "kosli list snapshots"
description: "List environment snapshots."
---

## Synopsis

```shell
kosli list snapshots ENV_NAME [flags]
```

List environment snapshots.
The results are paginated and ordered from latest to oldest.
By default, the page limit is 15 snapshots per page.

You can optionally specify an INTERVAL between two snapshot expressions with [expression]..[expression]. 

Expressions can be:
* ~N   N'th behind the latest snapshot  
* N    snapshot number N  
* NOW  the latest snapshot  

Either expression can be omitted to default to NOW.


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for snapshots |
| `-i`, `--interval` | string | [optional] Expression to define specified snapshots range. |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `--page` | int | [defaulted] The page number of a response. (default 1) |
| `-n`, `--page-limit` | int | [defaulted] The number of elements per page. (default 15) |
| `--reverse` | bool | [optional] Reverse the order of output list. |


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

With `--output json`, this command prints the response of the [List snapshots](/api-reference/snapshots/list-snapshots) API operation as the server returned it. The shape follows the server's published API spec, not the CLI version.

## Live Example

To view a live example of 'kosli list snapshots' you can run the command below (for the [cyber-dojo](https://app.kosli.com/cyber-dojo) demo organization).

```shell
export KOSLI_ORG=cyber-dojo
# The API token below is read-only
export KOSLI_API_TOKEN=Pj_XT2deaVA6V1qrTlthuaWsmjVt4eaHQwqnwqjRO3A
kosli list snapshots aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
[
  {
    "index": 5668,
    "from": 1796045998.360045,
    "to": 0.0,
    "compliant": true,
    "duration": 20220.011751890182
  },
  {
    "index": 5667,
    "from": 1796045938.485056,
    "to": 1796045998.360045,
    "compliant": true,
    "duration": 59.87498903274536
  },
  {
    "index": 5666,
    "from": 1796045878.468558,
    "to": 1796045938.485056,
    "compliant": true,
    "duration": 60.01649785041809
  },
  {
    "index": 5665,
    "from": 1796045818.48968,
    "to": 1796045878.468558,
    "compliant": true,
    "duration": 59.978878021240234
  },
  {
    "index": 5664,
    "from": 1796045758.5258389,
    "to": 1796045818.48968,
    "compliant": true,
    "duration": 59.96384119987488
  },
  {
    "index": 5663,
    "from": 1796045698.5764854,
    "to": 1796045758.5258389,
    "compliant": true,
    "duration": 59.94935345649719
  },
  {
    "index": 5662,
    "from": 1796045638.4697764,
    "to": 1796045698.5764854,
    "compliant": true,
    "duration": 60.106709003448486
  },
  {
    "index": 5661,
    "from": 1796045518.543297,
    "to": 1796045638.4697764,
    "compliant": true,
    "duration": 119.92647933959961
  },
  {
    "index": 5660,
    "from": 1796045458.4525013,
    "to": 1796045518.543297,
    "compliant": true,
    "duration": 60.09079575538635
  },
  {
    "index": 5659,
    "from": 1796045398.6365392,
    "to": 1796045458.4525013,
    "compliant": true,
    "duration": 59.815962076187134
  },
  {
    "index": 5658,
    "from": 1796040898.47261,
    "to": 1796045398.6365392,
    "compliant": true,
    "duration": 4500.163929224014
  },
  {
    "index": 5657,
    "from": 1796034898.6729891,
    "to": 1796040898.47261,
    "compliant": true,
    "duration": 5999.7996208667755
  },
  {
    "index": 5656,
    "from": 1796034838.4895713,
    "to": 1796034898.6729891,
    "compliant": true,
    "duration": 60.18341779708862
  },
  {
    "index": 5655,
    "from": 1796034778.4265935,
    "to": 1796034838.4895713,
    "compliant": true,
    "duration": 60.06297779083252
  },
  {
    "index": 5654,
    "from": 1795944298.489765,
    "to": 1796034778.4265935,
    "compliant": true,
    "duration": 90479.93682861328
  }
]
```

</div>
</Accordion>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="list the last 15 snapshots for an environment">
```shell
kosli list snapshots yourEnvironmentName 

```
</Accordion>
<Accordion title="list the last 30 snapshots for an environment">
```shell
kosli list snapshots yourEnvironmentName 
	--page-limit 30 

```
</Accordion>
<Accordion title="list the last 30 snapshots for an environment (in JSON)">
```shell
kosli list snapshots yourEnvironmentName 
	--page-limit 30 
	--output json
```
</Accordion>
</AccordionGroup>

