# GitHub Actions Merge Group Reference Documentation

**Purpose**: Authoritative references for merge_group triggers, Merge Queue behavior, and required status checks naming rules.

**Date Compiled**: February 8, 2026

---

## Table of Contents

1. [Official Documentation Links](#official-documentation-links)
2. [merge_group Trigger Overview](#merge_group-trigger-overview)
3. [Merge Queue Behavior](#merge-queue-behavior)
4. [Required Status Checks & Job Names](#required-status-checks--job-names)
5. [Open Source Examples](#open-source-examples)
6. [Key Findings Summary](#key-findings-summary)

---

## Official Documentation Links

### Primary Documentation

1. **Events that trigger workflows - merge_group**
   - URL: https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows#merge_group
   - Coverage: Complete reference for the `merge_group` event trigger

2. **Managing a merge queue**
   - URL: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue
   - Coverage: How merge queues work, configuration, and CI integration

3. **Available rules for rulesets**
   - URL: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets
   - Coverage: Ruleset configuration including required status checks

4. **About status checks**
   - URL: https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/about-status-checks
   - Coverage: Status check types, naming, and behavior

5. **About protected branches**
   - URL: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches
   - Coverage: Branch protection rules and status check requirements

### Changelog & Announcements

6. **Merge group webhook event and GitHub Actions workflow trigger** (August 18, 2022)
   - URL: https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/
   - Original announcement introducing the `merge_group` trigger

---

## merge_group Trigger Overview

### Official Definition

From the [Events that trigger workflows](https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows#merge_group) documentation:

> **merge_group**
> 
> Runs your workflow when a pull request is added to a merge queue, which adds the pull request to a merge group. For information about the merge queue, see "Managing a merge queue."
>
> **Note**: More than one activity type triggers this event. For information about each activity type, see "Webhook events and payloads." By default, all activity types trigger workflows that run on this event. You can limit your workflow runs to specific activity types using the types keyword.

### Syntax

**Basic trigger (all branches)**:
```yaml
on:
  merge_group:
```

**With branch filtering**:
```yaml
on:
  merge_group:
    branches: [main]
    types: [checks_requested]
```

**Combined with pull_request**:
```yaml
on:
  pull_request:
    branches: [main]
  merge_group:
    branches: [main]
```

### Key Quote from GitHub Changelog (Aug 18, 2022)

> "A new webhook event and GitHub Actions workflow trigger (`merge_group`) makes it easier to run required status checks on merge groups created by merge queue. A merge group includes the changes from one or more pull requests and must pass the status checks required by the target branch."
>
> "A `merge_group` webhook event, which currently has one supported action (`checks_requested`), is sent after a merge group is created and informs receivers, including GitHub Actions, when status checks are needed on the merge group."

### Critical Requirement

From [Managing a merge queue](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue#triggering-merge-group-checks-with-github-actions):

> **Note**: If your repository uses GitHub Actions to perform required checks on pull requests in your repository, you **need to update the workflows to include the `merge_group` event as an additional trigger**. Otherwise, status checks will not be triggered when you add a pull request to a merge queue. The merge will fail as the required status check will not be reported. The `merge_group` event is separate from the `pull_request` and `push` events.

---

## Merge Queue Behavior

### How It Works

From [Managing a merge queue](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue#how-merge-queues-work):

> "As pull requests are added to the merge queue, the merge queue ensures that they are merged in a first-in-first-out order where the required checks are always satisfied.
>
> A merge queue creates temporary branches with a special prefix to validate pull request changes. When a pull request is added to the merge queue, the changes in the pull request are grouped into a `merge_group` with the latest version of the `base_branch` as well as changes from pull requests ahead of it in the queue. GitHub will merge all these changes into the `base_branch` once the checks required by the branch protections of `base_branch` pass."

### Temporary Branch Naming

From the same documentation:

> "A merge queue creates temporary branches with a special prefix to validate pull request changes."

For third-party CI providers:

> "With third-party CI providers, you will need to update your CI configuration to run when a branch that begins with the special prefix `gh-readonly-queue/{base_branch}` is pushed to."

### Merge Queue Configuration

From [Managing a merge queue](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue#managing-a-merge-queue):

Key settings:
- **Merge method**: merge, rebase, or squash
- **Build concurrency**: Maximum number of `merge_group` webhooks (1-100)
- **Only merge non-failing pull requests**: Determines grouping behavior
- **Status check timeout**: Wait time for CI response
- **Merge limits**: Min/max PRs to merge together

### Successful CI Flow

1. User adds PR #1 to merge queue
2. Merge queue creates temporary branch `main/pr-1` with target branch + PR #1 changes
3. `merge_group` webhook event of type `checks_requested` is dispatched
4. User adds PR #2 to merge queue
5. Merge queue creates temporary branch `main/pr-2` with target branch + PR #1 + PR #2
6. When GitHub API receives successful CI responses for both, `main/pr-2` is merged to target branch

---

## Required Status Checks & Job Names

### Status Check Naming Rules

From [About protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches):

> **Tip**: If you use branch protection rules that require specific status checks, **make sure that job names are unique across all workflows**. Using the same job name in multiple workflows can cause ambiguous status check results and block pull requests from being merged. See "About status checks".

### Job Name vs Workflow Name

From [About status checks](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/about-status-checks):

**Key distinction**:
- Status checks reference the **job name**, not the workflow name
- The job `name:` field is what appears in branch protection settings
- If no `name:` is specified, the job key is used

### Status Check Types

From [About status checks](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/about-status-checks):

> "There are two types of status checks on GitHub:
> - Checks
> - Commit statuses
>
> *Checks* are different from *commit statuses* in that they provide line annotations, more detailed messaging, and are only available for use with GitHub Apps.
>
> **Note**: GitHub Actions generates checks, not commit statuses, when workflows are run."

### Ruleset Status Check Configuration

From [Available rules for rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#require-status-checks-to-pass-before-merging):

> "Required status checks ensure that all required CI tests are passing before collaborators can make changes to a branch or tag targeted by your ruleset. Required status checks can be checks or statuses."
>
> "Any person or integration with write permissions to a repository can set the state of any status check in the repository, but in some cases you may only want to accept a status check from a specific GitHub App. When you add a required status check rule, you can select an app as the expected source of status updates."

### Status Check Behavior

Status check must be named exactly as the job name:
- Workflow name: `name: Build Images`
- Job key: `retina-images:`
- Job name: `name: Build Agent Images - Linux`
- **Status check name**: `Build Agent Images - Linux`

---

## Open Source Examples

### Example 1: microsoft/retina

**Repository**: https://github.com/microsoft/retina

**File**: `.github/workflows/images.yaml`

**URL**: https://github.com/microsoft/retina/blob/main/.github/workflows/images.yaml

**Configuration**:
```yaml
name: Build Images

on:
  pull_request:
    branches: [main]
  merge_group:
    types: [checks_requested]
  workflow_dispatch:

permissions:
  contents: read

jobs:
  retina-images:
    name: Build Agent Images - Linux
    runs-on: ubuntu-latest
    
    strategy:
      matrix:
        platform: ["linux"]
        arch: ["amd64", "arm64"]
    
    steps:
      - name: Checkout code
        uses: actions/checkout@v4
        
      # ... build steps
```

**Key Points**:
- Explicitly specifies `types: [checks_requested]` for merge_group
- Job name "Build Agent Images - Linux" becomes the required status check name
- Uses matrix strategy while maintaining single job name

---

### Example 2: NVIDIA/Megatron-LM

**Repository**: https://github.com/NVIDIA/Megatron-LM

**File**: `.github/workflows/cicd-main.yml`

**URL**: https://github.com/NVIDIA/Megatron-LM/blob/main/.github/workflows/cicd-main.yml

**Configuration**:
```yaml
name: CICD

on:
  pull_request:
    types: [opened, reopened, ready_for_review, synchronize]
    branches:
      - dev
      - main
      - "pull-request/[0-9]+"
      - "deploy-release/*"
  merge_group:
    types: [checks_requested]
  workflow_dispatch:

concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}-${{ github.event.label.name || 'main' }}-${{ github.event_name }}
  cancel-in-progress: true

jobs:
  is-not-external-contributor:
    runs-on: ubuntu-latest
    if: github.repository == 'NVIDIA/Megatron-LM'
    outputs:
      is_external_contributor: ${{ github.event.pull_request.user.type == 'User' }}
    steps:
      # ... steps
```

**Key Points**:
- Uses `merge_group: types: [checks_requested]`
- Implements concurrency control for merge groups
- Multiple jobs with distinct names
- Conditional execution based on repository

---

### Example 3: typst/typst

**Repository**: https://github.com/typst/typst

**File**: `.github/workflows/ci.yml`

**URL**: https://github.com/typst/typst/blob/main/.github/workflows/ci.yml

**Configuration**:
```yaml
name: Continuous integration
on: [push, pull_request, merge_group]

env:
  RUSTFLAGS: "-Dwarnings"
  RUSTDOCFLAGS: "-Dwarnings"

# Multiple jobs follow...
```

**Key Points**:
- Simple, concise trigger configuration
- Triggers on all merge_group types (defaults to all)
- Production Rust project pattern
- Same workflow runs for push, PR, and merge_group

---

### Example 4: scikit-image/scikit-image

**Repository**: https://github.com/scikit-image/scikit-image

**File**: `.github/workflows/test-linux.yaml`

**URL**: https://github.com/scikit-image/scikit-image/blob/main/.github/workflows/test-linux.yaml

**Configuration**:
```yaml
name: Test Linux

on: [push, pull_request, merge_group]

concurrency:
  # Cancel previous workflows of the same PR, but only for PRs
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.sha }}
  cancel-in-progress: true

# Jobs follow...
```

**Key Points**:
- Array syntax for multiple event triggers
- Concurrency grouping that handles merge_group correctly
- Used across multiple workflows (test-linux, test-windows, test-macos, test-docs)

---

### Example 5: tensorzero/tensorzero

**Repository**: https://github.com/tensorzero/tensorzero

**File**: `.github/workflows/general.yml`

**URL**: https://github.com/tensorzero/tensorzero/blob/main/.github/workflows/general.yml

**Configuration**:
```yaml
name: General Checks
run-name: "General Checks for: ${{ github.event.pull_request.title || github.ref }}"

on:
  merge_group:
    paths-ignore:
      - "docs/**"
  pull_request:
  workflow_dispatch:

# Jobs with conditional logic based on merge_group context
jobs:
  some-job:
    # ...
    with:
      is_merge_group: ${{ github.event_name == 'merge_group' }}
```

**Key Points**:
- Uses `paths-ignore` with merge_group trigger
- Passes merge_group context to reusable workflows
- Demonstrates conditional behavior based on trigger type

---

## Key Findings Summary

### Critical Requirements

1. **Workflows MUST include `merge_group` trigger** if they provide required status checks
   - Without it, merge queue will fail due to missing status reports
   - Separate from `pull_request` and `push` events

2. **Job names become status check names**
   - The `name:` field in a job definition is what branch protection looks for
   - Job names must be unique across all workflows to avoid ambiguity

3. **Common pattern**: `on: [push, pull_request, merge_group]`
   - Ensures workflow runs for all relevant events
   - Simple and maintainable

### Best Practices from OSS Examples

1. **Explicit `types: [checks_requested]`** (microsoft/retina, NVIDIA/Megatron-LM)
   - Makes intent clear
   - Future-proofs against new merge_group activity types

2. **Concurrency control** (NVIDIA/Megatron-LM, scikit-image)
   - Group by workflow and PR number/SHA
   - Handles merge_group correctly

3. **Conditional execution** (tensorzero/tensorzero)
   - Pass `is_merge_group` flag to reusable workflows
   - Adjust behavior based on event type

4. **Path filtering** (tensorzero/tensorzero)
   - Can use `paths-ignore` with merge_group
   - Skip docs-only changes

### Status Check Evaluation

From the documentation:
- Status checks use the **job name** (not workflow name)
- Must match exactly in branch protection rules
- Checks from GitHub Actions are "checks", not "commit statuses"
- Checks can specify expected source (GitHub App)

### Merge Queue Workflow

1. PR added to merge queue
2. Temporary branch created: `gh-readonly-queue/{base_branch}`
3. `merge_group` webhook with `checks_requested` action sent
4. Workflows with `merge_group` trigger run
5. Status checks reported on `head_sha`
6. If all required checks pass, merge proceeds
7. If any check fails, PR removed from queue

---

## API Endpoints

### Checks API

- **Create a check run**: `POST /repos/{owner}/{repo}/check-runs`
- **Update a check run**: `PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}`
- **REST API endpoints for checks**: https://docs.github.com/en/rest/checks

### Commit Statuses API

- **Create a commit status**: `POST /repos/{owner}/{repo}/statuses/{sha}`
- **REST API endpoints for commit statuses**: https://docs.github.com/en/rest/commits/statuses

### Webhook Events

- **merge_group webhook payload**: https://docs.github.com/en/webhooks-and-events/webhooks/webhook-events-and-payloads#merge_group
  - Action: `checks_requested`
  - Payload includes: `head_sha`, `head_ref`, `base_sha`, `base_ref`

---

## References

1. GitHub Docs - Events that trigger workflows: https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows#merge_group
2. GitHub Docs - Managing a merge queue: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue
3. GitHub Docs - Available rules for rulesets: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets
4. GitHub Docs - About status checks: https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/about-status-checks
5. GitHub Docs - About protected branches: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches
6. GitHub Changelog - Merge group webhook event (Aug 18, 2022): https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/

---

**Document compiled**: February 8, 2026  
**Sources**: GitHub official documentation, GitHub Changelog, public OSS repositories  
**Tools used**: webfetch, grep_app_searchGitHub
