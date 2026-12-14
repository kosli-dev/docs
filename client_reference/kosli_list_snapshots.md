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
    "index": 5707,
    "from": 1797260280.0714357,
    "to": 0.0,
    "compliant": true,
    "duration": 1863.1827828884125
  },
  {
    "index": 5706,
    "from": 1797260220.0489295,
    "to": 1797260280.0714357,
    "compliant": true,
    "duration": 60.02250623703003
  },
  {
    "index": 5705,
    "from": 1797260160.1184893,
    "to": 1797260220.0489295,
    "compliant": true,
    "duration": 59.930440187454224
  },
  {
    "index": 5704,
    "from": 1797260100.1109388,
    "to": 1797260160.1184893,
    "compliant": true,
    "duration": 60.00755047798157
  },
  {
    "index": 5703,
    "from": 1797259980.2325776,
    "to": 1797260100.1109388,
    "compliant": true,
    "duration": 119.87836122512817
  },
  {
    "index": 5702,
    "from": 1797259920.054688,
    "to": 1797259980.2325776,
    "compliant": true,
    "duration": 60.177889585494995
  },
  {
    "index": 5701,
    "from": 1797259740.0406356,
    "to": 1797259920.054688,
    "compliant": true,
    "duration": 180.01405239105225
  },
  {
    "index": 5700,
    "from": 1797259680.167912,
    "to": 1797259740.0406356,
    "compliant": true,
    "duration": 59.87272357940674
  },
  {
    "index": 5699,
    "from": 1797174300.114563,
    "to": 1797259680.167912,
    "compliant": true,
    "duration": 85380.0533490181
  },
  {
    "index": 5698,
    "from": 1797174180.2779217,
    "to": 1797174300.114563,
    "compliant": true,
    "duration": 119.83664131164551
  },
  {
    "index": 5697,
    "from": 1797174120.1025598,
    "to": 1797174180.2779217,
    "compliant": true,
    "duration": 60.17536187171936
  },
  {
    "index": 5696,
    "from": 1797091740.345995,
    "to": 1797174120.1025598,
    "compliant": true,
    "duration": 82379.75656485558
  },
  {
    "index": 5695,
    "from": 1797091680.3307335,
    "to": 1797091740.345995,
    "compliant": true,
    "duration": 60.01526141166687
  },
  {
    "index": 5694,
    "from": 1797009060.2845483,
    "to": 1797091680.3307335,
    "compliant": true,
    "duration": 82620.04618525505
  },
  {
    "index": 5693,
    "from": 1797008940.3490005,
    "to": 1797009060.2845483,
    "compliant": true,
    "duration": 119.93554782867432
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

