---
title: "Install Kosli CLI"
bookCollapseSection: false
weight: 220
description: "Instructions to install Kosli CLI on various platforms"
icon: "download"
---

import WorkingDirConfigNotice from "/snippets/cli-working-dir-config-notice.mdx";

<Steps>
  <Step title="Choose your installation method">

    Kosli CLI can be installed from package managers,
    by Curling pre-built binaries, or can be used from the distributed Docker images.
    <Tabs>
    <Tab title="Script">
    You can download the correct Kosli CLI for your platform, given that you can run shell scripts on it, by invoking this one-line script:

    ```shell {.command}
    curl -fL https://raw.githubusercontent.com/kosli-dev/cli/refs/heads/main/install-cli.sh | sh
    ```
    </Tab>
    <Tab title="Docker">


    You can run the Kosli CLI with docker:
    ```shell {.command}
    docker run --rm ghcr.io/kosli-dev/cli:v{{< cli-version >}}
    ```
    The `entrypoint` for this container is the kosli command.

    To run any kosli command you append it to the `docker run` command above –
    without the `kosli` keyword. For example to run `kosli version`:
    ```shell {.command}
    docker run --rm ghcr.io/kosli-dev/cli:v{{< cli-version >}} version
    ```
    </Tab>
    <Tab title="Homebrew">

    If you have [Homebrew](https://brew.sh/) (available on MacOS, Linux or Windows Subsystem for Linux),
    you can install the Kosli CLI by running:

    ```shell {.command}
    brew install kosli-cli
    ```
    </Tab>
    <Tab title="APT">

    On Ubuntu or Debian Linux, you can use APT to install the Kosli CLI by running:
    ```shell {.command}
    sudo sh -c 'echo "deb [trusted=yes] https://apt.fury.io/kosli/ /"  > /etc/apt/sources.list.d/fury.list'
    # On a clean debian container/machine, you need ca-certificates
    sudo apt install ca-certificates
    sudo apt update
    sudo apt install kosli
    ```
    </Tab>
    <Tab title="YUM">

    On RedHat Linux, you can use YUM to install the Kosli CLI by running:
    ```shell {.command}
    cat <<EOT >> /etc/yum.repos.d/kosli.repo
    [kosli]
    name=Kosli public Repo
    baseurl=https://yum.fury.io/kosli/
    enabled=1
    gpgcheck=0
    EOT
    ```
    If you get mirrorlist errors (likely if you are on a clean centos container):

    ```shell {.command}
    cd /etc/yum.repos.d/
    sed -i 's/mirrorlist/#mirrorlist/g' /etc/yum.repos.d/CentOS-*
    sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*
    ```

    ```shell {.command}
    yum update -y
    yum install kosli
    ```
    </Tab>
    <Tab title="curl">

    You can download the Kosli CLI from [GitHub](https://github.com/kosli-dev/cli/releases).
    Make sure to choose the correct tar file for your system.
    For example, on Mac with AMD:

    ```shell
    curl -L https://github.com/kosli-dev/cli/releases/download/v{{< cli-version >}}/kosli_{{< cli-version >}}_darwin_amd64.tar.gz | tar zx
    sudo mv kosli /usr/local/bin/kosli
    ```

    </Tab>
    <Tab title="NPM">

    If you have [Node.js](https://nodejs.org/) (v18 or later), you can install the Kosli CLI globally via npm:

    ```shell {.command}
    npm install -g @kosli/cli
    ```

    Or using npx to run it without installing:

    ```shell {.command}
    npx @kosli/cli version
    ```
    </Tab>
    <Tab title="From source">

    You can build Kosli CLI from source by running:
    ```shell
    git clone git@github.com:kosli-dev/cli.git
    cd cli
    make build
    ```
    </Tab>
    </Tabs>
  </Step>
  <Step title="Verifying the installation worked">

    Run this command:
    ```shell {.command}
    kosli version
    ```
    The expected output should be similar to this:

    ```shell
    version.BuildInfo{Version:"{{< cli-version >}}", GitCommit:"Homebrew", GitTreeState:"clean", GoVersion:"go1.23.4"}
    ```
  </Step>
</Steps>

<Info>
  New to Kosli? The [Kosli Learning Labs](/labs) provide a guided, project-based introduction covering Flows, Trails, attestations, and runtime compliance.
</Info>

## Using the CLI

The [CLI Reference](/client_reference/) section contains all the information you may need to run the Kosli CLI. The CLI flags offer flexibility for configuration and can be assigned in three distinct manners:

1. Directly on the command line.
2. Via environment variables.
3. Within a config file.

Among these options, priority is given in the following order: Option 1 holds the highest precedence, followed by Option 2, with Option 3 being the least prioritized.

### Assigning flags via environment variables

To assign a CLI flag using environment variables, generate a variable prefixed with KOSLI_. Use the flag's name in uppercase and substitute any internal dashes with underscores. For instance:

* `--api-token` corresponds to `KOSLI_API_TOKEN`
* `--org` corresponds to `KOSLI_ORG`

<Tip>
At your own terminal, you don't need to set an API token at all: [log in with `kosli auth login`](/user/cli_login). Set `KOSLI_API_TOKEN` in CI/CD pipelines and other automation, from your CI system's secret store, or let a pipeline get a short-lived token through an [OIDC trust rule](/administration/authentication/oidc_trust_rules).
</Tip>


### Assigning flags via config files

A config file is an alternative to using Kosli flags or environment variables.
You could use a config file for the values that rarely change - like org or host,
but you can represent all Kosli flags in a config file.

<Warning>
Keeping a long-lived API token in a config file is not recommended. In a file you write by hand, it sits on disk in plain text; [`kosli config`](/client_reference/kosli_config) encrypts it. On your own machine, [log in with `kosli auth login`](/user/cli_login) instead, which keeps short-lived tokens in the system credentials store. In CI, pass the API token from your CI system's secret store as `KOSLI_API_TOKEN`.
</Warning>

Each key in the config file corresponds to the flag name, capitalized. For instance:

* `--api-token` would become `API-TOKEN`.
* `--org` would become `ORG`.

Kosli commands can read config files in JSON, YAML, or TOML format.

To direct Kosli CLI to use a config file, employ the `--config-file` flag when executing Kosli commands, or set `KOSLI_CONFIG_FILE` in the environment. By default the CLI reads `$HOME/.kosli.yml`; a config file anywhere else has to be named.

To create or update a config file from the command line, run [`kosli config`](/client_reference/kosli_config). It writes `$HOME/.kosli.yml` by default, or the file named by `--config-file` or `KOSLI_CONFIG_FILE`. `kosli config` writes YAML only, so a custom file it creates or updates must have a name ending in `.yml` or `.yaml`, in a directory that already exists.

<WorkingDirConfigNotice />

Below are examples of different config file formats:

<CodeGroup>

```json kosli-conf.json
{
  "ORG": "my-org",
  "API-TOKEN": "123456abcdef"
}
```

```yaml kosli-conf.yaml
ORG: "my-org"
API-TOKEN: "123456abcdef"
```

```toml kosli-conf.toml
ORG = "my-org"
API-TOKEN = "123456abcdef"
```
</CodeGroup>

When a command reads a config file, you can skip the file extension in `--config-file`. For example,
to list environments with `org` and `api-token` in the configuration file you would run:

```shell
kosli list environments --config-file=kosli-conf
```
