UI 搬運卡（當 GH CLI 無法取得 merge_group runs 時使用）

此卡片為 Fail-Closed 的最小手動採集步驟，請 repository 管理員或具有相同權限的使用者依照下列步驟操作，並把結果回貼到此任務的 evidence 目錄。

1) PR Checks（驗證 PR 中 check-run）
 - 前往：GitHub → Repository: Spartoi-development-team/omoc-mvu-sandbox → Pull requests → #2 (MQ Smoke Test 20260208T035421Z)
 - 在 PR 頁面右側找到 Checks 面板，展開完整列表
 - 擷取下列資訊並截圖：
   - 完整 PR URL
   - 每個 check 的名稱與狀態（visible name and conclusion）
   - 秒級時間戳（e.g., 2026-02-08T05:12:23Z）

2) Merge Queue / merge_group（若存在）
 - 前往：GitHub → Repository → Actions → 搜尋或篩選 event: merge_group（或在 Actions 搜尋欄輸入 `merge_group`）
 - 若找不到，表示目前無 merge_group run；請截圖 Actions 主頁與篩選條件作為證據。
 - 若找到，點入相應的 workflow run，截圖包含 event 欄位與 runs 下的 checks 列表。

3) 輸出最小證據（上傳至本案 evidence）
 - 截圖檔案（PNG）
 - 每一個截圖附一個 .txt 檔說明截圖內容（包含 URL 與時間戳）

4) 回貼格式（copy/paste 回傳欄位）
 - PR URL: <url>
 - Check name(s) observed: <comma separated names>
 - Check conclusions: <comma separated conclusions>
 - Actions merge_group runs found: yes/no
 - If yes: link to merge_group run(s): <url(s)>

備註：本卡片僅在 GH CLI 權限不足或 merge_group run 不在 API 查得時使用。若 GH CLI 可取得資料，請直接使用自動化輸出 (已嘗試並寫入 evidence)。
