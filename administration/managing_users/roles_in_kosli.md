---
title: Roles in Kosli
description: Understand the roles in Kosli and their permissions to manage access for users and service accounts within your organization.
icon: "user-shield"
---
Kosli uses a single role model that applies to both **users** and **[service accounts](/administration/authentication/service_accounts)**. Understanding these roles is essential for assigning the appropriate level of access to your team members and to the automated systems that talk to Kosli on their behalf.

<Note>
Roles apply to service accounts the same way they apply to users. Wherever this page mentions a "user", read it as "user or service account" unless explicitly stated otherwise. The only role-related capability that is user-only is being invited to or removed from the organization.
</Note>

## Overview

| Role | Description | Best for |
|------|-------------|----------|
| **Admin** | Full control over the organization | Organization owners, security leads, platform engineering leads |
| **Member** | Can create and modify resources | Developers, platform engineers, CI/CD systems |
| **Snapshotter** | Can report snapshots, create and tag environments, and create service accounts in the web UI | Environment and operations teams |
| **Reader** | Read-only access to view data | Auditors, compliance officers, stakeholders, reporting systems |

## Permissions Matrix

| Capability | Admin | Member | Snapshotter | Reader |
|------------|:-----:|:------:|:-----------:|:------:|
| **User Management** | | | |
| Invite and remove users | ✅ | ❌ | ❌ | ❌ |
| Change user roles | ✅ | ❌ | ❌ | ❌ |
| **Organization Settings** | | | |
| Modify organization settings | ✅ | ❌ | ❌ | ❌ |
| Configure integrations (LaunchDarkly, Sonar) | ✅ | ✅ | ❌ | ❌ |
| Manage spaces | ✅ | ❌ | ❌ | ❌ |
| View spaces | ✅ | ✅ | ❌ | ❌ |
| **Service Accounts** | | | |
| Create service accounts | ✅ | ✅ | ✅† | ❌ |
| Update/delete service accounts | ✅ | Own only\* | Own only\*† | ❌ |
| Manage service account API keys | ✅ | Own only\* | Own only\*† | ❌ |
| **Resource Management** | | | |
| Create flows | ✅ | ✅ | ❌ | ❌ |
| Update flow settings and rename | ✅ | ✅ | ❌ | ❌ |
| Archive flows | ✅ | ❌ | ❌ | ❌ |
| Begin trails | ✅ | ✅ | ❌ | ❌ |
| Create environments | ✅ | ✅ | ✅‡ | ❌ |
| Update environments (description, rename, attach/detach policies) | ✅ | ✅ | ❌ | ❌ |
| Archive environments | ✅ | ❌ | ❌ | ❌ |
| Create/update environment policies | ✅ | ✅ | ❌ | ❌ |
| Create attestation types | ✅ | ✅ | ❌ | ❌ |
| Update attestation types | ✅ | ✅ | ❌ | ❌ |
| Archive attestation types | ✅ | Own only\* | ❌ | ❌ |
| Manage repos | ✅ | ✅ | ❌ | ❌ |
| Tag environments | ✅ | ✅ | ✅ | ❌ |
| Tag flows, repos, and controls | ✅ | ✅ | ❌ | ❌ |
| Add to and revoke from the allowlist | ✅ | ✅ | ❌ | ❌ |
| **Attestations & Snapshots** | | | |
| Report attestations | ✅ | ✅ | ❌ | ❌ |
| [Override attestation compliance](/tutorials/override_attestation_compliance) | ✅ | ✅ | ❌ | ❌ |
| Report artifacts | ✅ | ✅ | ❌ | ❌ |
| Report environment snapshots | ✅ | ✅ | ✅ | ❌ |
| **Actions** | | | |
| Create, update, and delete actions | ✅ | ✅ | ❌ | ❌ |
| View actions | ✅ | ✅ | ✅ | ✅ |
| **Controls** | | | |
| Create, update, archive, and unarchive controls | ✅ | ❌ | ❌ | ❌ |
| Publish Rego policies (create a policy or a new version of one) | ✅ | ❌ | ❌ | ❌ |
| Archive and unarchive Rego policies | ✅ | ❌ | ❌ | ❌ |
| View Rego policies, their versions, files, and audit log | ✅ | ✅ | ✅ | ✅ |
| Evaluate trails against a Rego policy | ✅ | ✅ | ❌ | ❌ |
| View evaluations | ✅ | ✅ | ✅ | ✅ |
| **Data Access** | | | |
| View trails and artifacts | ✅ | ✅ | ✅ | ✅ |
| View attestations | ✅ | ✅ | ✅ | ✅ |
| View snapshots | ✅ | ✅ | ✅ | ✅ |
| Query and search data | ✅ | ✅ | ✅ | ✅ |
| Export and generate reports | ✅ | ✅ | ✅ | ✅ |
| View flow/policy configurations | ✅ | ✅ | ✅ | ✅ |

\* Admins can act on any service account or attestation type. Other roles can act only on the ones they created themselves. For a service account, that holds only while its role is no higher than their own, so they lose access to it if an admin raises its role above theirs.

† Snapshotters can create and manage service accounts in the web UI only. The API allows a snapshotter no writes beyond reporting environment snapshots, creating environments and tagging them.

‡ Creating an environment that already exists succeeds as long as the request would not change it, so CI pipelines that create the same environment at the same time don't fail. A request that would change an existing environment needs the Member or Admin role.

---

## Role details

The following sections provide more details about each Kosli user role, including their permissions and when to assign them.

  <Accordion title="Admin" icon="shield-check">

  Administrators have full control over the organization and its resources.

  ### Permissions

  Admins can perform all actions in Kosli, including:

  - **User Management**: Invite, remove, and change roles of organization members (Admin only)
  - **Organization Settings**: Modify organization-wide settings and configurations (Admin only)
  - **Service Accounts**: Create and manage service accounts and their API keys
  - **Integrations**: Configure integrations with external systems (LaunchDarkly, Sonar)
  - **Resource Management**: Create, update, and archive flows, environments, and attestation types, and create and update environment policies
  - **Controls**: Create, update, archive, and unarchive controls (Admin only)
  - **Rego policies**: Publish, archive, and unarchive Rego policies (Admin only)
  - **Attestations & Snapshots**: Report attestations and environment snapshots
  - **Actions**: Create, update, and delete actions for automated workflows and notifications
  - **Data Access**: View all trails, artifacts, attestations, and snapshots

  ### When to assign

  Assign the Admin role to:
  - Organization owners or senior leaders responsible for overall Kosli implementation
  - Security engineers who need to manage user access and compliance processes
  - Platform engineering leads who need to configure integrations and manage organization settings

  <Warning>
  Limit the number of Admins to maintain security and control over your organization. Most users should be Members or Readers.
  </Warning>

  </Accordion>
  <Accordion title="Member" icon="user-check">

  Members can create and modify resources, manage the service accounts they create, and configure integrations, but cannot manage users or organization-wide settings.

  ### Permissions

  Members can:

  - **Service Accounts**: Create service accounts, and manage the ones they created and those accounts' API keys
  - **Integrations**: Configure integrations with external systems (LaunchDarkly, Sonar)
  - **Resource Management**: Create and update flows, environments, environment policies, and attestation types
  - **Attestations & Snapshots**: Report attestations and environment snapshots
  - **Actions**: Create, update, and delete actions for automated workflows and notifications
  - **Data Access**: View all trails, artifacts, attestations, and snapshots

  Members cannot:
  - Manage users or change user roles
  - Modify organization-wide settings
  - Archive flows or environments
  - Archive attestation types they did not create
  - Manage service accounts they did not create
  - Create, update, archive, or unarchive controls
  - Publish, archive, or unarchive Rego policies
  - Manage spaces

  ### When to assign

  Assign the Member role to:
  - Platform engineers who need to implement Kosli across teams and manage service accounts
  - Application developers who need to report attestations and manage flows
  - Team leads who need to configure integrations and create service accounts for their teams
  - CI/CD systems that need to report attestations and snapshots (via service accounts)

 </Accordion>
  <Accordion title="Snapshotter" icon="camera">


  Snapshotters can create and tag environments, report environment snapshots, and create service accounts in the web UI, but cannot modify other resources, manage users, configure integrations, or change organization-wide settings.

  ### Permissions

  Snapshotters can:

  - **Service Accounts**: In the web UI only, create service accounts and manage the ones they created and those accounts' API keys. The API does not allow a snapshotter to do this.
  - **Environments**: Create new environments (needed so CLI flows like `--auto-environment` work with a snapshotter token). Creating an environment that already exists succeeds as long as the request would not change it.
  - **Tags**: Set and remove tags on environments (`kosli tag environment`).
  - **Snapshots**: Report environment snapshots.
  - **View Data**: Access trails, artifacts, attestations, and snapshots.
  - **Query Information**: Search and filter data across flows and environments.
  - **Generate Reports**: Export and analyze compliance data.
  - **View Configurations**: See flow definitions, policies, attestation types, and actions (but cannot modify them).

  Snapshotters cannot:
  - Change an existing environment other than its tags, whether through the update endpoints or by re-creating it with different settings.
  - Archive environments.
  - Create, update, or delete flows, policies, attestation types, or other resources.
  - Report attestations.
  - Create or manage actions.
  - Configure integrations.
  - Invite users or change settings.

  ### When to assign

  Assign the Snapshotter role to:
  - Environment teams who need to manage runtime environments and report snapshots
  - Systems that only need to report environment state without modifying build pipelines

  ---

  </Accordion>
  <Accordion title="Reader" icon="eye">

  Readers have read-only access to view data in Kosli without the ability to create or modify resources.

  ### Permissions

  Readers can:

  - **View Data**: Access trails, artifacts, attestations, and snapshots
  - **Query Information**: Search and filter data across flows and environments
  - **Generate Reports**: Export and analyze compliance data
  - **View Configurations**: See flow definitions, policies, attestation types, and actions (but cannot modify them)

  Readers cannot:
  - Create, update, or delete any resources
  - Report attestations or snapshots
  - Create or manage actions
  - Create or manage service accounts
  - Configure integrations
  - Invite users or change settings

  ### When to assign

  Assign the Reader role to:
  - Auditors who need visibility into compliance data
  - Compliance officers reviewing attestation and deployment history
  - Stakeholders and executives who want to monitor software delivery
  - Reporting and monitoring systems that query Kosli data for dashboards
  </Accordion>


## Assigning roles

<Note>
This procedure does not apply to users provisioned through [automated user provisioning](/administration/managing_users/automated_user_provisioning) - their roles, and their membership of the organization, cannot be changed in Kosli. Manage those through your identity provider groups instead.
</Note>

To assign or change a user's role:

1. Log in to Kosli as an Admin
2. Select your organization from the organization switcher at the top of the sidebar
3. Click **Settings** at the bottom of the sidebar, then **User Management**
4. Find the user you want to modify
5. Select their new role from the dropdown menu

<Note>
Role changes take effect immediately. Users will see their updated permissions the next time they interact with Kosli.
</Note>

---

## Best practices

### Follow the principle of least privilege

Assign users the minimum role required to perform their job functions. Start with Reader access and increase permissions as needed.

### Use service accounts for automation

For CI/CD pipelines and automated systems, create service accounts with the Member role rather than using personal API keys. This provides better auditability and security.

### Regular access reviews

Periodically review user roles and remove access for team members who no longer need it. This is especially important when people change roles or leave the organization. To see who changed membership or roles, and when, use the [Audit Log](/administration/managing_users/membership_audit_log).

### Separate concerns

- **Admins**: Focus on governance, security, and organization-wide configuration
- **Members**: Handle day-to-day operations and resource management
- **Snapshotters**: Manage environments and policies without affecting build flows
- **Readers**: Provide visibility without risk of accidental changes

---

## See also

- [Mapping users to roles](/administration/managing_users/mapping_users_to_roles) — recommended Kosli roles for common organizational roles.
- [Service accounts](/administration/authentication/service_accounts) — assigning roles to machine users.
- [Review membership changes](/administration/managing_users/membership_audit_log): who was added, removed, or given a different role, and who made each change.
