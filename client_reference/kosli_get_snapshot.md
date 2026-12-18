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
  "index": 5737,
  "is_latest": true,
  "next_snapshot_timestamp": null,
  "artifact_compliance_count": {
    "true": 11,
    "false": 0,
    "null": 0
  },
  "timestamp": 1797590580.1843028,
  "type": "ECS",
  "compliant": true,
  "html_url": "https://app.kosli.com/cyber-dojo/environments/aws-prod/snapshots/5737",
  "artifacts": [
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:ce83f83@sha256:15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "web-ci",
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-192",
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
      "fingerprint": "15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f",
      "creationTimestamp": [
        1797590511,
        1797590511,
        1797590518
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 3,
        "now": 3
      },
      "flow_name": "web-ci",
      "git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
      "commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f?artifact_id=7d7b4361-33c3-474a-b927-24e5a4b2",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_fingerprint": "46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:2add95d@sha256:46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_template_reference_name": "web"
      },
      "commit_lead_time": 5801.0,
      "flows": [
        {
          "flow_name": "web-ci",
          "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
          "template_reference_name": "web",
          "git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
          "commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
          "git_commit_info": {
            "sha1": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "message": "Tidying (#495)\n\n* Stop the edit-page editor wrapping at 110% zoom\n\nOn the edit page the file list and editor were\ninline-blocks inside a form, so a narrower\nviewport (eg browser zoom) wrapped the editor\nbelow the files. Review mode did not wrap\nbecause its columns sat in a flex row.\n\nBoth pages now share one .columns-row flex\nrow, with gutter and columns as its direct\nchildren, so the two layouts cannot drift.\n\nAlso rename the two stylesheets still using\na_b names to the a-b style all others use.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Return the enter page home once it is actioned\n\nStarting a new avatar, picking an existing one,\nor opening the dashboard each opened a new tab\nbut left the enter page lingering, which felt\nunfinished. Only the single-practice ok button\nwent home. All four now share one goHome().\n\nA full group, and a group no one has joined,\nstill stay put: their dialog shows on this\npage and nothing was opened.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Keep the file in view after a blank timed-out run\n\nEvery [test] selected the output tab. A run that\ntimed out usually printed nothing, so behind the\ntimed-out dialog the code area looked blank, as\nif the file had been emptied, and the learner had\nto click away and back to see their code again.\n\nOnly a timed-out run with blank output now skips\nthe output tab. Blank output can mean other\nthings too, so every other run still shows it.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n---------\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797584710.0,
            "url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f?artifact_id=7d7b4361-33c3-474a-b927-24e5a4b2",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_fingerprint": "46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:2add95d@sha256:46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 5801.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promotion-one-192",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/15eee525a55a57ff3138d5f33897fa07fecb18e438ef499711aa9aca4a51d31f?artifact_id=1cecee5e-4b14-43a8-95b4-8a0da701",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce83f83@sha256:c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": true,
            "previous_trail_name": "promotion-one-191",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 102532.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/f15ccadcc27349ffbe1019a8bacb8241",
        "cluster_name": "app",
        "service_name": "web"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:ce83f83@sha256:c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
              "satisfied": null,
              "ignored": true,
              "resolutions": [
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "creator-ci",
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
                    "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promotion-one-191",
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
      "fingerprint": "c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a",
      "creationTimestamp": [
        1797590442
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "creator-ci",
      "git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
      "commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a?artifact_id=bcb4e501-d5a3-4dab-898a-c1d70dfb",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
        "previous_git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_fingerprint": "312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2add95d@sha256:312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_template_reference_name": "creator"
      },
      "commit_lead_time": 5732.0,
      "flows": [
        {
          "flow_name": "creator-ci",
          "trail_name": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
          "template_reference_name": "creator",
          "git_commit": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
          "commit_url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69",
          "git_commit_info": {
            "sha1": "ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "message": "Tidying (#495)\n\n* Stop the edit-page editor wrapping at 110% zoom\n\nOn the edit page the file list and editor were\ninline-blocks inside a form, so a narrower\nviewport (eg browser zoom) wrapped the editor\nbelow the files. Review mode did not wrap\nbecause its columns sat in a flex row.\n\nBoth pages now share one .columns-row flex\nrow, with gutter and columns as its direct\nchildren, so the two layouts cannot drift.\n\nAlso rename the two stylesheets still using\na_b names to the a-b style all others use.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Return the enter page home once it is actioned\n\nStarting a new avatar, picking an existing one,\nor opening the dashboard each opened a new tab\nbut left the enter page lingering, which felt\nunfinished. Only the single-practice ok button\nwent home. All four now share one goHome().\n\nA full group, and a group no one has joined,\nstill stay put: their dialog shows on this\npage and nothing was opened.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n* Keep the file in view after a blank timed-out run\n\nEvery [test] selected the output tab. A run that\ntimed out usually printed nothing, so behind the\ntimed-out dialog the code area looked blank, as\nif the file had been emptied, and the learner had\nto click away and back to see their code again.\n\nOnly a timed-out run with blank output now skips\nthe output tab. Blank output can mean other\nthings too, so every other run still shows it.\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n\n---------\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797584710.0,
            "url": "https://github.com/cyber-dojo/web/commit/ce83f8355a98edb279b932d3ad8f84fe59281b69"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci/artifacts/c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a?artifact_id=bcb4e501-d5a3-4dab-898a-c1d70dfb",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/creator-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/2add95dda77a2b35085726ab459e80dbe476d695...ce83f8355a98edb279b932d3ad8f84fe59281b69",
            "previous_git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_fingerprint": "312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2add95d@sha256:312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_template_reference_name": "creator"
          },
          "commit_lead_time": 5732.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promotion-one-191",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/c9c2b0ee38df0f502444bf231a1f304006735813d4e6aba5d3fe0e46562d8e5a?artifact_id=1893552e-fe61-40c1-8554-f270eac1",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": true,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 102463.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/db6fd14f76c9435fae214e5019ac3ec5",
        "cluster_name": "app",
        "service_name": "creator"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:34b8394@sha256:e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
                    "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
      "fingerprint": "e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
      "creationTimestamp": [
        1797520080
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "saver-ci",
      "git_commit": "34b8394f38b9e25b78da9f640bdee1562304132b",
      "commit_url": "https://github.com/cyber-dojo/saver/commit/34b8394f38b9e25b78da9f640bdee1562304132b",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d?artifact_id=a0cb1ab3-779d-4a40-b47f-1c9ad005",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/saver/compare/c637efbc482cbf6cdb8b43da636f3fe614122021...34b8394f38b9e25b78da9f640bdee1562304132b",
        "previous_git_commit": "c637efbc482cbf6cdb8b43da636f3fe614122021",
        "previous_git_commit_url": "https://github.com/cyber-dojo/saver/commit/c637efbc482cbf6cdb8b43da636f3fe614122021",
        "previous_fingerprint": "ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:c637efb@sha256:ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
        "previous_template_reference_name": "saver"
      },
      "commit_lead_time": 76967.0,
      "flows": [
        {
          "flow_name": "saver-ci",
          "trail_name": "34b8394f38b9e25b78da9f640bdee1562304132b",
          "template_reference_name": "saver",
          "git_commit": "34b8394f38b9e25b78da9f640bdee1562304132b",
          "commit_url": "https://github.com/cyber-dojo/saver/commit/34b8394f38b9e25b78da9f640bdee1562304132b",
          "git_commit_info": {
            "sha1": "34b8394f38b9e25b78da9f640bdee1562304132b",
            "message": "Run CI to pick up snyk-scanning #11 (#495)\n\nA re-run pins the reusable workflow to its\nold commit, so only a fresh run picks up\nthe fix.\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797443113.0,
            "url": "https://github.com/cyber-dojo/saver/commit/34b8394f38b9e25b78da9f640bdee1562304132b"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci/artifacts/e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d?artifact_id=a0cb1ab3-779d-4a40-b47f-1c9ad005",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/saver-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/saver/compare/c637efbc482cbf6cdb8b43da636f3fe614122021...34b8394f38b9e25b78da9f640bdee1562304132b",
            "previous_git_commit": "c637efbc482cbf6cdb8b43da636f3fe614122021",
            "previous_git_commit_url": "https://github.com/cyber-dojo/saver/commit/c637efbc482cbf6cdb8b43da636f3fe614122021",
            "previous_fingerprint": "ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:c637efb@sha256:ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "c637efbc482cbf6cdb8b43da636f3fe614122021",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 76967.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d?artifact_id=2bec60df-fd80-46de-b810-d92eb49f",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:c637efb@sha256:ec4084cd8554be04b13473f4a37314905be94b9408420c5c2e85042ef6916024",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 32101.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d?artifact_id=996ff89e-b83e-47ab-8da4-afedcba9",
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
          "commit_lead_time": 80072.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "saver-e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/e40923e30ced26367d8cefd36aad3114bdc4999ae867bdc983dccf1c9767d31d?artifact_id=a6c4b9f5-5770-47cc-badd-3919b312",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "bf2ba4d3c86d36c8b8be1a651a04c4824efa68e2be3df0386ce57f37e537c31f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/saver:787de90@sha256:bf2ba4d3c86d36c8b8be1a651a04c4824efa68e2be3df0386ce57f37e537c31f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "saver-bf2ba4d3c86d36c8b8be1a651a04c4824efa68e2be3df0386ce57f37e537c31f",
            "previous_template_reference_name": "saver"
          },
          "commit_lead_time": 80072.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/bdfa001b89ae429fb93a752e38a5ce8f",
        "cluster_name": "app",
        "service_name": "saver"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:cf82049@sha256:4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
                    "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
      "fingerprint": "4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
      "creationTimestamp": [
        1797519943
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "spooler-ci",
      "git_commit": "cf82049835627ad4170d110c53d8fef9cfb6a940",
      "commit_url": "https://github.com/cyber-dojo/spooler/commit/cf82049835627ad4170d110c53d8fef9cfb6a940",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b?artifact_id=25abbba1-5f71-4ead-9db0-a08f15e0",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/spooler/compare/0479b92f46d820e77af85022e65b2706c435f260...cf82049835627ad4170d110c53d8fef9cfb6a940",
        "previous_git_commit": "0479b92f46d820e77af85022e65b2706c435f260",
        "previous_git_commit_url": "https://github.com/cyber-dojo/spooler/commit/0479b92f46d820e77af85022e65b2706c435f260",
        "previous_fingerprint": "1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:0479b92@sha256:1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
        "previous_template_reference_name": "spooler"
      },
      "commit_lead_time": 79578.0,
      "flows": [
        {
          "flow_name": "spooler-ci",
          "trail_name": "cf82049835627ad4170d110c53d8fef9cfb6a940",
          "template_reference_name": "spooler",
          "git_commit": "cf82049835627ad4170d110c53d8fef9cfb6a940",
          "commit_url": "https://github.com/cyber-dojo/spooler/commit/cf82049835627ad4170d110c53d8fef9cfb6a940",
          "git_commit_info": {
            "sha1": "cf82049835627ad4170d110c53d8fef9cfb6a940",
            "message": "Merge pull request #43 from cyber-dojo/rerun-ci-after-snyk-fix\n\nRun CI to pick up snyk-scanning #11",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797440365.0,
            "url": "https://github.com/cyber-dojo/spooler/commit/cf82049835627ad4170d110c53d8fef9cfb6a940"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci/artifacts/4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b?artifact_id=25abbba1-5f71-4ead-9db0-a08f15e0",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/spooler-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/spooler/compare/0479b92f46d820e77af85022e65b2706c435f260...cf82049835627ad4170d110c53d8fef9cfb6a940",
            "previous_git_commit": "0479b92f46d820e77af85022e65b2706c435f260",
            "previous_git_commit_url": "https://github.com/cyber-dojo/spooler/commit/0479b92f46d820e77af85022e65b2706c435f260",
            "previous_fingerprint": "1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:0479b92@sha256:1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "0479b92f46d820e77af85022e65b2706c435f260",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 79578.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b?artifact_id=618a8d06-6090-4f1a-878a-fd87da2b",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:0479b92@sha256:1997382e27d42e9df5281c487d33d4513e368113ae1efac96022a81ec3ec2df1",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 31964.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b?artifact_id=9b31d40f-a1a9-41c4-80ff-c3e16fd4",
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
          "commit_lead_time": 79935.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "spooler-4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/4a3bf608b1a5e93c0572a475ac3698786f21ee5b39d974e4b4f6aed88483490b?artifact_id=681e4b71-9ad7-4e21-9c59-a640ab8d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "84e72f5e570c0c2f42a47c492c5cf8d212ba6c5e78a5152258c9e5f5e81563f7",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/spooler:56e2a91@sha256:84e72f5e570c0c2f42a47c492c5cf8d212ba6c5e78a5152258c9e5f5e81563f7",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "spooler-84e72f5e570c0c2f42a47c492c5cf8d212ba6c5e78a5152258c9e5f5e81563f7",
            "previous_template_reference_name": "spooler"
          },
          "commit_lead_time": 79935.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/7f0181cdba8e4873980fe4a8d25cdbce",
        "cluster_name": "app",
        "service_name": "spooler"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:30d6af3@sha256:a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
                    "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
      "fingerprint": "a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
      "creationTimestamp": [
        1797519917
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "custom-start-points-ci",
      "git_commit": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
      "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea?artifact_id=9733922e-bf48-4507-af27-1c80d8c0",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/custom-start-points/compare/789cbca4406774bf3ea41ecc7b364c8769ebd381...30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
        "previous_git_commit": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
        "previous_git_commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/789cbca4406774bf3ea41ecc7b364c8769ebd381",
        "previous_fingerprint": "5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:789cbca@sha256:5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
        "previous_template_reference_name": "custom-start-points"
      },
      "commit_lead_time": 76795.0,
      "flows": [
        {
          "flow_name": "custom-start-points-ci",
          "trail_name": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
          "template_reference_name": "custom-start-points",
          "git_commit": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
          "commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
          "git_commit_info": {
            "sha1": "30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
            "message": "Merge pull request #165 from cyber-dojo/rerun-ci-after-snyk-fix\n\nRun CI to pick up snyk-scanning #11",
            "author": "Jon Jagger <jon@jaggersoft.com>",
            "timestamp": 1797443122.0,
            "url": "https://github.com/cyber-dojo/custom-start-points/commit/30d6af3b0b197ebf7fae57fbd251a1c26ae90047"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci/artifacts/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea?artifact_id=9733922e-bf48-4507-af27-1c80d8c0",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/custom-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/custom-start-points/compare/789cbca4406774bf3ea41ecc7b364c8769ebd381...30d6af3b0b197ebf7fae57fbd251a1c26ae90047",
            "previous_git_commit": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
            "previous_git_commit_url": "https://github.com/cyber-dojo/custom-start-points/commit/789cbca4406774bf3ea41ecc7b364c8769ebd381",
            "previous_fingerprint": "5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:789cbca@sha256:5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "789cbca4406774bf3ea41ecc7b364c8769ebd381",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 76795.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea?artifact_id=af145122-ac1a-4440-9645-8b483e94",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:789cbca@sha256:5caed489d743dc17e3c8e5b2ee8430aaffa2d6bcdfe90065256268345cb66f02",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 31938.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea?artifact_id=6469a2a5-7dfd-4f18-80e0-953f6dfa",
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
          "commit_lead_time": 79909.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "custom-start-points-a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/a02ce518f3efc3700760b53e8df0fc44f8b8ba1eb0bee4a71178fa03adfa34ea?artifact_id=20c30f4e-bb9b-4f17-b585-4ed16035",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "78753c1204076896b06cf85e8ae42fab94d4e07bc41cbf7be0b95756d3c6dd68",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/custom-start-points:4726aea@sha256:78753c1204076896b06cf85e8ae42fab94d4e07bc41cbf7be0b95756d3c6dd68",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "custom-start-points-78753c1204076896b06cf85e8ae42fab94d4e07bc41cbf7be0b95756d3c6dd68",
            "previous_template_reference_name": "custom-start-points"
          },
          "commit_lead_time": 79909.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/e522777ee942463a8b4c9025850179c1",
        "cluster_name": "app",
        "service_name": "custom-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:2add95d@sha256:555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
      "fingerprint": "555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
      "creationTimestamp": [
        1797519826
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "dashboard-ci",
      "git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
      "commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793?artifact_id=4e35233f-de39-4e54-be36-1195abec",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/b7df57ea619a7f69cbea5e8c8344bf4d3809af38...2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_fingerprint": "e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:b7df57e@sha256:e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_template_reference_name": "dashboard"
      },
      "commit_lead_time": 76709.0,
      "flows": [
        {
          "flow_name": "dashboard-ci",
          "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
          "template_reference_name": "dashboard",
          "git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
          "commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
          "git_commit_info": {
            "sha1": "2add95dda77a2b35085726ab459e80dbe476d695",
            "message": "Let force-ci-run trigger every web workflow (#494)\n\nIts text says editing it forces a CI run, but\nno workflow listed it in its paths filter, so\nit forced nothing. Each now lists it. This\nrun also picks up the snyk-scanning #11 fix,\nwhich a re-run cannot, as a re-run pins the\nreusable workflow to its old commit.\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797443117.0,
            "url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci/artifacts/555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793?artifact_id=4e35233f-de39-4e54-be36-1195abec",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/dashboard-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/b7df57ea619a7f69cbea5e8c8344bf4d3809af38...2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_fingerprint": "e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/dashboard:b7df57e@sha256:e51a3364236695cd478712020c40f3e6af862f27010d325982f50871b3686218",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_template_reference_name": "dashboard"
          },
          "commit_lead_time": 76709.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793?artifact_id=b50d63d8-cade-4989-9adb-f798b608",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:2add95d@sha256:46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 31847.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793?artifact_id=82991bcb-b0a5-4b81-b3c3-5ac01f21",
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
          "commit_lead_time": 79818.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/555ea102898b649ef50e7a08807a5f64a142825125a357cdbdb9210243cf9793?artifact_id=c6c027c8-ac98-4629-bbfc-23eb11ac",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:2add95d@sha256:46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 79818.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/536663d195bb41fb8299a9ce1ec2d699",
        "cluster_name": "app",
        "service_name": "dashboard"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:c3f4a78@sha256:47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
                    "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
      "fingerprint": "47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
      "creationTimestamp": [
        1797519607,
        1797519654,
        1797519683
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 3,
        "now": 3
      },
      "flow_name": "runner-ci",
      "git_commit": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
      "commit_url": "https://github.com/cyber-dojo/runner/commit/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131?artifact_id=47d48abf-82c4-4659-9383-4fb8aacd",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/runner/compare/764a8d1ae459ed46260eb17321b6a10fdf65aa61...c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
        "previous_git_commit": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
        "previous_git_commit_url": "https://github.com/cyber-dojo/runner/commit/764a8d1ae459ed46260eb17321b6a10fdf65aa61",
        "previous_fingerprint": "5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:764a8d1@sha256:5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
        "previous_template_reference_name": "runner"
      },
      "commit_lead_time": 12324.0,
      "flows": [
        {
          "flow_name": "runner-ci",
          "trail_name": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
          "template_reference_name": "runner",
          "git_commit": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
          "commit_url": "https://github.com/cyber-dojo/runner/commit/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
          "git_commit_info": {
            "sha1": "c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
            "message": "Manual deploys: Kosli OIDC, and fail early on no image (#345)\n\nThe manual beta/prod deploys were the last runner\nworkflows passing the KOSLI_API_TOKEN secret. They now\npass kosli_service_account to kosli-dev/tf apply.yml,\nwhich exchanges a GitHub OIDC token for Kosli\ncredentials, as main.yml already does.\n\nThe apply does not wait for the new task to start, so\ndeploying an image ECR no longer holds goes green while\nECS fails to pull it and the old task keeps running.\nBoth workflows now ask ECR for the tag and digest with\nbatch-get-image, the call ECS pulls with, and stop\nbefore terraform when it is missing or mismatched.\n\nAlso quote the GITHUB_OUTPUT redirects actionlint flags.\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797507283.0,
            "url": "https://github.com/cyber-dojo/runner/commit/c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci/artifacts/47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131?artifact_id=47d48abf-82c4-4659-9383-4fb8aacd",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/runner-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/runner/compare/764a8d1ae459ed46260eb17321b6a10fdf65aa61...c3f4a78da65ac082cf6ee6316aceaa4a9b602ef6",
            "previous_git_commit": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
            "previous_git_commit_url": "https://github.com/cyber-dojo/runner/commit/764a8d1ae459ed46260eb17321b6a10fdf65aa61",
            "previous_fingerprint": "5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:764a8d1@sha256:5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "764a8d1ae459ed46260eb17321b6a10fdf65aa61",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 12324.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131?artifact_id=6459d381-5e98-49a3-ad33-c43a3007",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/runner:764a8d1@sha256:5c2c834f955475f821d8affc0523cdee44d11592d3448f2cb38074a5b416266c",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "runner"
          },
          "commit_lead_time": 31628.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131?artifact_id=e9b054e0-10d2-4d16-9d83-226cafa2",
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
          "commit_lead_time": 79599.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "runner-47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/47c74fcfd70f1a7a464cebe685e9499f76e4e3224acf14434ab509e4a4279131?artifact_id=8bd2a422-abb0-4b38-aa46-6a328d5f",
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
          "commit_lead_time": 79599.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/7c5650ddf4cd4f03971671432733b1d4",
        "cluster_name": "app",
        "service_name": "runner"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:4bfacc6@sha256:226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
                    "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
      "fingerprint": "226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
      "creationTimestamp": [
        1797519369
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "nginx-ci",
      "git_commit": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
      "commit_url": "https://github.com/cyber-dojo/nginx/commit/4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e?artifact_id=d2a83812-31ac-47f1-b57d-253263cc",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/nginx/compare/0355c4ef3b176d892eb610feadfcf25ca4012ac1...4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
        "previous_git_commit": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
        "previous_git_commit_url": "https://github.com/cyber-dojo/nginx/commit/0355c4ef3b176d892eb610feadfcf25ca4012ac1",
        "previous_fingerprint": "efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:0355c4e@sha256:efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
        "previous_template_reference_name": "nginx"
      },
      "commit_lead_time": 12023.0,
      "flows": [
        {
          "flow_name": "nginx-ci",
          "trail_name": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
          "template_reference_name": "nginx",
          "git_commit": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
          "commit_url": "https://github.com/cyber-dojo/nginx/commit/4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
          "git_commit_info": {
            "sha1": "4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
            "message": "Merge pull request #198 from cyber-dojo/detect-drift-kosli-oidc\n\nAttest drift with Kosli OIDC, not a stored token",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797507346.0,
            "url": "https://github.com/cyber-dojo/nginx/commit/4bfacc6c05013fa279f5d45e54f3af7ee7b735de"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci/artifacts/226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e?artifact_id=d2a83812-31ac-47f1-b57d-253263cc",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/nginx-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/nginx/compare/0355c4ef3b176d892eb610feadfcf25ca4012ac1...4bfacc6c05013fa279f5d45e54f3af7ee7b735de",
            "previous_git_commit": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
            "previous_git_commit_url": "https://github.com/cyber-dojo/nginx/commit/0355c4ef3b176d892eb610feadfcf25ca4012ac1",
            "previous_fingerprint": "efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:0355c4e@sha256:efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "0355c4ef3b176d892eb610feadfcf25ca4012ac1",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 12023.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e?artifact_id=164c9fe1-e66a-4600-ac9c-897ad8fa",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/nginx:0355c4e@sha256:efdc589c8f65450681c883eb47b9caeda6f6275e977d46f6835b0d0fd9ccbbd1",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "nginx"
          },
          "commit_lead_time": 31390.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e?artifact_id=c151e8c1-b858-451a-98ce-04ff7c4e",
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
          "commit_lead_time": 79361.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "nginx-226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/226ace30eeec36fa9a3337d1ad4af9ccb0f1df057f8713e0221d5a4ba7de453e?artifact_id=e22c8e55-b209-4aae-9c37-f900f0df",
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
          "commit_lead_time": 79361.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/fd63a0beffdd4382b1df64819e088c1c",
        "cluster_name": "app",
        "service_name": "nginx"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:2f17de2@sha256:206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
                    "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
      "fingerprint": "206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
      "creationTimestamp": [
        1797519299
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "exercises-start-points-ci",
      "git_commit": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
      "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/2f17de280cbd77e75dbab0267f34b0a7619d8b16",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c?artifact_id=b464990e-1412-46d6-8595-bf8b2c9e",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/exercises-start-points/compare/5dc749783cc9007842d097dd8951bce7c3f2d387...2f17de280cbd77e75dbab0267f34b0a7619d8b16",
        "previous_git_commit": "5dc749783cc9007842d097dd8951bce7c3f2d387",
        "previous_git_commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/5dc749783cc9007842d097dd8951bce7c3f2d387",
        "previous_fingerprint": "a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5dc7497@sha256:a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
        "previous_template_reference_name": "exercises-start-points"
      },
      "commit_lead_time": 76173.0,
      "flows": [
        {
          "flow_name": "exercises-start-points-ci",
          "trail_name": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
          "template_reference_name": "exercises-start-points",
          "git_commit": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
          "commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/2f17de280cbd77e75dbab0267f34b0a7619d8b16",
          "git_commit_info": {
            "sha1": "2f17de280cbd77e75dbab0267f34b0a7619d8b16",
            "message": "Merge pull request #168 from cyber-dojo/rerun-ci-after-snyk-fix\n\nRun CI to pick up snyk-scanning #11",
            "author": "Jon Jagger <jon@jaggersoft.com>",
            "timestamp": 1797443126.0,
            "url": "https://github.com/cyber-dojo/exercises-start-points/commit/2f17de280cbd77e75dbab0267f34b0a7619d8b16"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci/artifacts/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c?artifact_id=b464990e-1412-46d6-8595-bf8b2c9e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/exercises-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/exercises-start-points/compare/5dc749783cc9007842d097dd8951bce7c3f2d387...2f17de280cbd77e75dbab0267f34b0a7619d8b16",
            "previous_git_commit": "5dc749783cc9007842d097dd8951bce7c3f2d387",
            "previous_git_commit_url": "https://github.com/cyber-dojo/exercises-start-points/commit/5dc749783cc9007842d097dd8951bce7c3f2d387",
            "previous_fingerprint": "a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5dc7497@sha256:a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "5dc749783cc9007842d097dd8951bce7c3f2d387",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 76173.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c?artifact_id=5d2c24da-d827-4ca8-b101-f97427ca",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:5dc7497@sha256:a813f2d4114d20ba40b947842384011c1d5be4480138304c7332ac49f9750446",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 31320.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c?artifact_id=15427a2f-6f3e-4489-9859-a41e2673",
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
          "commit_lead_time": 79291.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "exercises-start-points-206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/206210441850f1a5920ac7d614b6c9bc9638fa495cb9ef44e836d6342ae4519c?artifact_id=6555905c-6a31-405e-9c6e-3e464458",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "93747ec121d5e2dfde7c3528cae4a90bea44818c16184ad382c9e7ad8fed1bc9",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/exercises-start-points:530926a@sha256:93747ec121d5e2dfde7c3528cae4a90bea44818c16184ad382c9e7ad8fed1bc9",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "exercises-start-points-93747ec121d5e2dfde7c3528cae4a90bea44818c16184ad382c9e7ad8fed1bc9",
            "previous_template_reference_name": "exercises-start-points"
          },
          "commit_lead_time": 79291.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/829e27e06d1e45dcb0a1e5a4e1dda7b4",
        "cluster_name": "app",
        "service_name": "exercises-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:a366f90@sha256:04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
                    "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
      "fingerprint": "04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
      "creationTimestamp": [
        1797519282
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "languages-start-points-ci",
      "git_commit": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
      "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/a366f90e7288339a0fa2ffb0b927d04c7af13d24",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914?artifact_id=fb1826e8-2f91-4c31-ae17-cc33097d",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/languages-start-points/compare/7eefad966f64b790f60299db8dde290a71db0855...a366f90e7288339a0fa2ffb0b927d04c7af13d24",
        "previous_git_commit": "7eefad966f64b790f60299db8dde290a71db0855",
        "previous_git_commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/7eefad966f64b790f60299db8dde290a71db0855",
        "previous_fingerprint": "235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:7eefad9@sha256:235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
        "previous_template_reference_name": "languages-start-points"
      },
      "commit_lead_time": 76151.0,
      "flows": [
        {
          "flow_name": "languages-start-points-ci",
          "trail_name": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
          "template_reference_name": "languages-start-points",
          "git_commit": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
          "commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/a366f90e7288339a0fa2ffb0b927d04c7af13d24",
          "git_commit_info": {
            "sha1": "a366f90e7288339a0fa2ffb0b927d04c7af13d24",
            "message": "Merge pull request #316 from cyber-dojo/rerun-ci-after-snyk-fix\n\nRun CI to pick up snyk-scanning #11",
            "author": "Jon Jagger <jon@jaggersoft.com>",
            "timestamp": 1797443131.0,
            "url": "https://github.com/cyber-dojo/languages-start-points/commit/a366f90e7288339a0fa2ffb0b927d04c7af13d24"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci/artifacts/04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914?artifact_id=fb1826e8-2f91-4c31-ae17-cc33097d",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/languages-start-points-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/languages-start-points/compare/7eefad966f64b790f60299db8dde290a71db0855...a366f90e7288339a0fa2ffb0b927d04c7af13d24",
            "previous_git_commit": "7eefad966f64b790f60299db8dde290a71db0855",
            "previous_git_commit_url": "https://github.com/cyber-dojo/languages-start-points/commit/7eefad966f64b790f60299db8dde290a71db0855",
            "previous_fingerprint": "235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:7eefad9@sha256:235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "7eefad966f64b790f60299db8dde290a71db0855",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 76151.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914?artifact_id=f93db5a9-7355-4f46-87c6-35691366",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/f1f6cd6bce0e887649f077657215b50f9cf47d93...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/f1f6cd6bce0e887649f077657215b50f9cf47d93",
            "previous_fingerprint": "235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:7eefad9@sha256:235562235b70479f27f582e5267785a712a054f542998a08e608bbc03339edf7",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-47",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 31303.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914?artifact_id=0bb99a38-67e9-4097-83a5-6ab87dff",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/30111f180ac4e3611cdbd7d805381a0bb9f53cff...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/30111f180ac4e3611cdbd7d805381a0bb9f53cff",
            "previous_fingerprint": "040bd44819d9e92728fb3b338f6582d4345cd69df769c59e94c61ac0336ad909",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:5d1d4b6@sha256:040bd44819d9e92728fb3b338f6582d4345cd69df769c59e94c61ac0336ad909",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "languages-start-points-040bd44819d9e92728fb3b338f6582d4345cd69df769c59e94c61ac0336ad909",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 79274.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "languages-start-points-04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/04e4ade9b8cae0b32428f1acbedd9c64fc8a6cb454c94547cafa6f0b4a613914?artifact_id=4c1771bb-90d2-4e87-b18a-dacb60a8",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/66785384faab54e612390a18cc8d96fc529ee6f6...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/66785384faab54e612390a18cc8d96fc529ee6f6",
            "previous_fingerprint": "7f5eef62f660c37096ee5dbf47f4da141c4a0777d7297ed060ecc12e401c30e0",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/languages-start-points:bd40ecf@sha256:7f5eef62f660c37096ee5dbf47f4da141c4a0777d7297ed060ecc12e401c30e0",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "languages-start-points-7f5eef62f660c37096ee5dbf47f4da141c4a0777d7297ed060ecc12e401c30e0",
            "previous_template_reference_name": "languages-start-points"
          },
          "commit_lead_time": 79274.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/4d4a6a5408254b7f93d11604d64b99c2",
        "cluster_name": "app",
        "service_name": "languages-start-points"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:e70a557@sha256:1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
                    "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
      "fingerprint": "1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
      "creationTimestamp": [
        1797519269
      ],
      "pods": null,
      "annotation": {
        "type": "unchanged",
        "was": 1,
        "now": 1
      },
      "flow_name": "differ-ci",
      "git_commit": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
      "commit_url": "https://github.com/cyber-dojo/differ/commit/e70a55761161d3d35d25df8505f0bfac2a5bce1b",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0?artifact_id=53421f6d-faeb-4718-b203-88f19be4",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/differ/compare/a322da311787a187b360138f8bbd19b4db97a2b1...e70a55761161d3d35d25df8505f0bfac2a5bce1b",
        "previous_git_commit": "a322da311787a187b360138f8bbd19b4db97a2b1",
        "previous_git_commit_url": "https://github.com/cyber-dojo/differ/commit/a322da311787a187b360138f8bbd19b4db97a2b1",
        "previous_fingerprint": "7bdbaee0b059265de3aaa57c631fc9ca1aad80924152e0393bc7c027cc1e66ad",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:a322da3@sha256:7bdbaee0b059265de3aaa57c631fc9ca1aad80924152e0393bc7c027cc1e66ad",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "a322da311787a187b360138f8bbd19b4db97a2b1",
        "previous_template_reference_name": "differ"
      },
      "commit_lead_time": 13402.0,
      "flows": [
        {
          "flow_name": "differ-ci",
          "trail_name": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
          "template_reference_name": "differ",
          "git_commit": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
          "commit_url": "https://github.com/cyber-dojo/differ/commit/e70a55761161d3d35d25df8505f0bfac2a5bce1b",
          "git_commit_info": {
            "sha1": "e70a55761161d3d35d25df8505f0bfac2a5bce1b",
            "message": "Copy any Docker Hub differ tag to ECR, not just badhaxr (#554)\n\nDeploying the readme demo image 38f3dc8 to aws-beta\nfailed with CannotPullContainerError: ECR no longer\nheld it. Docker Hub still has it, with the same\ndigest. The workflow copied only badhaxr; an image_tag\ninput now lets it restore any demo tag, so the file\nis renamed for what it does.\n\nAlso fix its actionlint findings: an empty needs and\nunquoted, repeated GITHUB_OUTPUT redirects.\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797505867.0,
            "url": "https://github.com/cyber-dojo/differ/commit/e70a55761161d3d35d25df8505f0bfac2a5bce1b"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci/artifacts/1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0?artifact_id=53421f6d-faeb-4718-b203-88f19be4",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/differ-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/differ/compare/a322da311787a187b360138f8bbd19b4db97a2b1...e70a55761161d3d35d25df8505f0bfac2a5bce1b",
            "previous_git_commit": "a322da311787a187b360138f8bbd19b4db97a2b1",
            "previous_git_commit_url": "https://github.com/cyber-dojo/differ/commit/a322da311787a187b360138f8bbd19b4db97a2b1",
            "previous_fingerprint": "7bdbaee0b059265de3aaa57c631fc9ca1aad80924152e0393bc7c027cc1e66ad",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:a322da3@sha256:7bdbaee0b059265de3aaa57c631fc9ca1aad80924152e0393bc7c027cc1e66ad",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "a322da311787a187b360138f8bbd19b4db97a2b1",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 13402.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0?artifact_id=5bc3f08e-c33c-4211-af41-5d1c0e91",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/057dd9996a4aab20a8be3ecdd811dab934200812...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "057dd9996a4aab20a8be3ecdd811dab934200812",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/057dd9996a4aab20a8be3ecdd811dab934200812",
            "previous_fingerprint": "7bdbaee0b059265de3aaa57c631fc9ca1aad80924152e0393bc7c027cc1e66ad",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/differ:a322da3@sha256:7bdbaee0b059265de3aaa57c631fc9ca1aad80924152e0393bc7c027cc1e66ad",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promotion-one-190",
            "previous_template_reference_name": "differ"
          },
          "commit_lead_time": 31290.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0?artifact_id=a38a4d82-023f-45be-b0e9-0e6a5ca5",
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
          "commit_lead_time": 79261.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "differ-1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/1a44a39a61c98d3231d6c4aed341bd54e897cd777c6d72c48bc9bd64f62d7ff0?artifact_id=d33f0ea0-1f42-42bf-ae73-85f100da",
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
          "commit_lead_time": 79261.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/e46204ef6f094417b489227d9eab1918",
        "cluster_name": "app",
        "service_name": "differ"
      }
    },
    {
      "name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:2add95d@sha256:46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0002"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null,
                    "for_control": "SDLC-CTRL-0022"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": null
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
                    "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "production-promotion",
                    "trail_name": "promote-all-49",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_satisfied",
                  "context": {
                    "flow_name": "snyk-aws-prod-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
                    "artifact_status": "COMPLIANT"
                  }
                },
                {
                  "type": "rule_not_applicable",
                  "context": {
                    "flow_name": "snyk-aws-beta-per-artifact",
                    "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
      "fingerprint": "46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
      "creationTimestamp": [
        1797519571,
        1797519571,
        1797519572
      ],
      "pods": null,
      "annotation": {
        "type": "exited",
        "was": 3,
        "now": 0
      },
      "flow_name": "web-ci",
      "git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
      "commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
      "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f?artifact_id=eecd905a-0833-4016-9f4f-d28fbf6c",
      "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
      "deployment_diff": {
        "diff_url": "https://github.com/cyber-dojo/web/compare/b7df57ea619a7f69cbea5e8c8344bf4d3809af38...2add95dda77a2b35085726ab459e80dbe476d695",
        "previous_git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_fingerprint": "872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
        "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:b7df57e@sha256:872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
        "previous_artifact_compliance_state": "COMPLIANT",
        "previous_running": false,
        "previous_trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
        "previous_template_reference_name": "web"
      },
      "commit_lead_time": 76454.0,
      "flows": [
        {
          "flow_name": "web-ci",
          "trail_name": "2add95dda77a2b35085726ab459e80dbe476d695",
          "template_reference_name": "web",
          "git_commit": "2add95dda77a2b35085726ab459e80dbe476d695",
          "commit_url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695",
          "git_commit_info": {
            "sha1": "2add95dda77a2b35085726ab459e80dbe476d695",
            "message": "Let force-ci-run trigger every web workflow (#494)\n\nIts text says editing it forces a CI run, but\nno workflow listed it in its paths filter, so\nit forced nothing. Each now lists it. This\nrun also picks up the snyk-scanning #11 fix,\nwhich a re-run cannot, as a re-run pins the\nreusable workflow to its old commit.\n\nCo-authored-by: Claude Opus 5.5 <noreply@anthropic.com>",
            "author": "Jon Jagger <jon@kosli.com>",
            "timestamp": 1797443117.0,
            "url": "https://github.com/cyber-dojo/web/commit/2add95dda77a2b35085726ab459e80dbe476d695"
          },
          "html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci/artifacts/46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f?artifact_id=eecd905a-0833-4016-9f4f-d28fbf6c",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/web-ci",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/web/compare/b7df57ea619a7f69cbea5e8c8344bf4d3809af38...2add95dda77a2b35085726ab459e80dbe476d695",
            "previous_git_commit": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_git_commit_url": "https://github.com/cyber-dojo/web/commit/b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_fingerprint": "872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/web:b7df57e@sha256:872fea8b540e372e892373bef749b3efe8eb905dee1f53a150b4cb12c6c24a5f",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "b7df57ea619a7f69cbea5e8c8344bf4d3809af38",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 76454.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "production-promotion",
          "trail_name": "promote-all-49",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion/artifacts/46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f?artifact_id=21053073-a406-4f85-b9a9-b1697b0e",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/production-promotion",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/compare/1d445fe21111d39aa3d88e0e08bada17bc7191df...1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit": "1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_git_commit_url": "https://github.com/cyber-dojo/aws-prod-co-promotion/commit/1d445fe21111d39aa3d88e0e08bada17bc7191df",
            "previous_fingerprint": "312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2add95d@sha256:312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "promote-all-49",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 31592.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-prod-per-artifact",
          "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-prod-per-artifact/artifacts/46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f?artifact_id=150f86a5-4fd9-445f-8e4e-0b926827",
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
          "commit_lead_time": 79563.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        },
        {
          "flow_name": "snyk-aws-beta-per-artifact",
          "trail_name": "web-46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f",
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
          "html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact/artifacts/46010f365d98480ab5bb4375106fea508cffb6055e2baf9776c19408708c434f?artifact_id=25175b27-d170-49f0-97b3-e506d399",
          "flow_html_url": "https://app.kosli.com/cyber-dojo/flows/snyk-aws-beta-per-artifact",
          "deployment_diff": {
            "diff_url": "https://github.com/cyber-dojo/snyk-scanning/compare/6b412910e1dac114dc27cefa4deaabf762ad7438...6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit": "6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_git_commit_url": "https://github.com/cyber-dojo/snyk-scanning/commit/6b412910e1dac114dc27cefa4deaabf762ad7438",
            "previous_fingerprint": "312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
            "previous_artifact_name": "244531986313.dkr.ecr.eu-central-1.amazonaws.com/creator:2add95d@sha256:312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
            "previous_artifact_compliance_state": "COMPLIANT",
            "previous_running": false,
            "previous_trail_name": "web-312da2bf16ae2b17fd2fdb8258e80e2a832f2d1c3559963d18a9804254dfcedd",
            "previous_template_reference_name": "web"
          },
          "commit_lead_time": 79563.0,
          "artifact_compliance_in_flow": true,
          "flow_reasons_for_non_compliance": []
        }
      ],
      "ecs_context": {
        "task_arn": "arn:aws:ecs:eu-central-1:274425519734:task/app/f01c2789cd1c481e8f30abf716a6d050",
        "cluster_name": "app",
        "service_name": "web"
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

