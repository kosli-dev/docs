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
    "snapshot_index": 5668,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:b3940c2@sha256:48a49b8d15af9f645a487aff64baa2b2b2202dad0a4f057d4ef267aa87f71c5a",
    "sha256": "48a49b8d15af9f645a487aff64baa2b2b2202dad0a4f057d4ef267aa87f71c5a",
    "description": "1 instance stopped running (from 1 to 0)",
    "reported_at": 1796045998.360045,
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
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/saver/compare/787de90aa159f24ec115fd42b3ddfbe44996171f...b3940c267183bbcee441756523576162575f8e01",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/saver-ci/fingerprint/48a49b8d15af9f645a487aff64baa2b2b2202dad0a4f057d4ef267aa87f71c5a",
        "html": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/48a49b8d15af9f645a487aff64baa2b2b2202dad0a4f057d4ef267aa87f71c5a?artifact_id=43b1823b-0ade-4eba-8849-f1b7a0f4"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5668",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5668"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5667,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:b8e67bc@sha256:fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
    "sha256": "fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
    "description": "1 instance started running (from 0 to 1)",
    "reported_at": 1796045938.485056,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "started-compliant",
    "code_diff": "https://github.com/cyber-dojo/saver/compare/b3940c267183bbcee441756523576162575f8e01...b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/saver-ci/fingerprint/fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
        "html": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5?artifact_id=2e3eb6d1-63fe-46e3-88fe-716bf4dd"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5667",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5667"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5666,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:1a1b031@sha256:0b8d1d9b46fdd826adc06566da4443bbb41bb1f8912a83e459d21b0d1ff33412",
    "sha256": "0b8d1d9b46fdd826adc06566da4443bbb41bb1f8912a83e459d21b0d1ff33412",
    "description": "1 instance stopped running (from 1 to 0)",
    "reported_at": 1796045878.468558,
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
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/bd40ecfc45d8682a287d9200389b0a45b4d10e73...1a1b031d793c474599506ec12faac073df5b6647",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/0b8d1d9b46fdd826adc06566da4443bbb41bb1f8912a83e459d21b0d1ff33412",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/0b8d1d9b46fdd826adc06566da4443bbb41bb1f8912a83e459d21b0d1ff33412?artifact_id=048a5579-4e40-45e2-8465-a2e72e55"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5666",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5666"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5665,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:c843146@sha256:f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
    "sha256": "f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
    "description": "1 instance started running (from 0 to 1)",
    "reported_at": 1796045818.48968,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "started-compliant",
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/1a1b031d793c474599506ec12faac073df5b6647...c8431462fd30460bd700d24c61be791721e44c70",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca?artifact_id=7802ed23-091b-46dc-8e74-bd4e3999"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5665",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5665"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5664,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:c15feb2@sha256:1ec1b2b1fa44d268eeba008cf68d06a7d82eb5938140bf6611c929241703cdd7",
    "sha256": "1ec1b2b1fa44d268eeba008cf68d06a7d82eb5938140bf6611c929241703cdd7",
    "description": "1 instance stopped running (from 1 to 0)",
    "reported_at": 1796045758.5258389,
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
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/spooler/compare/56e2a91cdc7ffcfaef89e77e8031cea2e44dc213...c15feb2710922b82ec50d2cf131da532e09e7dc9",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/spooler-ci/fingerprint/1ec1b2b1fa44d268eeba008cf68d06a7d82eb5938140bf6611c929241703cdd7",
        "html": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/1ec1b2b1fa44d268eeba008cf68d06a7d82eb5938140bf6611c929241703cdd7?artifact_id=4dc14438-0e15-40e3-bd64-5754a198"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5664",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5664"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5664,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:a0ffbb8@sha256:4984d39ca8dcf8dd09fb336a32bc0e9e587bf495aca7266b2effa37b69e32e57",
    "sha256": "4984d39ca8dcf8dd09fb336a32bc0e9e587bf495aca7266b2effa37b69e32e57",
    "description": "2 instances stopped running (from 2 to 0)",
    "reported_at": 1796045758.5258389,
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
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/runner/compare/799f82f087a0029f9b4c3a9d85db930752190e09...a0ffbb8fbf36be8100c9aa11a00cadfe9231c81d",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/runner-ci/fingerprint/4984d39ca8dcf8dd09fb336a32bc0e9e587bf495aca7266b2effa37b69e32e57",
        "html": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/4984d39ca8dcf8dd09fb336a32bc0e9e587bf495aca7266b2effa37b69e32e57?artifact_id=462ca1fd-0679-480b-a21d-3d199429"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5664",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5664"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5663,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fd8d7f2@sha256:f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
    "sha256": "f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
    "description": "1 instance started running (from 0 to 1)",
    "reported_at": 1796045698.5764854,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "started-compliant",
    "code_diff": "https://github.com/cyber-dojo/spooler/compare/c15feb2710922b82ec50d2cf131da532e09e7dc9...fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/spooler-ci/fingerprint/f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
        "html": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271?artifact_id=2e615f41-ee3c-467a-8327-bbf51509"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5663",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5663"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5663,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:37c1a58@sha256:a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
    "sha256": "a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
    "description": "3 instances started running (from 0 to 3)",
    "reported_at": 1796045698.5764854,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "started-compliant",
    "code_diff": "https://github.com/cyber-dojo/runner/compare/a0ffbb8fbf36be8100c9aa11a00cadfe9231c81d...37c1a581c652d9ef017db662f3c8a4b201b71c09",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/runner-ci/fingerprint/a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
        "html": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39?artifact_id=e86402dc-287f-4e6b-951f-32dd8219"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5663",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5663"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5662,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:f1e01c2@sha256:a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
    "sha256": "a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
    "description": "1 instance started running (from 0 to 1)",
    "reported_at": 1796045638.4697764,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "started-compliant",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2bf36429ac734ade22e72033fa3d663080b53b82...f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/dashboard-ci/fingerprint/a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
        "html": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb?artifact_id=a33b5676-9f42-4652-b20c-d65b31a8"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5662",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5662"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5662,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2bf3642@sha256:82183707e4f953b1cc3db650f5effb79dc755ec024e84feb59dcb4ac9195fe3c",
    "sha256": "82183707e4f953b1cc3db650f5effb79dc755ec024e84feb59dcb4ac9195fe3c",
    "description": "1 instance stopped running (from 1 to 0)",
    "reported_at": 1796045638.4697764,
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
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/web/compare/049c9e06227ba3262b91b585ae6594c1d0f79666...2bf36429ac734ade22e72033fa3d663080b53b82",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/dashboard-ci/fingerprint/82183707e4f953b1cc3db650f5effb79dc755ec024e84feb59dcb4ac9195fe3c",
        "html": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/82183707e4f953b1cc3db650f5effb79dc755ec024e84feb59dcb4ac9195fe3c?artifact_id=a56a9821-03d8-46d8-a58d-c0f189c9"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5662",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5662"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5661,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:bcb5902@sha256:97119d390de442ea20818f83d061bd7e137a8d4cedcbf98b94b1bc5d4810a59f",
    "sha256": "97119d390de442ea20818f83d061bd7e137a8d4cedcbf98b94b1bc5d4810a59f",
    "description": "3 instances stopped running (from 3 to 0)",
    "reported_at": 1796045518.543297,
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
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/web/compare/049c9e06227ba3262b91b585ae6594c1d0f79666...bcb5902178a74126ae2593f6c3189cacb9d049fb",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/97119d390de442ea20818f83d061bd7e137a8d4cedcbf98b94b1bc5d4810a59f",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/97119d390de442ea20818f83d061bd7e137a8d4cedcbf98b94b1bc5d4810a59f?artifact_id=66d77503-6993-4ecd-8da5-edab1814"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5661",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5661"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5661,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:aad1254@sha256:aeaf9f6ae23e6b8cc7534d7efbef0e79cdec5e4b2fb27576dabd24cd746a7e97",
    "sha256": "aeaf9f6ae23e6b8cc7534d7efbef0e79cdec5e4b2fb27576dabd24cd746a7e97",
    "description": "1 instance stopped running (from 1 to 0)",
    "reported_at": 1796045518.543297,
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
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/4726aeaf7f611b7e4c2c5be6140a6423055d1db9...aad12541eaefc579b91f77059df895b032eba259",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/aeaf9f6ae23e6b8cc7534d7efbef0e79cdec5e4b2fb27576dabd24cd746a7e97",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/aeaf9f6ae23e6b8cc7534d7efbef0e79cdec5e4b2fb27576dabd24cd746a7e97?artifact_id=e0ba195d-c8fd-47f4-a19d-77568fe4"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5661",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5661"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5660,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:f1e01c2@sha256:93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
    "sha256": "93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
    "description": "3 instances started running (from 0 to 3)",
    "reported_at": 1796045458.4525013,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "started-compliant",
    "code_diff": "https://github.com/cyber-dojo/web/compare/bcb5902178a74126ae2593f6c3189cacb9d049fb...f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed?artifact_id=4123fc58-2066-47cb-818e-8d6a9dfe"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5660",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5660"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5660,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:9efb32e@sha256:79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
    "sha256": "79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
    "description": "1 instance started running (from 0 to 1)",
    "reported_at": 1796045458.4525013,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "started-compliant",
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/aad12541eaefc579b91f77059df895b032eba259...9efb32ea9284ce621603fd8c38f645c486743fad",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9?artifact_id=dc4c57be-0eb4-4ae0-9fb4-605ef817"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5660",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5660"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5660,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2bf3642@sha256:626373460d5c228796dd299476fcb39bab1d92a8ec72d17b904e0825fe9edd3f",
    "sha256": "626373460d5c228796dd299476fcb39bab1d92a8ec72d17b904e0825fe9edd3f",
    "description": "1 instance stopped running (from 1 to 0)",
    "reported_at": 1796045458.4525013,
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
        "flow_name": "snyk-aws-beta-per-artifact",
        "deployments": null
      },
      {
        "flow_name": "snyk-aws-prod-per-artifact",
        "deployments": null
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "exited",
    "code_diff": "https://github.com/cyber-dojo/web/compare/049c9e06227ba3262b91b585ae6594c1d0f79666...2bf36429ac734ade22e72033fa3d663080b53b82",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/626373460d5c228796dd299476fcb39bab1d92a8ec72d17b904e0825fe9edd3f",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/626373460d5c228796dd299476fcb39bab1d92a8ec72d17b904e0825fe9edd3f?artifact_id=d5b49703-6e49-4c2b-a26e-09f227c9"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5660",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5660"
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

