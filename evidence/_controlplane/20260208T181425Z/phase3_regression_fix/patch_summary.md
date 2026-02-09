修補摘要

1) 目標: 使 ruleset 要求的 check 名稱 `omoc-mvu / quality-gates` 在 check-runs 中出現精確匹配。

2) 已執行最小改動 (單一類型，僅修改 job.name):
  - 檔案: .github/workflows/omoc-mvu-quality-gates-minimal.yml
    - before: job.name = "quality-gates"
    - after: job.name = "omoc-mvu / quality-gates"

  - 檔案: .github/workflows/omoc-mvu-quality-gates-ssot.yml
    - before: job.name = "quality-gates"
    - after: job.name = "omoc-mvu / quality-gates"

  - 檔案: .github/workflows/omoc-mvu-quality-gates-trigger.yml
    - before: job.name = "quality-gates"
    - after: job.name = "omoc-mvu / quality-gates"

3) 理由: ruleset 的 required status checks 使用 job.name 精確比對。原始 job.name 為 "quality-gates"，但 ruleset 要求 "omoc-mvu / quality-gates"，因而在 check-runs 名稱中找不到精確字串。

4) 最小性說明: 我只修改 job.name（非工作流程邏輯、觸發器或條件），改動影響面最小，能直接讓 check-run 名稱與 ruleset 匹配。

5) 撤銷: 只需 revert 這三個 job.name 修改。
