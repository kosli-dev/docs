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

Here is `kosli diff snapshots` run against the cyber-dojo Kosli organization:

```shell
kosli diff snapshots aws-beta aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
{
  "snappish1": {
    "snapshot_id": "aws-beta#9159",
    "artifacts": []
  },
  "snappish2": {
    "snapshot_id": "aws-prod#5748",
    "artifacts": []
  },
  "changed": {
    "artifacts": []
  },
  "not-changed": {
    "artifacts": [
      {
        "fingerprint": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
        "most_recent_timestamp": 1797519282,
        "flow": "languages-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/a366f90e7288339a0fa2ffb0b927d04c7af13d24",
        "instance_count": 1
      },
      {
        "fingerprint": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
        "most_recent_timestamp": 1797590518,
        "flow": "web-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "instance_count": 3
      },
      {
        "fingerprint": "1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:e70a557@sha256:1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
        "most_recent_timestamp": 1797519269,
        "flow": "differ-ci",
        "commit_url": "https://github.com/cyber-dojo/differ/commit/e70a55761161d3d35d25df8505f0bfac2a5bce1b",
        "instance_count": 1
      },
      {
        "fingerprint": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
        "most_recent_timestamp": 1797519299,
        "flow": "exercises-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/2f17de280cbd77e75dbab0267f34b0a7619d8b16",
        "instance_count": 1
      },
      {
        "fingerprint": "226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:4bfacc6@sha256:226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
        "most_recent_timestamp": 1797519369,
        "flow": "nginx-ci",
        "commit_url": "https://github.com/cyber-dojo/nginx/commit/4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
        "instance_count": 1
      },
      {
        "fingerprint": "47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:c3f4a78@sha256:47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
        "most_recent_timestamp": 1797519683,
        "flow": "runner-ci",
        "commit_url": "https://github.com/cyber-dojo/runner/commit/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
        "instance_count": 3
      },
      {
        "fingerprint": "4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:cf82049@sha256:4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
        "most_recent_timestamp": 1797519943,
        "flow": "spooler-ci",
        "commit_url": "https://github.com/cyber-dojo/spooler/commit/cf82049835627ad4170d110c53d8fef9cfb6a940",
        "instance_count": 1
      },
      {
        "fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
        "most_recent_timestamp": 1797519826,
        "flow": "dashboard-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
        "instance_count": 1
      },
      {
        "fingerprint": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
        "most_recent_timestamp": 1797519917,
        "flow": "custom-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
        "instance_count": 1
      },
      {
        "fingerprint": "c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce83f83@sha256:c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
        "most_recent_timestamp": 1797590442,
        "flow": "creator-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "instance_count": 1
      },
      {
        "fingerprint": "e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:34b8394@sha256:e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
        "most_recent_timestamp": 1797520080,
        "flow": "saver-ci",
        "commit_url": "https://github.com/cyber-dojo/saver/commit/34b8394f38b9e25b78da9f640bdee1562304132b",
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

