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

Here is `kosli list snapshots` run against the cyber-dojo Kosli organization:

```shell
kosli list snapshots aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
[
  {
    "index": 5748,
    "from": 1797839760.2950742,
    "to": 0.0,
    "compliant": true,
    "duration": 22537.572194337845
  },
  {
    "index": 5747,
    "from": 1797839700.487765,
    "to": 1797839760.2950742,
    "compliant": true,
    "duration": 59.8073091506958
  },
  {
    "index": 5746,
    "from": 1797839580.3026195,
    "to": 1797839700.487765,
    "compliant": true,
    "duration": 120.18514561653137
  },
  {
    "index": 5745,
    "from": 1797839520.201131,
    "to": 1797839580.3026195,
    "compliant": true,
    "duration": 60.1014883518219
  },
  {
    "index": 5744,
    "from": 1797750480.3193207,
    "to": 1797839520.201131,
    "compliant": true,
    "duration": 89039.88181042671
  },
  {
    "index": 5743,
    "from": 1797750420.236692,
    "to": 1797750480.3193207,
    "compliant": true,
    "duration": 60.08262872695923
  },
  {
    "index": 5742,
    "from": 1797750360.447688,
    "to": 1797750420.236692,
    "compliant": true,
    "duration": 59.78900384902954
  },
  {
    "index": 5741,
    "from": 1797750300.1768363,
    "to": 1797750360.447688,
    "compliant": true,
    "duration": 60.270851850509644
  },
  {
    "index": 5740,
    "from": 1797663660.1746447,
    "to": 1797750300.1768363,
    "compliant": true,
    "duration": 86640.00219154358
  },
  {
    "index": 5739,
    "from": 1797663600.3586762,
    "to": 1797663660.1746447,
    "compliant": true,
    "duration": 59.81596851348877
  },
  {
    "index": 5738,
    "from": 1797663480.159104,
    "to": 1797663600.3586762,
    "compliant": true,
    "duration": 120.19957208633423
  },
  {
    "index": 5737,
    "from": 1797590580.1843028,
    "to": 1797663480.159104,
    "compliant": true,
    "duration": 72899.97480130196
  },
  {
    "index": 5736,
    "from": 1797590520.2436721,
    "to": 1797590580.1843028,
    "compliant": true,
    "duration": 59.94063067436218
  },
  {
    "index": 5735,
    "from": 1797590460.076211,
    "to": 1797590520.2436721,
    "compliant": true,
    "duration": 60.16746115684509
  },
  {
    "index": 5734,
    "from": 1797589740.2677505,
    "to": 1797590460.076211,
    "compliant": true,
    "duration": 719.8084604740143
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

