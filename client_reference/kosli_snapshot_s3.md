---
title: "kosli snapshot s3"
description: "Report a snapshot of the content of an AWS S3 bucket to Kosli."
---

## Synopsis

```shell
kosli snapshot s3 ENVIRONMENT-NAME [flags]
```

Report a snapshot of the content of an AWS S3 bucket to Kosli.

To authenticate to AWS, you can either:
  1) provide the AWS static credentials via flags or by exporting the equivalent KOSLI env vars (e.g. KOSLI_AWS_KEY_ID)
  2) export the AWS env vars (e.g. AWS_ACCESS_KEY_ID).
  3) Use a shared config/credentials file under the $HOME/.aws

Option 1 takes highest precedence, while option 3 is the lowest.
More details can be found here: https://aws.github.io/aws-sdk-go-v2/docs/configuring-sdk/#specifying-credentials
	
You can report the entire bucket content, or filter some of the content using `--include` / `--exclude` (literal prefix match) or `--include-regex` / `--exclude-regex` (Go regular expressions matched against the full object key).
In all cases, the content is reported as one artifact, named after the bucket. To report separate files/dirs within the same bucket as separate artifacts, run the command once per subset (e.g. with `--include`), each against a different environment, since a snapshot replaces the environment's previous one.
The fingerprint is the one `kosli fingerprint` gives for a local copy of the reported content: `--artifact-type file` when a single object is reported, `--artifact-type dir` otherwise.
A bucket with nothing to report is not an error. Whether it holds no objects or the filters leave none, it is still reported as one artifact named after the bucket, with the fingerprint of an empty directory (`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`) and a timestamp of 0. When filters are what left nothing, a warning is logged, since a mistyped filter has the same effect.
Object keys are never used as local file names: by default each object is downloaded to a temporary file, hashed and removed, and the fingerprint is computed from the keys and the content digests, so any key S3 accepts can be fingerprinted on any operating system.
Keys that cannot form a directory tree are rejected and fail the snapshot, naming every key involved: a key containing a `..` segment, two keys that resolve to the same path (such as `a//b` and `a/b`), or an object whose key is also a prefix of other objects (such as `a` beside `a/b`). A legitimate key of that shape can be left out with `--exclude-regex` (anchor and escape it, since the pattern is a regular expression matched against the whole key); when `--include` or `--include-regex` is set, exclude filters are ignored, so narrow the include filter instead.

By default each object's SHA256 comes from downloading the object and hashing it. `--fingerprint-source metadata` reads the SHA256 checksum S3 stores for the object instead, which skips the download, the temporary disk and the hashing. Everything else, like the keys, the `.kosli_ignore` rules, the way digests combine into the fingerprint, is the same in both modes, so the fingerprint is identical and a snapshot matches the artifact you attested either way. Two conditions apply:
- Every contributing object must carry a full-object SHA256 checksum. S3 only stores one when the upload asked for it, for example `aws s3api put-object --checksum-algorithm SHA256`. Objects without one fail the snapshot, all named in one run.
- A multipart upload gets a composite SHA256, which hashes the checksums of the parts rather than the object content, so it cannot serve as the object's fingerprint. Such an object can be collapsed into a single part in place with `aws s3api copy-object --checksum-algorithm SHA256 --copy-source yourBucket/yourKey --bucket yourBucket --key yourKey`.
`--skip-unusable-checksums` relaxes both conditions: an object whose SHA256 checksum is missing, composite or undecodable is left out with a warning that names it, and the snapshot is reported from the remaining objects, as if the bucket did not hold the skipped ones. Such a snapshot has a different fingerprint from an artifact attested from the full bucket content, so it does not match that artifact in Kosli until every object carries a usable checksum. When no object is left, the bucket is reported as an empty bucket.
A root `.kosli_ignore` is still downloaded in this mode, because its rules decide which objects contribute; the objects it excludes are never fetched and need no checksum. Reading a checksum does not need fewer permissions than downloading: AWS requires `s3:GetObject` for both, and an SSE-KMS encrypted object additionally needs `kms:GenerateDataKey` and `kms:Decrypt` either way.

To specify paths in a directory artifact that should always be excluded from the SHA256 calculation, you can add a `.kosli_ignore` file to the root of the artifact.
Each line should specify a relative path or path glob to be ignored. You can include comments in this file, using `#`.
The `.kosli_ignore` file is always treated as part of the artifact: its own entries cannot exclude it, so the exclusion list cannot be changed without changing the fingerprint.
Paths the list already matches stay excluded whatever is later added there, so keep its entries as narrow as possible.

## Flags
| Flag | Type | Description |
| :--- | :--- | :--- |
| `--aws-key-id` | string | The AWS access key ID. |
| `--aws-region` | string | The AWS region. |
| `--aws-secret-key` | string | The AWS secret access key. |
| `--bucket` | string | The name of the S3 bucket. |
| `--download-budget` | string | [optional] The maximum total size of the S3 objects downloading at the same time, which caps the temporary disk the snapshot uses. A bare number is megabytes; add K, M, G or T (optionally followed by B) to choose the unit, e.g. 512M or 8G. An object larger than the budget still downloads, on its own. Objects are downloaded to the OS temporary directory. Has no effect with `--fingerprint-source` metadata, which reads stored checksums and uses no temporary disk. (default "512M") |
| `--download-concurrency` | int | [optional] The number of S3 objects to fetch at the same time when fingerprinting the bucket. When downloading, the default, each object in flight may hold up to 40 MB of download buffers in memory, on top of the disk the `--download-budget` allows. With `--fingerprint-source` metadata it bounds the checksum reads instead, which hold neither, and defaults to 32. (default 8) |
| `-D`, `--dry-run` | bool | [optional] Run in dry-run mode. When enabled, no data is sent to Kosli and the CLI exits with 0 exit code regardless of any errors. |
| `-x`, `--exclude` | strings | [optional] The comma separated list of file and/or directory paths in the S3 bucket to exclude when fingerprinting. Paths match by literal prefix. Cannot be used together with `--include` or `--include-regex`. |
| `--exclude-regex` | strings | [optional] The comma separated list of Go regular expressions matched against object keys in the S3 bucket to exclude when fingerprinting. Cannot be used together with `--include` or `--include-regex`. |
| `--fingerprint-source` | string | [defaulted] Where each object's SHA256 comes from when fingerprinting the bucket. Valid sources are: [content, metadata]. 'content' downloads every contributing object and hashes it. 'metadata' reads the SHA256 checksum S3 stores for each object instead, which skips the download but requires every contributing object to have been uploaded with a full-object SHA256 checksum, unless `--skip-unusable-checksums` is set. Both produce the same fingerprint and need the same permissions. (default "content") |
| `-h`, `--help` | bool | help for s3 |
| `-i`, `--include` | strings | [optional] The comma separated list of file and/or directory paths in the S3 bucket to include when fingerprinting. Paths match by literal prefix. Cannot be used together with `--exclude` or `--exclude-regex`. |
| `--include-regex` | strings | [optional] The comma separated list of Go regular expressions matched against object keys in the S3 bucket to include when fingerprinting. Cannot be used together with `--exclude` or `--exclude-regex`. |
| `--skip-unusable-checksums` | bool | [optional] With `--fingerprint-source` metadata, leave out every object whose SHA256 checksum is missing, multipart (composite) or undecodable instead of failing the snapshot. The skipped objects are named in a warning. The fingerprint then covers the remaining objects only, so it does not match an artifact attested from the full bucket content. When no object is left, the bucket is reported as an empty bucket, with the fingerprint of an empty directory. |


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
<Accordion title="report the contents of an entire AWS S3 bucket (AWS auth provided in env variables)">
```shell
export AWS_REGION=yourAWSRegion
export AWS_ACCESS_KEY_ID=yourAWSAccessKeyID
export AWS_SECRET_ACCESS_KEY=yourAWSSecretAccessKey

kosli snapshot s3 yourEnvironmentName 
	--bucket yourBucketName 

```
</Accordion>
<Accordion title="report the contents of an entire AWS S3 bucket (AWS auth provided in flags)">
```shell
kosli snapshot s3 yourEnvironmentName 
	--bucket yourBucketName 
	--aws-key-id yourAWSAccessKeyID 
	--aws-secret-key yourAWSSecretAccessKey 
	--aws-region yourAWSRegion 

```
</Accordion>
<Accordion title="report a subset of contents of an AWS S3 bucket (AWS auth provided in env variables)">
```shell
export AWS_REGION=yourAWSRegion
export AWS_ACCESS_KEY_ID=yourAWSAccessKeyID
export AWS_SECRET_ACCESS_KEY=yourAWSSecretAccessKey

kosli snapshot s3 yourEnvironmentName 
	--bucket yourBucketName 
	--include file.txt,path/within/bucket 

```
</Accordion>
<Accordion title="report contents of an entire AWS S3 bucket, except for some paths (AWS auth provided in env variables)">
```shell
export AWS_REGION=yourAWSRegion
export AWS_ACCESS_KEY_ID=yourAWSAccessKeyID
export AWS_SECRET_ACCESS_KEY=yourAWSSecretAccessKey

kosli snapshot s3 yourEnvironmentName 
	--bucket yourBucketName 
	--exclude file.txt,path/within/bucket 

```
</Accordion>
<Accordion title="report contents of an AWS S3 bucket, excluding all PNG files via a regex">
```shell
kosli snapshot s3 yourEnvironmentName 
	--bucket yourBucketName 
	--exclude-regex '.*\.png$' 

```
</Accordion>
<Accordion title="report contents of an AWS S3 bucket without downloading the objects,">
```shell

```
</Accordion>
<Accordion title="using the SHA256 checksums S3 stores for them">
```shell
kosli snapshot s3 yourEnvironmentName 
	--bucket yourBucketName 
	--fingerprint-source metadata 

```
</Accordion>
<Accordion title="report contents of an AWS S3 bucket from the stored SHA256 checksums,">
```shell

```
</Accordion>
<Accordion title="leaving out the objects that have no usable one">
```shell
kosli snapshot s3 yourEnvironmentName 
	--bucket yourBucketName 
	--fingerprint-source metadata 
	--skip-unusable-checksums 
```
</Accordion>
</AccordionGroup>

