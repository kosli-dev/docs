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

Here is `kosli log environment` run against the cyber-dojo Kosli organization:

```shell
kosli log environment aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
[
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5748,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:34b8394@sha256:e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
    "sha256": "e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
    "description": "1 instance changed",
    "reported_at": 1797839760.2950742,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/saver/compare/c637efbc482cbf6cdb8b43da636f3fe614122021...34b8394f38b9e25b78da9f640bdee1562304132b",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/saver-ci/fingerprint/e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
        "html": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d?artifact_id=a0cb1ab3-779d-4a40-b47f-1c9ad005"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5748",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5748"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce83f83@sha256:c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
    "sha256": "c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a?artifact_id=bcb4e501-d5a3-4dab-898a-c1d70dfb"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:c3f4a78@sha256:47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
    "sha256": "47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
    "description": "3 instances changed",
    "reported_at": 1797839700.487765,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/runner/compare/764a8d1ae459ed46260eb17321b6a10fdf65aa61...c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/runner-ci/fingerprint/47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
        "html": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131?artifact_id=47d48abf-82c4-4659-9383-4fb8aacd"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
    "sha256": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/exercises-start-points/compare/5dc749783cc9007842d097dd8951bce7c3f2d387...2f17de280cbd77e75dbab0267f34b0a7619d8b16",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/exercises-start-points-ci/fingerprint/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
        "html": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c?artifact_id=b464990e-1412-46d6-8595-bf8b2c9e"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
    "sha256": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/7eefad966f64b790f60299db8dde290a71db0855...a366f90e7288339a0fa2ffb0b927d04c7af13d24",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914?artifact_id=fb1826e8-2f91-4c31-ae17-cc33097d"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
    "sha256": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/789cbca4406774bf3ea41ecc7b364c8769ebd381...30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea?artifact_id=9733922e-bf48-4507-af27-1c80d8c0"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:e70a557@sha256:1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
    "sha256": "1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/differ/compare/a322da311787a187b360138f8bbd19b4db97a2b1...e70a55761161d3d35d25df8505f0bfac2a5bce1b",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/differ-ci/fingerprint/1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
        "html": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0?artifact_id=53421f6d-faeb-4718-b203-88f19be4"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:cf82049@sha256:4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
    "sha256": "4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/spooler/compare/0479b92f46d820e77af85022e65b2706c435f260...cf82049835627ad4170d110c53d8fef9cfb6a940",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/spooler-ci/fingerprint/4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
        "html": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b?artifact_id=25abbba1-5f71-4ead-9db0-a08f15e0"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
    "sha256": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
    "description": "3 instances changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f?artifact_id=7d7b4361-33c3-474a-b927-24e5a4b2"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:4bfacc6@sha256:226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
    "sha256": "226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/nginx/compare/0355c4ef3b176d892eb610feadfcf25ca4012ac1...4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/nginx-ci/fingerprint/226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
        "html": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e?artifact_id=d2a83812-31ac-47f1-b57d-253263cc"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5747,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
    "sha256": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
    "description": "1 instance changed",
    "reported_at": 1797839700.487765,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/b7df57ea619a7f69cbea5e8c8344bf4d3809af38...2add95dda77a2b35085726ab459e80dbe476d695",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/dashboard-ci/fingerprint/555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
        "html": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793?artifact_id=4e35233f-de39-4e54-be36-1195abec"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5747",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5747"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5746,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce83f83@sha256:c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
    "sha256": "c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
    "description": "1 instance changed",
    "reported_at": 1797839580.3026195,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a?artifact_id=bcb4e501-d5a3-4dab-898a-c1d70dfb"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5746",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5746"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5746,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
    "sha256": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
    "description": "3 instances changed",
    "reported_at": 1797839580.3026195,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f?artifact_id=7d7b4361-33c3-474a-b927-24e5a4b2"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5746",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5746"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5745,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
    "sha256": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
    "description": "1 instance changed",
    "reported_at": 1797839520.201131,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/exercises-start-points/compare/5dc749783cc9007842d097dd8951bce7c3f2d387...2f17de280cbd77e75dbab0267f34b0a7619d8b16",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/exercises-start-points-ci/fingerprint/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
        "html": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c?artifact_id=b464990e-1412-46d6-8595-bf8b2c9e"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5745",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5745"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5745,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
    "sha256": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
    "description": "1 instance changed",
    "reported_at": 1797839520.201131,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/789cbca4406774bf3ea41ecc7b364c8769ebd381...30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea?artifact_id=9733922e-bf48-4507-af27-1c80d8c0"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5745",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5745"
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

