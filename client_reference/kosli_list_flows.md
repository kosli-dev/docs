---
title: "kosli list flows"
description: "List flows for an org. "
---

## Synopsis

```shell
kosli list flows [flags]
```

List flows for an org. By default, all flows for the org are returned.
Pass --page-limit and/or --page to paginate the results; when pagination is requested the output
includes pagination metadata and a page footer (table) or a "data"/"pagination" envelope (JSON).
The list can be filtered by name with --name (and --ignore-case for case-insensitive matching).

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for flows |
| `-i`, `--ignore-case` | bool | [optional] Perform case-insensitive matching for `--name`. By default matching is case sensitive. |
| `-N`, `--name` | string | [optional] Only list flows whose name contains this substring. The Kosli API supports alphanumeric characters and '-'. |
| `-o`, `--output` | string | [defaulted] The format of the output. Valid formats are: [table, json]. (default "table") |
| `--page` | int | [defaulted] The page number of a response. (default 1) |
| `-n`, `--page-limit` | int | [defaulted] The number of elements per page. (default 20) |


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

With `--output json`, this command prints the response of the [List flows](/api-reference/flows/list-flows) API operation as the server returned it. The shape follows the server's published API spec, not the CLI version.

## Live Example

To view a live example of 'kosli list flows' you can run the command below (for the [cyber-dojo](https://app.kosli.com/cyber-dojo) demo organization).

```shell
export KOSLI_ORG=cyber-dojo
# The API token below is read-only
export KOSLI_API_TOKEN=Pj_XT2deaVA6V1qrTlthuaWsmjVt4eaHQwqnwqjRO3A
kosli list flows --output=json
```

<Accordion title="View example output">
<div style={{maxHeight: "50vh", overflowY: "auto"}}>

```json
[
  {
    "id": "e169a2cd-2ea0-4e1c-a24b-200163cb",
    "name": "aws-beta-drift-nginx",
    "description": "nginx drift detection in aws-beta",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: drift-detection\n      type: decision\n",
    "repo_url": "",
    "tags": {},
    "latest_activity_at": 1797198720.8989084,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "382e04fe-38d6-4926-a495-a2c18307",
    "name": "aws-prod-drift-nginx",
    "description": "nginx drift detection in aws-prod",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: drift-detection\n      type: decision\n",
    "repo_url": "",
    "tags": {},
    "latest_activity_at": 1797198729.8818023,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "e4e08b57-e36e-4724-acc8-04e7e437",
    "name": "creator-ci",
    "description": "UX for Group/Kata creation",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: creator\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n\n        - name: rubocop-lint\n          type: junit\n        - name: unit-test\n          type: junit\n        - name: unit-test-coverage\n          type: generic\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/web",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797260160.1184893,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "217f4b82-2fe6-41ef-8214-e34c3a47",
    "name": "custom-start-points-ci",
    "description": "Custom exercises choices",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: custom-start-points\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n",
    "repo_url": "https://github.com/cyber-dojo/custom-start-points",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/custom-start-points",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797259980.2325776,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "f60c8f3f-67cd-4496-8e17-ed6fdb1e",
    "name": "dashboard-ci",
    "description": "UX for a group practice dashboard",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: dashboard\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n\n        - name: rubocop-lint\n          type: junit\n        - name: sonarcloud-scan\n          type: sonar\n        - name: unit-test\n          type: junit\n        - name: unit-test-coverage\n          type: generic\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/web",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797259980.2325776,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "d398561b-b0a9-4f0e-95a3-bbb0e347",
    "name": "differ-ci",
    "description": "Diff files from two traffic-lights",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: differ\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n\n        - name: rubocop-lint\n          type: junit\n        - name: unit-test\n          type: junit\n        - name: unit-test-metrics\n          type: custom:test-metrics\n        - name: unit-test-coverage-metrics\n          type: custom:coverage-metrics\n        # The deployed image's packages are those of the bare image the\n        # unit tests ran in.\n        - name: bare-image-match\n          type: generic\n        - name: integration-test\n          type: junit\n        - name: integration-test-metrics\n          type: custom:test-metrics\n        - name: integration-test-coverage-metrics\n          type: custom:coverage-metrics\n        - name: sonarcloud-scan\n          type: sonar\n",
    "repo_url": "https://github.com/cyber-dojo/differ",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/differ",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797260220.0489295,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "c1bb83be-5195-4814-9fae-eac6bf67",
    "name": "exercises-start-points-ci",
    "description": "Exercises choices",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: exercises-start-points\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n",
    "repo_url": "https://github.com/cyber-dojo/exercises-start-points",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/exercises-start-points",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797260160.1184893,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "0b4a3bb0-4f77-41a9-8dea-733d1dc3",
    "name": "languages-start-points-ci",
    "description": "Language+TestFramework choices",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: languages-start-points\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n",
    "repo_url": "https://github.com/cyber-dojo/languages-start-points",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/languages-start-points",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797259740.0406356,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "28447c7d-904b-4594-8b05-88d5d938",
    "name": "nginx-ci",
    "description": "Reverse proxy",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: nginx\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n",
    "repo_url": "https://github.com/cyber-dojo/nginx",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/nginx",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797260280.0714357,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "d454e45e-3746-417f-992c-e41515d5",
    "name": "production-promotion",
    "description": "Promotes sets of Artifacts from aws-beta to aws-prod",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: all-promotions\n      type: generic\n",
    "repo_url": "https://github.com/cyber-dojo/aws-prod-co-promotion",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/aws-prod-co-promotion",
      "kind": "release",
      "env": "aws-prod"
    },
    "latest_activity_at": 1797259195.9814966,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "4afd2a1f-5045-4145-934a-64b533a6",
    "name": "production-server-access",
    "description": "Flow to track production server access",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n  - name: command-logs\n    type: generic\n  - name: user-identity\n    type: generic\n  - name: service-identity\n    type: generic\n  - name: sso-session-data\n    type: generic\n",
    "repo_url": "",
    "tags": {},
    "latest_activity_at": 1711724314.4139948,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "a81e8c6d-bb00-474f-b986-a6cb9b08",
    "name": "runner-ci",
    "description": "Test runner",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: runner\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n\n        - name: rubocop-lint\n          type: junit\n\n        - name: unit-test\n          type: junit\n        - name: unit-test-metrics\n          type: custom:test-metrics\n        - name: unit-test-coverage-metrics\n          type: custom:coverage-metrics\n        # The deployed image's packages are those of the bare image the\n        # unit tests ran in.\n        - name: bare-image-match\n          type: generic\n\n        - name: integration-test\n          type: junit\n        - name: integration-test-metrics\n          type: custom:test-metrics\n        - name: integration-test-coverage-metrics\n          type: custom:coverage-metrics\n",
    "repo_url": "https://github.com/cyber-dojo/runner",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/runner",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797259980.2325776,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "e54bdf65-de27-448f-807a-08e09590",
    "name": "saver-ci",
    "description": "Group/Kata model+persistence",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: saver\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n\n        - name: unit-test\n          type: junit\n        - name: unit-test-metrics\n          type: custom:test-metrics\n        - name: unit-test-coverage-metrics\n          type: custom:coverage-metrics\n        # The deployed image's packages are those of the bare image the\n        # unit tests ran in.\n        - name: bare-image-match\n          type: generic\n        - name: integration-test\n          type: junit\n        - name: integration-test-metrics\n          type: custom:test-metrics\n        - name: integration-test-coverage-metrics\n          type: custom:coverage-metrics\n\n",
    "repo_url": "https://github.com/cyber-dojo/saver",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/saver",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797260280.0714357,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "9a967617-89c5-4121-ab26-99e1f4ae",
    "name": "secrets",
    "description": "Kosli new/expiring secrets check",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations: []\n  artifacts:\n  - name: artifact\n    attestations: []\n",
    "repo_url": "",
    "tags": {
      "ci": "github",
      "kind": "run",
      "repo_url": "https://github.com/cyber-dojo/secrets"
    },
    "latest_activity_at": 1797013425.5169268,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "a43239d6-fa3d-4e58-b7c4-f00b7432",
    "name": "snyk-aws-beta-per-artifact",
    "description": "Snyk vulns in aws-beta artifacts",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1",
    "repo_url": "https://github.com/cyber-dojo/snyk-scanning",
    "tags": {
      "ci": "github",
      "kind": "run",
      "workflow_url": "https://github.com/cyber-dojo/snyk-scanning/blob/main/.github/workflows/aws-beta.yml",
      "env": "aws-beta"
    },
    "latest_activity_at": 1797174284.5051155,
    "latest_state": "NON-COMPLIANT"
  },
  {
    "id": "e0f4dbb0-0d25-44d0-8aa1-ced9876e",
    "name": "snyk-aws-beta-per-vuln",
    "description": "Individual Snyk vuln trails for aws-beta artifacts",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1",
    "repo_url": "",
    "tags": {
      "ci": "github",
      "env": "aws-beta",
      "kind": "run",
      "workflow_url": "https://github.com/cyber-dojo/snyk-scanning/blob/main/.github/workflows/artifact_snyk_test.yml"
    },
    "latest_activity_at": 1797174244.60805,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "021d42e3-f52e-4e48-959b-33f1fd60",
    "name": "snyk-aws-prod-per-artifact",
    "description": "Snyk vulns in aws-prod artifacts",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1",
    "repo_url": "https://github.com/cyber-dojo/snyk-scanning",
    "tags": {
      "ci": "github",
      "kind": "run",
      "workflow_url": "https://github.com/cyber-dojo/snyk-scanning/blob/main/.github/workflows/aws-prod.yml",
      "env": "aws-prod"
    },
    "latest_activity_at": 1797174130.66203,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "7fc06a03-241f-4b17-baa1-05cf7585",
    "name": "snyk-aws-prod-per-vuln",
    "description": "Individual Snyk vuln trails for aws-prod artifacts",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1",
    "repo_url": "",
    "tags": {
      "ci": "github",
      "env": "aws-prod",
      "kind": "run",
      "workflow_url": "https://github.com/cyber-dojo/snyk-scanning/blob/main/.github/workflows/artifact_snyk_test.yml"
    },
    "latest_activity_at": 1797174093.8486347,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "6d59cdf1-0d6b-412a-bd81-ecdc8767",
    "name": "spooler-ci",
    "description": "Async write spooler: durable, ordered forwarding to saver",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: spooler\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n\n        - name: unit-test\n          type: junit\n        - name: unit-test-metrics\n          type: custom:test-metrics\n        - name: unit-test-coverage-metrics\n          type: custom:coverage-metrics\n        # The deployed image's packages are those of the bare image the\n        # unit tests ran in.\n        - name: bare-image-match\n          type: generic\n        - name: integration-test\n          type: junit\n        - name: integration-test-metrics\n          type: custom:test-metrics\n        - name: integration-test-coverage-metrics\n          type: custom:coverage-metrics\n",
    "repo_url": "https://github.com/cyber-dojo/spooler",
    "tags": {
      "env": "aws-beta",
      "ci": "github",
      "kind": "build",
      "url": "https://github.com/cyber-dojo/spooler",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797259740.0406356,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "57de7461-f687-4b93-a1d7-d4268e44",
    "name": "terraform-apply-beta-creator",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {},
    "latest_activity_at": 1797241213.2237825,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "63ea4110-f185-4a04-ae62-8519474b",
    "name": "terraform-apply-beta-custom-start-points",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/custom-start-points",
    "tags": {},
    "latest_activity_at": 1797242109.8221276,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "ceb02030-a523-436d-86a5-c45270dc",
    "name": "terraform-apply-beta-dashboard",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {},
    "latest_activity_at": 1797241213.2237825,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "92d8c902-3dc1-4db5-ad07-6ceabc1e",
    "name": "terraform-apply-beta-differ",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/differ",
    "tags": {},
    "latest_activity_at": 1797242109.8221276,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "3a0768fb-33b4-47f6-ba63-5c69df8e",
    "name": "terraform-apply-beta-exercises-start-points",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/exercises-start-points",
    "tags": {},
    "latest_activity_at": 1797242109.8221276,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "03286d89-1428-4077-9294-fddf609b",
    "name": "terraform-apply-beta-languages-start-points",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/languages-start-points",
    "tags": {},
    "latest_activity_at": 1797242109.8221276,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "152592aa-87a9-46e5-9b4b-2180b0b5",
    "name": "terraform-apply-beta-nginx",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/nginx",
    "tags": {},
    "latest_activity_at": 1797258908.5675883,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "091c0875-2863-48cb-b1f5-e08bb8dd",
    "name": "terraform-apply-beta-runner",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/runner",
    "tags": {},
    "latest_activity_at": 1797242109.8221276,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "348ea96a-84ba-4c17-8ed9-55b397f2",
    "name": "terraform-apply-beta-saver",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/saver",
    "tags": {},
    "latest_activity_at": 1797259508.5484126,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "418dcba5-0f85-44c1-9bfa-73fe61a2",
    "name": "terraform-apply-beta-spooler",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/spooler",
    "tags": {},
    "latest_activity_at": 1797241213.2237825,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "0408259b-db9a-47b4-bd5d-2cafb533",
    "name": "terraform-apply-beta-terraform-base-infra",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/terraform-base-infra",
    "tags": {},
    "latest_activity_at": 1793712009.0414057,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "60bfe410-ffe9-421e-a347-0bbd1554",
    "name": "terraform-apply-beta-web",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {},
    "latest_activity_at": 1797247812.6716456,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "61ab4b1c-5b59-4f2b-a484-86b887cb",
    "name": "terraform-apply-prod-aws-prod-co-promotion",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {},
    "latest_activity_at": 1791649112.9273603,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "ebf2a531-a1b5-4d65-a7f1-0b9e4b31",
    "name": "terraform-apply-prod-creator",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "09a70e32-0840-4e67-adf3-88c4340c",
    "name": "terraform-apply-prod-custom-start-points",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/custom-start-points",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "08af56b7-61ce-46ad-ba11-0d3fec91",
    "name": "terraform-apply-prod-dashboard",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "f74f3438-3dd7-47a4-9a06-c3826d18",
    "name": "terraform-apply-prod-differ",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/differ",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "9d329e48-d774-4bba-aad2-21171453",
    "name": "terraform-apply-prod-exercises-start-points",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/exercises-start-points",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "b25bc86f-de1f-4296-ad1a-199e26ad",
    "name": "terraform-apply-prod-languages-start-points",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/languages-start-points",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "39fd129c-8d89-4105-b868-9156f602",
    "name": "terraform-apply-prod-nginx",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/nginx",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "72787a36-70df-447a-9fae-9c860aa7",
    "name": "terraform-apply-prod-runner",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/runner",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "b066af0e-83ef-4885-8cde-e0853ac0",
    "name": "terraform-apply-prod-saver",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/saver",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "dbe87aa7-532b-4aac-bd38-0dcedcd2",
    "name": "terraform-apply-prod-spooler",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/spooler",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "d32a5b61-d72c-4279-824a-55226c4b",
    "name": "terraform-apply-prod-terraform-base-infra",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n    - name: pull-request\n      type: pull_request\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/terraform-base-infra",
    "tags": {},
    "latest_activity_at": 1793714612.0453565,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "855303a7-52a3-411c-be4b-dad8f469",
    "name": "terraform-apply-prod-web",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n    - name: terraform-apply\n      type: generic\n  artifacts:\n    - name: terraform-state\n    - name: drift-plan\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {},
    "latest_activity_at": 1797260611.9503312,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "cf915667-e09e-4451-b689-8efe0605",
    "name": "terraform-plan-beta-terraform-base-infra",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n",
    "repo_url": "",
    "tags": {},
    "latest_activity_at": 1793377971.9360967,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "27cb0696-7226-4420-b4c9-b8c91ed7",
    "name": "terraform-plan-prod-terraform-base-infra",
    "description": "",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\ntrail:\n  attestations:\n    - name: terraform-plan\n      type: generic\n",
    "repo_url": "",
    "tags": {},
    "latest_activity_at": 1793713391.3735287,
    "latest_state": "COMPLIANT"
  },
  {
    "id": "fd583a48-28de-4b5c-b4a7-b6356e94",
    "name": "web-ci",
    "description": "UX for practicing TDD",
    "visibility": "private",
    "org": "cyber-dojo",
    "template": "version: 1\n\ntrail:\n  attestations:\n    - name: pull-request\n      type: pull_request\n\n  artifacts:\n    - name: web\n      attestations:\n        - name: provenance-facts\n          type: custom:provenance-facts\n        - name: provenance-decision\n          type: decision\n\n        - name: sbom-facts\n          type: custom:sbom-facts\n        - name: sbom-decision\n          type: decision\n\n        - name: snyk-container-scan\n          type: decision\n\n        - name: rubocop-lint\n          type: junit\n\n        - name: server-test\n          type: junit\n        # The deployed image's packages are those of the bare image the\n        # server tests ran in.\n        - name: bare-image-match\n          type: generic\n\n        - name: test-facts\n          type: custom:test-facts\n        - name: test-decision\n          type: decision\n\n        - name: coverage-facts\n          type: custom:coverage-facts\n        - name: coverage-decision\n          type: decision\n",
    "repo_url": "https://github.com/cyber-dojo/web",
    "tags": {
      "ci": "github",
      "repo_url": "https://github.com/cyber-dojo/web",
      "kind": "build",
      "env": "aws-beta",
      "release-trails": "*",
      "ships-releases": "true"
    },
    "latest_activity_at": 1797259740.0406356,
    "latest_state": "COMPLIANT"
  }
]
```

</div>
</Accordion>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="list all flows for an org">
```shell
kosli list flows 

```
</Accordion>
<Accordion title="list the first 30 flows (paginated)">
```shell
kosli list flows 
	--page-limit 30 

```
</Accordion>
<Accordion title="show the second page of flows (30 per page)">
```shell
kosli list flows 
	--page-limit 30 
	--page 2 

```
</Accordion>
<Accordion title="list flows whose name contains 'backend' (in JSON)">
```shell
kosli list flows 
	--name backend 
	--output json
```
</Accordion>
</AccordionGroup>

