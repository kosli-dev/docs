---
title: "kosli evaluate trail"
tag: "DEPRECATED"
description: "Evaluate a trail against a policy."
---

import CliDeprecatedNotice from "/snippets/cli-deprecated-notice.mdx";

<CliDeprecatedNotice />

use 'kosli evaluate policy --context trail=FLOW-NAME/TRAIL-NAME' instead, which evaluates the policy in Kosli

## Synopsis

```shell
kosli evaluate trail TRAIL-NAME [flags]
```

Evaluate a trail against a policy.
Fetch a single trail from Kosli and evaluate it against a Rego policy.
The trail data is passed to the policy as `input.trail`.

Use `--attestations` to enrich the input with detailed attestation data
(e.g. pull request approvers, scan results). Use `--show-input` to inspect the
full data structure available to the policy. Use `--output json` for structured output,
and `--output-rule` to add other rules of the policy, like a report, to it.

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
| `--attestations` | strings | [optional] Limit which attestations are included. Plain name for trail-level, dot-qualified (artifact.name) for artifact-level. |
| `-f`, `--flow` | string | The Kosli flow name. |
| `-h`, `--help` | bool | help for trail |
| `--no-assert` | bool | [optional] Print the result and always exit 0, even when the policy denies. Use when this command feeds another tool as a policy decision point. |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `--output-rule` | strings | [optional] [experimental] Name of a policy rule to add to the JSON output, next to allow and violations. Can be repeated, or given as a comma-separated list. Subject to change. |
| `--params` | string | [optional] Policy parameters as inline JSON or @file.json. Available in policies as data.params. |
| `-p`, `--policy` | string | Path or http(s):// URL of a Rego policy to evaluate against the trail. |
| `--server-side` | bool | [optional] Evaluate the policy on the Kosli server rather than on this machine. Cannot be combined with `--attestations`, `--show-input` or `--output-rule`. |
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
	[View an example](https://github.com/cyber-dojo/snyk-scanning/blob/9cc4c900ed581834931a9596a49b5033b7ffa12f/.github/workflows/artifact_snyk_test.yml#L325) of the `kosli evaluate trail` command in GitHub.


	</Tab>
</Tabs>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="evaluate a trail against a policy">
```shell
kosli evaluate trail yourTrailName 
	--policy yourPolicyFile.rego 

```
</Accordion>
<Accordion title="evaluate a trail with attestation enrichment">
```shell
kosli evaluate trail yourTrailName 
	--policy yourPolicyFile.rego 
	--attestations pull-request 

```
</Accordion>
<Accordion title="evaluate a trail and show the policy input data">
```shell
kosli evaluate trail yourTrailName 
	--policy yourPolicyFile.rego 
	--show-input 
	--output json 

```
</Accordion>
<Accordion title="evaluate a trail with policy parameters (inline JSON)">
```shell
kosli evaluate trail yourTrailName 
	--policy yourPolicyFile.rego 
	--params '{"min_approvers": 2}' 

```
</Accordion>
<Accordion title="evaluate a trail with policy parameters from a file">
```shell
kosli evaluate trail yourTrailName 
	--policy yourPolicyFile.rego 
	--params @params.json 

```
</Accordion>
<Accordion title="evaluate a trail using a policy fetched from a remote URL">
```shell
kosli evaluate trail yourTrailName 
	--policy https://policies.example.com/trail.rego 

```
</Accordion>
<Accordion title="evaluate a trail as a decision point (print verdict, never fail the step)">
```shell
kosli evaluate trail yourTrailName 
	--policy yourPolicyFile.rego 
	--no-assert 

```
</Accordion>
<Accordion title="add the policy's report rule to the JSON output">
```shell
kosli evaluate trail yourTrailName 
	--policy yourPolicyFile.rego 
	--output-rule report 
	--output json 
```
</Accordion>
</AccordionGroup>

