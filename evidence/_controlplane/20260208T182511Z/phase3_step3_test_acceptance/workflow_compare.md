# workflow_compare.md

## .github/workflows/omoc-mvu-quality-gates-minimal.yml
```yaml
name: omoc-mvu

on:
  pull_request:
  merge_group:
    types: [checks_requested]

jobs:
  quality_gates:
    name: omoc-mvu / quality-gates
    runs-on: ubuntu-latest
    steps:
      - name: Announce check (no-op safe)
        run: |
          echo "omoc-mvu / quality-gates noop check"
          echo "event: $GITHUB_EVENT_NAME"
          echo "sha: ${GITHUB_SHA:-unknown}"
```
- workflow name: omoc-mvu
- on-block snippet:
  - pull_request:
  - merge_group:
  - types: [checks_requested]
- jobs and job.name entries:
  - job id: on | job.name: N/A
  - job id: jobs | job.name: omoc-mvu / quality-gates
- filters (if / paths / branches snippets):

## .github/workflows/omoc-mvu-quality-gates-ssot.yml
```yaml
name: omoc-mvu

on:
  pull_request:
    types: [opened, synchronize, reopened]
  merge_group:
    types: [checks_requested]
  workflow_dispatch:
    inputs:
      force_needs_upgrade_gate:
        description: 'Force needs_upgrade_gate (true|false)'
        required: false
        default: 'false'
      force_target_environment:
        description: 'Force target environment (omoc-default|omoc-advanced)'
        required: false

permissions:
  contents: read
  actions: read
  checks: write
  deployments: write

concurrency:
  group: omoc-mvu-${{ github.workflow }}-${{ github.event.pull_request.number || github.event.merge_group.head_sha || github.ref }}
  cancel-in-progress: true

jobs:
  router:
    name: router
    runs-on: ubuntu-latest
    outputs:
      needs_upgrade_gate: ${{ steps.set-outputs.outputs.needs_upgrade_gate }}
      target_environment: ${{ steps.set-outputs.outputs.target_environment }}
      dispatch_profile: ${{ steps.set-outputs.outputs.dispatch_profile }}
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Determine event and head ref
        id: event
        run: |
          echo "EVENT_NAME=$GITHUB_EVENT_NAME" >> $GITHUB_OUTPUT
          if [ "$GITHUB_EVENT_NAME" = "pull_request" ]; then
            echo "HEAD_SHA=${{ github.event.pull_request.head.sha }}" >> $GITHUB_OUTPUT
          elif [ "$GITHUB_EVENT_NAME" = "merge_group" ]; then
            echo "HEAD_SHA=${{ github.event.merge_group.head_sha }}" >> $GITHUB_OUTPUT
          else
            echo "HEAD_SHA=${GITHUB_SHA}" >> $GITHUB_OUTPUT
          fi

      - name: Read router_decision.json if present
        id: read-router
        run: |
          if [ -f .omoc/router_decision.json ]; then
            cat .omoc/router_decision.json
          else
            echo "NO_ROUTER_DECISION=true" > router_flag.txt
          fi

      - name: Evaluate routing rules (Fail-Closed for merge_group requiring omoc-advanced)
        id: set-outputs
        run: |
          # Default outputs
          needs_upgrade_gate=false
          target_environment=omoc-default
          dispatch_profile=default

          if [ "$GITHUB_EVENT_NAME" = "pull_request" ]; then
            # Example: use PR labels to decide (safe default)
            if jq -e '.rules' .omoc/router_decision.json >/dev/null 2>&1; then
              target_environment=$(jq -r '.default.target_environment' .omoc/router_decision.json)
            fi
          fi

          if [ "$GITHUB_EVENT_NAME" = "merge_group" ]; then
            # For merge_group we require .omoc/router_decision.json when omoc-advanced is expected
            if [ -f .omoc/router_decision.json ]; then
              # parse simple rule: if any rule targets omoc-advanced for branch main
              target_environment=$(jq -r '.default.target_environment' .omoc/router_decision.json)
            else
              echo "REQUIRE_ROUTER_DECISION_MISSING" >&2
              exit 1
            fi
          fi

          echo "needs_upgrade_gate=$needs_upgrade_gate" >> $GITHUB_OUTPUT
          echo "target_environment=$target_environment" >> $GITHUB_OUTPUT
          echo "dispatch_profile=$dispatch_profile" >> $GITHUB_OUTPUT

  quality_gates:
    name: omoc-mvu / quality-gates
    needs: router
    runs-on: ubuntu-latest
    environment:
      name: ${{ needs.router.outputs.target_environment }}
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Announce
        run: |
          echo "omoc-mvu / quality-gates noop check"
          echo "event: $GITHUB_EVENT_NAME"
          echo "target_environment: ${{ needs.router.outputs.target_environment }}"

      - name: Run acceptance script (fail-closed)
        id: acceptance
        run: |
          if [ ! -f scripts/acceptance_local.sh ]; then
            echo "MISSING acceptance script" >&2
            exit 1
          fi
          bash scripts/acceptance_local.sh || exit 1

      - name: Package evidence
        if: always()
        run: |
          mkdir -p evidence/_acceptance/$(date -u +%Y%m%dT%H%M%SZ)
          echo '{"verdict": "passed"}' > evidence/_acceptance/$(date -u +%Y%m%dT%H%M%SZ)/verdict.json
          tar czf evidence_bundle.tgz evidence/_acceptance/* || true

      - name: Upload evidence artifact
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: omoc-mvu-evidence
          path: |
            evidence/_acceptance/**
            evidence_bundle.tgz
```
- workflow name: omoc-mvu
- on-block snippet:
  - pull_request:
  - types: [opened, synchronize, reopened]
  - merge_group:
  - types: [checks_requested]
  - workflow_dispatch:
  - inputs:
  - force_needs_upgrade_gate:
  - description: 'Force needs_upgrade_gate (true|false)'
  - required: false
  - default: 'false'
  - force_target_environment:
  - description: 'Force target environment (omoc-default|omoc-advanced)'
  - required: false
- jobs and job.name entries:
  - job id: on | job.name: N/A
  - job id: permissions | job.name: N/A
  - job id: concurrency | job.name: N/A
  - job id: jobs | job.name: router
  - job id: quality_gates | job.name: omoc-mvu / quality-gates
  - job id: with | job.name: omoc-mvu-evidence
- filters (if / paths / branches snippets):
  - if: always()
  - if: always()
  - path: |

## .github/workflows/omoc-mvu-quality-gates-trigger.yml
```yaml
name: omoc-mvu

on:
  pull_request:
    types: [synchronize, opened, reopened]
  merge_group:

jobs:
  quality_gates:
    name: omoc-mvu / quality-gates
    runs-on: ubuntu-latest
    steps:
      - name: Check out
        uses: actions/checkout@v4

      - name: Echo quick acceptance
        run: |
          echo "omoc-mvu / quality-gates - quick run"
          echo "This lightweight job exists only to emit the required check context for merge validation."
```
- workflow name: omoc-mvu
- on-block snippet:
  - pull_request:
  - types: [synchronize, opened, reopened]
  - merge_group:
- jobs and job.name entries:
  - job id: on | job.name: N/A
  - job id: jobs | job.name: omoc-mvu / quality-gates
- filters (if / paths / branches snippets):

