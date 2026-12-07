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
    "snapshot_id": "aws-beta#9040",
    "artifacts": [
      {
        "fingerprint": "258949b0f1344283f271c2477ee02ae6aa2856d6238556759d4bf5699d928646",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:e181563@sha256:258949b0f1344283f271c2477ee02ae6aa2856d6238556759d4bf5699d928646",
        "most_recent_timestamp": 1796117791,
        "flow": "dashboard-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/e1815634cf9e6279c2df7acf527db5ca034ac3cc",
        "instance_count": 1
      },
      {
        "fingerprint": "4186e5fee10d23477204620e10828785bc4294e41c15fad60612f6f73cd78ad5",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:fd84e81@sha256:4186e5fee10d23477204620e10828785bc4294e41c15fad60612f6f73cd78ad5",
        "most_recent_timestamp": 1796492708,
        "flow": "languages-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/fd84e81e5ec0ea1d58072e2cf0976f90d3753b39",
        "instance_count": 1
      },
      {
        "fingerprint": "4fbeb5b0d5b801f9877ff8a83120042b2a6ee54a38ac4dfe9eda6710e43ae350",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:e9c7c94@sha256:4fbeb5b0d5b801f9877ff8a83120042b2a6ee54a38ac4dfe9eda6710e43ae350",
        "most_recent_timestamp": 1796051966,
        "flow": "runner-ci",
        "commit_url": "https://github.com/cyber-dojo/runner/commit/e9c7c94dfa79778ba1394d83bc4d07626d50f0bd",
        "instance_count": 3
      },
      {
        "fingerprint": "9090737d04e5eee32a22ef4ec45edb23a76fc0aa2b1ed216e59eda34ecfb7cbc",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:2c7d523@sha256:9090737d04e5eee32a22ef4ec45edb23a76fc0aa2b1ed216e59eda34ecfb7cbc",
        "most_recent_timestamp": 1796214680,
        "flow": "spooler-ci",
        "commit_url": "https://github.com/cyber-dojo/spooler/commit/2c7d5236ef9ff97e4c44d61cf28d655de2fc9c49",
        "instance_count": 1
      },
      {
        "fingerprint": "9cb98d4dffbc582fb6bb41cc3725e0342d0a7c9b28599aed2b74b4c018f54f0c",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:c689265@sha256:9cb98d4dffbc582fb6bb41cc3725e0342d0a7c9b28599aed2b74b4c018f54f0c",
        "most_recent_timestamp": 1796053782,
        "flow": "saver-ci",
        "commit_url": "https://github.com/cyber-dojo/saver/commit/c6892657bcbec4570e781918d9dc20496a8d4179",
        "instance_count": 1
      },
      {
        "fingerprint": "cba2e575592ab82c33dd3ac5def54d84511f45a4de8fa934d29627adff309be1",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:e181563@sha256:cba2e575592ab82c33dd3ac5def54d84511f45a4de8fa934d29627adff309be1",
        "most_recent_timestamp": 1796117906,
        "flow": "creator-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/e1815634cf9e6279c2df7acf527db5ca034ac3cc",
        "instance_count": 1
      },
      {
        "fingerprint": "e849442a0b3a0feae95749fa49a256d4d27a933fc59b930b265a54a8de188072",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:e181563@sha256:e849442a0b3a0feae95749fa49a256d4d27a933fc59b930b265a54a8de188072",
        "most_recent_timestamp": 1796117836,
        "flow": "web-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/e1815634cf9e6279c2df7acf527db5ca034ac3cc",
        "instance_count": 3
      }
    ]
  },
  "snappish2": {
    "snapshot_id": "aws-prod#5684",
    "artifacts": [
      {
        "fingerprint": "190c8fe875865d44caedea787e083c4abdfb9c4457d5d9693f93dda8224459b6",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:f1e01c2@sha256:190c8fe875865d44caedea787e083c4abdfb9c4457d5d9693f93dda8224459b6",
        "most_recent_timestamp": 1796045361,
        "flow": "creator-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
        "instance_count": 1
      },
      {
        "fingerprint": "93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:f1e01c2@sha256:93435bc5e86de7f0eaf2dad741fa7c3bf6646dfaace6094db754b2b40b1fe9ed",
        "most_recent_timestamp": 1796045446,
        "flow": "web-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
        "instance_count": 3
      },
      {
        "fingerprint": "a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:f1e01c2@sha256:a45a4ae85425230afaa73a78e1f3fe156617ba0bbda5476cff35c5a75e9512bb",
        "most_recent_timestamp": 1796045591,
        "flow": "dashboard-ci",
        "commit_url": "https://github.com/cyber-dojo/web/commit/f1e01c293f3dd898c4abdcd6ac80612fe643eb6e",
        "instance_count": 1
      },
      {
        "fingerprint": "a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:37c1a58@sha256:a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
        "most_recent_timestamp": 1796045658,
        "flow": "runner-ci",
        "commit_url": "https://github.com/cyber-dojo/runner/commit/37c1a581c652d9ef017db662f3c8a4b201b71c09",
        "instance_count": 3
      },
      {
        "fingerprint": "f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fd8d7f2@sha256:f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
        "most_recent_timestamp": 1796045679,
        "flow": "spooler-ci",
        "commit_url": "https://github.com/cyber-dojo/spooler/commit/fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
        "instance_count": 1
      },
      {
        "fingerprint": "f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:c843146@sha256:f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
        "most_recent_timestamp": 1796045801,
        "flow": "languages-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/c8431462fd30460bd700d24c61be791721e44c70",
        "instance_count": 1
      },
      {
        "fingerprint": "fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:b8e67bc@sha256:fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
        "most_recent_timestamp": 1796045902,
        "flow": "saver-ci",
        "commit_url": "https://github.com/cyber-dojo/saver/commit/b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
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
        "fingerprint": "249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:fef1256@sha256:249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
        "most_recent_timestamp": 1796045353,
        "flow": "differ-ci",
        "commit_url": "https://github.com/cyber-dojo/differ/commit/fef125685db7b8031c7b5b49280bbf9051abd74e",
        "instance_count": 1
      },
      {
        "fingerprint": "434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:0f0ac60@sha256:434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
        "most_recent_timestamp": 1796045363,
        "flow": "exercises-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/0f0ac604f10c90ed4a56f14546975fb352ed1c07",
        "instance_count": 1
      },
      {
        "fingerprint": "56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:fa3bec6@sha256:56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
        "most_recent_timestamp": 1796040848,
        "flow": "nginx-ci",
        "commit_url": "https://github.com/cyber-dojo/nginx/commit/fa3bec61816437f32d8f1ee86728de7addec9641",
        "instance_count": 1
      },
      {
        "fingerprint": "79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
        "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:9efb32e@sha256:79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
        "most_recent_timestamp": 1796045432,
        "flow": "custom-start-points-ci",
        "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/9efb32ea9284ce621603fd8c38f645c486743fad",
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

