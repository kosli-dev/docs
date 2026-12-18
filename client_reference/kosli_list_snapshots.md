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
    "index": 5737,
    "from": 1797590580.1843028,
    "to": 0.0,
    "compliant": true,
    "duration": 28342.336844444275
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
  },
  {
    "index": 5733,
    "from": 1797589680.3059862,
    "to": 1797589740.2677505,
    "compliant": true,
    "duration": 59.961764335632324
  },
  {
    "index": 5732,
    "from": 1797577860.3566816,
    "to": 1797589680.3059862,
    "compliant": true,
    "duration": 11819.949304580688
  },
  {
    "index": 5731,
    "from": 1797577800.289202,
    "to": 1797577860.3566816,
    "compliant": false,
    "duration": 60.067479610443115
  },
  {
    "index": 5730,
    "from": 1797520140.114386,
    "to": 1797577800.289202,
    "compliant": true,
    "duration": 57660.17481589317
  },
  {
    "index": 5729,
    "from": 1797520020.261597,
    "to": 1797520140.114386,
    "compliant": true,
    "duration": 119.85278916358948
  },
  {
    "index": 5728,
    "from": 1797519960.2817802,
    "to": 1797520020.261597,
    "compliant": true,
    "duration": 59.97981667518616
  },
  {
    "index": 5727,
    "from": 1797519900.3876963,
    "to": 1797519960.2817802,
    "compliant": true,
    "duration": 59.894083976745605
  },
  {
    "index": 5726,
    "from": 1797519840.404364,
    "to": 1797519900.3876963,
    "compliant": true,
    "duration": 59.98333215713501
  },
  {
    "index": 5725,
    "from": 1797519780.216649,
    "to": 1797519840.404364,
    "compliant": true,
    "duration": 60.18771505355835
  },
  {
    "index": 5724,
    "from": 1797519660.236295,
    "to": 1797519780.216649,
    "compliant": true,
    "duration": 119.98035407066345
  },
  {
    "index": 5723,
    "from": 1797519600.3147242,
    "to": 1797519660.236295,
    "compliant": true,
    "duration": 59.921570777893066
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

