---
title: "kosli log environment"
description: "List environment events."
---

## Synopsis

```shell
kosli log environment ENV_NAME [flags]
```

List environment events.
The results are paginated and ordered from latest to oldest.
By default, the page limit is 15 events per page.

You can optionally specify an INTERVAL between two snapshot expressions with [expression]..[expression].

Expressions can be:
* ~N   N'th behind the latest snapshot
* N    snapshot number N
* NOW  the latest snapshot

Either expression can be omitted to default to NOW.

You can also filter events by range using --start/--end (snapshot index or time expression such as "NOW" or "1hour") or --start-ts/--end-ts (Unix timestamps).


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--end` | string | [optional] The end of the events range. Can be a snapshot index (integer) or a time expression (e.g. NOW, 1hour). |
| `--end-ts` | float | [optional] The end of the events range as a Unix timestamp in seconds (integer or float). |
| `-h`, `--help` | bool | help for environment |
| `-i`, `--interval` | string | [optional] Expression to define specified snapshots range. |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `--page` | int | [defaulted] The page number of a response. (default 1) |
| `-n`, `--page-limit` | int | [defaulted] The number of elements per page. (default 15) |
| `--repo` | strings | [optional] The name of a git repo as it is registered in Kosli. e.g kosli-dev/cli |
| `--reverse` | bool | [optional] Reverse the order of output list. |
| `--start` | string | [optional] The start of the events range. Can be a snapshot index (integer) or a time expression (e.g. NOW, 1hour). |
| `--start-ts` | float | [optional] The start of the events range as a Unix timestamp in seconds (integer or float). |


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

With `--output json`, this command prints the response of the [List environment events](/api-reference/environments/list-environment-events) API operation as the server returned it. The shape follows the server's published API spec, not the CLI version.

## Live Example

To view a live example of 'kosli log environment' you can run the command below (for the [cyber-dojo](https://app.kosli.com/cyber-dojo) demo organization).

```shell
export KOSLI_ORG=cyber-dojo
# The API token below is read-only
export KOSLI_API_TOKEN=Pj_XT2deaVA6V1qrTlthuaWsmjVt4eaHQwqnwqjRO3A
kosli log environment aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
[
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5712,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:0479b92@sha256:1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
    "sha256": "1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
    "description": "1 instance changed",
    "reported_at": 1797265320.2122965,
    "pipeline": "spooler-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "spooler-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "changed",
    "code_diff": "https://github.com/cyber-dojo/spooler/compare/fd8d7f25ea6a1170afe7545f632ff8863bdb0690...0479b92f46d820e77af85022e65b2706c435f260",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/spooler-ci/fingerprint/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
        "html": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1?artifact_id=35a6973f-8237-4a1f-93ec-e5c70999"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5712",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5712"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5712,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:b7df57e@sha256:337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
    "sha256": "337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
    "description": "1 instance changed",
    "reported_at": 1797265320.2122965,
    "pipeline": "creator-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "creator-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2b1ae19dd21f42e8c725021e4be3130cfe328a8f...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d?artifact_id=11969900-2a94-47d9-ac57-cc0afbdc"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5712",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5712"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:0479b92@sha256:1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
    "sha256": "1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "spooler-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "spooler-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/spooler/compare/fd8d7f25ea6a1170afe7545f632ff8863bdb0690...0479b92f46d820e77af85022e65b2706c435f260",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/spooler-ci/fingerprint/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
        "html": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1?artifact_id=35a6973f-8237-4a1f-93ec-e5c70999"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:7eefad9@sha256:235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
    "sha256": "235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "languages-start-points-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "languages-start-points-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/c8431462fd30460bd700d24c61be791721e44c70...7eefad966f64b790f60299db8dde290a71db0855",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7?artifact_id=dbba491d-fa94-4140-81d3-092a6084"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:b7df57e@sha256:337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
    "sha256": "337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "creator-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "creator-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2b1ae19dd21f42e8c725021e4be3130cfe328a8f...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d?artifact_id=11969900-2a94-47d9-ac57-cc0afbdc"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:764a8d1@sha256:5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
    "sha256": "5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
    "description": "3 instances changed",
    "reported_at": 1797265260.105989,
    "pipeline": "runner-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "runner-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "became-compliant",
    "code_diff": "https://github.com/cyber-dojo/runner/compare/37c1a581c652d9ef017db662f3c8a4b201b71c09...764a8d1ae459ed46260eb17321b6a10fdf65aa61",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/runner-ci/fingerprint/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
        "html": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c?artifact_id=5e994da7-e1d4-4a40-80c6-52b41623"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:789cbca@sha256:5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
    "sha256": "5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "custom-start-points-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "custom-start-points-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/9efb32ea9284ce621603fd8c38f645c486743fad...789cbca4406774bf3ea41ecc7b364c8769ebd381",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02?artifact_id=1dc4f5e9-d342-4a3e-9723-25012f07"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:b7df57e@sha256:872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
    "sha256": "872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
    "description": "3 instances changed",
    "reported_at": 1797265260.105989,
    "pipeline": "web-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "web-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/web/compare/64a990a32de2ec7579d264d2852c1009018446a6...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f?artifact_id=ff317999-7f5d-4a08-9f3f-995ad5bd"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5dc7497@sha256:a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
    "sha256": "a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "exercises-start-points-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "exercises-start-points-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/exercises-start-points/compare/0f0ac604f10c90ed4a56f14546975fb352ed1c07...5dc749783cc9007842d097dd8951bce7c3f2d387",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/exercises-start-points-ci/fingerprint/a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
        "html": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446?artifact_id=46fd36a8-240c-4654-9d9c-b795d05a"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:cd34830@sha256:c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
    "sha256": "c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "differ-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "differ-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/differ/compare/fef125685db7b8031c7b5b49280bbf9051abd74e...cd348305ef018f74c515bb3e96e5249ba7f446e2",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/differ-ci/fingerprint/c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
        "html": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3?artifact_id=04606af2-e055-493c-a2d1-6a2e0fcf"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:b7df57e@sha256:e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
    "sha256": "e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "dashboard-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "dashboard-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2b1ae19dd21f42e8c725021e4be3130cfe328a8f...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/dashboard-ci/fingerprint/e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
        "html": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218?artifact_id=32a89ef2-77a7-47e7-bd91-cd019676"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:c637efb@sha256:ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
    "sha256": "ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "saver-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "saver-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "became-compliant",
    "code_diff": "https://github.com/cyber-dojo/saver/compare/b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8...c637efbc482cbf6cdb8b43da636f3fe614122021",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/saver-ci/fingerprint/ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
        "html": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024?artifact_id=6d82c5a5-5ce7-4ca7-8c12-52cb68cb"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5711,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:0355c4e@sha256:efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
    "sha256": "efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
    "description": "1 instance changed",
    "reported_at": 1797265260.105989,
    "pipeline": "nginx-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "nginx-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/nginx/compare/fa3bec61816437f32d8f1ee86728de7addec9641...0355c4ef3b176d892eb610feadfcf25ca4012ac1",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/nginx-ci/fingerprint/efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
        "html": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1?artifact_id=89bf46e1-5dc6-4d0b-a01b-522730d1"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5711",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5711"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5710,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:7eefad9@sha256:235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
    "sha256": "235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
    "description": "1 instance changed",
    "reported_at": 1797265200.122925,
    "pipeline": "languages-start-points-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "languages-start-points-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": false,
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/c8431462fd30460bd700d24c61be791721e44c70...7eefad966f64b790f60299db8dde290a71db0855",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7?artifact_id=dbba491d-fa94-4140-81d3-092a6084"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5710",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5710"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5710,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:764a8d1@sha256:5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
    "sha256": "5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
    "description": "3 instances changed",
    "reported_at": 1797265200.122925,
    "pipeline": "runner-ci",
    "deployments": [],
    "flows": [
      {
        "flow_name": "runner-ci",
        "deployments": null
      },
      {
        "flow_name": "production-promotion",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": false,
    "snapshot_compliance": false,
    "type": "became-non-compliant",
    "code_diff": "https://github.com/cyber-dojo/runner/compare/37c1a581c652d9ef017db662f3c8a4b201b71c09...764a8d1ae459ed46260eb17321b6a10fdf65aa61",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/runner-ci/fingerprint/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
        "html": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c?artifact_id=5e994da7-e1d4-4a40-80c6-52b41623"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5710",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5710"
      }
    }
  }
]
```

</div>
</Accordion>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="list the last 15 events for an environment">
```shell
kosli log environment yourEnvironmentName 

```
</Accordion>
<Accordion title="list the last 30 events for an environment">
```shell
kosli log environment yourEnvironmentName 
	--page-limit 30 

```
</Accordion>
<Accordion title="list the last 30 events for an environment (in JSON)">
```shell
kosli log environment yourEnvironmentName 
	--page-limit 30 
	--output json

```
</Accordion>
<Accordion title="list events for an environment filtered by repo">
```shell
kosli log environment yourEnvironmentName 
	--repo yourOrg/yourRepo 

```
</Accordion>
<Accordion title="list events for an environment filtered by multiple repos">
```shell
kosli log environment yourEnvironmentName 
	--repo yourOrg/yourRepo1 
	--repo yourOrg/yourRepo2 

```
</Accordion>
<Accordion title="list events starting from snapshot 5">
```shell
kosli log environment yourEnvironmentName 
	--start 5 

```
</Accordion>
<Accordion title="list events between two time expressions">
```shell
kosli log environment yourEnvironmentName 
	--start 1hour 
	--end NOW 

```
</Accordion>
<Accordion title="list events between two Unix timestamps">
```shell
kosli log environment yourEnvironmentName 
	--start-ts 1700000000 
	--end-ts 1700086400 
```
</Accordion>
</AccordionGroup>

