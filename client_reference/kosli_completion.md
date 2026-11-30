---
title: "kosli completion"
description: "Generate completion script"
---

## Synopsis

```shell
kosli completion [bash|zsh|fish|powershell]
```

To load completions:

  ### Bash

```
  $ source <(kosli completion bash)
```
  To load completions for each session, execute once:  

  On Linux:
  ```
  $ kosli completion bash > /etc/bash_completion.d/kosli
  ``` 
  On macOS:
  ```
  $ kosli completion bash > $(brew --prefix)/etc/bash_completion.d/kosli
  ```
  ### Zsh

  If shell completion is not already enabled in your environment,  
you will need to enable it.  You can execute the following once:
  ```
  $ echo "autoload -U compinit; compinit" >> ~/.zshrc
  ```
  To load completions for each session, execute once:
  ```
  $ kosli completion zsh > "${fpath[1]}/_kosli"
  ```
  You will need to start a new shell for this setup to take effect.

  ### fish
  ```
  $ kosli completion fish | source
  ```
  To load completions for each session, execute once:
  ``` 
  $ kosli completion fish > ~/.config/fish/completions/kosli.fish
  ```
  ### PowerShell
  ```
  PS> kosli completion powershell | Out-String | Invoke-Expression
  ```
 To load completions for every new session, run:
 ```
 PS> kosli completion powershell > kosli.ps1
 ``` 
 and source this file from your PowerShell profile.


## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-h`, `--help` | bool | help for completion |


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


