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
    "index": 5694,
    "from": 1797009060.2845483,
    "to": 0.0,
    "compliant": true,
    "duration": 908.7633373737335
  },
  {
    "index": 5693,
    "from": 1797008940.3490005,
    "to": 1797009060.2845483,
    "compliant": true,
    "duration": 119.93554782867432
  },
  {
    "index": 5692,
    "from": 1797008880.1989698,
    "to": 1797008940.3490005,
    "compliant": true,
    "duration": 60.15003061294556
  },
  {
    "index": 5691,
    "from": 1796918700.3753262,
    "to": 1797008880.1989698,
    "compliant": true,
    "duration": 90179.82364368439
  },
  {
    "index": 5690,
    "from": 1796918640.1362011,
    "to": 1796918700.3753262,
    "compliant": true,
    "duration": 60.23912501335144
  },
  {
    "index": 5689,
    "from": 1796823600.220227,
    "to": 1796918640.1362011,
    "compliant": true,
    "duration": 95039.91597414017
  },
  {
    "index": 5688,
    "from": 1796823480.3042524,
    "to": 1796823600.220227,
    "compliant": true,
    "duration": 119.9159746170044
  },
  {
    "index": 5687,
    "from": 1796823420.2316096,
    "to": 1796823480.3042524,
    "compliant": true,
    "duration": 60.07264280319214
  },
  {
    "index": 5686,
    "from": 1796732760.2800906,
    "to": 1796823420.2316096,
    "compliant": true,
    "duration": 90659.95151901245
  },
  {
    "index": 5685,
    "from": 1796732700.2833529,
    "to": 1796732760.2800906,
    "compliant": true,
    "duration": 59.99673771858215
  },
  {
    "index": 5684,
    "from": 1796639760.1874588,
    "to": 1796732700.2833529,
    "compliant": true,
    "duration": 92940.09589409828
  },
  {
    "index": 5683,
    "from": 1796639642.9449525,
    "to": 1796639760.1874588,
    "compliant": true,
    "duration": 117.24250626564026
  },
  {
    "index": 5682,
    "from": 1796639580.6263714,
    "to": 1796639642.9449525,
    "compliant": true,
    "duration": 62.318581104278564
  },
  {
    "index": 5681,
    "from": 1796549520.3215058,
    "to": 1796639580.6263714,
    "compliant": true,
    "duration": 90060.30486559868
  },
  {
    "index": 5680,
    "from": 1796549460.183644,
    "to": 1796549520.3215058,
    "compliant": true,
    "duration": 60.13786172866821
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

