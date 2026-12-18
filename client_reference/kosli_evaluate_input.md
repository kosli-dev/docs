---
title: "kosli evaluate input"
tag: "DEPRECATED"
description: "Evaluate a local JSON input against a Rego policy."
---

import CliDeprecatedNotice from "/snippets/cli-deprecated-notice.mdx";

<CliDeprecatedNotice />

use 'opa eval' directly instead

## Synopsis

```shell
kosli evaluate input [flags]
```

Evaluate a local JSON input against a Rego policy.
Read JSON from a file or stdin and evaluate it against a Rego policy.
The input file should contain the raw JSON object your policy expects —
not the wrapper produced by `--show-input`. Use `jq '.input'` to extract
the policy input from a `--show-input --output json` capture.

The policy must use `package policy` and define an `allow` rule.
An optional `violations` rule (a set of strings) can provide human-readable denial reasons.
Use `--output-rule` to add other rules of the policy, like a report, to the JSON output.

By default a deny exits with code 1. Pass `--no-assert` to print the verdict
and exit 0 even on deny, when this command is feeding another tool as a
policy decision point.

When `--input-file` is omitted, JSON is read from stdin.

Use `--params` to pass configuration data to the policy as `data.params`.
This accepts inline JSON or a file reference (`@file.json`).

A policy evaluated on this machine cannot reach the network or inspect the machine:
`http.send`, `net.lookup_ip_addr` and `opa.runtime` are refused, and
`json.match_schema` does not fetch a schema from another host.

A `--policy` file in a git repository, or else below the directory the
command runs in, is refused when a link along it leads outside that repository
or directory: give the path the link leads to instead.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--assert` | bool | [optional] Exit with a non-zero status when the policy denies. This is the current default; pass `--assert` to lock it in across future releases. |
| `-h`, `--help` | bool | help for input |
| `-i`, `--input-file` | string | [optional] Path to a JSON input file. Reads from stdin if omitted. |
| `--no-assert` | bool | [optional] Print the result and always exit 0, even when the policy denies. Use when this command feeds another tool as a policy decision point. |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `--output-rule` | strings | [optional] [experimental] Name of a policy rule to add to the JSON output, next to allow and violations. Can be repeated, or given as a comma-separated list. Subject to change. |
| `--params` | string | [optional] Policy parameters as inline JSON or @file.json. Available in policies as data.params. |
| `-p`, `--policy` | string | Path or http(s):// URL of a Rego policy to evaluate against the input. |
| `--show-input` | bool | [optional] Include the policy input data in the output. |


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

With `--output json`, this command prints JSON that the CLI builds itself. The shape follows the CLI version, not the server's API spec.

## Live Examples in different CI systems

<Tabs>
	<Tab title="GitHub">
	[View an example](https://github.com/cyber-dojo/snyk-scanning/blob/6b412910e1dac114dc27cefa4deaabf762ad7438/tests/test_rego_rules.sh#L392) of the `kosli evaluate input` command in GitHub.


	</Tab>
</Tabs>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="capture trail data for local policy iteration">
```shell
kosli evaluate trail TRAIL --flow FLOW 
	--policy allow-all.rego 
	--show-input --output json | jq '.input' > trail-data.json

```
</Accordion>
<Accordion title="then iterate on your policy locally">
```shell
kosli evaluate input 
	--input-file trail-data.json 
	--policy policy.rego

```
</Accordion>
<Accordion title="evaluate and show the data passed to the policy">
```shell
kosli evaluate input 
	--input-file trail-data.json 
	--policy policy.rego 
	--show-input 
	--output json

```
</Accordion>
<Accordion title="read input from stdin">
```shell
cat trail-data.json | kosli evaluate input 
	--policy policy.rego

```
</Accordion>
<Accordion title="evaluate with policy parameters (inline JSON)">
```shell
kosli evaluate input 
	--input-file trail-data.json 
	--policy policy.rego 
	--params '{"threshold": 3}'

```
</Accordion>
<Accordion title="evaluate with policy parameters from a file">
```shell
kosli evaluate input 
	--input-file trail-data.json 
	--policy policy.rego 
	--params @params.json

```
</Accordion>
<Accordion title="evaluate using a policy fetched from a remote URL">
```shell
kosli evaluate input 
	--input-file trail-data.json 
	--policy https://policies.example.com/policy.rego

```
</Accordion>
<Accordion title="evaluate as a decision point (print verdict, never fail the step)">
```shell
kosli evaluate input 
	--input-file trail-data.json 
	--policy policy.rego 
	--no-assert

```
</Accordion>
<Accordion title="add the policy's report rule to the JSON output">
```shell
kosli evaluate input 
	--input-file trail-data.json 
	--policy policy.rego 
	--output-rule report 
	--output json
```
</Accordion>
</AccordionGroup>

