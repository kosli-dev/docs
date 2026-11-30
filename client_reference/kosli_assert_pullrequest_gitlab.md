---
title: "kosli assert pullrequest gitlab"
description: "Assert a Gitlab merge request for a git commit exists.  "
---

## Synopsis

```shell
kosli assert pullrequest gitlab [flags]
```

Assert a Gitlab merge request for a git commit exists.  
The command exits with non-zero exit code 
if no merge requests were found for the commit.
No local git repository is needed: `--commit` is looked up through the git provider's API.
Outside a supported CI, set `--commit` to a full commit SHA: its `HEAD` default is not read from your local checkout.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--commit` | string | Git commit for which to find pull request evidence. (defaulted in some CIs: [docs](/integrations/ci_cd) ). (default "HEAD") |
| `-D`, `--dry-run` | bool | [optional] Run in dry-run mode. When enabled, no data is sent to Kosli and the CLI exits with 0 exit code regardless of any errors. |
| `--gitlab-base-url` | string | [optional] Gitlab base URL (only needed for on-prem Gitlab installations). |
| `--gitlab-org` | string | Gitlab organization. (defaulted if you are running in Gitlab Pipelines: [docs](/integrations/ci_cd) ). |
| `--gitlab-token` | string | Gitlab token. Needs the read_api scope. |
| `-h`, `--help` | bool | help for gitlab |
| `--repository` | string | Git repository. (defaulted in some CIs: [docs](/integrations/ci_cd) ). |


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


## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

```shell
kosli assert mergerequest gitlab \
	--gitlab-token yourGitlabToken \
	--gitlab-org yourGitlabOrg \
	--commit yourGitCommit \
	--repository yourGitlabGitRepository
```

