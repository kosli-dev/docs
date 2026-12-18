---
title: OIDC trust rules
description: Let CI/CD pipelines authenticate to Kosli as a service account with short-lived OIDC tokens instead of stored API keys.
icon: "handshake"
tag: "BETA"
---

An **OIDC trust rule** lets a CI/CD pipeline act as a
[service account](/administration/authentication/service_accounts) without an API key. The job
presents the OIDC identity token that its CI system signs for it, Kosli checks that token against
the trust rules on the service account, and gives back an access token that lasts minutes. There
is no Kosli secret to store, copy, or rotate.

<Warning>
OIDC trust rules are in beta. To try them, email [support@kosli.com](mailto:support@kosli.com) and
we'll enable them for your organization.
</Warning>

Use a trust rule for any pipeline whose CI system issues OIDC identity tokens. This page covers
GitHub Actions in full, and what [any other CI system](#use-another-ci-system) needs. API keys are
not being withdrawn: see [When to use an API key instead](#when-to-use-an-api-key-instead).

## How it works

1. The job asks its CI system for an identity token: a JWT, signed by the CI system, whose claims
   say which repository, branch, or environment the job runs for.
2. The job sends the identity token to Kosli, naming the organization and the service account it
   wants to act as.
3. Kosli checks the token's signature against the keys its issuer publishes, then looks for a
   trust rule on that service account that the token satisfies.
4. Kosli returns an access token. The job uses it as `KOSLI_API_TOKEN`, with the service account's
   role, until it expires.

In GitHub Actions, the
[`kosli-dev/configure-kosli-credentials`](https://github.com/kosli-dev/configure-kosli-credentials)
action does steps 1, 2, and 4 for you.

## What a trust rule holds

A trust rule belongs to one service account, and a service account can have several.

| Field | Meaning |
|---|---|
| Issuer | Who signs the identity tokens the rule trusts: the token's `iss` claim. An `https://` URL, compared exactly as written. For GitHub Actions it is `https://token.actions.githubusercontent.com`. |
| Claims | The claims a token must carry, as name and value pairs. One of them must be `sub`, the claim that says who the caller is. A rule holds at most 20 claims. |
| Longest token | Optional. The longest access token the rule may yield, from 60 to 3600 seconds. Without it, a token lasts 300 seconds. |

A token satisfies a rule when all of these are true:

- Its issuer is the rule's issuer.
- It carries **every** claim the rule names. Claims the rule does not name are ignored.
- Each of those claims has exactly the value the rule gives. A value that ends in `*` is the
  exception: any value that starts with the text before the `*` matches it.

Only a `*` at the end of a value is a wildcard. A `*` anywhere else is matched as itself, and there
is no `?`. The `sub` of a rule cannot be `*` alone.

A job is given a token when it satisfies any one rule on the service account. A rule cannot be
edited: [duplicate it](#in-the-kosli-app), change the copy, and delete the original.

## Set up GitHub Actions

You need to be an admin of the Kosli organization.

<Steps>
  <Step title="Create a service account">
    Follow [Create a service account](/administration/authentication/service_accounts#create-a-service-account),
    or reuse one. Give it the least-privileged
    [role](/administration/authentication/service_accounts#assign-a-role) that fits the pipeline.
  </Step>
  <Step title="Add a trust rule">
    In **Settings → Service accounts**, open the service account's menu and choose
    **Add trust rule**. Fill in:

    | Field | What to enter |
    |---|---|
    | Issuer | `https://token.actions.githubusercontent.com` |
    | Claims | `sub`, with the `sub` of the jobs to admit. See [Write the `sub` claim](#write-the-sub-claim). Then click **Add another claim** if you need more rows, and add `repository_owner_id` or `repository_id` with its number. See [Name an id that is never reused](#name-an-id-that-is-never-reused). |
    | Longest token, in seconds | Leave blank for five-minute tokens, or see [How long a token lasts](#how-long-a-token-lasts). |

    For example, to admit jobs on the `main` branch of `my-org/my-repo`:

    ```text
    sub                 = repo:my-org/my-repo:ref:refs/heads/main
    repository_owner_id = 12345678
    ```

    Click **Add trust rule**. The rule is listed under the service account, above its API keys.
  </Step>
  <Step title="Use the action in your workflow">
    Give the job `id-token: write`, and run the action just before the steps that call Kosli:

    ```yaml
    jobs:
      report:
        runs-on: ubuntu-latest
        permissions:
          id-token: write # lets the job ask GitHub for its identity token
          contents: read
        steps:
          - uses: actions/checkout@v7

          - uses: kosli-dev/setup-cli-action@v5

          - uses: kosli-dev/configure-kosli-credentials@ac98db7276f728abb270d9a2205015d8900fe929 # v0.1.0
            with:
              org: my-org
              service-account: ci-github-actions

          # KOSLI_API_TOKEN, KOSLI_HOST and KOSLI_ORG are now in the environment.
          - run: kosli list environments
    ```

    Naming any permission turns the unnamed ones off, so keep the ones the job already uses, such
    as `contents: read` for a checkout. The Kosli CLI needs no change: it reads `KOSLI_API_TOKEN`
    as it does an API key.

    If the workflow already maps a stored key, with
    `KOSLI_API_TOKEN: ${{ secrets.KOSLI_API_TOKEN }}` in an `env:` block, remove that mapping. A
    value set there can hide the one the action exports, and the job would go on using the API
    key. The same goes for `KOSLI_HOST` and `KOSLI_ORG`.
  </Step>
  <Step title="Remove the stored API key">
    Once the job passes without the mapping, delete the `KOSLI_API_TOKEN` secret from the
    repository or the GitHub organization, and revoke the API key with
    [`kosli delete api-key`](/client_reference/kosli_delete_api-key) when nothing else uses it.
  </Step>
</Steps>

The action's inputs:

| Input | Required | Default | Meaning |
|---|---|---|---|
| `org` | Yes | | The Kosli organization. |
| `service-account` | Yes | | The service account to act as. |
| `host` | No | `https://app.kosli.com` | The Kosli instance. Use `https://app.us.kosli.com` for the US instance. A comma-separated list gets one token per host, matched by position, which the CLI accepts in `KOSLI_HOST` and `KOSLI_API_TOKEN`. Each instance needs the service account and a trust rule. |
| `duration-seconds` | No | | How long the access token should last. See [How long a token lasts](#how-long-a-token-lasts). |

See the [action's README](https://github.com/kosli-dev/configure-kosli-credentials#readme) for its
outputs, retries, and security notes.

## Write the `sub` claim

Every trust rule names `sub`, and most of the work of writing a rule is getting `sub` right.

### What GitHub puts in `sub`

GitHub decides the `sub` of a job's identity token from what the job runs for:

| The job runs for | `sub` |
|---|---|
| A push to a branch | `repo:<owner>/<repo>:ref:refs/heads/<branch>` |
| A push of a tag | `repo:<owner>/<repo>:ref:refs/tags/<tag>` |
| A pull request | `repo:<owner>/<repo>:pull_request` |
| A job that names a deployment environment | `repo:<owner>/<repo>:environment:<name>` |

A job that names a deployment environment presents the environment's `sub` whatever branch it
runs on. In a reusable workflow, `sub` is the calling repository's, not that of the repository
that holds the reusable workflow.

The `<owner>/<repo>` part has two forms:

- **Names alone**, as above: `repo:my-org/my-repo:ref:refs/heads/main`.
- **Names with numeric ids**, written `<owner>@<owner-id>/<repo>@<repo-id>`:
  `repo:my-org@12345678/my-repo@987654321:ref:refs/heads/main`. GitHub uses this form for a
  repository created, renamed, or transferred after 15 July 2026, and for one that has opted in to
  what GitHub calls immutable subject claims.

A GitHub organization or repository can also customize which claims make up `sub`. GitHub
documents the claims and both forms in its
[OpenID Connect reference](https://docs.github.com/en/actions/reference/security/oidc).

<Tip>
The surest way to get `sub` right is to run the action once and copy the `sub` it prints. It shows
the `sub`, `aud`, and `iss` it presented, both when Kosli accepts the token and when it refuses it.
</Tip>

### Example rules

Each `sub` below is for a rule whose issuer is `https://token.actions.githubusercontent.com`.
Each rule also names `repository_owner_id` or `repository_id`, as
[the next section](#name-an-id-that-is-never-reused) explains.

| To admit | `sub` |
|---|---|
| One branch of one repository | `repo:my-org/my-repo:ref:refs/heads/main` |
| Every branch of one repository | `repo:my-org/my-repo:ref:refs/heads/*` |
| Release branches of one repository | `repo:my-org/my-repo:ref:refs/heads/release/*` |
| Version tags of one repository | `repo:my-org/my-repo:ref:refs/tags/v*` |
| One deployment environment | `repo:my-org/my-repo:environment:production` |
| Pull requests of one repository | `repo:my-org/my-repo:pull_request` |
| Everything in one repository: branches, tags, pull requests, and environments | `repo:my-org/my-repo:*` |
| Every repository whose name starts with `payments-` | `repo:my-org/payments-*` |
| Every repository of one owner | `repo:my-org/*` |

For a repository whose `sub` carries ids, write the ids into the rule as well:

| To admit | `sub` |
|---|---|
| One branch of one repository | `repo:my-org@12345678/my-repo@987654321:ref:refs/heads/main` |
| Everything in one repository | `repo:my-org@12345678/my-repo@987654321:*` |
| Every repository of one owner | `repo:my-org@12345678/*` |

An owner can have repositories of both forms, and `repo:my-org/*` does not match a `sub` that
starts `repo:my-org@12345678/`. To admit every repository of an owner, add two rules to the same
service account, one for each form.

<Warning>
End a prefix at a separator. `repo:my-org/*` matches only repositories of `my-org`, but
`repo:my-org*` also matches the `sub` of `my-org-other/any-repo`. Kosli does not judge what comes
before the `*`: that is yours to write, as it is in an AWS IAM trust policy.
</Warning>

### Match on other claims

A wildcard can only end a value, so use a second claim to narrow a wide `sub`. GitHub puts many
other claims in an identity token, and a rule can name any of them:

| Claim | Example value | Narrows the rule to |
|---|---|---|
| `ref` | `refs/heads/main` | Jobs on that branch or tag |
| `environment` | `production` | Jobs that name that deployment environment |
| `job_workflow_ref` | `my-org/shared-workflows/.github/workflows/release.yml@refs/heads/main` | Jobs that run that reusable workflow |
| `event_name` | `push` | Jobs started by that event |
| `runner_environment` | `github-hosted` | Jobs on GitHub-hosted runners |

For example, this rule admits the `main` branch of every repository of `my-org`, and nothing else:

```text
sub                 = repo:my-org/*
ref                 = refs/heads/main
repository_owner_id = 12345678
```

Write every value as text, including numbers. A claim whose value in the token is not text, such
as a list, never matches.

### Name an id that is never reused

GitHub signs identity tokens for every repository it hosts, and a name can change hands. When a
repository or its owner is renamed or deleted, somebody else can take the name, and their jobs
then present the same `sub`. GitHub never gives an id to anyone else. So Kosli refuses a rule for
`https://token.actions.githubusercontent.com` unless it names one of:

- `repository_owner_id`: the numeric id of the user or organization that owns the repository.
- `repository_id`: the numeric id of the repository.
- A `sub` that carries both ids, in the form `repo:<owner>@<owner-id>/<repo>@<repo-id>:...`.

Every identity token GitHub issues carries both id claims. This prints a repository's id and then
its owner's:

```shell
gh api repos/my-org/my-repo --jq '.id, .owner.id'
```

Use `repository_owner_id` for a rule that covers more than one repository. An id is matched
exactly, so a `*` cannot stand in for one, and a `sub` such as `repo:my-org@12345678/*` still
needs `repository_owner_id` beside it because it stops before the repository's id.

A rule that names no id is refused with:

```text
a trust rule for the issuer 'https://token.actions.githubusercontent.com' must name an id that is never reused, because the name of a repository or of its owner can pass to somebody else: add the claim 'repository_id' or 'repository_owner_id' with its number, or give 'sub' in the form that carries both ids, 'repo:OWNER@OWNER_ID/REPOSITORY@REPOSITORY_ID:...'
```

No other issuer is held to this, including a GitHub Enterprise Server, which signs only for
itself.

## How long a token lasts

An access token lasts **300 seconds** unless the job asks for longer.

- To allow longer tokens, set the rule's **Longest token**, from 60 to 3600 seconds.
- To get one, set the action's `duration-seconds` input, up to the rule's limit. A job that asks
  for more than the rule allows is refused, not given less.
- When a job satisfies several rules, the most generous limit among them applies.
- A rule with a limit under 300 seconds yields tokens of that length.

An access token cannot be renewed or revoked. It expires. Run the action just before the steps
that need the token, not at the top of the job, and run it again later in a long job: each run
gets a new token.

## What the access token can do

The access token is a bearer token, used wherever an API key is: `KOSLI_API_TOKEN` or
`--api-token` for the CLI, and the `Authorization: Bearer` header for the API. Requests made with
it act as the service account, with the service account's
[role](/administration/managing_users/roles_in_kosli).

An access token cannot create, rotate, or revoke API keys, and cannot create or delete trust
rules, whatever the service account's role. Kosli answers those requests with HTTP `403`. A
credential that lasts minutes is safe to lose only while it cannot be turned into one that lasts.
The same holds for the access tokens of a [`kosli auth login`](/user/cli_login).

A service account's access token is not a personal credential, so an organization that
[refuses personal API keys](/administration/authentication/service_accounts#refuse-personal-api-keys)
still accepts it.

## Manage trust rules

Only an admin of the organization can list, add, or delete trust rules.

### In the Kosli app

Go to **Settings → Service accounts**. Each service account's rules are listed above its API
keys, with the issuer, the claims a token must carry, the longest token (under **Max duration**),
and when the rule was created. The issuer is shown as a name, **GitHub** or **Other**: hover over
it to see the issuer's URL.

- **Add a rule**: open the service account's menu and choose **Add trust rule**.
- **Duplicate a rule**: open the rule's menu and choose **Duplicate**. The form opens with a copy
  of the rule to change. Adding it makes a new rule and leaves the original as it was.
- **Delete a rule**: open the rule's menu, choose **Delete**, and confirm with
  **Delete trust rule**.

Deleting a rule stops new access tokens being given because of it. Tokens already given keep
working until they expire, a few minutes later.

A rule marked **created by Kosli** belongs to a service account that Kosli made, such as the one
[Cloud Capture](/administration/cloud_capture/overview) records snapshots with. Kosli manages
those rules, and they cannot be duplicated or deleted.

### With the API

The API suits rules that are kept in code. Create and delete requests need an API key that has
the Admin role. Kosli refuses them when they are made with an access token, whether it came from
a trust rule or from `kosli auth login`.

```shell
curl -X POST \
  -H "Authorization: Bearer <<your-admin-api-key>>" \
  -H "Content-Type: application/json" \
  -d '{
    "issuer": "https://token.actions.githubusercontent.com",
    "claims": {
      "sub": "repo:my-org/my-repo:ref:refs/heads/main",
      "repository_owner_id": "12345678"
    },
    "max_duration_seconds": 900
  }' \
  https://app.kosli.com/api/v2/service-accounts/<<your-org>>/<<service-account-name>>/trust-rules
```

`max_duration_seconds` is the page's **Longest token** and is optional. Claim values are all
written as strings.

| To | Request |
|---|---|
| [Create a rule](/api-reference/service-accounts/create-a-trust-rule-for-a-service-account) | `POST /api/v2/service-accounts/{org}/{name}/trust-rules` |
| [List a service account's rules](/api-reference/service-accounts/list-trust-rules-for-a-service-account) | `GET /api/v2/service-accounts/{org}/{name}/trust-rules` |
| [List every rule in the organization](/api-reference/service-accounts/list-the-trust-rules-of-an-organization) | `GET /api/v2/trust-rules/{org}` |
| [Delete a rule](/api-reference/service-accounts/delete-a-trust-rule-for-a-service-account) | `DELETE /api/v2/service-accounts/{org}/{name}/trust-rules/{rule_id}` |

The Kosli CLI and the Terraform provider do not manage trust rules.

## Use another CI system

A trust rule works with any issuer of OIDC identity tokens that Kosli can reach, not only GitHub
Actions. The action is specific to GitHub, so elsewhere the job makes the exchange itself.

Kosli accepts an identity token when:

- Its `iss` is the rule's issuer, and the issuer serves an OpenID Connect discovery document at
  `<issuer>/.well-known/openid-configuration` that names a `jwks_uri`. Kosli fetches both over
  HTTPS from the public internet and follows no redirect.
- It is signed with `RS256`, `ES256`, or `ES384`.
- Its `aud` is, or includes, the URL of your Kosli instance, exactly: `https://app.kosli.com` or
  `https://app.us.kosli.com`, with no trailing slash or path.
- It has not expired.
- It carries a `sub` and a `jti`.
- It has not been exchanged before. An identity token is good for one exchange.

Ask your CI system for an identity token with your Kosli instance as its audience, then send it
to `/oauth/token` on that instance. The request needs no other authentication:

```shell
curl -X POST \
  --data-urlencode "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer" \
  --data-urlencode "assertion=${IDENTITY_TOKEN}" \
  --data-urlencode "org=<<your-org>>" \
  --data-urlencode "service_account=<<service-account-name>>" \
  https://app.kosli.com/oauth/token
```

Add `duration_seconds` to ask for a token that lasts longer than 300 seconds, up to the rule's
limit. The answer is JSON:

```json
{
  "access_token": "<the access token>",
  "expires_in": 300,
  "token_type": "Bearer"
}
```

Export `access_token` as `KOSLI_API_TOKEN` for the steps that follow, and mask it in the job's
log if your CI system does not do so itself.

## Troubleshooting

### Kosli refused the identity token

Kosli answers every refusal the same way, with HTTP `400` and the error `invalid_grant`:

```text
The identity token was not accepted for this service account.
```

The answer does not say which check failed. The action prints what it asked for and the `sub`,
`aud`, and `iss` of the token it presented. Check that:

- The organization and the service account exist under those names on that Kosli instance.
- The service account has a trust rule whose issuer is exactly the token's `iss`. The Service
  accounts page shows an issuer as a name: hover over it to see the URL.
- The rule's `sub` matches the token's `sub`: exactly, or as a prefix when it ends in `*`. Check
  which [form of `sub`](#what-github-puts-in-sub) the repository presents.
- Every other claim the rule names matches the job.
- `duration-seconds` is not above the rule's **Longest token**, and not above 300 when the rule
  sets none.
- The token's `aud` is exactly the URL of the Kosli instance.
- The identity token has not been used already. Ask for a new one for each exchange.

### The job cannot ask GitHub for an identity token

GitHub gives a job an identity token only when the job has `permissions: id-token: write`. Add it
to the job. GitHub does not grant that permission to a workflow run for a pull request from a
fork.

### A later step is told its token is not valid

The access token has expired. Run the action again just before the steps that need it, or ask for
a longer token with `duration-seconds` and raise the rule's **Longest token** to allow it.

## When to use an API key instead

Keep using a [service account API key](/administration/authentication/service_accounts#use-an-api-key-instead)
when:

- The CI system issues no OIDC identity tokens.
- Kosli cannot reach the issuer from the public internet, such as a self-hosted CI server or a
  GitHub Enterprise Server behind a firewall.
- The caller is not a pipeline job: a runtime reporter such as the
  [Kubernetes reporter](/helm/k8s_reporter), or a script on a server.
- The caller manages API keys or trust rules through the API, which an access token cannot do.

When you run the CLI yourself, [log in with `kosli auth login`](/user/cli_login) instead of using
either.

## Security considerations

- **On a shared issuer, the rule is all that separates your pipelines from everyone else's.**
  GitHub signs tokens for every repository it hosts. Write `sub` as narrowly as the work allows,
  and keep the id claim.
- **Every pull request in a repository has the same `sub`**, the one ending `:pull_request`. A
  rule that matches it, including a wide one such as `repo:my-org/*`, admits the run of every
  pull request, whatever the pull request changes. Give such a rule a service account that can do
  no more than you would let any pull request do.
- **Give the service account the least-privileged role that fits.** A trust rule grants what the
  role grants.
- **A token cannot be revoked.** Deleting a rule stops new tokens, and tokens already given
  expire within the rule's longest token. Keep that limit as short as the job allows.
- **Every later step of the job can read the token**, including other actions. Run the action
  just before the steps that need it.
