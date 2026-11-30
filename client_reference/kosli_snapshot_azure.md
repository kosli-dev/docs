---
title: "kosli snapshot azure"
description: "Report a snapshot of running Azure web apps and function apps in an Azure resource group to Kosli.  "
---

## Synopsis

```shell
kosli snapshot azure ENVIRONMENT-NAME [flags]
```

Report a snapshot of running Azure web apps and function apps in an Azure resource group to Kosli.  
The reported data includes Azure app names, container image digests and creation timestamps.

For Azure Function apps or Web apps which uses zip deployment the fingerprint is calculated based on the
content of the zip file. This is the same as unzipping the file and then running `kosli fingerprint -t dir yourDirName`.
When doing zip deployment the WEBSITE_RUN_FROM_PACKAGE must NOT be set to 1. This will cause the azure
API calls to not return the content of what is running on the server and fingerprint calculations
will not match. See
https://learn.microsoft.com/en-us/azure/azure-functions/functions-app-settings#website_run_from_package

For zip-deployed apps, the fingerprint respects a `.kosli_ignore` file at the root of the deployed package.
The package is extracted into a temporary directory. An entry whose name would resolve outside that directory
(for example one containing a `..` segment) is never written; instead the whole snapshot fails and no app in
the environment is reported until the offending app is redeployed without that entry, or left out with `--exclude`.

Skip the filtering flags to report every running app in the resource group. Use `--include` and/or
`--include-regex` to report only a subset by name, OR `--exclude` and/or `--exclude-regex` to leave apps
out; include and exclude are mutually exclusive. Filtering happens before any app is fingerprinted, so a
filtered-out app is never downloaded and cannot fail the snapshot: exclude a zip-deployed app when the
credentials cannot download its package. Filters are case-sensitive.

With `--digests-source acr`, the registry is taken from each app's own container configuration. Azure
credentials are only ever sent to an Azure Container Registry login server. An app whose image comes
from any other registry is read without credentials, which works for a public image but not a private
one; report those apps with `--digests-source logs` instead.

With `--digests-source logs`, the digest is read from each app's docker log: the image the platform records
running when it last started the container. That log also carries the container's own output, so a
compromised container could try to misreport its image. Lines the container writes are ignored, but the
registry is the stronger source; a warning is printed whenever this mode is used, and an app whose log holds
no platform-written digest is reported without a fingerprint and named in a warning.

`--azure-cloud` selects the Azure public cloud, Azure China or Azure Government. `--azure-authority-host` and
`--azure-resource-manager-url` replace that cloud's Microsoft Entra ID authority and Resource Manager endpoint, for a
private cloud or a stand-in; tokens are still requested for the chosen cloud's Resource Manager audience. Both must
be https URLs.

Each zip-deployed app's package is downloaded, with an Azure token, from the Kudu host its site lists. That host must
be the app's own SCM host in the chosen cloud, ``app`.scm.azurewebsites.net` or ``app`-`hash`.scm.`region`.azurewebsites.net`
in the public cloud, unless `--azure-resource-manager-url` is set.

`--dry-run` suppresses only the request to Kosli. Azure discovery and registry lookups still run.
To specify paths in a directory artifact that should always be excluded from the SHA256 calculation, you can add a `.kosli_ignore` file to the root of the artifact.
Each line should specify a relative path or path glob to be ignored. You can include comments in this file, using `#`.
The `.kosli_ignore` file is always treated as part of the artifact: its own entries cannot exclude it, so the exclusion list cannot be changed without changing the fingerprint.
Paths the list already matches stay excluded whatever is later added there, so keep its entries as narrow as possible.

To authenticate to Azure, you need to create Azure service principal with a secret
and provide these Azure credentials via flags or by exporting the equivalent KOSLI env vars (e.g. KOSLI_AZURE_CLIENT_ID).
The service principal needs to have the following permissions:
  1) Microsoft.Web/sites/Read
  2) Microsoft.ContainerRegistry/registries/pull/read

	

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--azure-authority-host` | string | [optional] The Microsoft Entra ID authority host to authenticate against, replacing the one of `--azure-cloud`. E.g. `https://login.example.com/`. |
| `--azure-client-id` | string | Azure client ID. |
| `--azure-client-secret` | string | Azure client secret. |
| `--azure-cloud` | string | [defaulted] The Azure cloud to authenticate against and read apps from. Valid values are 'public', 'china' and 'usgov'. (default "public") |
| `--azure-resource-group-name` | string | Azure resource group name. |
| `--azure-resource-manager-url` | string | [optional] The Azure Resource Manager endpoint to read apps from, replacing the one of `--azure-cloud`. E.g. `https://management.example.com`. |
| `--azure-subscription-id` | string | Azure subscription ID. |
| `--azure-tenant-id` | string | Azure tenant ID. |
| `--digests-source` | string | [defaulted] Where to get the digests from. Valid values are 'acr' and 'logs'. With 'acr', Azure credentials are only sent to Azure Container Registry login servers; an app whose image comes from any other registry is read without credentials, so a private third-party registry needs 'logs'. 'logs' reads the digest from the app's docker log, which the running container can also write to, and is the weaker source. (default "acr") |
| `-D`, `--dry-run` | bool | [optional] Run in dry-run mode. When enabled, no data is sent to Kosli and the CLI exits with 0 exit code regardless of any errors. |
| `--exclude` | strings | [optional] The comma-separated list of Azure web app or function app names to exclude. Can't be used together with `--include` or `--include-regex`. |
| `--exclude-regex` | strings | [optional] The comma-separated list of Azure web app or function app name regex patterns to exclude. Can't be used together with `--include` or `--include-regex`. Allowed regex patterns are described in [RE2 syntax](https://github.com/google/re2/wiki/Syntax) |
| `-h`, `--help` | bool | help for azure |
| `--include` | strings | [optional] The comma-separated list of Azure web app or function app names to snapshot. Can't be used together with `--exclude` or `--exclude-regex`. |
| `--include-regex` | strings | [optional] The comma-separated list of Azure web app or function app name regex patterns to snapshot. Can't be used together with `--exclude` or `--exclude-regex`. Allowed regex patterns are described in [RE2 syntax](https://github.com/google/re2/wiki/Syntax) |
| `--zip` | bool | Download logs from Azure as zip files |


## Flags inherited from parent commands
| Flag | Type | Description |
| :--- | :--- | :--- |
| `-a`, `--api-token` | string | The Kosli API token. |
| `-A`, `--auto-environment` | bool | [optional] Create the environment (with the type inferred from the snapshot subcommand) if it does not already exist, before reporting the snapshot. |
| `-c`, `--config-file` | string | [optional] The Kosli config file path. Config is read from this path or the default only, never implicitly from the current directory. (default "$HOME/.kosli.yml") |
| `--debug` | bool | [optional] Print debug logs to stdout. |
| `--environment-description` | string | [optional] The environment description. |
| `--exclude-scaling` | bool | [optional] Exclude scaling events for snapshots. Snapshots with scaling changes will not result in new environment records. (DEPRECATED: this flag is deprecated and will be removed in a future version. Scaling events do not trigger new snapshots.) |
| `-H`, `--host` | string | [defaulted] The Kosli endpoint. Must start with https://, unless it is localhost or a loopback address such as 127.0.0.1. (default "https://app.kosli.com") |
| `--http-proxy` | string | [optional] The HTTP proxy URL including protocol and port number. e.g. `http://proxy-server-ip:proxy-port` |
| `--include-scaling` | bool | [optional] Include scaling events for snapshots. Snapshots with scaling changes will result in new environment records. (DEPRECATED: this flag is deprecated and will be removed in a future version. Scaling events do not trigger new snapshots.) |
| `-r`, `--max-api-retries` | int | [defaulted] How many times should API calls be retried when the API host is not reachable. (default 3) |
| `--org` | string | The Kosli organization. |
| `-q`, `--quiet` | bool | [optional] Suppress non-critical warning messages. Errors and normal output are not affected. If both `--quiet` and `--debug` are set, `--debug` wins. |


## Examples Use Cases

These examples all assume that the flags  `--api-token`, `--org`, `--host`, (and `--flow`, `--trail` when required), are [set/provided](/getting_started/install/#assigning-flags-via-environment-variables). 

<AccordionGroup>
<Accordion title="Use Azure Container Registry to get the digests for artifacts in a snapshot">
```shell
kosli snapshot azure yourEnvironmentName 
	--azure-client-id yourAzureClientID 
	--azure-client-secret yourAzureClientSecret 
	--azure-tenant-id yourAzureTenantID 
	--azure-subscription-id yourAzureSubscriptionID 
	--azure-resource-group-name yourAzureResourceGroupName 
	--digests-source acr 

```
</Accordion>
<Accordion title="Use Docker logs of Azure apps to get the digests for artifacts in a snapshot">
```shell
kosli snapshot azure yourEnvironmentName 
	--azure-client-id yourAzureClientID 
	--azure-client-secret yourAzureClientSecret 
	--azure-tenant-id yourAzureTenantID 
	--azure-subscription-id yourAzureSubscriptionID 
	--azure-resource-group-name yourAzureResourceGroupName 
	--digests-source logs 

```
</Accordion>
<Accordion title="Report a snapshot from Azure Government">
```shell
kosli snapshot azure yourEnvironmentName 
	--azure-client-id yourAzureClientID 
	--azure-client-secret yourAzureClientSecret 
	--azure-tenant-id yourAzureTenantID 
	--azure-subscription-id yourAzureSubscriptionID 
	--azure-resource-group-name yourAzureResourceGroupName 
	--azure-cloud usgov 

```
</Accordion>
<Accordion title="Report every app except a zip-deployed function app and any app whose name starts with 'staging-'">
```shell
kosli snapshot azure yourEnvironmentName 
	--azure-client-id yourAzureClientID 
	--azure-client-secret yourAzureClientSecret 
	--azure-tenant-id yourAzureTenantID 
	--azure-subscription-id yourAzureSubscriptionID 
	--azure-resource-group-name yourAzureResourceGroupName 
	--exclude yourZipFunctionApp 
	--exclude-regex "^staging-" 

```
</Accordion>
<Accordion title="Report digest of an Azure Function app">
```shell
kosli snapshot azure yourEnvironmentName 
	--azure-client-id yourAzureClientID 
	--azure-client-secret yourAzureClientSecret 
	--azure-tenant-id yourAzureTenantID 
	--azure-subscription-id yourAzureSubscriptionID 
	--azure-resource-group-name yourAzureResourceGroupName 
```
</Accordion>
</AccordionGroup>

