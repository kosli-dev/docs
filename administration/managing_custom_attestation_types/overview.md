---
title: Managing custom attestation types
description: Learn how to manage Kosli custom attestation types via Terraform, including creating and importing types with JSON Schema, jq evaluation rules, and summaries.
---

The preferred way to manage custom attestation types is via the <Tooltip tip="An official HashiCorp-registered Terraform provider that lets you manage Kosli resources (environments, flows, policies, etc.) as infrastructure as code." cta="View on Terraform Registry" href="https://registry.terraform.io/providers/kosli-dev/kosli/latest/docs/">Kosli Terraform provider</Tooltip>, so your Kosli configuration is version-controlled alongside your infrastructure. You can also manage custom attestation types through the Kosli CLI.

<Info>
This page covers managing custom attestation types via Terraform. For an introduction to custom attestation types and creating them via the CLI, see [Getting started: Attestations](/getting_started/attestations).
</Info>

Custom attestation types define how Kosli validates evidence from tools that don't have a built-in Kosli attestation command. Each type can include:

- A **JSON Schema** (optional) that defines the expected structure of attestation data
- **jq rules** (optional) that evaluate the data to determine compliance
- A **summary** (optional) — ordered, labeled jq expressions that Kosli renders as rows on the attestation detail page

At least one of the schema or the jq rules must be provided. The summary is independent of both:
it only affects how attestations of the type are displayed, never whether they are compliant. See
[Summarizing custom attestations](/getting_started/attestations#summarizing-custom-attestations) for
how summaries render.

## Create a custom attestation type

### With schema and jq rules

```hcl
resource "kosli_custom_attestation_type" "security_scan" {
  name        = "security-scan"
  description = "Validates security scan results"

  schema = jsonencode({
    type = "object"
    properties = {
      critical_vulnerabilities = { type = "integer" }
      high_vulnerabilities     = { type = "integer" }
      scan_date                = { type = "string" }
    }
    required = ["critical_vulnerabilities", "high_vulnerabilities", "scan_date"]
  })

  jq_rules = [
    ".critical_vulnerabilities == 0",
    ".high_vulnerabilities < 5"
  ]
}
```

### With jq rules only

```hcl
resource "kosli_custom_attestation_type" "code_coverage" {
  name        = "code-coverage"
  description = "Requires at least 80% line coverage"

  jq_rules = [".line_coverage >= 80"]
}
```

### With schema only

```hcl
resource "kosli_custom_attestation_type" "deployment_record" {
  name        = "deployment-record"
  description = "Validates deployment record structure"

  schema = jsonencode({
    type = "object"
    properties = {
      deployed_by = { type = "string" }
      deployed_at = { type = "string" }
      environment = { type = "string" }
    }
    required = ["deployed_by", "deployed_at", "environment"]
  })
}
```

### Schema references

Kosli never fetches the URL a `$ref` names. A `$ref` in a custom attestation type's schema must point to a location inside the same schema, for example `#/$defs/name`. To reuse definitions from another schema, copy them into your schema under `$defs` and point the `$ref` there.

Kosli refuses to create a type, or a new version of a type, whose schema has any other `$ref`. The error names the reference. A type created earlier with such a `$ref` still exists, but Kosli refuses attestations reported against it.

#### Exception for CycloneDX

Custom attestation types built on the official CycloneDX BOM schema, such as `http://cyclonedx.org/schema/bom-1.7.schema.json`, were the way to record an SBOM before `kosli attest sbom` existed. So that these types keep working, Kosli holds its own copy of the three files that schema refers to, and a `$ref` to one of them resolves:

- `http://cyclonedx.org/schema/spdx.schema.json`
- `http://cyclonedx.org/schema/jsf-0.82.schema.json`
- `http://cyclonedx.org/schema/cryptography-defs.schema.json`

<Tip>
To record an SBOM, use [`kosli attest sbom`](/client_reference/kosli_attest_sbom) instead of a custom attestation type. It reads CycloneDX and SPDX directly, needs no schema, and keeps working when CycloneDX publishes a new version.
</Tip>

### Adding a summary

`summary` takes a JSON array of `{name, expression}` objects. Each expression is a jq expression
evaluated against the attestation data when the attestation is displayed, and the entries render in
the order given. A string value beginning with `http://` or `https://` renders as a clickable link.

```hcl
resource "kosli_custom_attestation_type" "vulnerability_scan" {
  name        = "vulnerability-scan"
  description = "Validates vulnerability scan results"

  jq_rules = [".critical_vulnerabilities == 0"]

  summary = jsonencode([
    { name = "Critical", expression = ".critical_vulnerabilities" },
    { name = "High", expression = ".high_vulnerabilities" },
    { name = "Scanner", expression = ".scanner_version" },
    { name = "Report", expression = ".report_url" },
  ])
}
```

Use `file()` instead of `jsonencode()` to keep the summary in a standalone JSON file, so the same
definition can be shared with other tooling:

```hcl
summary = file("${path.module}/summaries/vulnerability-scan.json")
```

<Note>
The summary is part of the versioned type definition, so changing it creates a new version of the
attestation type — exactly like changing the schema or the jq rules. Removing `summary` from a type
that had one clears the summary on the new version, so attestations reported against it fall back to
showing the jq evaluation results as a pass/fail checklist. Attestations reported against an earlier
version keep the summary that version defined.
</Note>

## Import an existing custom attestation type

If you have custom attestation types created via the CLI, you can bring them under Terraform management by importing them into your <Tooltip tip="The Terraform state file tracks the mapping between your configuration and real-world resources. Importing adds an existing resource to this state without recreating it.">Terraform state</Tooltip>.

1. Find the attestation type name in the Kosli UI or run:

```shell
kosli list attestation-types
```

2. Add a matching `kosli_custom_attestation_type` resource block to your configuration.

3. Run the import:

```shell
terraform import kosli_custom_attestation_type.security_scan security-scan
```

4. Verify with `terraform plan` — no changes should be planned if the import succeeded.

## Reference

- [`kosli_custom_attestation_type` resource](/terraform-reference/resources/custom_attestation_type)
- [`kosli_custom_attestation_type` data source](/terraform-reference/data-sources/custom_attestation_type)
- [Kosli Terraform provider on the Terraform Registry](https://registry.terraform.io/providers/kosli-dev/kosli/latest)
