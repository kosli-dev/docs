---
title: "kosli attest custom"
description: "Report a custom attestation to an artifact or a trail in a Kosli flow. "
---

## Synopsis

```shell
kosli attest custom [IMAGE-NAME | FILE-PATH | DIR-PATH] [flags]
```

Report a custom attestation to an artifact or a trail in a Kosli flow. 
The name of the custom attestation type is specified using the `--type` flag.
The path to the JSON or YAML file the custom type will evaluate is specified using the `--attestation-data` flag.
A `.yaml` or `.yml` file is converted to JSON before it is sent: dates and timestamps stay strings exactly as written,
`yes`, `no`, `on` and `off` stay strings, and aliases and merge keys are resolved. Duplicate keys are an error.
A YAML file with several documents needs `--attestation-data-as-list`, which sends the documents as a JSON list.


The attestation can be bound to a *trail* using the trail name.
The attestation can be bound to an *artifact* in two ways:
- using the artifact's SHA256 fingerprint which is calculated (based on the `--artifact-type` flag and the artifact name/path argument) or can be provided directly (with the `--fingerprint` flag).
- using the artifact's name in the flow yaml template and the git commit from which the artifact is/will be created. Useful when reporting an attestation before creating/reporting the artifact.

To specify paths in a directory artifact that should always be excluded from the SHA256 calculation, you can add a `.kosli_ignore` file to the root of the artifact.
Each line should specify a relative path or path glob to be ignored. You can include comments in this file, using `#`.
The `.kosli_ignore` file is always treated as part of the artifact: its own entries cannot exclude it, so the exclusion list cannot be changed without changing the fingerprint.
Paths the list already matches stay excluded whatever is later added there, so keep its entries as narrow as possible.
Excluding the file with `--exclude` keeps it out of the fingerprint but still applies the paths it lists, which lets a writable directory change the list again.
To drop the file from the fingerprint safely, move its entries to `--exclude` and delete it.

You can optionally associate the attestation to a git commit using `--commit`.
The commit is read from the git repository at `--repo-root`, which must be the repository's top-level directory. Without `--commit`, no git repository is needed.
If `--commit` is only defaulted from CI and `--repo-root` is left at `.`, a missing repository or commit
prints a warning and the attestation is sent without commit info.
Note that when the attestation is reported for an artifact that does not yet exist in Kosli, `--commit` is required to facilitate
binding the attestation to the right artifact.
Use `--no-commit-info` when the job that attests runs in a different repository from the one the trail belongs to:
the attestation is then sent without commit info and without the repository info defaulted from the CI environment.
You can optionally redact some of the git commit data sent to Kosli using `--redact-commit-info`.
To record repository information, all three of `--repo-id`, `--repo-url`, and `--repository` must be set together.
These are automatically set in GitHub Actions, GitLab CI, Bitbucket Pipelines, and Azure DevOps.
In other CI systems, set them explicitly to capture repository metadata.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--annotate` | stringToString | [optional] Annotate the attestation with data using key=value. |
| `-t`, `--artifact-type` | string | The type of the artifact to calculate its SHA256 fingerprint. One of: [oci, docker, file, dir]. Only required if you want Kosli to calculate the fingerprint for you (i.e. when you don't specify '`--fingerprint`' on commands that allow it). |
| `--attachments` | strings | [optional] The comma-separated list of paths of attachments for the reported attestation. Attachments can be files or directories. All attachments are compressed and uploaded to Kosli's evidence vault. |
| `--attestation-data` | string | The filepath of a JSON or YAML file containing the custom attestation data. The file extension picks the format: .yaml and .yml files are converted to JSON, any other file is read as JSON. In YAML, a number with a leading zero is read as octal (0644 becomes 420), so quote version-like values and codes ("1.10", "0123") to keep them as written. The maximum JSON payload size is 1MB, measured after conversion. |
| `--attestation-data-as-list` | bool | [optional] Send the custom attestation data as a list with one item per document in the file. A YAML file with several documents (separated by ---) needs this flag; empty documents are skipped. A JSON file is one document, so its value is wrapped in a list of one. |
| `-g`, `--commit` | string | [conditional] The git commit for which the attestation is associated to. Becomes required when reporting an attestation for an artifact before reporting it to Kosli. (defaulted in some CIs: [docs](/integrations/ci_cd) ). If both `--commit` and `--repo-root` are left at their defaults and the commit cannot be read from the repository, a warning is printed and the attestation is sent without commit info. |
| `--description` | string | [optional] attestation description |
| `-D`, `--dry-run` | bool | [optional] Run in dry-run mode. When enabled, no data is sent to Kosli and the CLI exits with 0 exit code regardless of any errors. |
| `-x`, `--exclude` | strings | [optional] The comma separated list of directories and files to exclude from fingerprinting. Can take glob patterns. Only applicable for `--artifact-type` dir. |
| `--external-fingerprint` | stringToString | [optional] A SHA256 fingerprint of an external attachment represented by `--external-url`. The format is label=fingerprint (labels cannot contain '.' or '='). This flag can be set multiple times. There must be an external url with a matching label for each external fingerprint. |
| `--external-url` | stringToString | [optional] Add labeled reference URL for an external resource. The format is label=url (labels cannot contain '.' or '='). This flag can be set multiple times. If the resource is a file or dir, you can optionally add its fingerprint via `--external-fingerprint` |
| `-F`, `--fingerprint` | string | [conditional] The SHA256 fingerprint of the artifact to attach the attestation to. Only required if the attestation is for an artifact and `--artifact-type` and artifact name/path are not used. |
| `-f`, `--flow` | string | The Kosli flow name. |
| `-h`, `--help` | bool | help for custom |
| `-n`, `--name` | string | The name of the attestation as declared in the flow or trail yaml template. |
| `--no-commit-info` | bool | [optional] Send the attestation without git commit info and without the repository info defaulted from the CI environment. Use it when the job that attests runs in a different repository from the one the trail belongs to. Repository flags that are passed explicitly are still sent. Cannot be combined with `--commit`. |
| `-o`, `--origin-url` | string | [optional] The url pointing to where the attestation came from or is related. (defaulted to the CI url in some CIs: [docs](/integrations/ci_cd/#defaulted-kosli-command-flags-from-ci-variables) ). |
| `--redact-commit-info` | strings | [optional] The list of commit info to be redacted before sending to Kosli. Allowed values are one or more of [author, message, branch]. |
| `--registry-password` | string | [conditional] The container registry password or access token. Only required if you want to read container image SHA256 digest from a remote container registry and it is not already accessible via Docker/Podman auth files or a credential helper. |
| `--registry-provider` | string | [deprecated] The docker registry provider or url. Only required if you want to read docker image SHA256 digest from a remote docker registry. (DEPRECATED: no longer used) |
| `--registry-username` | string | [conditional] The container registry username. Only required if you want to read container image SHA256 digest from a remote container registry and it is not already accessible via Docker/Podman auth files or a credential helper. |
| `--repo-id` | string | [conditional] The stable, unique identifier for the repository in your VCS provider (e.g. a numeric ID). Do not use the repository name as it can change if the repo is renamed. All three of `--repo-id`, `--repo-url` and `--repository` must be set to record repository information (defaulted in some CIs: [docs](/integrations/ci_cd) ). |
| `--repo-provider` | string | [optional] The source code hosting provider. One of: github, gitlab, bitbucket, bitbucket_cloud, bitbucket_dc, azure-devops, azure_devops_services, azure_devops_server, git, subversion (defaulted in some CIs: [docs](/integrations/ci_cd) ). |
| `--repo-root` | string | [defaulted] The directory where the source git repository is available. It must be the repository's top-level directory. Only used if `--commit` is used or defaulted in CI, see [docs](/integrations/ci_cd/#defaulted-kosli-command-flags-from-ci-variables) . (default ".") |
| `--repo-url` | string | [conditional] The URL of the repository. Must be a valid URL. All three of `--repo-id`, `--repo-url` and `--repository` must be set to record repository information (defaulted in some CIs: [docs](/integrations/ci_cd) ). |
| `--repository` | string | [conditional] The name of the repository (e.g. owner/repo-name). All three of `--repo-id`, `--repo-url` and `--repository` must be set to record repository information (defaulted in some CIs: [docs](/integrations/ci_cd) ). |
| `-T`, `--trail` | string | The Kosli trail name. |
| `--type` | string | The name of the custom attestation type. |
| `-u`, `--user-data` | string | [optional] The path to a JSON file containing additional data you would like to attach to the attestation. The maximum JSON payload size is 1MB. |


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


## Live Examples in different CI systems

<Tabs>
	<Tab title="GitHub">
	View an example of the `kosli attest custom` command in GitHub.

	In [this YAML file](https://github.com/cyber-dojo/differ/blob/fef125685db7b8031c7b5b49280bbf9051abd74e/.github/workflows/main.yml#L217), which created [this Kosli Event](https://app.kosli.com/cyber-dojo/flows/differ-ci/trails/fef125685db7b8031c7b5b49280bbf9051abd74e?attestation_id=fa913dda-72c3-42ce-a58b-2eb53b18).
	</Tab>
</Tabs>

## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="report a custom attestation about a pre-built container image artifact (kosli finds the fingerprint)">
```shell
kosli attest custom yourDockerImageName 
	--artifact-type oci 
	--type customTypeName 
	--name yourAttestationName 
	--attestation-data yourJsonFilePath 

```
</Accordion>
<Accordion title="report a custom attestation about a pre-built docker artifact (you provide the fingerprint)">
```shell
kosli attest custom 
	--fingerprint yourDockerImageFingerprint 
	--type customTypeName 
	--name yourAttestationName 
	--attestation-data yourJsonFilePath 

```
</Accordion>
<Accordion title="report a custom attestation about a trail">
```shell
kosli attest custom 
	--type customTypeName 
	--name yourAttestationName 
	--attestation-data yourJsonFilePath 

```
</Accordion>
<Accordion title="report a custom attestation about an artifact which has not been reported yet in a trail">
```shell
kosli attest custom 
	--type customTypeName 
	--name yourTemplateArtifactName.yourAttestationName 
	--attestation-data yourJsonFilePath 
	--commit yourArtifactGitCommit 

```
</Accordion>
<Accordion title="report a custom attestation about a trail with an attachment">
```shell
kosli attest custom 
    --type customTypeName 
	--name yourAttestationName 
	--attestation-data yourJsonFilePath 
	--attachments yourAttachmentPathName 

```
</Accordion>
<Accordion title="report a custom attestation about a trail from a multi-document YAML file (sent as a JSON list, one item per document)">
```shell
kosli attest custom 
	--type customTypeName 
	--name yourAttestationName 
	--attestation-data yourYamlFilePath 
	--attestation-data-as-list 
```
</Accordion>
</AccordionGroup>

