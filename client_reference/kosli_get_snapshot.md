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

To view a live example of 'kosli get snapshot' you can run the command below (for the [cyber-dojo](https://app.kosli.com/cyber-dojo) demo organization).

```shell
export KOSLI_ORG=cyber-dojo
# The API token below is read-only
export KOSLI_API_TOKEN=Pj_XT2deaVA6V1qrTlthuaWsmjVt4eaHQwqnwqjRO3A
kosli get snapshot aws-prod --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
{
  "index": 5712,
  "is_latest": true,
  "next_snapshot_timestamp": null,
  "artifact_compliance_count": {
    "true": 11,
    "false": 0,
    "null": 0
  },
  "timestamp": 1797265320.2122965,
  "type": "ECS",
  "compliant": true,
  "html_url": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5712",
  "artifacts": [
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:b7df57e@sha256:337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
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
      "fingerprint": "337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
      "creationTimestamp": [
        1797263848
      ],
      "pods": null,
      "annotation": {
        "type": "updated-provenance",
        "was": 1,
        "now": 1
      },
      "flow_name": "creator-ci",
      "git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
      "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d?artifact_id=11969900-2a94-47d9-ac57-cc0afbdc",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/2b1ae19dd21f42e8c725021e4be3130cfe328a8f...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_git_commit": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "previous_fingerprint": "912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2b1ae19@sha256:912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "previous_template_reference_name": "creator"
      },
      "commit_lead_time": 1496.0,
      "flows": [
        {
          "flow_name": "creator-ci",
          "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "template_reference_name": "creator",
          "git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "git_commit_info": {
            "sha1": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "message": "Let users choose the traffic-light colours (#490)\n\n* Let users choose the traffic-light colours\n\nUsers split over the colour-blind friendly\nrecolour of the traffic-lights. There are\nnow two RAG schemes: 2020 (luminous, the\ndefault) and 2026 (muted, colour-blind\nfriendly).\n\nA kata saves its choice in saver, picked\nin the Settings dialog. The dashboard and\nreview take ?rag_scheme=, else a cookie set\nby the dashboard bulb dropdown, else 2020.\nAn unknown value gets 2020 (Postel). Links\ncarry the opener scheme: kata to dashboard\nand dashboard to review.\n\nThe scheme sits on <html data-rag-scheme>;\nCSS vars and common/javascripts/rag_scheme\nfollow it, and switch it live. Images and\nfavicon come from per-scheme nginx dirs.\nDiff shading keeps its own colours.\n\nA failed option save now restores the old\nradio and shows an error dialog. The web\nbrowser tests run this commit dashboard.\n\nNeeds the saver rag_scheme option and the\nnginx scheme image dirs to be live first.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Move the shared view helpers out of AppBase\n\nThe rag_scheme image helper pushed AppBase\npast rubocop Metrics/ClassLength. partial,\nj and traffic_light_attrs exist only because\nthe views are shared by every app, so they\nare one concept: Web::ViewHelpers, mixed in\nwith helpers ViewHelpers.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Test the dashboard in its own workflow\n\nThe rag_scheme dashboard browser tests ran\nin web, pinned to a dashboard image tagged\nwith web HEAD. In CI only main-dashboard.yml\nbuilds that image, and its path filter often\nskips it, so web client tests failed with\nNo such image.\n\nEach workflow now tests only the image it\nbuilds, as creator already does. The tests\nmove to app-dashboard/test/client, read the\ncopied-in group LyQpFr, and run via make\ndashboard_test_client, a client-tests job\nthe sdlc-control-gate waits on. Web stack\ndrops the dashboard pin and container.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n---------\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797262352.0,
            "url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d?artifact_id=11969900-2a94-47d9-ac57-cc0afbdc",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/2b1ae19dd21f42e8c725021e4be3130cfe328a8f...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_git_commit": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
            "previous_fingerprint": "912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2b1ae19@sha256:912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
            "previous_template_reference_name": "creator"
          },
          "commit_lead_time": 1496.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-48",
          "template_reference_name": "web",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d?artifact_id=dc89333c-2ae7-4588-9fdf-6e4bbb6f",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2b1ae19@sha256:912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 5614576.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
          "template_reference_name": "web",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d?artifact_id=32b6896a-1b61-4f22-a03e-4a730eba",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:236898f@sha256:e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 2278343.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d",
          "template_reference_name": "web",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/337631b9d8608569cf0647d62546aa3886997d74b16deee0a5aabcf2a9c7793d?artifact_id=6f3f02c7-fea5-4412-a9be-6d98ab5d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:049c9e0@sha256:8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 2278343.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/7b5ed8b708204d67b685a9780ccb024a",
        "cluster_name": "app",
        "service_name": "creator"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:0479b92@sha256:1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
                    "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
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
      "fingerprint": "1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
      "creationTimestamp": [
        1797259648
      ],
      "pods": null,
      "annotation": {
        "type": "changed",
        "was": 1,
        "now": 1
      },
      "flow_name": "spooler-ci",
      "git_commit": "0479b92f46d820e77af85022e65b2706c435f260",
      "commit_url": "https://github.com/cyber-dojo/spooler/commit/0479b92f46d820e77af85022e65b2706c435f260",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1?artifact_id=35a6973f-8237-4a1f-93ec-e5c70999",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/spooler/compare/fd8d7f25ea6a1170afe7545f632ff8863bdb0690...0479b92f46d820e77af85022e65b2706c435f260",
        "previous_git_commit": "fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
        "previous_git_commit_url": "https://github.com/cyber-dojo/spooler/commit/fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
        "previous_fingerprint": "f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fd8d7f2@sha256:f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
        "previous_template_reference_name": "spooler"
      },
      "commit_lead_time": 19528.0,
      "flows": [
        {
          "flow_name": "spooler-ci",
          "trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
          "template_reference_name": "spooler",
          "git_commit": "0479b92f46d820e77af85022e65b2706c435f260",
          "commit_url": "https://github.com/cyber-dojo/spooler/commit/0479b92f46d820e77af85022e65b2706c435f260",
          "git_commit_info": {
            "sha1": "0479b92f46d820e77af85022e65b2706c435f260",
            "message": "Merge pull request #38 from cyber-dojo/update-base-image-9408cda\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797240120.0,
            "url": "https://github.com/cyber-dojo/spooler/commit/0479b92f46d820e77af85022e65b2706c435f260"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1?artifact_id=35a6973f-8237-4a1f-93ec-e5c70999",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/spooler/compare/fd8d7f25ea6a1170afe7545f632ff8863bdb0690...0479b92f46d820e77af85022e65b2706c435f260",
            "previous_git_commit": "fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
            "previous_git_commit_url": "https://github.com/cyber-dojo/spooler/commit/fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
            "previous_fingerprint": "f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fd8d7f2@sha256:f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "fd8d7f25ea6a1170afe7545f632ff8863bdb0690",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 19528.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "spooler",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1?artifact_id=85e170f6-3684-4330-8836-d6196568",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:fd8d7f2@sha256:f118acad38e2aa39a0b46c2776f75bfc88ac776c46493d686ab58d21d2d86271",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-46",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 5610376.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
          "template_reference_name": "spooler",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1?artifact_id=49e395e8-eed8-4940-b388-84c02f26",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "9ef10b455706661560fee5c47aebcb592f0936fdaa1db1a0ad06590c6f39b86f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:5e4740c@sha256:9ef10b455706661560fee5c47aebcb592f0936fdaa1db1a0ad06590c6f39b86f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "spooler-9ef10b455706661560fee5c47aebcb592f0936fdaa1db1a0ad06590c6f39b86f",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 2274143.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "spooler-1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
          "template_reference_name": "spooler",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1?artifact_id=e317461a-b698-4fd7-a853-abfe3735",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "84e72f5e570c0c2f42a47c492c5cf8d212ba6c5e78a5152258c9e5f5e81563f7",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:56e2a91@sha256:84e72f5e570c0c2f42a47c492c5cf8d212ba6c5e78a5152258c9e5f5e81563f7",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "spooler-84e72f5e570c0c2f42a47c492c5cf8d212ba6c5e78a5152258c9e5f5e81563f7",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 2274143.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/a3b2e94e2b664e28bc3f93667f1aceb8",
        "cluster_name": "app",
        "service_name": "spooler"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:b7df57e@sha256:872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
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
      "fingerprint": "872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
      "creationTimestamp": [
        1797263858,
        1797263859,
        1797263867
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 3,
        "now": 3
      },
      "flow_name": "web-ci",
      "git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
      "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f?artifact_id=ff317999-7f5d-4a08-9f3f-995ad5bd",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/64a990a32de2ec7579d264d2852c1009018446a6...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_git_commit": "64a990a32de2ec7579d264d2852c1009018446a6",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/64a990a32de2ec7579d264d2852c1009018446a6",
        "previous_fingerprint": "14b1f5910b9b9ae38f7b28f5807d22b9c1276814952dc47eba20b238f0ac41db",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:64a990a@sha256:14b1f5910b9b9ae38f7b28f5807d22b9c1276814952dc47eba20b238f0ac41db",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "64a990a32de2ec7579d264d2852c1009018446a6",
        "previous_template_reference_name": "web"
      },
      "commit_lead_time": 1506.0,
      "flows": [
        {
          "flow_name": "web-ci",
          "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "template_reference_name": "web",
          "git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "git_commit_info": {
            "sha1": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "message": "Let users choose the traffic-light colours (#490)\n\n* Let users choose the traffic-light colours\n\nUsers split over the colour-blind friendly\nrecolour of the traffic-lights. There are\nnow two RAG schemes: 2020 (luminous, the\ndefault) and 2026 (muted, colour-blind\nfriendly).\n\nA kata saves its choice in saver, picked\nin the Settings dialog. The dashboard and\nreview take ?rag_scheme=, else a cookie set\nby the dashboard bulb dropdown, else 2020.\nAn unknown value gets 2020 (Postel). Links\ncarry the opener scheme: kata to dashboard\nand dashboard to review.\n\nThe scheme sits on <html data-rag-scheme>;\nCSS vars and common/javascripts/rag_scheme\nfollow it, and switch it live. Images and\nfavicon come from per-scheme nginx dirs.\nDiff shading keeps its own colours.\n\nA failed option save now restores the old\nradio and shows an error dialog. The web\nbrowser tests run this commit dashboard.\n\nNeeds the saver rag_scheme option and the\nnginx scheme image dirs to be live first.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Move the shared view helpers out of AppBase\n\nThe rag_scheme image helper pushed AppBase\npast rubocop Metrics/ClassLength. partial,\nj and traffic_light_attrs exist only because\nthe views are shared by every app, so they\nare one concept: Web::ViewHelpers, mixed in\nwith helpers ViewHelpers.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Test the dashboard in its own workflow\n\nThe rag_scheme dashboard browser tests ran\nin web, pinned to a dashboard image tagged\nwith web HEAD. In CI only main-dashboard.yml\nbuilds that image, and its path filter often\nskips it, so web client tests failed with\nNo such image.\n\nEach workflow now tests only the image it\nbuilds, as creator already does. The tests\nmove to app-dashboard/test/client, read the\ncopied-in group LyQpFr, and run via make\ndashboard_test_client, a client-tests job\nthe sdlc-control-gate waits on. Web stack\ndrops the dashboard pin and container.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n---------\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797262352.0,
            "url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f?artifact_id=ff317999-7f5d-4a08-9f3f-995ad5bd",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/64a990a32de2ec7579d264d2852c1009018446a6...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_git_commit": "64a990a32de2ec7579d264d2852c1009018446a6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/64a990a32de2ec7579d264d2852c1009018446a6",
            "previous_fingerprint": "14b1f5910b9b9ae38f7b28f5807d22b9c1276814952dc47eba20b238f0ac41db",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:64a990a@sha256:14b1f5910b9b9ae38f7b28f5807d22b9c1276814952dc47eba20b238f0ac41db",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "64a990a32de2ec7579d264d2852c1009018446a6",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 1506.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-48",
          "template_reference_name": "web",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f?artifact_id=50cf1925-7af0-447a-8140-99f4845e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2b1ae19@sha256:912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 5614586.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
          "template_reference_name": "web",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f?artifact_id=717da40a-6c8f-4af2-a8c0-474b236a",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:236898f@sha256:e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 2278353.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
          "template_reference_name": "web",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f?artifact_id=f4a2bbe8-49a2-4dc4-804c-ca85af70",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:049c9e0@sha256:8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 2278353.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/90c8105f82174849bef285f2baa730ac",
        "cluster_name": "app",
        "service_name": "web"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:b7df57e@sha256:e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
                    "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-48",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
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
      "fingerprint": "e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
      "creationTimestamp": [
        1797263856
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "dashboard-ci",
      "git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
      "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218?artifact_id=32a89ef2-77a7-47e7-bd91-cd019676",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/2b1ae19dd21f42e8c725021e4be3130cfe328a8f...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_git_commit": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "previous_fingerprint": "607215afda62d3015ce2a4b53c9fd0b5408eb11b2e6e81962f2d2b4ae20c1f97",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2b1ae19@sha256:607215afda62d3015ce2a4b53c9fd0b5408eb11b2e6e81962f2d2b4ae20c1f97",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
        "previous_template_reference_name": "dashboard"
      },
      "commit_lead_time": 1504.0,
      "flows": [
        {
          "flow_name": "dashboard-ci",
          "trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "template_reference_name": "dashboard",
          "git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
          "git_commit_info": {
            "sha1": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "message": "Let users choose the traffic-light colours (#490)\n\n* Let users choose the traffic-light colours\n\nUsers split over the colour-blind friendly\nrecolour of the traffic-lights. There are\nnow two RAG schemes: 2020 (luminous, the\ndefault) and 2026 (muted, colour-blind\nfriendly).\n\nA kata saves its choice in saver, picked\nin the Settings dialog. The dashboard and\nreview take ?rag_scheme=, else a cookie set\nby the dashboard bulb dropdown, else 2020.\nAn unknown value gets 2020 (Postel). Links\ncarry the opener scheme: kata to dashboard\nand dashboard to review.\n\nThe scheme sits on <html data-rag-scheme>;\nCSS vars and common/javascripts/rag_scheme\nfollow it, and switch it live. Images and\nfavicon come from per-scheme nginx dirs.\nDiff shading keeps its own colours.\n\nA failed option save now restores the old\nradio and shows an error dialog. The web\nbrowser tests run this commit dashboard.\n\nNeeds the saver rag_scheme option and the\nnginx scheme image dirs to be live first.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Move the shared view helpers out of AppBase\n\nThe rag_scheme image helper pushed AppBase\npast rubocop Metrics/ClassLength. partial,\nj and traffic_light_attrs exist only because\nthe views are shared by every app, so they\nare one concept: Web::ViewHelpers, mixed in\nwith helpers ViewHelpers.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Test the dashboard in its own workflow\n\nThe rag_scheme dashboard browser tests ran\nin web, pinned to a dashboard image tagged\nwith web HEAD. In CI only main-dashboard.yml\nbuilds that image, and its path filter often\nskips it, so web client tests failed with\nNo such image.\n\nEach workflow now tests only the image it\nbuilds, as creator already does. The tests\nmove to app-dashboard/test/client, read the\ncopied-in group LyQpFr, and run via make\ndashboard_test_client, a client-tests job\nthe sdlc-control-gate waits on. Web stack\ndrops the dashboard pin and container.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n---------\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797262352.0,
            "url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218?artifact_id=32a89ef2-77a7-47e7-bd91-cd019676",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/2b1ae19dd21f42e8c725021e4be3130cfe328a8f...b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_git_commit": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
            "previous_fingerprint": "607215afda62d3015ce2a4b53c9fd0b5408eb11b2e6e81962f2d2b4ae20c1f97",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2b1ae19@sha256:607215afda62d3015ce2a4b53c9fd0b5408eb11b2e6e81962f2d2b4ae20c1f97",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "2b1ae19dd21f42e8c725021e4be3130cfe328a8f",
            "previous_template_reference_name": "dashboard"
          },
          "commit_lead_time": 1504.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-48",
          "template_reference_name": "web",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218?artifact_id=5dff4fcf-0f9e-415a-a295-613e92bf",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2b1ae19@sha256:912c67e77e52b0432a9855abfac257f69ee4924c602503c6f211fb9e3d4c116d",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 5614584.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
          "template_reference_name": "web",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218?artifact_id=7e23e037-beab-4117-a877-6abed734",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:236898f@sha256:e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-e24bd03714d2e583a2196c0eaf82b2aad8eeecf73f29aec58875994b82f0f418",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 2278351.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
          "template_reference_name": "web",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218?artifact_id=114abf32-0964-40e7-9cbd-4df7c479",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:049c9e0@sha256:8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-8e6cf6d68a282eda6fc172398ea45a81cff03414bce74e1eedc530b4556bf55a",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 2278351.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/01ed9ab181c349b1be2b62100d9d937f",
        "cluster_name": "app",
        "service_name": "dashboard"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:0355c4e@sha256:efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
                    "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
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
      "fingerprint": "efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
      "creationTimestamp": [
        1797260211
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "nginx-ci",
      "git_commit": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
      "commit_url": "https://github.com/cyber-dojo/nginx/commit/0355c4ef3b176d892eb610feadfcf25ca4012ac1",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1?artifact_id=89bf46e1-5dc6-4d0b-a01b-522730d1",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/nginx/compare/fa3bec61816437f32d8f1ee86728de7addec9641...0355c4ef3b176d892eb610feadfcf25ca4012ac1",
        "previous_git_commit": "fa3bec61816437f32d8f1ee86728de7addec9641",
        "previous_git_commit_url": "https://github.com/cyber-dojo/nginx/commit/fa3bec61816437f32d8f1ee86728de7addec9641",
        "previous_fingerprint": "56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:fa3bec6@sha256:56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "fa3bec61816437f32d8f1ee86728de7addec9641",
        "previous_template_reference_name": "nginx"
      },
      "commit_lead_time": 2050.0,
      "flows": [
        {
          "flow_name": "nginx-ci",
          "trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
          "template_reference_name": "nginx",
          "git_commit": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
          "commit_url": "https://github.com/cyber-dojo/nginx/commit/0355c4ef3b176d892eb610feadfcf25ca4012ac1",
          "git_commit_info": {
            "sha1": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
            "message": "Merge pull request #193 from cyber-dojo/rag-scheme-images\n\nServe traffic-lights in both RAG colour schemes",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797258161.0,
            "url": "https://github.com/cyber-dojo/nginx/commit/0355c4ef3b176d892eb610feadfcf25ca4012ac1"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1?artifact_id=89bf46e1-5dc6-4d0b-a01b-522730d1",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/nginx/compare/fa3bec61816437f32d8f1ee86728de7addec9641...0355c4ef3b176d892eb610feadfcf25ca4012ac1",
            "previous_git_commit": "fa3bec61816437f32d8f1ee86728de7addec9641",
            "previous_git_commit_url": "https://github.com/cyber-dojo/nginx/commit/fa3bec61816437f32d8f1ee86728de7addec9641",
            "previous_fingerprint": "56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:fa3bec6@sha256:56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "fa3bec61816437f32d8f1ee86728de7addec9641",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 2050.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "nginx",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1?artifact_id=2e0dffb7-1270-4ea2-abf3-d65dab90",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:fa3bec6@sha256:56399163ccdd2f7cf6231e7fe478117d9b9d268d8b75d206a782bf59499fd4f2",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promotion-one-189",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 5610939.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
          "template_reference_name": "nginx",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1?artifact_id=632e58b9-dc96-4ae0-99cf-e3d89a26",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "aa63057d266fea8e2336b5d046a85889dd2ec37023cb81a465f6fff6c999c2c5",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:bd3938c@sha256:aa63057d266fea8e2336b5d046a85889dd2ec37023cb81a465f6fff6c999c2c5",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "nginx-aa63057d266fea8e2336b5d046a85889dd2ec37023cb81a465f6fff6c999c2c5",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 2274706.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "nginx-efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
          "template_reference_name": "nginx",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1?artifact_id=c1764c50-8bdd-44ed-ac5f-83a3744e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "7acc042e14f2b5d32bffdf245459315adcc54a913c861b18826f76b4d07fa329",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:a173ddb@sha256:7acc042e14f2b5d32bffdf245459315adcc54a913c861b18826f76b4d07fa329",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "nginx-7acc042e14f2b5d32bffdf245459315adcc54a913c861b18826f76b4d07fa329",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 2274706.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/8b58465e53c0441bb6d6943242f53680",
        "cluster_name": "app",
        "service_name": "nginx"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:c637efb@sha256:ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
                    "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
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
      "fingerprint": "ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
      "creationTimestamp": [
        1797260200
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "saver-ci",
      "git_commit": "c637efbc482cbf6cdb8b43da636f3fe614122021",
      "commit_url": "https://github.com/cyber-dojo/saver/commit/c637efbc482cbf6cdb8b43da636f3fe614122021",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024?artifact_id=6d82c5a5-5ce7-4ca7-8c12-52cb68cb",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/saver/compare/b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8...c637efbc482cbf6cdb8b43da636f3fe614122021",
        "previous_git_commit": "b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
        "previous_git_commit_url": "https://github.com/cyber-dojo/saver/commit/b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
        "previous_fingerprint": "fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:b8e67bc@sha256:fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
        "previous_template_reference_name": "saver"
      },
      "commit_lead_time": 1724.0,
      "flows": [
        {
          "flow_name": "saver-ci",
          "trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
          "template_reference_name": "saver",
          "git_commit": "c637efbc482cbf6cdb8b43da636f3fe614122021",
          "commit_url": "https://github.com/cyber-dojo/saver/commit/c637efbc482cbf6cdb8b43da636f3fe614122021",
          "git_commit_info": {
            "sha1": "c637efbc482cbf6cdb8b43da636f3fe614122021",
            "message": "Let each kata choose its traffic-light colours (#491)\n\nUsers split over the colour-blind friendly\nrecolour of the traffic-lights. A new\nrag_scheme option, 2020 or 2026, lets each\nkata keep the colours it prefers. 2020 is\nthe default, so existing katas look as\nthey always did.\n\nOptions come from one OPTIONS table, so\nnames, values and defaults cannot drift\napart. option_get returns the default for\na v2 kata whose options.json predates an\noption, rather than nil.\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797258476.0,
            "url": "https://github.com/cyber-dojo/saver/commit/c637efbc482cbf6cdb8b43da636f3fe614122021"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024?artifact_id=6d82c5a5-5ce7-4ca7-8c12-52cb68cb",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/saver/compare/b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8...c637efbc482cbf6cdb8b43da636f3fe614122021",
            "previous_git_commit": "b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
            "previous_git_commit_url": "https://github.com/cyber-dojo/saver/commit/b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
            "previous_fingerprint": "fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:b8e67bc@sha256:fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "b8e67bc3fdb8914bc28af4006c13a36cc8ec19c8",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 1724.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "saver",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024?artifact_id=6ef779a6-8747-4116-a3d0-19d31b86",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:b8e67bc@sha256:fc96b29e640b88dc57d0afdf6051e9758b357662349cec2252a441c5df9de4f5",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-46",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 5610928.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
          "template_reference_name": "saver",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024?artifact_id=873a3ed0-fd10-432b-9449-56e8878e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "9cfef3281fc531a3c5a5a00ed8a67256e1b954b5271b03936808623960afebfc",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:7c4708f@sha256:9cfef3281fc531a3c5a5a00ed8a67256e1b954b5271b03936808623960afebfc",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "saver-9cfef3281fc531a3c5a5a00ed8a67256e1b954b5271b03936808623960afebfc",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 2274695.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "saver-ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
          "template_reference_name": "saver",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024?artifact_id=df4515a4-accf-41ac-aaae-03bf11ff",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "bf2ba4d3c86d36c8b8be1a651a04c4824efa68e2be3df0386ce57f37e537c31f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:787de90@sha256:bf2ba4d3c86d36c8b8be1a651a04c4824efa68e2be3df0386ce57f37e537c31f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "saver-bf2ba4d3c86d36c8b8be1a651a04c4824efa68e2be3df0386ce57f37e537c31f",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 2274695.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/b6765a6b794e4aafba58d5976706f17e",
        "cluster_name": "app",
        "service_name": "saver"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:cd34830@sha256:c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
                    "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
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
      "fingerprint": "c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
      "creationTimestamp": [
        1797260132
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "differ-ci",
      "git_commit": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
      "commit_url": "https://github.com/cyber-dojo/differ/commit/cd348305ef018f74c515bb3e96e5249ba7f446e2",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3?artifact_id=04606af2-e055-493c-a2d1-6a2e0fcf",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/differ/compare/fef125685db7b8031c7b5b49280bbf9051abd74e...cd348305ef018f74c515bb3e96e5249ba7f446e2",
        "previous_git_commit": "fef125685db7b8031c7b5b49280bbf9051abd74e",
        "previous_git_commit_url": "https://github.com/cyber-dojo/differ/commit/fef125685db7b8031c7b5b49280bbf9051abd74e",
        "previous_fingerprint": "249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:fef1256@sha256:249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "fef125685db7b8031c7b5b49280bbf9051abd74e",
        "previous_template_reference_name": "differ"
      },
      "commit_lead_time": 19099.0,
      "flows": [
        {
          "flow_name": "differ-ci",
          "trail_name": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
          "template_reference_name": "differ",
          "git_commit": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
          "commit_url": "https://github.com/cyber-dojo/differ/commit/cd348305ef018f74c515bb3e96e5249ba7f446e2",
          "git_commit_info": {
            "sha1": "cd348305ef018f74c515bb3e96e5249ba7f446e2",
            "message": "Dockerfile - Automated base-image update (#546)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797241033.0,
            "url": "https://github.com/cyber-dojo/differ/commit/cd348305ef018f74c515bb3e96e5249ba7f446e2"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3?artifact_id=04606af2-e055-493c-a2d1-6a2e0fcf",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/differ/compare/fef125685db7b8031c7b5b49280bbf9051abd74e...cd348305ef018f74c515bb3e96e5249ba7f446e2",
            "previous_git_commit": "fef125685db7b8031c7b5b49280bbf9051abd74e",
            "previous_git_commit_url": "https://github.com/cyber-dojo/differ/commit/fef125685db7b8031c7b5b49280bbf9051abd74e",
            "previous_fingerprint": "249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:fef1256@sha256:249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "fef125685db7b8031c7b5b49280bbf9051abd74e",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 19099.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "differ",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3?artifact_id=289f4804-5d89-417e-a371-4d6805a5",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:fef1256@sha256:249602ddeee044dd8235458ab5c9b91f12633cf919e2af1255d83255cb7b4547",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-46",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 5610860.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
          "template_reference_name": "differ",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3?artifact_id=828da04a-b446-4a97-910f-d3f45ecd",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "f61d363b12c540302c97e4f694c76edc6fcb594852e2dcdb8ce92d2d22521409",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:2e9bd96@sha256:f61d363b12c540302c97e4f694c76edc6fcb594852e2dcdb8ce92d2d22521409",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "differ-f61d363b12c540302c97e4f694c76edc6fcb594852e2dcdb8ce92d2d22521409",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 2274627.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "differ-c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3",
          "template_reference_name": "differ",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/c3477defdd708699656920454ede9595236a340d87982e03c46af29e6a1a03e3?artifact_id=fc19b0bc-6001-49c5-9653-2751af52",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "165d478330693da4c5cc398cde8fbafd12991cf9b360c48d7afb600d179b59ea",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:6b3ef8b@sha256:165d478330693da4c5cc398cde8fbafd12991cf9b360c48d7afb600d179b59ea",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "differ-165d478330693da4c5cc398cde8fbafd12991cf9b360c48d7afb600d179b59ea",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 2274627.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/1d9381d503a44a6aa506fefa024dff7b",
        "cluster_name": "app",
        "service_name": "differ"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5dc7497@sha256:a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
                    "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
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
      "fingerprint": "a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
      "creationTimestamp": [
        1797260114
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "exercises-start-points-ci",
      "git_commit": "5dc749783cc9007842d097dd8951bce7c3f2d387",
      "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/5dc749783cc9007842d097dd8951bce7c3f2d387",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446?artifact_id=46fd36a8-240c-4654-9d9c-b795d05a",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/exercises-start-points/compare/0f0ac604f10c90ed4a56f14546975fb352ed1c07...5dc749783cc9007842d097dd8951bce7c3f2d387",
        "previous_git_commit": "0f0ac604f10c90ed4a56f14546975fb352ed1c07",
        "previous_git_commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/0f0ac604f10c90ed4a56f14546975fb352ed1c07",
        "previous_fingerprint": "434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:0f0ac60@sha256:434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "0f0ac604f10c90ed4a56f14546975fb352ed1c07",
        "previous_template_reference_name": "exercises-start-points"
      },
      "commit_lead_time": 18980.0,
      "flows": [
        {
          "flow_name": "exercises-start-points-ci",
          "trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
          "template_reference_name": "exercises-start-points",
          "git_commit": "5dc749783cc9007842d097dd8951bce7c3f2d387",
          "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/5dc749783cc9007842d097dd8951bce7c3f2d387",
          "git_commit_info": {
            "sha1": "5dc749783cc9007842d097dd8951bce7c3f2d387",
            "message": "Merge pull request #164 from cyber-dojo/update-base-image-650848c\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797241134.0,
            "url": "https://github.com/cyber-dojo/exercises-start-points/commit/5dc749783cc9007842d097dd8951bce7c3f2d387"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446?artifact_id=46fd36a8-240c-4654-9d9c-b795d05a",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/exercises-start-points/compare/0f0ac604f10c90ed4a56f14546975fb352ed1c07...5dc749783cc9007842d097dd8951bce7c3f2d387",
            "previous_git_commit": "0f0ac604f10c90ed4a56f14546975fb352ed1c07",
            "previous_git_commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/0f0ac604f10c90ed4a56f14546975fb352ed1c07",
            "previous_fingerprint": "434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:0f0ac60@sha256:434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "0f0ac604f10c90ed4a56f14546975fb352ed1c07",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 18980.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "exercises-start-points",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446?artifact_id=ad1377a5-a2e3-400e-815a-6b1740bd",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:0f0ac60@sha256:434e9b4f93623576650809d96a3f1aa6423827ad1bdba622ab822301085ec666",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-46",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 5610842.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
          "template_reference_name": "exercises-start-points",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446?artifact_id=ed644b47-8da5-4357-a1c9-e2d09921",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "bc1dae4e8ce742e027a6dc6b68e44c65361cd48e588483d3fd9f6d6911a84c31",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:d01bb39@sha256:bc1dae4e8ce742e027a6dc6b68e44c65361cd48e588483d3fd9f6d6911a84c31",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "exercises-start-points-bc1dae4e8ce742e027a6dc6b68e44c65361cd48e588483d3fd9f6d6911a84c31",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 2274609.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "exercises-start-points-a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
          "template_reference_name": "exercises-start-points",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446?artifact_id=9a5e5ded-d0af-49de-8a84-a606543c",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "93747ec121d5e2dfde7c3528cae4a90bea44818c16184ad382c9e7ad8fed1bc9",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:530926a@sha256:93747ec121d5e2dfde7c3528cae4a90bea44818c16184ad382c9e7ad8fed1bc9",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "exercises-start-points-93747ec121d5e2dfde7c3528cae4a90bea44818c16184ad382c9e7ad8fed1bc9",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 2274609.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/81c16d18f8fe4af2a3fca1cb15b5c09e",
        "cluster_name": "app",
        "service_name": "exercises-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:764a8d1@sha256:5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
                    "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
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
      "fingerprint": "5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
      "creationTimestamp": [
        1797259885,
        1797259885,
        1797259887
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 3,
        "now": 3
      },
      "flow_name": "runner-ci",
      "git_commit": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
      "commit_url": "https://github.com/cyber-dojo/runner/commit/764a8d1ae459ed46260eb17321b6a10fdf65aa61",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c?artifact_id=5e994da7-e1d4-4a40-80c6-52b41623",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/runner/compare/37c1a581c652d9ef017db662f3c8a4b201b71c09...764a8d1ae459ed46260eb17321b6a10fdf65aa61",
        "previous_git_commit": "37c1a581c652d9ef017db662f3c8a4b201b71c09",
        "previous_git_commit_url": "https://github.com/cyber-dojo/runner/commit/37c1a581c652d9ef017db662f3c8a4b201b71c09",
        "previous_fingerprint": "a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:37c1a58@sha256:a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "37c1a581c652d9ef017db662f3c8a4b201b71c09",
        "previous_template_reference_name": "runner"
      },
      "commit_lead_time": 18870.0,
      "flows": [
        {
          "flow_name": "runner-ci",
          "trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
          "template_reference_name": "runner",
          "git_commit": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
          "commit_url": "https://github.com/cyber-dojo/runner/commit/764a8d1ae459ed46260eb17321b6a10fdf65aa61",
          "git_commit_info": {
            "sha1": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
            "message": "Dockerfile - Automated base-image update (#340)\n\nCo-authored-by: JonJagger <JonJagger@users.noreply.github.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797241015.0,
            "url": "https://github.com/cyber-dojo/runner/commit/764a8d1ae459ed46260eb17321b6a10fdf65aa61"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c?artifact_id=5e994da7-e1d4-4a40-80c6-52b41623",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/runner/compare/37c1a581c652d9ef017db662f3c8a4b201b71c09...764a8d1ae459ed46260eb17321b6a10fdf65aa61",
            "previous_git_commit": "37c1a581c652d9ef017db662f3c8a4b201b71c09",
            "previous_git_commit_url": "https://github.com/cyber-dojo/runner/commit/37c1a581c652d9ef017db662f3c8a4b201b71c09",
            "previous_fingerprint": "a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:37c1a58@sha256:a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "37c1a581c652d9ef017db662f3c8a4b201b71c09",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 18870.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "runner",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c?artifact_id=403ca946-f430-4382-9ee9-d80d2366",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:37c1a58@sha256:a58e61ad43754c9b7c1b31056b450a7c4c15122074b0af54eaf2f547ebe61d39",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-46",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 5610613.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
          "template_reference_name": "runner",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c?artifact_id=14e3f8ac-fa3e-4a8b-a7db-ecc0d379",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/359c98460f5c3aefb136a77eef08d1be4c4ca08d...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "359c98460f5c3aefb136a77eef08d1be4c4ca08d",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/359c98460f5c3aefb136a77eef08d1be4c4ca08d",
            "previous_fingerprint": "5cbe7d6eb91af8e485c9c87a2c9abfcada9773e8773da11b002f50639c2b0845",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:6131d76@sha256:5cbe7d6eb91af8e485c9c87a2c9abfcada9773e8773da11b002f50639c2b0845",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "runner-5cbe7d6eb91af8e485c9c87a2c9abfcada9773e8773da11b002f50639c2b0845",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 2274380.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "runner-5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
          "template_reference_name": "runner",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c?artifact_id=a88b8cf7-9389-4af4-8f7f-430e89d6",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "184231596338774ed6f2bb342bc141fe3d3ea93e7d52246884402cced9274a17",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:799f82f@sha256:184231596338774ed6f2bb342bc141fe3d3ea93e7d52246884402cced9274a17",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "runner-184231596338774ed6f2bb342bc141fe3d3ea93e7d52246884402cced9274a17",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 2274380.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/a9e31caa1800429180843b8f807fabcb",
        "cluster_name": "app",
        "service_name": "runner"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:789cbca@sha256:5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
                    "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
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
      "fingerprint": "5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
      "creationTimestamp": [
        1797259878
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "custom-start-points-ci",
      "git_commit": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
      "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/789cbca4406774bf3ea41ecc7b364c8769ebd381",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02?artifact_id=1dc4f5e9-d342-4a3e-9723-25012f07",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/custom-start-points/compare/9efb32ea9284ce621603fd8c38f645c486743fad...789cbca4406774bf3ea41ecc7b364c8769ebd381",
        "previous_git_commit": "9efb32ea9284ce621603fd8c38f645c486743fad",
        "previous_git_commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/9efb32ea9284ce621603fd8c38f645c486743fad",
        "previous_fingerprint": "79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:9efb32e@sha256:79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "9efb32ea9284ce621603fd8c38f645c486743fad",
        "previous_template_reference_name": "custom-start-points"
      },
      "commit_lead_time": 18750.0,
      "flows": [
        {
          "flow_name": "custom-start-points-ci",
          "trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
          "template_reference_name": "custom-start-points",
          "git_commit": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
          "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/789cbca4406774bf3ea41ecc7b364c8769ebd381",
          "git_commit_info": {
            "sha1": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
            "message": "Merge pull request #161 from cyber-dojo/update-base-image-650848c\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797241128.0,
            "url": "https://github.com/cyber-dojo/custom-start-points/commit/789cbca4406774bf3ea41ecc7b364c8769ebd381"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02?artifact_id=1dc4f5e9-d342-4a3e-9723-25012f07",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/custom-start-points/compare/9efb32ea9284ce621603fd8c38f645c486743fad...789cbca4406774bf3ea41ecc7b364c8769ebd381",
            "previous_git_commit": "9efb32ea9284ce621603fd8c38f645c486743fad",
            "previous_git_commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/9efb32ea9284ce621603fd8c38f645c486743fad",
            "previous_fingerprint": "79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:9efb32e@sha256:79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "9efb32ea9284ce621603fd8c38f645c486743fad",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 18750.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "custom-start-points",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02?artifact_id=48dd1af6-dfe2-4091-a911-e1f2b4ab",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:9efb32e@sha256:79a96c20cc99071ac6ea985884521821a1f0c11e302e04934c3873e56307cdd9",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-46",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 5610606.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
          "template_reference_name": "custom-start-points",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02?artifact_id=c2946dd8-0487-4f71-b0f5-d70f6390",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "ed0b8b8cc04f951bc7224d792c9c68010388f9ebf3c45d9a5d375be3a68d0b2e",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:86c839e@sha256:ed0b8b8cc04f951bc7224d792c9c68010388f9ebf3c45d9a5d375be3a68d0b2e",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "custom-start-points-ed0b8b8cc04f951bc7224d792c9c68010388f9ebf3c45d9a5d375be3a68d0b2e",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 2274373.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "custom-start-points-5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
          "template_reference_name": "custom-start-points",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02?artifact_id=5b04badd-19b7-4178-a42d-3202d10e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "78753c1204076896b06cf85e8ae42fab94d4e07bc41cbf7be0b95756d3c6dd68",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:4726aea@sha256:78753c1204076896b06cf85e8ae42fab94d4e07bc41cbf7be0b95756d3c6dd68",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "custom-start-points-78753c1204076896b06cf85e8ae42fab94d4e07bc41cbf7be0b95756d3c6dd68",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 2274373.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/1097c594c2ae4d24ad6a8ae16b8f67c4",
        "cluster_name": "app",
        "service_name": "custom-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:7eefad9@sha256:235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
                    "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-47",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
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
      "fingerprint": "235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
      "creationTimestamp": [
        1797259653
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "languages-start-points-ci",
      "git_commit": "7eefad966f64b790f60299db8dde290a71db0855",
      "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/7eefad966f64b790f60299db8dde290a71db0855",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7?artifact_id=dbba491d-fa94-4140-81d3-092a6084",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/languages-start-points/compare/c8431462fd30460bd700d24c61be791721e44c70...7eefad966f64b790f60299db8dde290a71db0855",
        "previous_git_commit": "c8431462fd30460bd700d24c61be791721e44c70",
        "previous_git_commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/c8431462fd30460bd700d24c61be791721e44c70",
        "previous_fingerprint": "f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:c843146@sha256:f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "c8431462fd30460bd700d24c61be791721e44c70",
        "previous_template_reference_name": "languages-start-points"
      },
      "commit_lead_time": 18522.0,
      "flows": [
        {
          "flow_name": "languages-start-points-ci",
          "trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
          "template_reference_name": "languages-start-points",
          "git_commit": "7eefad966f64b790f60299db8dde290a71db0855",
          "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/7eefad966f64b790f60299db8dde290a71db0855",
          "git_commit_info": {
            "sha1": "7eefad966f64b790f60299db8dde290a71db0855",
            "message": "Merge pull request #312 from cyber-dojo/update-base-image-650848c\n\nMerge update-base-image into main",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797241131.0,
            "url": "https://github.com/cyber-dojo/languages-start-points/commit/7eefad966f64b790f60299db8dde290a71db0855"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7?artifact_id=dbba491d-fa94-4140-81d3-092a6084",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/languages-start-points/compare/c8431462fd30460bd700d24c61be791721e44c70...7eefad966f64b790f60299db8dde290a71db0855",
            "previous_git_commit": "c8431462fd30460bd700d24c61be791721e44c70",
            "previous_git_commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/c8431462fd30460bd700d24c61be791721e44c70",
            "previous_fingerprint": "f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:c843146@sha256:f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "c8431462fd30460bd700d24c61be791721e44c70",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 18522.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-47",
          "template_reference_name": "languages-start-points",
          "git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
          "git_commit_info": {
            "sha1": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "message": "Merge pull request #19 from cyber-dojo/cap-parallel-prod-applies\n\nCap promote-all prod applies at three at a time",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1791649272.0,
            "url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7?artifact_id=c545a69d-bdd6-4657-aa46-fd59f719",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:c843146@sha256:f872399b60ad6c1874390585f58cf4eeb18debec89aa90273ac30e3261be0bca",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-46",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 5610381.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
          "template_reference_name": "languages-start-points",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7?artifact_id=6a08aea5-4d7f-4748-b056-faf32093",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "040bd44819d9e92728fb3b338f6582d4345cd69df769c59e94c61ac0336ad909",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:5d1d4b6@sha256:040bd44819d9e92728fb3b338f6582d4345cd69df769c59e94c61ac0336ad909",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "languages-start-points-040bd44819d9e92728fb3b338f6582d4345cd69df769c59e94c61ac0336ad909",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 2274148.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "languages-start-points-235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
          "template_reference_name": "languages-start-points",
          "git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
          "commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
          "git_commit_info": {
            "sha1": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "message": "Merge pull request #8 from cyber-dojo/fail-find-artifacts-on-pipe-error\n\nSurface kosli failures and read the primary host",
            "author": "Jon Jagger <jon@kosli.com>",
            "branch": "main",
            "timestamp": 1794985505.0,
            "url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7?artifact_id=a8546e7c-56c3-4bc7-a738-03e8d8d6",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "7f5eef62f660c37096ee5dbf47f4da141c4a0777d7297ed060ecc12e401c30e0",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:bd40ecf@sha256:7f5eef62f660c37096ee5dbf47f4da141c4a0777d7297ed060ecc12e401c30e0",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "languages-start-points-7f5eef62f660c37096ee5dbf47f4da141c4a0777d7297ed060ecc12e401c30e0",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 2274148.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/081dbabf1bbf47a7bc8e96c7aebcf95a",
        "cluster_name": "app",
        "service_name": "languages-start-points"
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

