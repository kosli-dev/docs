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
    "index": 5790,
    "from": 1798619939.5556448,
    "to": 0.0,
    "compliant": true,
    "duration": 19553.978173971176
  },
  {
    "index": 5789,
    "from": 1798619879.871289,
    "to": 1798619939.5556448,
    "compliant": true,
    "duration": 59.68435573577881
  },
  {
    "index": 5788,
    "from": 1798619639.6932905,
    "to": 1798619879.871289,
    "compliant": true,
    "duration": 240.17799854278564
  },
  {
    "index": 5787,
    "from": 1798619579.6160831,
    "to": 1798619639.6932905,
    "compliant": true,
    "duration": 60.07720732688904
  },
  {
    "index": 5786,
    "from": 1798534320.1165617,
    "to": 1798619579.6160831,
    "compliant": true,
    "duration": 85259.49952149391
  },
  {
    "index": 5785,
    "from": 1798534260.1847074,
    "to": 1798534320.1165617,
    "compliant": true,
    "duration": 59.931854248046875
  },
  {
    "index": 5784,
    "from": 1798447980.1203697,
    "to": 1798534260.1847074,
    "compliant": true,
    "duration": 86280.06433773041
  },
  {
    "index": 5783,
    "from": 1798447920.311321,
    "to": 1798447980.1203697,
    "compliant": true,
    "duration": 59.809048652648926
  },
  {
    "index": 5782,
    "from": 1798447800.076371,
    "to": 1798447920.311321,
    "compliant": true,
    "duration": 120.2349500656128
  },
  {
    "index": 5781,
    "from": 1798447740.120735,
    "to": 1798447800.076371,
    "compliant": true,
    "duration": 59.9556360244751
  },
  {
    "index": 5780,
    "from": 1798357740.2266002,
    "to": 1798447740.120735,
    "compliant": true,
    "duration": 89999.8941347599
  },
  {
    "index": 5779,
    "from": 1798357680.2756464,
    "to": 1798357740.2266002,
    "compliant": true,
    "duration": 59.95095372200012
  },
  {
    "index": 5778,
    "from": 1798357620.1469133,
    "to": 1798357680.2756464,
    "compliant": true,
    "duration": 60.12873315811157
  },
  {
    "index": 5777,
    "from": 1798357560.2308898,
    "to": 1798357620.1469133,
    "compliant": true,
    "duration": 59.91602349281311
  },
  {
    "index": 5776,
    "from": 1798271460.13275,
    "to": 1798357560.2308898,
    "compliant": true,
    "duration": 86100.09813976288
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

