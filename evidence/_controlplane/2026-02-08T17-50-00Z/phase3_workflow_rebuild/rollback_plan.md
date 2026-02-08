# Rollback Plan for SSOT workflow addition

Timestamp: 2026-02-08T17:50:00Z

If the SSOT workflow (PR #8) causes regressions, follow these steps (single-file rollback):

1) Revert the workflow file commit on the branch or create a revert PR:

  git checkout main
  git pull origin main
  git checkout -b revert/ssot-workflow
  git rm .github/workflows/omoc-mvu-quality-gates-ssot.yml
  git commit -m "revert: remove SSOT workflow added in PR #8"
  git push -u origin revert/ssot-workflow
  # Open PR to remove the file

2) If you prefer to revert the exact commit on sisyphus/phase3-ssot-workflow:

  git fetch origin
  git checkout -b revert-commit-924b99f origin/sisyphus/phase3-ssot-workflow
  git revert 924b99ffaaeea27a515204403976bbb4e17c4f01 --no-edit
  git push -u origin revert-commit-924b99f

3) If branch protection or required checks block merging the revert, contact repo admin to temporarily allow the revert PR to merge (this is a documented HITL step). Record screenshots and add evidence to evidence/_controlplane/<UTC>/phase3_workflow_rebuild/

4) After rollback, re-run acceptance scripts on main to ensure CI state is healthy.

Notes:
- This rollback plan preserves the single-file change discipline and keeps rollback steps minimal and auditable.
