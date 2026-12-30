---
title: "kosli get snapshot"
description: "Get a specified environment snapshot.  "
---

## Synopsis

```shell
kosli get snapshot ENVIRONMENT-NAME-OR-EXPRESSION [flags]
```

Get a specified environment snapshot.  
ENVIRONMENT-NAME-OR-EXPRESSION can be specified as follows:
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
| `-h`, `--help` | bool | help for snapshot |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |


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

With `--output json`, this command prints the response of the [Get snapshot](/api-reference/snapshots/get-snapshot) API operation as the server returned it. The shape follows the server's published API spec, not the CLI version.

## Live Example

Here is `kosli get snapshot` run against the cyber-dojo Kosli organization:

```shell
kosli get snapshot aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
{
  "index": 5786,
  "is_latest": true,
  "next_snapshot_timestamp": null,
  "artifact_compliance_count": {
    "true": 11,
    "false": 0,
    "null": 0
  },
  "timestamp": 1798534320.1165617,
  "type": "ECS",
  "compliant": true,
  "html_url": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5786",
  "artifacts": [
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5753038@sha256:fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "exercises-start-points-ci",
                    "trail_name": "57530381473a28534e3473d5560452a60188e654",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
      "creationTimestamp": [
        1797937331
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "exercises-start-points-ci",
      "git_commit": "57530381473a28534e3473d5560452a60188e654",
      "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/57530381473a28534e3473d5560452a60188e654",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69?artifact_id=53b28a34-fe20-4bcb-9b11-4e4d2cdc",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/exercises-start-points/compare/2f17de280cbd77e75dbab0267f34b0a7619d8b16...57530381473a28534e3473d5560452a60188e654",
        "previous_git_commit": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
        "previous_git_commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/2f17de280cbd77e75dbab0267f34b0a7619d8b16",
        "previous_fingerprint": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
        "previous_template_reference_name": "exercises-start-points"
      },
      "commit_lead_time": 4184.0,
      "flows": [
        {
          "flow_name": "exercises-start-points-ci",
          "trail_name": "57530381473a28534e3473d5560452a60188e654",
          "template_reference_name": "exercises-start-points",
          "git_commit": "57530381473a28534e3473d5560452a60188e654",
          "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/57530381473a28534e3473d5560452a60188e654",
          "git_commit_info": {
            "sha1": "57530381473a28534e3473d5560452a60188e654",
            "message": "Merge pull request #169 from cyber-dojo/update-base-image-b8dede0\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797933147.0,
            "url": "https://github.com/cyber-dojo/exercises-start-points/commit/57530381473a28534e3473d5560452a60188e654"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69?artifact_id=53b28a34-fe20-4bcb-9b11-4e4d2cdc",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/exercises-start-points/compare/2f17de280cbd77e75dbab0267f34b0a7619d8b16...57530381473a28534e3473d5560452a60188e654",
            "previous_git_commit": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
            "previous_git_commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/2f17de280cbd77e75dbab0267f34b0a7619d8b16",
            "previous_fingerprint": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 4184.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "exercises-start-points",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69?artifact_id=a8cb37ea-5929-4e79-bfa4-91760bcf",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 449352.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
          "template_reference_name": "exercises-start-points",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69?artifact_id=54c25547-6e3e-46c8-99b4-08c6d8fa",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "bc1dae4e8ce742e027a6dc6b68e44c65361cd48e588483d3fd9f6d6911a84c31",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:d01bb39@sha256:bc1dae4e8ce742e027a6dc6b68e44c65361cd48e588483d3fd9f6d6911a84c31",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "exercises-start-points-bc1dae4e8ce742e027a6dc6b68e44c65361cd48e588483d3fd9f6d6911a84c31",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 497323.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "exercises-start-points-fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69",
          "template_reference_name": "exercises-start-points",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/fa6574a1053b60f3d14805257d6b1d882b4476ae09b3f55b049fee6c03513e69?artifact_id=27922c5c-5a89-46f5-a747-8257ae1d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
            "previous_artifact_compliance_state": "NON-COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 497323.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/472c1680572948edb266e8d65735aada",
        "cluster_name": "app",
        "service_name": "exercises-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:a447421@sha256:d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
      "creationTimestamp": [
        1797937225
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "creator-ci",
      "git_commit": "a44742116654970709c32c9341cf84fb42d078a7",
      "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca?artifact_id=7836df2f-c2de-4d5a-83c9-799361d1",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
        "previous_git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_fingerprint": "c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce83f83@sha256:c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_template_reference_name": "creator"
      },
      "commit_lead_time": 4677.0,
      "flows": [
        {
          "flow_name": "creator-ci",
          "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
          "template_reference_name": "creator",
          "git_commit": "a44742116654970709c32c9341cf84fb42d078a7",
          "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
          "git_commit_info": {
            "sha1": "a44742116654970709c32c9341cf84fb42d078a7",
            "message": "Dockerfile - Automated base-image update (#496)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797932548.0,
            "url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca?artifact_id=7836df2f-c2de-4d5a-83c9-799361d1",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
            "previous_git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_fingerprint": "c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce83f83@sha256:c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_template_reference_name": "creator"
          },
          "commit_lead_time": 4677.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "web",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca?artifact_id=db064751-56ef-4810-881a-e10e4f9f",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:a447421@sha256:08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": true,
            "previous_trail_name": "promote-all-50",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 449246.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
          "template_reference_name": "web",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca?artifact_id=54c5e44a-628b-43aa-b077-57c224be",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:236898f@sha256:e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 497217.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca",
          "template_reference_name": "web",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/d8f17b55f5771b176694a748e603c57e436dff4fd7c6352589716e5355fbcdca?artifact_id=a1f68dcd-a136-4797-874c-5b5adbfc",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_compliance_state": "NON-COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 497217.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/38cca8d0eb3c4268a646ecd0a5b82b5b",
        "cluster_name": "app",
        "service_name": "creator"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:358e230@sha256:d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "saver-ci",
                    "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
      "creationTimestamp": [
        1797937168
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "saver-ci",
      "git_commit": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
      "commit_url": "https://github.com/cyber-dojo/saver/commit/358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454?artifact_id=f9e39d15-3547-4787-9a33-4fa0129a",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/saver/compare/34b8394f38b9e25b78da9f640bdee1562304132b...358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
        "previous_git_commit": "34b8394f38b9e25b78da9f640bdee1562304132b",
        "previous_git_commit_url": "https://github.com/cyber-dojo/saver/commit/34b8394f38b9e25b78da9f640bdee1562304132b",
        "previous_fingerprint": "e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:34b8394@sha256:e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
        "previous_template_reference_name": "saver"
      },
      "commit_lead_time": 4733.0,
      "flows": [
        {
          "flow_name": "saver-ci",
          "trail_name": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
          "template_reference_name": "saver",
          "git_commit": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
          "commit_url": "https://github.com/cyber-dojo/saver/commit/358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
          "git_commit_info": {
            "sha1": "358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
            "message": "Dockerfile - Automated base-image update (#496)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797932435.0,
            "url": "https://github.com/cyber-dojo/saver/commit/358e23035de20bb9eeaf8ecaa948f7037d2f13b1"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454?artifact_id=f9e39d15-3547-4787-9a33-4fa0129a",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/saver/compare/34b8394f38b9e25b78da9f640bdee1562304132b...358e23035de20bb9eeaf8ecaa948f7037d2f13b1",
            "previous_git_commit": "34b8394f38b9e25b78da9f640bdee1562304132b",
            "previous_git_commit_url": "https://github.com/cyber-dojo/saver/commit/34b8394f38b9e25b78da9f640bdee1562304132b",
            "previous_fingerprint": "e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:34b8394@sha256:e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 4733.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "saver",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454?artifact_id=42b147f7-b070-417c-bfba-d94a26b8",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:34b8394@sha256:e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 449189.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
          "template_reference_name": "saver",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454?artifact_id=6217d545-41da-4369-a91b-c8c4e32f",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "9cfef3281fc531a3c5a5a00ed8a67256e1b954b5271b03936808623960afebfc",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:7c4708f@sha256:9cfef3281fc531a3c5a5a00ed8a67256e1b954b5271b03936808623960afebfc",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "saver-9cfef3281fc531a3c5a5a00ed8a67256e1b954b5271b03936808623960afebfc",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 497160.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "saver-d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454",
          "template_reference_name": "saver",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/d52b5b8fa0f4ce04dd03fc635fce7582aa5f8136a204f3772eb9981f5c3c3454?artifact_id=f78224a4-2e40-464f-a6e4-2c16134d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:34b8394@sha256:e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
            "previous_artifact_compliance_state": "NON-COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 497160.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/c020a74d9fd843fea8e8da85dfc072b0",
        "cluster_name": "app",
        "service_name": "saver"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:797aa84@sha256:b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "languages-start-points-ci",
                    "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
      "creationTimestamp": [
        1797936992
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "languages-start-points-ci",
      "git_commit": "797aa8435eeac242dd56e6a815d192d81d909078",
      "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/797aa8435eeac242dd56e6a815d192d81d909078",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53?artifact_id=f8ff7879-df65-4f62-8348-a688c789",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/languages-start-points/compare/a366f90e7288339a0fa2ffb0b927d04c7af13d24...797aa8435eeac242dd56e6a815d192d81d909078",
        "previous_git_commit": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
        "previous_git_commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/a366f90e7288339a0fa2ffb0b927d04c7af13d24",
        "previous_fingerprint": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
        "previous_template_reference_name": "languages-start-points"
      },
      "commit_lead_time": 3635.0,
      "flows": [
        {
          "flow_name": "languages-start-points-ci",
          "trail_name": "797aa8435eeac242dd56e6a815d192d81d909078",
          "template_reference_name": "languages-start-points",
          "git_commit": "797aa8435eeac242dd56e6a815d192d81d909078",
          "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/797aa8435eeac242dd56e6a815d192d81d909078",
          "git_commit_info": {
            "sha1": "797aa8435eeac242dd56e6a815d192d81d909078",
            "message": "Merge pull request #317 from cyber-dojo/update-base-image-b8dede0\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797933357.0,
            "url": "https://github.com/cyber-dojo/languages-start-points/commit/797aa8435eeac242dd56e6a815d192d81d909078"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53?artifact_id=f8ff7879-df65-4f62-8348-a688c789",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/languages-start-points/compare/a366f90e7288339a0fa2ffb0b927d04c7af13d24...797aa8435eeac242dd56e6a815d192d81d909078",
            "previous_git_commit": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
            "previous_git_commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/a366f90e7288339a0fa2ffb0b927d04c7af13d24",
            "previous_fingerprint": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 3635.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "languages-start-points",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53?artifact_id=cd599305-8a8b-4330-b4c9-11c5fc88",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 449013.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
          "template_reference_name": "languages-start-points",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53?artifact_id=d89f7f98-0a60-4e93-b009-a87faa7d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 496984.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "languages-start-points-b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53",
          "template_reference_name": "languages-start-points",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/b913a2cb8a91d2cdfe5fc0900ab75fc41057ed118de1f1112fd75142a0b48b53?artifact_id=fb43a882-3e85-4754-8c5e-3c91441f",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_artifact_compliance_state": "NON-COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 496984.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/a2f1a7bae1e940a2b544b5c20cfb02bd",
        "cluster_name": "app",
        "service_name": "languages-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:acff070@sha256:7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "custom-start-points-ci",
                    "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
      "creationTimestamp": [
        1797936944
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "custom-start-points-ci",
      "git_commit": "acff0708bbc1a3f7555649fa0541410a823e4d54",
      "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/acff0708bbc1a3f7555649fa0541410a823e4d54",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932?artifact_id=e71196f5-d90d-47ee-836e-edfb9d51",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/custom-start-points/compare/30d6af3b0b197ebf7fae57fbd251a1c26ae90047...acff0708bbc1a3f7555649fa0541410a823e4d54",
        "previous_git_commit": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
        "previous_git_commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
        "previous_fingerprint": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
        "previous_template_reference_name": "custom-start-points"
      },
      "commit_lead_time": 3781.0,
      "flows": [
        {
          "flow_name": "custom-start-points-ci",
          "trail_name": "acff0708bbc1a3f7555649fa0541410a823e4d54",
          "template_reference_name": "custom-start-points",
          "git_commit": "acff0708bbc1a3f7555649fa0541410a823e4d54",
          "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/acff0708bbc1a3f7555649fa0541410a823e4d54",
          "git_commit_info": {
            "sha1": "acff0708bbc1a3f7555649fa0541410a823e4d54",
            "message": "Merge pull request #166 from cyber-dojo/update-base-image-b8dede0\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797933163.0,
            "url": "https://github.com/cyber-dojo/custom-start-points/commit/acff0708bbc1a3f7555649fa0541410a823e4d54"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932?artifact_id=e71196f5-d90d-47ee-836e-edfb9d51",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/custom-start-points/compare/30d6af3b0b197ebf7fae57fbd251a1c26ae90047...acff0708bbc1a3f7555649fa0541410a823e4d54",
            "previous_git_commit": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
            "previous_git_commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
            "previous_fingerprint": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 3781.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "custom-start-points",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932?artifact_id=969f0d8a-9cad-40f6-acbb-338205b6",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 448965.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
          "template_reference_name": "custom-start-points",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932?artifact_id=7dcc6701-2c72-4a1e-a621-b05bcc51",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "ed0b8b8cc04f951bc7224d792c9c68010388f9ebf3c45d9a5d375be3a68d0b2e",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:86c839e@sha256:ed0b8b8cc04f951bc7224d792c9c68010388f9ebf3c45d9a5d375be3a68d0b2e",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "custom-start-points-ed0b8b8cc04f951bc7224d792c9c68010388f9ebf3c45d9a5d375be3a68d0b2e",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 496936.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "custom-start-points-7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932",
          "template_reference_name": "custom-start-points",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/7af68c163327e3ee7dda0f951d8c2aedb5b877909b40284c98a703b9d52ae932?artifact_id=563ece40-9422-4738-abb4-32bf018b",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
            "previous_artifact_compliance_state": "NON-COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 496936.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/77db44f39f1e408bada644e3f7e2a1db",
        "cluster_name": "app",
        "service_name": "custom-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:c8fb68b@sha256:77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "differ-ci",
                    "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
      "creationTimestamp": [
        1797936893
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "differ-ci",
      "git_commit": "c8fb68b22a26775712db99f400530ae8838a1332",
      "commit_url": "https://github.com/cyber-dojo/differ/commit/c8fb68b22a26775712db99f400530ae8838a1332",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe?artifact_id=194bd5dd-851f-494e-8e5c-76e04a4f",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/differ/compare/e70a55761161d3d35d25df8505f0bfac2a5bce1b...c8fb68b22a26775712db99f400530ae8838a1332",
        "previous_git_commit": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
        "previous_git_commit_url": "https://github.com/cyber-dojo/differ/commit/e70a55761161d3d35d25df8505f0bfac2a5bce1b",
        "previous_fingerprint": "1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:e70a557@sha256:1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
        "previous_template_reference_name": "differ"
      },
      "commit_lead_time": 4521.0,
      "flows": [
        {
          "flow_name": "differ-ci",
          "trail_name": "c8fb68b22a26775712db99f400530ae8838a1332",
          "template_reference_name": "differ",
          "git_commit": "c8fb68b22a26775712db99f400530ae8838a1332",
          "commit_url": "https://github.com/cyber-dojo/differ/commit/c8fb68b22a26775712db99f400530ae8838a1332",
          "git_commit_info": {
            "sha1": "c8fb68b22a26775712db99f400530ae8838a1332",
            "message": "Dockerfile - Automated base-image update (#557)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797932372.0,
            "url": "https://github.com/cyber-dojo/differ/commit/c8fb68b22a26775712db99f400530ae8838a1332"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe?artifact_id=194bd5dd-851f-494e-8e5c-76e04a4f",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/differ/compare/e70a55761161d3d35d25df8505f0bfac2a5bce1b...c8fb68b22a26775712db99f400530ae8838a1332",
            "previous_git_commit": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
            "previous_git_commit_url": "https://github.com/cyber-dojo/differ/commit/e70a55761161d3d35d25df8505f0bfac2a5bce1b",
            "previous_fingerprint": "1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:e70a557@sha256:1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 4521.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "differ",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe?artifact_id=db7be3a2-c44d-426e-8a9f-b31d4bdf",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:e70a557@sha256:1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 448914.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
          "template_reference_name": "differ",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe?artifact_id=56d72784-9f68-40c9-8743-d32d7cf8",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "f61d363b12c540302c97e4f694c76edc6fcb594852e2dcdb8ce92d2d22521409",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:2e9bd96@sha256:f61d363b12c540302c97e4f694c76edc6fcb594852e2dcdb8ce92d2d22521409",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "differ-f61d363b12c540302c97e4f694c76edc6fcb594852e2dcdb8ce92d2d22521409",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 496885.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "differ-77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe",
          "template_reference_name": "differ",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/77cad64420d746d4c64cedf2edbbb61a16ef03bf2002358a3596922d39f8a3fe?artifact_id=4955dc45-a64d-481e-b00b-34c50c1e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "165d478330693da4c5cc398cde8fbafd12991cf9b360c48d7afb600d179b59ea",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:6b3ef8b@sha256:165d478330693da4c5cc398cde8fbafd12991cf9b360c48d7afb600d179b59ea",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "differ-165d478330693da4c5cc398cde8fbafd12991cf9b360c48d7afb600d179b59ea",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 496885.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/c8144ea4f728478b8e2bfdfcb15a9784",
        "cluster_name": "app",
        "service_name": "differ"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:af8788e@sha256:71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "runner-ci",
                    "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
      "creationTimestamp": [
        1797936855,
        1797936862,
        1797936863
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 3,
        "now": 3
      },
      "flow_name": "runner-ci",
      "git_commit": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
      "commit_url": "https://github.com/cyber-dojo/runner/commit/af8788ed0538d3a8e1b80fdd498aea2beea868fa",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea?artifact_id=b8441a8d-639c-4584-81db-385ec082",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/runner/compare/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6...af8788ed0538d3a8e1b80fdd498aea2beea868fa",
        "previous_git_commit": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
        "previous_git_commit_url": "https://github.com/cyber-dojo/runner/commit/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
        "previous_fingerprint": "47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:c3f4a78@sha256:47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
        "previous_template_reference_name": "runner"
      },
      "commit_lead_time": 4217.0,
      "flows": [
        {
          "flow_name": "runner-ci",
          "trail_name": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
          "template_reference_name": "runner",
          "git_commit": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
          "commit_url": "https://github.com/cyber-dojo/runner/commit/af8788ed0538d3a8e1b80fdd498aea2beea868fa",
          "git_commit_info": {
            "sha1": "af8788ed0538d3a8e1b80fdd498aea2beea868fa",
            "message": "Dockerfile - Automated base-image update (#346)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797932638.0,
            "url": "https://github.com/cyber-dojo/runner/commit/af8788ed0538d3a8e1b80fdd498aea2beea868fa"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea?artifact_id=b8441a8d-639c-4584-81db-385ec082",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/runner/compare/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6...af8788ed0538d3a8e1b80fdd498aea2beea868fa",
            "previous_git_commit": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/runner/commit/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
            "previous_fingerprint": "47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:c3f4a78@sha256:47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 4217.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "runner",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea?artifact_id=3c723a14-90f5-449a-99e0-cb0c9bb8",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:c3f4a78@sha256:47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 448876.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
          "template_reference_name": "runner",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea?artifact_id=fd81605a-396c-4107-9d06-ffa7f927",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/359c98460f5c3aefb136a77eef08d1be4c4ca08d...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "359c98460f5c3aefb136a77eef08d1be4c4ca08d",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/359c98460f5c3aefb136a77eef08d1be4c4ca08d",
            "previous_fingerprint": "5cbe7d6eb91af8e485c9c87a2c9abfcada9773e8773da11b002f50639c2b0845",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:6131d76@sha256:5cbe7d6eb91af8e485c9c87a2c9abfcada9773e8773da11b002f50639c2b0845",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "runner-5cbe7d6eb91af8e485c9c87a2c9abfcada9773e8773da11b002f50639c2b0845",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 496847.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "runner-71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea",
          "template_reference_name": "runner",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/71da8768a1fdced22b6acabd4266c99b1eca1505d6c48e3f19f92ec95ca394ea?artifact_id=f5094f20-e1a3-413d-9d02-d9d8132d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "184231596338774ed6f2bb342bc141fe3d3ea93e7d52246884402cced9274a17",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:799f82f@sha256:184231596338774ed6f2bb342bc141fe3d3ea93e7d52246884402cced9274a17",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "runner-184231596338774ed6f2bb342bc141fe3d3ea93e7d52246884402cced9274a17",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 496847.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/c10de7569b3f440d8f6349f4339fc321",
        "cluster_name": "app",
        "service_name": "runner"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:a447421@sha256:392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
      "creationTimestamp": [
        1797936637,
        1797936644,
        1797936646
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 3,
        "now": 3
      },
      "flow_name": "web-ci",
      "git_commit": "a44742116654970709c32c9341cf84fb42d078a7",
      "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e?artifact_id=3b7f02e8-7885-410a-923d-e49b3d53",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
        "previous_git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_fingerprint": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_template_reference_name": "web"
      },
      "commit_lead_time": 4089.0,
      "flows": [
        {
          "flow_name": "web-ci",
          "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
          "template_reference_name": "web",
          "git_commit": "a44742116654970709c32c9341cf84fb42d078a7",
          "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
          "git_commit_info": {
            "sha1": "a44742116654970709c32c9341cf84fb42d078a7",
            "message": "Dockerfile - Automated base-image update (#496)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797932548.0,
            "url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e?artifact_id=3b7f02e8-7885-410a-923d-e49b3d53",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/ce83f8355a98edb279b932d3ad8f84fe59281b69...a44742116654970709c32c9341cf84fb42d078a7",
            "previous_git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_fingerprint": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 4089.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "web",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e?artifact_id=9a0d5bb7-46ac-4169-8efe-95fa3706",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promotion-one-192",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 448658.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
          "template_reference_name": "web",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e?artifact_id=f017f040-47b4-4ca5-8240-f30eece1",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:236898f@sha256:e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 496629.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e",
          "template_reference_name": "web",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/392a9d5e8bf52deb4ed51f946d8e8efeffc2e1114c0f1857bdecd1f30940087e?artifact_id=b1f548cd-5765-4d66-b7a1-cc2af101",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_compliance_state": "NON-COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 496629.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/91cf22a059574b44804726584dd1b7a4",
        "cluster_name": "app",
        "service_name": "web"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:a447421@sha256:08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "dashboard-ci",
                    "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
      "creationTimestamp": [
        1797936645
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "dashboard-ci",
      "git_commit": "a44742116654970709c32c9341cf84fb42d078a7",
      "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f?artifact_id=4d15891c-bf4c-4b01-bc53-8964579b",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...a44742116654970709c32c9341cf84fb42d078a7",
        "previous_git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_template_reference_name": "dashboard"
      },
      "commit_lead_time": 4097.0,
      "flows": [
        {
          "flow_name": "dashboard-ci",
          "trail_name": "a44742116654970709c32c9341cf84fb42d078a7",
          "template_reference_name": "dashboard",
          "git_commit": "a44742116654970709c32c9341cf84fb42d078a7",
          "commit_url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7",
          "git_commit_info": {
            "sha1": "a44742116654970709c32c9341cf84fb42d078a7",
            "message": "Dockerfile - Automated base-image update (#496)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797932548.0,
            "url": "https://github.com/cyber-dojo/web/commit/a44742116654970709c32c9341cf84fb42d078a7"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f?artifact_id=4d15891c-bf4c-4b01-bc53-8964579b",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...a44742116654970709c32c9341cf84fb42d078a7",
            "previous_git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_template_reference_name": "dashboard"
          },
          "commit_lead_time": 4097.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "web",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f?artifact_id=d86dcf23-0f75-4fe1-801c-b5fd96b1",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promotion-one-192",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 448666.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
          "template_reference_name": "web",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f?artifact_id=3bd443e6-690c-43d3-8819-6e66882d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:236898f@sha256:e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 496637.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f",
          "template_reference_name": "web",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/08a4c4cf165d73ab8bb49b56f2a09bdc041de796540010ffdcd76eeb2a02843f?artifact_id=6e45d93e-d1fe-4a0a-991a-caca2a0e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_compliance_state": "NON-COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 496637.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/dd470b7115ca45568ab30f65f0df1886",
        "cluster_name": "app",
        "service_name": "dashboard"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:6d51866@sha256:412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "nginx-ci",
                    "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
      "creationTimestamp": [
        1797936636
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "nginx-ci",
      "git_commit": "6d51866eb16235b32adfea05b94675191a1ba9d3",
      "commit_url": "https://github.com/cyber-dojo/nginx/commit/6d51866eb16235b32adfea05b94675191a1ba9d3",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238?artifact_id=41d15931-08c5-4f69-a2de-91120a22",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/nginx/compare/4bfacc6c05013fa279f5d45e54f3af7ee7b735de...6d51866eb16235b32adfea05b94675191a1ba9d3",
        "previous_git_commit": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
        "previous_git_commit_url": "https://github.com/cyber-dojo/nginx/commit/4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
        "previous_fingerprint": "226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:4bfacc6@sha256:226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
        "previous_template_reference_name": "nginx"
      },
      "commit_lead_time": 2593.0,
      "flows": [
        {
          "flow_name": "nginx-ci",
          "trail_name": "6d51866eb16235b32adfea05b94675191a1ba9d3",
          "template_reference_name": "nginx",
          "git_commit": "6d51866eb16235b32adfea05b94675191a1ba9d3",
          "commit_url": "https://github.com/cyber-dojo/nginx/commit/6d51866eb16235b32adfea05b94675191a1ba9d3",
          "git_commit_info": {
            "sha1": "6d51866eb16235b32adfea05b94675191a1ba9d3",
            "message": "Merge pull request #199 from cyber-dojo/run-workflow-164\n\nRun workflow to fix busybox snyk vuln",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797934043.0,
            "url": "https://github.com/cyber-dojo/nginx/commit/6d51866eb16235b32adfea05b94675191a1ba9d3"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238?artifact_id=41d15931-08c5-4f69-a2de-91120a22",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/nginx/compare/4bfacc6c05013fa279f5d45e54f3af7ee7b735de...6d51866eb16235b32adfea05b94675191a1ba9d3",
            "previous_git_commit": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
            "previous_git_commit_url": "https://github.com/cyber-dojo/nginx/commit/4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
            "previous_fingerprint": "226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:4bfacc6@sha256:226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 2593.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "nginx",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238?artifact_id=32b12eb9-d94e-4cbe-9b43-b9323882",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:4bfacc6@sha256:226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 448657.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
          "template_reference_name": "nginx",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238?artifact_id=3e787bb1-fb6e-49c6-9f67-98ee562c",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "aa63057d266fea8e2336b5d046a85889dd2ec37023cb81a465f6fff6c999c2c5",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:bd3938c@sha256:aa63057d266fea8e2336b5d046a85889dd2ec37023cb81a465f6fff6c999c2c5",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "nginx-aa63057d266fea8e2336b5d046a85889dd2ec37023cb81a465f6fff6c999c2c5",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 496628.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "nginx-412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238",
          "template_reference_name": "nginx",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/412e0983878db5cf7a59d1a72179df6f86716b7666ab1c027bc01d997a27f238?artifact_id=bf74888d-83ba-41ce-9b8f-cfb0afd4",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "7acc042e14f2b5d32bffdf245459315adcc54a913c861b18826f76b4d07fa329",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:a173ddb@sha256:7acc042e14f2b5d32bffdf245459315adcc54a913c861b18826f76b4d07fa329",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "nginx-7acc042e14f2b5d32bffdf245459315adcc54a913c861b18826f76b4d07fa329",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 496628.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/2ff9008e5c6843e5a9730e1a11fdceea",
        "cluster_name": "app",
        "service_name": "nginx"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fc2eec9@sha256:bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
      "compliant": true,
      "deployments": [],
      "policy_decisions": [
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"production-promotion\""
                  },
                  "name": "snyk-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "production-promotion"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": true,
                  "exceptions": []
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0002"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                }
              ]
            }
          ],
          "policy_name": "provenance"
        },
        {
          "policy_version": 3,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.tags.kind == \"build\""
                  },
                  "name": "*",
                  "type": "pull_request",
                  "must_be_compliant": true,
                  "for_control": null
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null
                  }
                }
              ]
            }
          ],
          "policy_name": "pull-request"
        },
        {
          "policy_version": 4,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "attestation",
                "definition": {
                  "if": {
                    "text": "flow.name == \"snyk-aws-prod-per-artifact\""
                  },
                  "name": "snyk-container-scan",
                  "type": "decision",
                  "must_be_compliant": true,
                  "for_control": "SDLC-CTRL-0022"
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                }
              ]
            }
          ],
          "policy_name": "snyk-scan-aws-prod"
        },
        {
          "policy_version": 2,
          "status": "COMPLIANT",
          "rule_evaluations": [
            {
              "rule": {
                "type": "provenance",
                "definition": {
                  "required": false,
                  "exceptions": []
                }
              },
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": null
                  }
                }
              ]
            },
            {
              "rule": {
                "type": "trail-compliance",
                "definition": {
                  "required": true,
                  "exceptions": [
                    {
                      "if": {
                        "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                      }
                    }
                  ]
                }
              },
              "satisfied": true,
              "ignored": false,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "spooler-ci",
                    "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-50",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
                    "artifact_status": "COMPLIANT"
                  }
                }
              ]
            }
          ],
          "policy_name": "trail-compliance-aws-prod"
        }
      ],
      "reasons_for_incompliance": [],
      "fingerprint": "bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
      "creationTimestamp": [
        1797937137
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "spooler-ci",
      "git_commit": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
      "commit_url": "https://github.com/cyber-dojo/spooler/commit/fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637?artifact_id=245956e3-f811-44db-a7ba-197ac6b3",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/spooler/compare/cf82049835627ad4170d110c53d8fef9cfb6a940...fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
        "previous_git_commit": "cf82049835627ad4170d110c53d8fef9cfb6a940",
        "previous_git_commit_url": "https://github.com/cyber-dojo/spooler/commit/cf82049835627ad4170d110c53d8fef9cfb6a940",
        "previous_fingerprint": "4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:cf82049@sha256:4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
        "previous_template_reference_name": "spooler"
      },
      "commit_lead_time": 4772.0,
      "flows": [
        {
          "flow_name": "spooler-ci",
          "trail_name": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
          "template_reference_name": "spooler",
          "git_commit": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
          "commit_url": "https://github.com/cyber-dojo/spooler/commit/fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
          "git_commit_info": {
            "sha1": "fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
            "message": "Merge pull request #44 from cyber-dojo/update-base-image-9b85914\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797932365.0,
            "url": "https://github.com/cyber-dojo/spooler/commit/fc2eec99ba78efc01bae4607aaf4ec93cfc93454"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637?artifact_id=245956e3-f811-44db-a7ba-197ac6b3",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/spooler/compare/cf82049835627ad4170d110c53d8fef9cfb6a940...fc2eec99ba78efc01bae4607aaf4ec93cfc93454",
            "previous_git_commit": "cf82049835627ad4170d110c53d8fef9cfb6a940",
            "previous_git_commit_url": "https://github.com/cyber-dojo/spooler/commit/cf82049835627ad4170d110c53d8fef9cfb6a940",
            "previous_fingerprint": "4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:cf82049@sha256:4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 4772.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-50",
          "template_reference_name": "spooler",
          "git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
          "git_commit_info": {
            "sha1": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "message": "Merge pull request #22 from cyber-dojo/drop-compliance-render-check\n\nDrop the compliance render check",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797487979.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637?artifact_id=82e9e8bd-e517-4700-a81e-0df67998",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:cf82049@sha256:4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 449158.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "spooler-bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637",
          "template_reference_name": "spooler",
          "git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
          "git_commit_info": {
            "sha1": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "message": "Merge pull request #11 from cyber-dojo/evaluate-input-needs-no-token\n\nJudge vulns without a Kosli token",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1797440008.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/bc282b01f9e31d07ca5181e2f124a21720bd17097309c5526b07d493cfe31637?artifact_id=296b20ad-61bf-4f43-9db5-c2784262",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "9ef10b455706661560fee5c47aebcb592f0936fdaa1db1a0ad06590c6f39b86f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:5e4740c@sha256:9ef10b455706661560fee5c47aebcb592f0936fdaa1db1a0ad06590c6f39b86f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "spooler-9ef10b455706661560fee5c47aebcb592f0936fdaa1db1a0ad06590c6f39b86f",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 497129.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/b14f0e0b199744fc9c8c0ebf41c60ee1",
        "cluster_name": "app",
        "service_name": "spooler"
      }
    }
  ],
  "applied_policies": [
    {
      "id": "bdb8a802-a406-4c76-b289-3fe30be3",
      "name": "production-promotion",
      "version": 2,
      "policy_dump": {
        "schema_version": "1",
        "artifacts": {
          "provenance": {
            "required": false,
            "exceptions": []
          },
          "trail_compliance": {
            "required": false,
            "exceptions": []
          },
          "attestations": [
            {
              "if_condition": {
                "text": "flow.name == \"production-promotion\""
              },
              "name": "snyk-scan",
              "type": "decision",
              "must_be_compliant": true,
              "for_control": null
            }
          ]
        }
      },
      "failing_artifacts": []
    },
    {
      "id": "29f67c3c-1c1f-43f8-97e6-165a4080",
      "name": "provenance",
      "version": 3,
      "policy_dump": {
        "schema_version": "1",
        "artifacts": {
          "provenance": {
            "required": true,
            "exceptions": []
          },
          "trail_compliance": {
            "required": false,
            "exceptions": []
          },
          "attestations": [
            {
              "if_condition": {
                "text": "flow.tags.kind == \"build\""
              },
              "name": "*",
              "type": "decision",
              "must_be_compliant": true,
              "for_control": "SDLC-CTRL-0002"
            }
          ]
        }
      },
      "failing_artifacts": []
    },
    {
      "id": "0b0c4d5a-cc1f-4725-8f97-af256289",
      "name": "pull-request",
      "version": 3,
      "policy_dump": {
        "schema_version": "1",
        "artifacts": {
          "provenance": {
            "required": false,
            "exceptions": []
          },
          "trail_compliance": {
            "required": false,
            "exceptions": []
          },
          "attestations": [
            {
              "if_condition": {
                "text": "flow.tags.kind == \"build\""
              },
              "name": "*",
              "type": "pull_request",
              "must_be_compliant": true,
              "for_control": null
            }
          ]
        }
      },
      "failing_artifacts": []
    },
    {
      "id": "93d8505f-bce5-4c7c-a2c8-f98236c8",
      "name": "snyk-scan-aws-prod",
      "version": 4,
      "policy_dump": {
        "schema_version": "1",
        "artifacts": {
          "provenance": {
            "required": false,
            "exceptions": []
          },
          "trail_compliance": {
            "required": false,
            "exceptions": []
          },
          "attestations": [
            {
              "if_condition": {
                "text": "flow.name == \"snyk-aws-prod-per-artifact\""
              },
              "name": "snyk-container-scan",
              "type": "decision",
              "must_be_compliant": true,
              "for_control": "SDLC-CTRL-0022"
            }
          ]
        }
      },
      "failing_artifacts": []
    },
    {
      "id": "ce498d25-69dc-4f30-a71e-aa333990",
      "name": "trail-compliance-aws-prod",
      "version": 2,
      "policy_dump": {
        "schema_version": "1",
        "artifacts": {
          "provenance": {
            "required": false,
            "exceptions": []
          },
          "trail_compliance": {
            "required": true,
            "exceptions": [
              {
                "if_condition": {
                  "text": "exists(flow.tags.env) and flow.tags.env != \"aws-prod\""
                }
              }
            ]
          },
          "attestations": []
        }
      },
      "failing_artifacts": []
    }
  ]
}
```

</div>
</Accordion>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="get the latest snapshot of an environment">
```shell
kosli get snapshot yourEnvironmentName

```
</Accordion>
<Accordion title="get the SECOND latest snapshot of an environment">
```shell
kosli get snapshot yourEnvironmentName~1

```
</Accordion>
<Accordion title="get the snapshot number 23 of an environment">
```shell
kosli get snapshot yourEnvironmentName#23

```
</Accordion>
<Accordion title="get the environment snapshot at midday (UTC), on valentine's day of 2023">
```shell
kosli get snapshot yourEnvironmentName@{2023-02-14T12:00:00}

```
</Accordion>
<Accordion title="get the environment snapshot based on a relative time">
```shell
kosli get snapshot yourEnvironmentName@{3.weeks.ago}
```
</Accordion>
</AccordionGroup>

