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
    "snapshot_id": "aws-beta#9203",
    "artifacts": [
      {
        "fingerprint": "713609618ec04e49440e0a9250782e478eacd0651d213b29aefe620ba00b2fe7",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:60561e3@sha256:713609618ec04e49440e0a9250782e478eacd0651d213b29aefe620ba00b2fe7",
        "most_recent_timestamp": 1797945475,
        "flow": "spooler-ci",
        "commit_url": "https://github.com/cyber-dojo/spooler/commit/60561e3bda396354000fb846f983c3f3af892d73",
        "instance_count": 1
      }
    ]
  },
  "snappish2": {
    "snapshot_id": "aws-prod#5790",
    "artifacts": [
      {
        "fingerprint": "bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fc2eec9@sha256:bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
        "most_recent_timestamp": 1797937137,
        "flow": "spooler-ci",
        "commit_url": "https://github.com/cyber-dojo/spooler/commit/fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
        "instance_count": 1
      }
    ]
  },
  "changed": {
    "artifacts": []
  },
  "not-changed": {
    "artifacts": [
      {
        "fingerprint": "08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:a447421@sha256:08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
        "most_recent_timestamp": 1797936645,
        "flow": "dashboard-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
        "instance_count": 1
      },
      {
        "fingerprint": "392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:a447421@sha256:392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
        "most_recent_timestamp": 1797936646,
        "flow": "web-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
        "instance_count": 3
      },
      {
        "fingerprint": "412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:6d51866@sha256:412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
        "most_recent_timestamp": 1797936636,
        "flow": "nginx-ci",
        "commit_url": "https://github.com/cyber-dojo/nginx/commit/6d51866eb16235b32adfea05b94675191a1ba9d3",
        "instance_count": 1
      },
      {
        "fingerprint": "71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:af8788e@sha256:71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
        "most_recent_timestamp": 1797936863,
        "flow": "runner-ci",
        "commit_url": "https://github.com/cyber-dojo/runner/commit/af8788ed0538d3a8e1b80fdd498aea2beea868fa",
        "instance_count": 3
      },
      {
        "fingerprint": "77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:c8fb68b@sha256:77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
        "most_recent_timestamp": 1797936893,
        "flow": "differ-ci",
        "commit_url": "https://github.com/cyber-dojo/differ/commit/c8fb68b22a26775712db99f400530ae8838a1332",
        "instance_count": 1
      },
      {
        "fingerprint": "7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:acff070@sha256:7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
        "most_recent_timestamp": 1797936944,
        "flow": "custom-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/acff0708bbc1a3f7555649fa0541410a823e4d54",
        "instance_count": 1
      },
      {
        "fingerprint": "b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:797aa84@sha256:b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
        "most_recent_timestamp": 1797936992,
        "flow": "languages-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/797aa8435eeac242dd56e6a815d192d81d909078",
        "instance_count": 1
      },
      {
        "fingerprint": "d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:358e230@sha256:d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
        "most_recent_timestamp": 1797937168,
        "flow": "saver-ci",
        "commit_url": "https://github.com/cyber-dojo/saver/commit/358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
        "instance_count": 1
      },
      {
        "fingerprint": "d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:a447421@sha256:d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
        "most_recent_timestamp": 1797937225,
        "flow": "creator-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
        "instance_count": 1
      },
      {
        "fingerprint": "fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5753038@sha256:fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
        "most_recent_timestamp": 1797937331,
        "flow": "exercises-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/57530381473a28534e3473d5560452a60188e654",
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

