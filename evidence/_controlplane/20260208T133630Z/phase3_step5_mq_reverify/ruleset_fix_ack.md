ruleset_fix_ack.md

已知事項與承認：

- 原始情況：分支保護 required checks 先前顯示為 Any source（表示未精確綁定特定 job 名稱），這會導致 GitHub merge queue 時無法可靠辨識並報告所需的 action 檢查。
- 修正行為：根據使用者提供之修後截圖，已將 required check 精確設為 "quality-gates — GitHub Actions"。本檔記錄該變更的接受與理由：明確指定 job 名稱可以確保 required check 在 PR 與 merge_group 事件中被正確識別與驗證。
- 撤銷 Any source 的理由：Any source 會導致模糊匹配（例如 status checks 與 check runs 同名時出現雙重要求），不利於 merge queue 的可預測性與故障排查。因此本團隊同意將 required checks 指向明確的 Actions 檢查名稱。

注意：控制平面（Rulesets/Merge Queue/Environment approve）實際操作只能由使用者在 GitHub UI 執行；本文件僅為記錄與驗證摘要，不代表我們在 GitHub UI 中已執行修改。
