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
    "index": 5686,
    "from": 1796732760.2800906,
    "to": 0.0,
    "compliant": true,
    "duration": 88927.22885322571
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
  },
  {
    "index": 5679,
    "from": 1796549400.1764727,
    "to": 1796549460.183644,
    "compliant": true,
    "duration": 60.007171392440796
  },
  {
    "index": 5678,
    "from": 1796464200.315192,
    "to": 1796549400.1764727,
    "compliant": true,
    "duration": 85199.8612806797
  },
  {
    "index": 5677,
    "from": 1796464080.204167,
    "to": 1796464200.315192,
    "compliant": true,
    "duration": 120.11102509498596
  },
  {
    "index": 5676,
    "from": 1796464020.179117,
    "to": 1796464080.204167,
    "compliant": true,
    "duration": 60.025049924850464
  },
  {
    "index": 5675,
    "from": 1796351820.176457,
    "to": 1796464020.179117,
    "compliant": true,
    "duration": 112200.00266003609
  },
  {
    "index": 5674,
    "from": 1796351760.3364289,
    "to": 1796351820.176457,
    "compliant": true,
    "duration": 59.840028047561646
  },
  {
    "index": 5673,
    "from": 1796351700.1313171,
    "to": 1796351760.3364289,
    "compliant": true,
    "duration": 60.20511174201965
  },
  {
    "index": 5672,
    "from": 1796351639.9892914,
    "to": 1796351700.1313171,
    "compliant": true,
    "duration": 60.14202570915222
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

