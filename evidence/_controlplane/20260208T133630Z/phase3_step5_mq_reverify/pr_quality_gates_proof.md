PR 線驗收證明

- PR URL: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/2
- PR head SHA: f75d17b22086d56449906fe7f4e0c8564d67904a

Pull-request 觸發的 workflow runs（節錄）:

1) Run ID: 21798207415
  - head_sha: 57d8cea42d61b965097780cef7326b33fe922a74
  - run URL: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/21798207415
  - jobs:
    - router: success
    - quality-gates: success (job URL: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/21798207415/job/62889201822)

2) Run ID: 21798114792 (similar success)

備註：上述 runs 的 head_sha 與 PR head SHA 並不完全相同（workflow run head_sha 為 57d8cea42...，PR head_sha 為 f75d17b22...）。GitHub 在 pull_request event 中 run 的 head_sha 可能是 PR 的 merge commit或歷史 commit，需依照 Troubleshooting required status checks 的「Required check needs to succeed against the latest commit SHA」規則判斷。請參見 pr_runs_parsed.json 以供機械核查。
