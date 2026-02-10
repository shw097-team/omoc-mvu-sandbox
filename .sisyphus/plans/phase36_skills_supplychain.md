# Plan: phase36_skills_supplychain

## Purpose
Create minimal, verifiable workflow changes to ensure evidence capture for the Skills Supply Chain gates (pinact, zizmor, scorecard) during PR runs. Provide a single .sisyphus plan file so reviewer agents (momus) can accept the review and allow the work to continue.

## Summary
- Add `if: always()` to artifact upload steps for pinact and zizmor so artifacts are uploaded even when the tool run fails.
- Keep scorecard SARIF upload already guarded with `if: always()` (already present).
- Do NOT change action pins (uses: actions/upload-artifact@<40-hex>) — they are already pinned.

## Deliverables
1. Updated .github/workflows/skills_supplychain.yml (add if: always() for pinact & zizmor upload steps) — note: changes are minimal and reversible.
2. This plan file (.sisyphus/plans/phase36_skills_supplychain.md)
3. Suggested next diffs (not automatically committed):
   - Optional: improve pinact installation by preferring release binary download and falling back to pip. See notes below.
4. TEST_TRACK.md to record outstanding uncertainties and re-run instructions.

## Exact files and artifact names to verify (evidence/_acceptance/<UTC>/phase36_skills_supplychain/)
- skills/pinact.stdout
- skills/pinact.env
- skills/pinact.rc
- skills/zizmor.stdout
- skills/zizmor.rc
- skills/scorecard/results.sarif

## Verification commands (examples)
1) Get PR head SHA check-runs (jq to filter):
   gh api repos/${{ github.repository }}/commits/${HEAD_SHA}/check-runs --jq '.check_runs[] | {name: .name, conclusion: .conclusion, html_url: .html_url}' > pr_checkruns.json

2) List artifacts for a run and download (pseudo-commands):
   gh api repos/${{ github.repository }}/actions/runs/${{ run_id }}/artifacts --jq '.artifacts[] | {name:.name,id:.id}' > artifacts.json
   # For each artifact id, download: gh api repos/.../actions/artifacts/$ID/zip -H "Accept: application/vnd.github+json" -o artifact_$ID.zip

3) jq rules for verdict generation (pseudo):
   # PASS if all expected artifact files exist under evidence dir and scorecard SARIF exists

## Acceptance criteria (before opening a PR):
1. pinact and zizmor upload steps include `if: always()` so stdout and diagnostics are uploaded even when the step fails.
2. scorecard SARIF upload exists and is `if: always()`.
3. Evidence path layout is stable: evidence/_acceptance/<UTC>-<run_id>/phase36_skills_supplychain/skills/*
4. The plan file (.sisyphus/plans/phase36_skills_supplychain.md) is present in the repo root for momus to validate.

## Recommended branch and commit message
- Branch: fix/skills-supplychain-evidence
- Commit message (single-line): fix: ensure pinact & zizmor evidence uploaded on failure (if: always())

## Pinact installation options (notes & tradeoffs)
- Option A (Preferred minimal): Keep current release-binary-first logic but ensure the release URL lookup is robust; ensure downloaded binary is made executable and placed in /usr/local/bin. Pros: no Python packaging issues. Cons: not all projects publish binaries.
- Option B (Action-based): Use a pinned community action that wraps pinact (if exists). Pros: more reproducible; Cons: requires an action to exist and be pinned to 40-hex SHA.
- Option C (PyPI/Git fallback): Use `python -m pip install --user` or install into a known location and ensure $HOME/.local/bin is on PATH. Pros: simple; Cons: some projects are not packaged or require build deps.

## Next steps (what this plan expects an implementer to do)
1. Apply the minimal if: always() edits (small patch already prepared).
2. Optionally improve pinact installation if upstream releases are available; otherwise rely on pip/git fallback and collect diagnostics.
3. Rerun the PR workflow and collect artifacts into evidence/_acceptance/<UTC>/phase36_skills_supplychain/.
4. Produce verdict.json and TEST_TRACK.md.

## Constraints (verbatim from user)
"MAXIMIZE SEARCH EFFORT. Launch multiple background agents IN PARALLEL:\n- explore agents (codebase patterns, file structures, ast-grep)\n- librarian agents (remote repos, official docs, GitHub examples)\nPlus direct tools: Grep, ripgrep (rg), ast-grep (sg)\nNEVER stop at first result - be exhaustive."

"模式：多代理（Chef/Deputy/2×Experts）\n語言：繁中\n策略：Fail-Closed（缺任何證據檔=FAIL；自動修補→重跑→再取證→直到 PASS)"

"B) 鎖死「取證可靠性」：不靠下載 logs zip，直接在 job 內固化 artifacts（最小修補）"

"必須 if: always()（失敗也要上傳)"

"全部 uses: actions 一律 40-hex SHA pin（供應鏈要求)"
