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
    "snapshot_index": 5671,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:fef1256@sha256:249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
    "sha256": "249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
    "description": "1 instance changed",
    "reported_at": 1796253900.343039,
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
    "code_diff": "https://github.com/cyber-dojo/differ/compare/0191adf5ea7d0698482162d4eaa8b41d2c5aa7c6...fef125685db7b8031c7b5b49280bbf9051abd74e",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/differ-ci/fingerprint/249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
        "html": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547?artifact_id=2033353f-b6ee-46a0-9bb7-29fee8d5"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5671",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5671"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5671,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:0f0ac60@sha256:434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
    "sha256": "434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
    "description": "1 instance changed",
    "reported_at": 1796253900.343039,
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
    "code_diff": "https://github.com/cyber-dojo/exercises-start-points/compare/cfb37e8c1a1634799f4518186603ce6da97d0958...0f0ac604f10c90ed4a56f14546975fb352ed1c07",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/exercises-start-points-ci/fingerprint/434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
        "html": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666?artifact_id=cdf91f00-87d1-4ed9-a8e7-fb7227ce"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5671",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5671"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5671,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:fa3bec6@sha256:56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
    "sha256": "56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
    "description": "1 instance changed",
    "reported_at": 1796253900.343039,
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
    "code_diff": "https://github.com/cyber-dojo/nginx/compare/a173ddba4169059477911c4fa0c73674407712a5...fa3bec61816437f32d8f1ee86728de7addec9641",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/nginx-ci/fingerprint/56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
        "html": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2?artifact_id=456327ba-a3de-4a51-bfd2-e64ccd28"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5671",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5671"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5671,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:9efb32e@sha256:79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
    "sha256": "79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
    "description": "1 instance changed",
    "reported_at": 1796253900.343039,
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
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/aad12541eaefc579b91f77059df895b032eba259...9efb32ea9284ce621603fd8c38f645c486743fad",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9?artifact_id=dc4c57be-0eb4-4ae0-9fb4-605ef817"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5671",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5671"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5671,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:c843146@sha256:f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
    "sha256": "f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
    "description": "1 instance changed",
    "reported_at": 1796253900.343039,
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
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/1a1b031d793c474599506ec12faac073df5b6647...c8431462fd30460bd700d24c61be791721e44c70",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca?artifact_id=7802ed23-091b-46dc-8e74-bd4e3999"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5671",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5671"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:f1e01c2@sha256:190c8fe875865d44caedea787e083c4abdfb9c4457d5d9693f93dda8224459b6",
    "sha256": "190c8fe875865d44caedea787e083c4abdfb9c4457d5d9693f93dda8224459b6",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
    "type": "changed",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2bf36429ac734ade22e72033fa3d663080b53b82...f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/190c8fe875865d44caedea787e083c4abdfb9c4457d5d9693f93dda8224459b6",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/190c8fe875865d44caedea787e083c4abdfb9c4457d5d9693f93dda8224459b6?artifact_id=6b246ed9-1e98-440a-a5cb-71d87e4e"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:fef1256@sha256:249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
    "sha256": "249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
    "code_diff": "https://github.com/cyber-dojo/differ/compare/0191adf5ea7d0698482162d4eaa8b41d2c5aa7c6...fef125685db7b8031c7b5b49280bbf9051abd74e",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/differ-ci/fingerprint/249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
        "html": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547?artifact_id=2033353f-b6ee-46a0-9bb7-29fee8d5"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:0f0ac60@sha256:434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
    "sha256": "434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
    "code_diff": "https://github.com/cyber-dojo/exercises-start-points/compare/cfb37e8c1a1634799f4518186603ce6da97d0958...0f0ac604f10c90ed4a56f14546975fb352ed1c07",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/exercises-start-points-ci/fingerprint/434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
        "html": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666?artifact_id=cdf91f00-87d1-4ed9-a8e7-fb7227ce"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:fa3bec6@sha256:56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
    "sha256": "56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
    "code_diff": "https://github.com/cyber-dojo/nginx/compare/a173ddba4169059477911c4fa0c73674407712a5...fa3bec61816437f32d8f1ee86728de7addec9641",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/nginx-ci/fingerprint/56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
        "html": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2?artifact_id=456327ba-a3de-4a51-bfd2-e64ccd28"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:9efb32e@sha256:79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
    "sha256": "79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
    "type": "changed",
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/aad12541eaefc579b91f77059df895b032eba259...9efb32ea9284ce621603fd8c38f645c486743fad",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9?artifact_id=dc4c57be-0eb4-4ae0-9fb4-605ef817"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:f1e01c2@sha256:93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
    "sha256": "93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
    "description": "3 instances changed",
    "reported_at": 1796253780.2740402,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "changed",
    "code_diff": "https://github.com/cyber-dojo/web/compare/bcb5902178a74126ae2593f6c3189cacb9d049fb...f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed?artifact_id=4123fc58-2066-47cb-818e-8d6a9dfe"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:f1e01c2@sha256:a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
    "sha256": "a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "changed",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2bf36429ac734ade22e72033fa3d663080b53b82...f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/dashboard-ci/fingerprint/a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
        "html": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb?artifact_id=a33b5676-9f42-4652-b20c-d65b31a8"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:37c1a58@sha256:a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
    "sha256": "a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
    "description": "3 instances changed",
    "reported_at": 1796253780.2740402,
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
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "changed",
    "code_diff": "https://github.com/cyber-dojo/runner/compare/a0ffbb8fbf36be8100c9aa11a00cadfe9231c81d...37c1a581c652d9ef017db662f3c8a4b201b71c09",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/runner-ci/fingerprint/a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
        "html": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39?artifact_id=e86402dc-287f-4e6b-951f-32dd8219"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fd8d7f2@sha256:f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
    "sha256": "f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
      }
    ],
    "artifact_compliance": true,
    "snapshot_compliance": true,
    "type": "changed",
    "code_diff": "https://github.com/cyber-dojo/spooler/compare/c15feb2710922b82ec50d2cf131da532e09e7dc9...fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/spooler-ci/fingerprint/f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
        "html": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271?artifact_id=2e615f41-ee3c-467a-8327-bbf51509"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5670,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:c843146@sha256:f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
    "sha256": "f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
    "description": "1 instance changed",
    "reported_at": 1796253780.2740402,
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
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/1a1b031d793c474599506ec12faac073df5b6647...c8431462fd30460bd700d24c61be791721e44c70",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca?artifact_id=7802ed23-091b-46dc-8e74-bd4e3999"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5670",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5670"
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

