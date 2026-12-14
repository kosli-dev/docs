---
title: "kosli diff snapshots"
description: "Diff environment snapshots.  "
---

## Synopsis

```shell
kosli diff snapshots SNAPPISH_1 SNAPPISH_2 [flags]
```

Diff environment snapshots.  
Specify SNAPPISH_1 and SNAPPISH_2 by:
- environmentName
    - the latest snapshot for environmentName, at the time of the request
    - e.g., **prod**
- environmentName#N
    - the Nth snapshot, counting from 1
    - e.g., **prod#42**
- environmentName~N
    - the Nth snapshot behind the latest, at the time of the request
    - e.g., **prod~5**
- environmentName@\{YYYY-MM-DDTHH:MM:SS\}
    - the snapshot at specific moment in time in UTC
    - e.g., **prod@\{2023-10-02T12:00:00\}**
- environmentName@\{N.`hours|days|weeks|months`.ago\}
    - the snapshot at a time relative to the time of the request
    - e.g., **prod@\{2.hours.ago\}**


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for snapshots |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `-u`, `--show-unchanged` | bool | [defaulted] Show the unchanged artifacts present in both snapshots within the diff output. |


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

With `--output json`, this command prints the response of the [Get environment diff](/api-reference/envdiff/get-environment-diff) API operation as the server returned it. The shape follows the server's published API spec, not the CLI version.

## Live Example

To view a live example of 'kosli diff snapshots' you can run the command below (for the [cyber-dojo](https://app.kosli.com/cyber-dojo) demo organization).

```shell
export KOSLI_ORG=cyber-dojo
# The API token below is read-only
export KOSLI_API_TOKEN=Pj_XT2deaVA6V1qrTlthuaWsmjVt4eaHQwqnwqjRO3A
kosli diff snapshots aws-beta aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
{
  "snappish1": {
    "snapshot_id": "aws-beta#9073",
    "artifacts": []
  },
  "snappish2": {
    "snapshot_id": "aws-prod#5707",
    "artifacts": []
  },
  "changed": {
    "artifacts": []
  },
  "not-changed": {
    "artifacts": [
      {
        "fingerprint": "14b1f5910b9b9ae38f7b28f5807d22b9c1276814952dc47eba20b238f0ac41db",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:64a990a@sha256:14b1f5910b9b9ae38f7b28f5807d22b9c1276814952dc47eba20b238f0ac41db",
        "most_recent_timestamp": 1797259661,
        "flow": "web-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/64a990a32de2ec7579d264d2852c1009018446a6",
        "instance_count": 3
      },
      {
        "fingerprint": "1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:0479b92@sha256:1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
        "most_recent_timestamp": 1797259648,
        "flow": "spooler-ci",
        "commit_url": "https://github.com/cyber-dojo/spooler/commit/0479b92f46d820e77af85022e65b2706c435f260",
        "instance_count": 1
      },
      {
        "fingerprint": "235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:7eefad9@sha256:235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
        "most_recent_timestamp": 1797259653,
        "flow": "languages-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/7eefad966f64b790f60299db8dde290a71db0855",
        "instance_count": 1
      },
      {
        "fingerprint": "5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:764a8d1@sha256:5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
        "most_recent_timestamp": 1797259887,
        "flow": "runner-ci",
        "commit_url": "https://github.com/cyber-dojo/runner/commit/764a8d1ae459ed46260eb17321b6a10fdf65aa61",
        "instance_count": 3
      },
      {
        "fingerprint": "5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:789cbca@sha256:5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
        "most_recent_timestamp": 1797259878,
        "flow": "custom-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/789cbca4406774bf3ea41ecc7b364c8769ebd381",
        "instance_count": 1
      },
      {
        "fingerprint": "607215afda62d3015ce2a4b53c9fd0b5408eb11b2e6e81962f2d2b4ae20c1f97",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2b1ae19@sha256:607215afda62d3015ce2a4b53c9fd0b5408eb11b2e6e81962f2d2b4ae20c1f97",
        "most_recent_timestamp": 1797259886,
        "flow": "dashboard-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "instance_count": 1
      },
      {
        "fingerprint": "912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2b1ae19@sha256:912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
        "most_recent_timestamp": 1797260097,
        "flow": "creator-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "instance_count": 1
      },
      {
        "fingerprint": "a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5dc7497@sha256:a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
        "most_recent_timestamp": 1797260114,
        "flow": "exercises-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/5dc749783cc9007842d097dd8951bce7c3f2d387",
        "instance_count": 1
      },
      {
        "fingerprint": "c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:cd34830@sha256:c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
        "most_recent_timestamp": 1797260132,
        "flow": "differ-ci",
        "commit_url": "https://github.com/cyber-dojo/differ/commit/cd348305ef018f74c515bb3e96e5249ba7f446e2",
        "instance_count": 1
      },
      {
        "fingerprint": "ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:c637efb@sha256:ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
        "most_recent_timestamp": 1797260200,
        "flow": "saver-ci",
        "commit_url": "https://github.com/cyber-dojo/saver/commit/c637efbc482cbf6cdb8b43da636f3fe614122021",
        "instance_count": 1
      },
      {
        "fingerprint": "efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:0355c4e@sha256:efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
        "most_recent_timestamp": 1797260211,
        "flow": "nginx-ci",
        "commit_url": "https://github.com/cyber-dojo/nginx/commit/0355c4ef3b176d892eb610feadfcf25ca4012ac1",
        "instance_count": 1
      }
    ]
  }
}
```

</div>
</Accordion>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="compare the third latest snapshot in an environment to the latest">
```shell
kosli diff snapshots envName~3 envName 

```
</Accordion>
<Accordion title="compare snapshots of two different environments of the same type">
```shell
kosli diff snapshots envName1 envName2 

```
</Accordion>
<Accordion title="show the not-changed artifacts in both snapshots">
```shell
kosli diff snapshots envName1 envName2 
	--show-unchanged 

```
</Accordion>
<Accordion title="compare the snapshot from 2 weeks ago in an environment to the latest">
```shell
kosli diff snapshots envName@{2.weeks.ago} envName 
```
</Accordion>
</AccordionGroup>

