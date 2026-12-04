---
title: "Attestations"
description: "Learn how to make attestations to Kosli to prove compliance in your software supply chain."
icon: "receipt"
---


Attestations are how you record the facts you care about in your software supply chain.
They are the evidence that you have performed certain activities, such as running tests, security scans, or ensuring that a certain requirement is met.

Kosli allows you to report different types of attestations about artifacts and trails.
Kosli will process the evidence you provide and conclude whether the evidence proves compliance or otherwise.

Let's take a look at this example to understand how to make attestations to Kosli.

## Example overview

The following compliance template is expecting 4 attestations, each with its own `name`.

```yml
# yaml-language-server: $schema=https://docs.kosli.com/schemas/flow-template/v1.json
version: 1
trail:
  attestations:
  - name: jira-ticket
    type: jira
  artifacts:
  - name: backend
    attestations:
    - name: unit-tests
      type: junit
    - name: security-scan
      type: snyk
```

<Tip>
  See the [Flow Template reference](/template-reference/flow_template) for the full specification, available attestation types, and editor validation with JSON Schema.
</Tip>

It expects `jira-ticket` on the trail, the `backend` artifact, with `unit-tests` and `security-scan` attached to it.
When you make an attestation, you have the choice of what `name` to attach it to.

### Steps

The following sections show how to make each of the four attestations defined in the template above.

<Steps>
  <Step title="Attest a Jira ticket to the trail">
    The `jira-ticket` attestation belongs to a single trail and is not linked to a specific artifact. In this example, the id of the trail is the git commit.

    ```shell
    kosli attest jira \
        --flow backend-ci \
        --trail $(git rev-parse HEAD) \
        --name jira-ticket
        ...
    ```
  </Step>
  <Step title="Attest unit tests to the backend artifact">
  Some attestations are attached to a specific artifact, like the unit tests for the `backend` artifact. Often, evidence like unit tests are created _before_ the artifact is built. To attach the evidence to the artifact before its creation, use `backend` (the artifact's `name` from the template), as well as `unit-tests` (the attestation's `name` from the template).

  ```shell
  kosli attest junit \
      --name backend.unit-tests \
      --flow backend-ci \
      --trail $(git rev-parse HEAD) \
      ...
  ```

  This attestation belongs to any artifact attested with the matching `name` from the template (in this example `backend`) and a matching git commit.

  <Info>
  Notice this command has **no fingerprint**, no `--artifact-type`, and no positional artifact argument. When you pass `--commit` without a fingerprint, Kosli does not calculate or assume any fingerprint — it stores the attestation as *pending* against the artifact's **template name + commit** and binds it to the real fingerprint later, when an `artifact` attestation arrives for that same template name and commit.

  The match key is `(template artifact name, git commit)` — not the fingerprint. The fingerprint is only resolved retroactively once the artifact itself is reported. Order doesn't matter: you can report `backend.unit-tests` before or after `backend` itself.

  See [Reporting a custom attestation → Attest before the artifact exists](/tutorials/attest_custom#3-attest-before-the-artifact-exists) for the full subtleties.
  </Info>
  </Step>
  <Step title="Attest the backend artifact">
  Once the artifact has been built, it can be attested with the following command.

  ```shell
  kosli attest artifact my_company/backend:latest \
    --artifact-type docker \
      --flow backend-ci \
      --trail $(git rev-parse HEAD) \
      --name backend
      ...
  ```

  In this case the Kosli CLI will calculate the fingerprint of the docker image called `my_company/backend:latest` and attest it as the `backend` artifact `name` in the trail.

  <Info>
  In all attestation commands the Kosli CLI automatically gathers the git commit and other information from the current git repository and the [CI environment](/integrations/ci_cd). This is how the git commit is used to match attestations to artifacts. If the job that attests runs in a different repository from the trail's, see [Attest to a trail from another repository](/integrations/ci_cd#attest-to-a-trail-from-another-repository).
  </Info>
  </Step>
  <Step title="Attest a security scan to the backend artifact">
  Often, evidence like snyk reports are created _after_ the artifact is built. In this case, you can attach the evidence to the artifact after its creation. Use `backend` (the artifact's `name` from the template), as well as `security-scan` (the attestation's `name` from the template) to name the attestation.

  The following attestation will only belong to the artifact `my_company/backend:latest` attested above and its fingerprint, in this case calculated by the Kosli CLI.

  ```shell
  kosli attest snyk \
      --artifact-type docker my_company/backend:latest \
      --name backend.security-scan \
      --flow backend-ci \
      --trail $(git rev-parse HEAD)
      ...
  ```
  </Step>
</Steps>

## Compliance

### Attesting with a template

The four attestations above are all made against a Flow named `backend-ci` and a Trail named after the git commit.
Typically, the Flow and Trail are explicitly set up before making the attestations (e.g. at the start of a CI workflow).

This is done with the `create flow` and `begin trail` commands, either of which can specify the name of the template yaml file above
(e.g. `.kosli.yml`) whose contents define overall compliance. For example:

```shell
kosli create flow backend-ci \
    --template-file .kosli.yml
    ...

kosli begin trail $(git rev-parse HEAD) \
    --flow backend-ci \
    ...
```

An attested `backend` artifact is then compliant if and only if all the template attestations have been made
against it and are themselves compliant:
- `jira-ticket` on its Trail
- `backend.unit-tests` for its junit evidence
- `backend.security-scan` for its snyk evidence

If any of these attestations are missing, or are individually non-compliant then the `backend` artifact is non-compliant.

### Attesting without a template

An attestation can also be made against a Flow and Trail **not** previously explicitly set up.
In this case a Flow and Trail will be automatically set up but there will be no template yaml file defining
overall compliance. The compliance of any attested artifact will depend only on the compliance of the attestations actually made
and never because a specific attestation is missing.


### Attestation immutability

You can set/edit the template yml file for the Flow/Trail at any time.
This will affect compliance evaluations made after the edit.
It will not affect earlier records of compliance evaluations (e.g. in Environment Snapshots).

Attestations are append-only immutable records. You can report the same attestation multiple times, and each report will be recorded.
However, only the latest version of the attestation is considered when evaluating compliance.

### Overriding an attestation

Sometimes a reported attestation's compliance status is wrong for your situation. For example, a Jira ticket was approved outside the tool, or a security scan fails on a finding your team has reviewed and accepted.
Use [`kosli attest override`](/client_reference/kosli_attest_override) to set a new compliance status on the attestation and record why.
The override becomes the newest attestation for that name, so Kosli uses its compliance status from then on.
The original attestation stays in the audit trail, and the override records your reason alongside it.

Pass the flow and trail, the attestation's `name` from the template, the type of the attestation you are overriding, the new compliance status, and your reason:

```shell
kosli attest override \
    --flow backend-ci \
    --trail $(git rev-parse HEAD) \
    --name jira-ticket \
    --original-attestation-type jira \
    --new-compliance-status=true \
    --reason "change approved out-of-band by the change advisory board"
```

`--flow`, `--trail`, `--name`, `--original-attestation-type`, `--new-compliance-status` and `--reason` are all required.
To override an attestation on a specific artifact, identify the artifact with `--fingerprint` or with `--artifact-type` and the artifact name, as you do for other attestations.

To override a [control decision](/tutorials/working_with_controls#recording-a-decision-against-a-control), set `--original-attestation-type` to `system:decision`.
If the decision was never reported, also pass the control identifier with `--control`, so Kosli knows which control the override is for.
For a decision, `--name` is the name the decision is recorded under: the `--name` passed to `kosli evaluate policy`, which defaults to `<control>-decision`.
`--control` is only allowed with `system:decision`.

Overrides show up in the trail's [Events tab](/getting_started/trails#events-tab) with the other trail events.
In [`kosli get trail`](/client_reference/kosli_get_trail) with `--output markdown`, an overridden attestation's status is marked `(override)`.

## Evidence Vault

Along with attestations data, you can attach additional supporting evidence files. These will be securely stored in Kosli's **Evidence Vault** and can easily be retrieved when needed. Alternatively, you can store the evidence files in your own preferred storage and only attach links to it in the Kosli attestation.

<Note>
For `JUnit` attestations (see below), Kosli automatically stores the JUnit XML results files in the Evidence Vault. You can disable this by setting `--upload-results=false`
</Note>

## Attaching data to attestations

All `kosli attest` commands support flags for attaching additional data. These flags accept file paths but serve different purposes:

| Flag | Available on | Purpose |
|------|-------------|---------|
| `--user-data` | All evidence attest commands | Attach structured JSON metadata that is stored and visible alongside the attestation in the Kosli UI |
| `--attachments` | All evidence attest commands | Upload files or directories to the Evidence Vault as compressed archives for later download |
| `--attestation-data` | `attest custom` only | Provide the JSON or YAML file that the custom type's jq rules evaluate to determine compliance |
| `--annotate` | All evidence attest commands | Attach `key=value` annotations that are displayed as a label/value pair on the attestation in the Kosli UI |

### When to use which

Use **`--user-data`** when you want to store additional context — such as build metadata, environment
variables, or tool versions — that is visible alongside the attestation in the Kosli UI.

```shell
kosli attest generic \
    --name security-scan \
    --flow backend-ci \
    --trail $(git rev-parse HEAD) \
    --user-data scan-metadata.json
```

Use **`--attachments`** when you want to archive files for audit purposes — such as test reports,
scan output, or policy files — in the Evidence Vault for later retrieval. Provide multiple paths
as a comma-separated list. A single file is uploaded as it is; a directory, or several paths, are
packaged into one tar archive first.

The upload can be up to 100 MB by default. The limit is per organization; contact Kosli support
to raise it. The CLI sends the file to the Evidence Vault over the same Kosli hostname it uses
for everything else, so no further network access is needed.

```shell
kosli attest generic \
    --name security-scan \
    --flow backend-ci \
    --trail $(git rev-parse HEAD) \
    --attachments scan-report.html,scan-config.yml
```

Use **`--attestation-data`** on `kosli attest custom` to provide the data that the custom
attestation type's jq expression evaluates. This is what determines the compliance status of the
attestation. See the [Custom](#custom) attestation type below for details.

The file can be JSON or YAML. The CLI picks the format from the file extension: it converts a
`.yaml` or `.yml` file to JSON before sending it, and reads any other file as JSON. YAML reads an
unquoted number with a leading zero as octal (`0644` becomes `420`) and drops trailing zeros from
decimals (`1.10` becomes `1.1`), so quote version-like values and codes (`"1.10"`, `"0123"`)
to keep them as written. A YAML file with several documents needs `--attestation-data-as-list`,
which sends the documents as a JSON list. See
[`kosli attest custom`](/client_reference/kosli_attest_custom) for the full conversion rules.

The `--attestation-data` JSON payload sent to Kosli is limited to 1 MB, measured after any YAML
conversion; larger payloads fail with a 400 error. For larger reports, distill the data you need into a summary and attach the full document
separately — see [Attesting large documents](/tutorials/attest_large_documents).

```shell
kosli attest custom \
    --type coverage-metrics \
    --name unit-tests \
    --flow backend-ci \
    --trail $(git rev-parse HEAD) \
    --attestation-data coverage-results.json
```

<Tip>
These flags can be combined. For example, you can use `--attestation-data` for compliance evaluation,
`--user-data` to store extra metadata, and `--attachments` to archive the full report — all on the
same attestation.
</Tip>

### Annotating attestations

Use **`--annotate`** to attach lightweight `key=value` pairs to an attestation. Annotations are
intended for short, human-readable context (links, ticket IDs, build numbers, environment names,
etc.) that should appear directly on the attestation in the Kosli UI. For larger structured
metadata, prefer `--user-data`.

```shell
kosli attest generic \
    --name security-scan \
    --flow backend-ci \
    --trail $(git rev-parse HEAD) \
    --annotate scan_tool=trivy \
    --annotate report_url=https://ci.example.com/runs/42
```

Keys may only contain `[A-Za-z0-9_]` (letters, digits, and underscores). You can pass `--annotate`
multiple times to add several annotations to the same attestation.

<Note>
**How annotations appear in the Kosli UI**

Annotation **keys** are automatically humanized for display: underscores become spaces and the
first letter is capitalized. For example, the key `something_key` is rendered as `Something key`.

Annotation **values** are displayed as-is, except that values that are valid URLs are
automatically rendered as clickable links.

Choose your annotation keys with this transformation in mind — e.g. use `report_url`
(displayed as `Report url`) rather than mixed-case or camelCase keys.
</Note>

## Attestation types

Currently, we support the following types of evidence:

<AccordionGroup>
  <Accordion title="Pull requests" icon="code-pull-request">

    If you use GitHub, Bitbucket, Gitlab or Azure DevOps you can use Kosli to verify if a given git commit comes from a pull/merge request.

    <Warning>
    Currently, the status of the PR does NOT impact the compliance status of the attestation.
    </Warning>

    If there is no pull request for the commit, the attestation will be reported as `non-compliant`. You can choose to short-circuit execution in case pull request is missing by using the `--assert` flag.

    See the CLI reference for the following commands for more details and examples:

    - [attest Github PR ](/client_reference/kosli_attest_pullrequest_github/)
    - [attest Bitbucket PR ](/client_reference/kosli_attest_pullrequest_bitbucket/)
    - [attest Gitlab PR ](/client_reference/kosli_attest_pullrequest_gitlab/)
    - [attest Azure Devops PR ](/client_reference/kosli_attest_pullrequest_azure/)
  </Accordion>
  <Accordion title="JUnit test results" icon="file-check">

    If you produce your test results in JUnit format, you can attest the test results to Kosli. Kosli will analyze the JUnit results and determine the compliance status based on whether any tests have failed and/or errored or not.

    See [attest JUnit results to an artifact or a trail](/client_reference/kosli_attest_junit/) for usage details and examples.
  </Accordion>
  <Accordion title="Snyk security scans" icon="barcode-read">

    You can report results of a Snyk security scan to Kosli and it will analyze the Snyk scan results and determine the compliance status based on whether vulnerabilities were found or not.

    See [attest Snyk results to an artifact or a trail](/client_reference/kosli_attest_snyk/) for usage details and examples.
  </Accordion>
  <Accordion title="SBOM" icon="list-tree">

    You can attest a software bill of materials in CycloneDX (JSON or XML) or SPDX (JSON or
    tag-value) format. Kosli reads the format, the creation time, the tools that produced it,
    the subject it describes and how many packages it lists, and records those alongside the
    file itself in the [Evidence Vault](#evidence-vault).

    The file is uploaded as supplied, so the checksum Kosli records is the checksum of your
    file and you can verify it by hand. Kosli sets the `sbom_format` and `sbom_sha256`
    annotations for you; you do not pass them with `--annotate`.

    A plain SBOM file is not checked against the artifact. It is recorded as reported, so the
    attestation says what the SBOM claims, not whether the claim is true.

    The SBOM can also arrive inside a signed in-toto attestation, as a Sigstore bundle or a DSSE
    envelope. Kosli then uploads and checksums the bundle or envelope, and reads the SPDX or
    CycloneDX document from inside it. When the artifact's fingerprint is known, calculated or
    given with `--fingerprint`, the attestation must list that artifact as its subject. Attested
    to a trail alone, or bound by template name and commit, it has no fingerprint, so the subject
    is not checked. To verify who signed it, pass `--certificate-identity`
    (or `--certificate-identity-regexp`) with `--certificate-oidc-issuer`, or `--key`. Without
    those flags the signature is not checked, and the record is annotated with `verified` set to
    false. To pick an SBOM or SLSA provenance from a file that holds several attestations, use
    [`kosli attest in-toto`](/client_reference/kosli_attest_in-toto/) (beta).

    **What you get depends on the tool, not just the format.** Kosli records what the document
    declares, and tools fill the same fields differently. Three differences catch people out.

    *The subject's digest is often absent from CycloneDX.* Kosli fills `subject.sha256` from
    the subject's SHA-256 checksum. Each format spells that differently: `hashes` in
    CycloneDX, and `checksums` in SPDX, written `PackageChecksum` in the tag-value form. Syft's
    SPDX output fills it. Snyk's and Syft's CycloneDX output does not: both leave `hashes`
    empty and put the digest in `version`, where it reads as a version string rather than a
    checksum. Kosli does not infer a checksum from a version, so `subject.sha256` is empty for
    those two, and the digest they wrote is in `subject.version`. That is the tool's choice
    rather than a limit of CycloneDX, so check what yours writes instead of assuming either
    way.

    *A digest that is present is not automatically the artifact's.* The subject identifies what
    the generator scanned. Point one at a tag and it records whatever that tag resolved to on
    that machine. For a multi-architecture image that is a single architecture, and it can be a
    local image id rather than a registry digest. Kosli does not check a plain SBOM's subject
    against the artifact, so a digest that is present can still belong to something else. Compare the two
    only where your pipeline pointed the generator at the exact artifact it attests. Otherwise
    check it in the pipeline, where the build can fail, rather than in a policy.

    *Package counts are not comparable between formats.* `package_count` counts what each
    format calls a package. A CycloneDX component with `type: file` is skipped, while the SPDX
    package describing that same file is counted. Syft reports one package for
    `kosli_Linux_arm64.rpm` in CycloneDX and two for the same file in SPDX.

    Only [Rego](/policy-reference/rego_policy#input-data) can read these fields. Environment
    policy expressions get the artifact's name and fingerprint, nothing from inside an
    attestation. Evaluation copies an attestation's own fields onto its status entry, so the
    summary sits under `attestation_data`:

    ```rego
    package policy

    import rego.v1

    sbom_attestation_name := data.params.sbom_attestation_name

    default allow := false

    sbom_lists_packages(artifact) if {
        sbom := artifact.attestations_statuses[sbom_attestation_name]
        sbom.attestation_data.document.package_count > 0
    }

    allow if {
        every artifact in input.trail.compliance_status.artifacts_statuses {
            sbom_lists_packages(artifact)
        }
    }
    ```

    Pass the attestation name in [`--params`](/policy-reference/rego_policy#params). Without it
    the alias is undefined and no rule using it runs. A trail-scoped SBOM sits at
    `input.trail.compliance_status.attestations_statuses[sbom_attestation_name].attestation_data.document`.

    See [attest an SBOM to an artifact or a trail](/client_reference/kosli_attest_sbom/) for usage details and examples.
  </Accordion>
  <Accordion title="Jira issues" icon="clipboard-list-check">

    You can use the Jira attestation to verify that a git commit or branch contains a reference to a Jira issue and that an issue with the same reference does exist in Jira.

    If Jira reference is found in a commit message, that reference will be reported as evidence. If the reference is not found in the commit message, Kosli CLI will check if it's a part of a branch name.

    Kosli CLI will also verify and report if the detected issue reference is found and accessible on Jira (reported as compliant) or not (reported as non-compliant).

    See [attest Jira issue to an artifact or a trail](/client_reference/kosli_attest_jira/) for usage details and examples.

  </Accordion>
  <Accordion title="SonarQube scan results" icon="bug">

    You can report the results of a SonarQube Server or SonarQube Cloud scan to Kosli. Kosli will use the status of the scan's Quality Gate (passing or failing) to determine the compliance status.

    These scan results can be attested in two ways:
    - Using Kosli's [webhook integration](/integrations/sonar) with Sonar
    - Using [Kosli's CLI](/client_reference/kosli_attest_sonar)
  </Accordion>
  <Accordion title="Custom" icon="puzzle-piece">

    The above attestations are all "fully typed" - each one knows how to interpret its own particular kind of input.
    For example, `kosli attest snyk` interprets the sarif file produced by a snyk container scan to determine the `true/false` value.
    If you're using a tool that does not yet have a corresponding kosli attest command we recommend creating your own custom attestation type.

    A custom attestation type specifies one or more arbitrary evaluation rules.
    These rules can have an optional schema specifying the types of the names used in the rules, whether they are required, whether they have defaults, etc.
    When a custom attestation is made using this type its rules are applied to the provided custom attestation data to determine its `true/false` compliance status.

    For example, suppose you wish to attest coverage metrics captured as part of a unit-test run.
    The coverage metrics are being saved in a file called `unit-test-coverage.json` as follows:
    ```json
    {
      "code": {
        "lines": {
          "missed": 32,
          "total": 1209
        }
      },
      ...
    }
    ```
    You could create a custom attestation type called `coverage-metrics` using a [jq expression](https://jqlang.org/manual/) rule defining a minimum line coverage of 95%:

    ```bash
    kosli create attestation-type coverage-metrics \
      --jq=".code.lines.missed / .code.lines.total * 100 <= 5"
    ```

    You could then make your custom attestation with the json file:
    ```bash
    kosli attest custom \
      --type=coverage-metrics \
      --attestation-data=unit-test-coverage.json \
      ...
    ```

    For this attestation, Kosli would:
    - Evaluate the rule `.code.lines.missed / .code.lines.total * 100 <= 5`
    - Using the values from the file `unit-test-coverage.json`
      - `.code.lines.missed` is `32`
      - `.code.lines.total` is `1209`
    - So `32 / 1209 * 100 <= 5` evaluates to `2.64 <= 5` which is `true`


    A custom attestation type can also define a **summary**, so that attestations of the type show
    named values from their data instead of only raw JSON. See
    [Summarizing custom attestations](#summarizing-custom-attestations) below.

    See:
    * [create custom attestation type](/client_reference/kosli_create_attestation-type) and
    * [report custom attestation to an artifact or a trail](/client_reference/kosli_attest_custom/) for usage details and examples.
  </Accordion>
  <Accordion title="Generic" icon="certificate">

    <Warning>
    Generic attestations are an earlier, much less sophisticated version of custom attestations.
    We recommend using custom attestations instead of generic attestations.
    </Warning>

    See [report generic attestation to an artifact or a trail](/client_reference/kosli_attest_generic/) for usage details and examples.
  </Accordion>
</AccordionGroup>

## Summarizing custom attestations

By default, the attestation detail page in Kosli shows a custom attestation type's evaluation rules
as a pass/fail checklist, plus the raw attestation data. Add a **summary** to the type to pull named
values out of the attestation data and display them as labeled rows instead — the way the built-in
Sonar, Snyk and JUnit attestations do.

A summary is an ordered list of `name`/`expression` pairs, where each expression is a
[jq expression](https://jqlang.org/manual/) evaluated against the attestation data. Add one entry
per `--summary` flag:

```bash
kosli create attestation-type coverage-metrics \
  --jq=".code.lines.missed / .code.lines.total * 100 <= 5" \
  --summary="Lines missed=.code.lines.missed" \
  --summary="Lines total=.code.lines.total"
```

Attestations of the `coverage-metrics` type then show `Lines missed` and `Lines total`, in that
order, with the values taken from each attestation's own data. Re-running
`kosli create attestation-type` for a name that already exists updates that type rather than
creating a second one — see the note on versioning below.

Each `--summary` value is split on its first `=` only, so `==` inside a jq expression is safe. Use
[`--summary-json`](/client_reference/kosli_create_attestation-type) instead if the list is easier to
express as JSON, or the
[`summary` attribute](/terraform-reference/resources/custom_attestation_type) if you manage your
types with Terraform:

```json
[
  { "name": "Lines missed", "expression": ".code.lines.missed" },
  { "name": "Lines total", "expression": ".code.lines.total" }
]
```

Worth knowing:

- The summary is part of the **versioned** type definition. Changing it creates a new version of the
  type, just like changing the schema or the evaluation rules. Each attestation is displayed using
  the version of the type it was reported against, so editing a summary does not change how existing
  attestations render.
- Expressions are evaluated when the attestation is **displayed**, against the stored attestation
  data. A summary never affects the compliance status of an attestation.
- Invalid jq is rejected when the type is created, so authoring mistakes surface immediately rather
  than as a broken detail page later.
- An expression that returns `null`, or that fails against a particular attestation's data, renders
  as `N/A`. The rest of the summary still renders.
- A value renders as a clickable link only when it is a string beginning with `http://` or
  `https://`. Everything else — including URLs with another scheme — renders as text. This is
  stricter than the rule for [annotation values](#annotating-attestations).
- If the attestation data is a top-level array, Kosli renders one summary group per element,
  numbering them (`Summary 1:`, `Summary 2:`, and so on) when there is more than one. Write the
  expressions against a single element (`.code.lines.missed`) — each element is evaluated
  separately.
