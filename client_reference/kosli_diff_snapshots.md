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
    "snapshot_id": "aws-beta#9097",
    "artifacts": [
      {
        "fingerprint": "140a466153cd395d5ad63d866bb2e7c96f7adfd7e9e485fdb14f402c54743c26",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:6a221cf@sha256:140a466153cd395d5ad63d866bb2e7c96f7adfd7e9e485fdb14f402c54743c26",
        "most_recent_timestamp": 1797335172,
        "flow": "spooler-ci",
        "commit_url": "https://github.com/cyber-dojo/spooler/commit/6a221cf1644caf5d7001a66a12a69e8178708ab3",
        "instance_count": 1
      },
      {
        "fingerprint": "1f023596fd8dc8005c8df00c65c6ba2f057e33d66ab424a5fe24e9fe76c82f8f",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:33916bf@sha256:1f023596fd8dc8005c8df00c65c6ba2f057e33d66ab424a5fe24e9fe76c82f8f",
        "most_recent_timestamp": 1797334504,
        "flow": "nginx-ci",
        "commit_url": "https://github.com/cyber-dojo/nginx/commit/33916bfb5b6bb467a8097b964b7d138bf2b18475",
        "instance_count": 1
      },
      {
        "fingerprint": "24276578941244283f42377f160bda02a262a849bbbae597b1e773fcd36ab66a",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:ce0d572@sha256:24276578941244283f42377f160bda02a262a849bbbae597b1e773fcd36ab66a",
        "most_recent_timestamp": 1797335825,
        "flow": "dashboard-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/ce0d5720b25879288a011476c271932acc014378",
        "instance_count": 1
      },
      {
        "fingerprint": "26a875f96f78be08d5d9be7c5e7cd3657cab2aa2eb145aee66be3a6af0670b75",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce0d572@sha256:26a875f96f78be08d5d9be7c5e7cd3657cab2aa2eb145aee66be3a6af0670b75",
        "most_recent_timestamp": 1797335848,
        "flow": "web-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/ce0d5720b25879288a011476c271932acc014378",
        "instance_count": 3
      },
      {
        "fingerprint": "368e3e4b5d9285a31005288acf56346c49cc531febfd56d73d533157b784ef26",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:0872ad1@sha256:368e3e4b5d9285a31005288acf56346c49cc531febfd56d73d533157b784ef26",
        "most_recent_timestamp": 1797335153,
        "flow": "saver-ci",
        "commit_url": "https://github.com/cyber-dojo/saver/commit/0872ad1c48858ca001c6e4d1d59de958efbb447b",
        "instance_count": 1
      },
      {
        "fingerprint": "65073838923a0a880420fb8cf0cd62b1c4f89dac319f5dd5902b5f94d132b58e",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:d8c56cd@sha256:65073838923a0a880420fb8cf0cd62b1c4f89dac319f5dd5902b5f94d132b58e",
        "most_recent_timestamp": 1797331715,
        "flow": "differ-ci",
        "commit_url": "https://github.com/cyber-dojo/differ/commit/d8c56cd0e8d9d45fe4e26ff26daaafe1c12f1082",
        "instance_count": 1
      },
      {
        "fingerprint": "8331c7917e2b663ae5449214f2ac49c2e42ee5dde6d1c58a91dd0734ecac6a43",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce0d572@sha256:8331c7917e2b663ae5449214f2ac49c2e42ee5dde6d1c58a91dd0734ecac6a43",
        "most_recent_timestamp": 1797335888,
        "flow": "creator-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/ce0d5720b25879288a011476c271932acc014378",
        "instance_count": 1
      },
      {
        "fingerprint": "962fc51f328b2087d9cd0a4abef7e46a5b0c2129103752a84985867b7aa08b02",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:bdb823a@sha256:962fc51f328b2087d9cd0a4abef7e46a5b0c2129103752a84985867b7aa08b02",
        "most_recent_timestamp": 1797336889,
        "flow": "runner-ci",
        "commit_url": "https://github.com/cyber-dojo/runner/commit/bdb823a53e7f497e7cc91fa8e200e10881eb5500",
        "instance_count": 3
      },
      {
        "fingerprint": "c9bc832c56a8da96ac438bf366088adb78dec176b2e3530d7904b0803e5f7847",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:9245e7f@sha256:c9bc832c56a8da96ac438bf366088adb78dec176b2e3530d7904b0803e5f7847",
        "most_recent_timestamp": 1797331608,
        "flow": "languages-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/9245e7f05d8d9dc6134567a45336593d842053c0",
        "instance_count": 1
      },
      {
        "fingerprint": "def24237c44396fe36df9fdbc3267126dbb28a695a050c4d3f32c2970fec0a85",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:6fd7ae5@sha256:def24237c44396fe36df9fdbc3267126dbb28a695a050c4d3f32c2970fec0a85",
        "most_recent_timestamp": 1797331321,
        "flow": "exercises-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/6fd7ae55a2cb9a5f613881cf0b99c06ab04d90f7",
        "instance_count": 1
      },
      {
        "fingerprint": "fa7b0a9ba3c4bfcf6cfeee4da8e9506125a1b399a56e2ee1c56d5a20a2d1dc2f",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:546af9b@sha256:fa7b0a9ba3c4bfcf6cfeee4da8e9506125a1b399a56e2ee1c56d5a20a2d1dc2f",
        "most_recent_timestamp": 1797330765,
        "flow": "custom-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/546af9b03a537dc3e5929eb92e7e0988445fb5e8",
        "instance_count": 1
      }
    ]
  },
  "snappish2": {
    "snapshot_id": "aws-prod#5712",
    "artifacts": [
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
        "fingerprint": "337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:b7df57e@sha256:337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
        "most_recent_timestamp": 1797263848,
        "flow": "creator-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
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
        "fingerprint": "872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:b7df57e@sha256:872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
        "most_recent_timestamp": 1797263867,
        "flow": "web-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "instance_count": 3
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
        "fingerprint": "e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:b7df57e@sha256:e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
        "most_recent_timestamp": 1797263856,
        "flow": "dashboard-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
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
  },
  "changed": {
    "artifacts": []
  },
  "not-changed": {
    "artifacts": []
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

