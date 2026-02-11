#!/usr/bin/env bash
# Reproduce commands used to collect evidence
set -euo pipefail
GH_OWNER=Spartoi-development-team
GH_REPO=omoc-mvu-sandbox
HEAD1=06f7de1d11a1df31356afe556be1b402051b20f2
HEAD2=5cea26376a1bf67ea61625de580800500a2ca776
BRANCH=feat/phase36-skills-supplychain

# Fetch check-runs for head commit
gh api repos/${GH_OWNER}/${GH_REPO}/commits/${HEAD1}/check-runs -F per_page=100 | jq . > pr27_checkruns_all.json

# List workflows
gh api repos/${GH_OWNER}/${GH_REPO}/actions/workflows --paginate | jq . > pr27_workflows_list.json

# List workflow runs for PR branch
gh api repos/${GH_OWNER}/${GH_REPO}/actions/runs -F event=pull_request -F branch=${BRANCH} -F per_page=100 | jq . > pr27_workflow_runs_pull_req.json

# Fetch check-runs after trigger
gh api repos/${GH_OWNER}/${GH_REPO}/commits/${HEAD2}/check-runs -F per_page=100 | jq . > pr27_checkruns_after.json
