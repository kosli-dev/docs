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
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:a447421@sha256:392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
    "sha256": "392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
    "description": "3 instances changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e?artifact_id=3b7f02e8-7885-410a-923d-e49b3d53"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:a447421@sha256:d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
    "sha256": "d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca?artifact_id=7836df2f-c2de-4d5a-83c9-799361d1"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:acff070@sha256:7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
    "sha256": "7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/custom-start-points/compare/30d6af3b0b197ebf7fae57fbd251a1c26ae90047...acff0708bbc1a3f7555649fa0541410a823e4d54",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/custom-start-points-ci/fingerprint/7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
        "html": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932?artifact_id=e71196f5-d90d-47ee-836e-edfb9d51"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:6d51866@sha256:412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
    "sha256": "412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/nginx/compare/4bfacc6c05013fa279f5d45e54f3af7ee7b735de...6d51866eb16235b32adfea05b94675191a1ba9d3",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/nginx-ci/fingerprint/412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
        "html": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238?artifact_id=41d15931-08c5-4f69-a2de-91120a22"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5753038@sha256:fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
    "sha256": "fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/exercises-start-points/compare/2f17de280cbd77e75dbab0267f34b0a7619d8b16...57530381473a28534e3473d5560452a60188e654",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/exercises-start-points-ci/fingerprint/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
        "html": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69?artifact_id=53b28a34-fe20-4bcb-9b11-4e4d2cdc"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:a447421@sha256:08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
    "sha256": "08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...a44742116654970709c32c9341cf84fb42d078a7",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/dashboard-ci/fingerprint/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
        "html": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f?artifact_id=4d15891c-bf4c-4b01-bc53-8964579b"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:358e230@sha256:d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
    "sha256": "d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/saver/compare/34b8394f38b9e25b78da9f640bdee1562304132b...358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/saver-ci/fingerprint/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
        "html": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454?artifact_id=f9e39d15-3547-4787-9a33-4fa0129a"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:797aa84@sha256:b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
    "sha256": "b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/languages-start-points/compare/a366f90e7288339a0fa2ffb0b927d04c7af13d24...797aa8435eeac242dd56e6a815d192d81d909078",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/languages-start-points-ci/fingerprint/b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
        "html": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53?artifact_id=f8ff7879-df65-4f62-8348-a688c789"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:c8fb68b@sha256:77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
    "sha256": "77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
    "description": "1 instance changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/differ/compare/e70a55761161d3d35d25df8505f0bfac2a5bce1b...c8fb68b22a26775712db99f400530ae8838a1332",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/differ-ci/fingerprint/77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
        "html": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe?artifact_id=194bd5dd-851f-494e-8e5c-76e04a4f"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5786,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:af8788e@sha256:71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
    "sha256": "71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
    "description": "3 instances changed",
    "reported_at": 1798534320.1165617,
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
    "code_diff": "https://github.com/cyber-dojo/runner/compare/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6...af8788ed0538d3a8e1b80fdd498aea2beea868fa",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/runner-ci/fingerprint/71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
        "html": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea?artifact_id=b8441a8d-639c-4584-81db-385ec082"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5786",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5785,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:a447421@sha256:d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
    "sha256": "d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
    "description": "1 instance changed",
    "reported_at": 1798534260.1847074,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/creator-ci/fingerprint/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
        "html": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca?artifact_id=7836df2f-c2de-4d5a-83c9-799361d1"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5785",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5785"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5785,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:358e230@sha256:d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
    "sha256": "d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
    "description": "1 instance changed",
    "reported_at": 1798534260.1847074,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/saver/compare/34b8394f38b9e25b78da9f640bdee1562304132b...358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/saver-ci/fingerprint/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
        "html": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454?artifact_id=f9e39d15-3547-4787-9a33-4fa0129a"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5785",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5785"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5785,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5753038@sha256:fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
    "sha256": "fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
    "description": "1 instance changed",
    "reported_at": 1798534260.1847074,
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
    "code_diff": "https://github.com/cyber-dojo/exercises-start-points/compare/2f17de280cbd77e75dbab0267f34b0a7619d8b16...57530381473a28534e3473d5560452a60188e654",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/exercises-start-points-ci/fingerprint/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
        "html": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69?artifact_id=53b28a34-fe20-4bcb-9b11-4e4d2cdc"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5785",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5785"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5785,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:a447421@sha256:08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
    "sha256": "08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
    "description": "1 instance changed",
    "reported_at": 1798534260.1847074,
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
    "type": "updated-provenance",
    "code_diff": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...a44742116654970709c32c9341cf84fb42d078a7",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/dashboard-ci/fingerprint/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
        "html": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f?artifact_id=4d15891c-bf4c-4b01-bc53-8964579b"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5785",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5785"
      }
    }
  },
  {
    "environment_name": "aws-prod",
    "snapshot_index": 5785,
    "artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:a447421@sha256:392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
    "sha256": "392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
    "description": "3 instances changed",
    "reported_at": 1798534260.1847074,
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
    "code_diff": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
    "_links": {
      "artifact": {
        "self": "https://app.kosli.com/api/v2/artifacts/cyber-dojo/web-ci/fingerprint/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
        "html": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e?artifact_id=3b7f02e8-7885-410a-923d-e49b3d53"
      },
      "snapshot": {
        "self": "https://app.kosli.com/api/v2/snapshots/cyber-dojo/aws-prod/5785",
        "html": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5785"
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

