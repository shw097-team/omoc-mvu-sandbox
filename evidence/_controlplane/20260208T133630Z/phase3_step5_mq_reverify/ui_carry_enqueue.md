UI 搬運卡：請在 GitHub UI 將 PR 加入 Merge Queue 並回貼證據

步驟（最小操作）：
1) 在 PR 頁面，點選右側的 Merge queue（或在 Merge 按鈕旁的下拉）→ 選擇 "Add to merge queue"。
2) 成功加入後，請擷取畫面截圖顯示 PR 已在 Merge Queue 中（含時間戳與 PR 編號）。
3) 回貼該截圖至此對話，或在 PR 討論串貼上截圖；我們將使用該截圖來確認 merge_group event 已觸發。
4) 系統一旦偵測到 merge_group run（workflow runs event=merge_group），請回貼該 run 的 URL（格式：https://github.com/<owner>/<repo>/actions/runs/<run_id>）。

需要的最小證據：
- PR 已在 Merge Queue 的畫面截圖（包含 PR 編號與時間）
- merge_group run URL（一旦可用）

備註：根據 GitHub 規定，加入 merge queue 會觸發 merge_group event（action=checks_requested），workflow 必須註冊 merge_group 才會在該情境下運行。如果您需要我代為偵測 run，我會在您提供截圖後輪詢並產出 merge_group_proof.md。
