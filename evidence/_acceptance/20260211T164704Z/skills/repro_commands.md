# repro_commands
gh pr checks 29
gh pr view 29 --json headRefName,headRefOid --jq '.headRefName + n + .headRefOid'
# checkruns fetch
gh api repos/:owner/:repo/check-runs
