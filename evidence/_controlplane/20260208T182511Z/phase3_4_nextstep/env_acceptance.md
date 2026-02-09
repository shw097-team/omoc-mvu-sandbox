Environment 驗收步驟（管理員操作後，我的驗收清單）

1) 管理員在 UI 建立 `omoc-advanced` 並加入 required reviewers (>=1) 並開啟 prevent self-review。
2) 我會提供一個變更（例如在 job 上加 environment: omoc-advanced）並觸發該 job。
3) 當 job 被觸發時，CI 須顯示狀態為 `Waiting for approval` 或 `Review deployments`，並且在 check-run 的輸出中反映該環境名稱。
4) 請貼回下列欄位截圖/文字（我將把它們存入 evidence）:
   - Deployment approval UI（showing pending approvals）
   - check-run 的狀態輸出（含 head_sha 與 job name）
