# Phase3 — Trigger & Verify: 讀取說明

Timestamp: 2026-02-08T18:50:00Z (UTC)

本目錄用於儲存 Phase3 的 trigger + verifier 執行證據。這次執行流程分為：

1) explore：掃描 repo 中所有 workflow，產出清單與初步分析（已完成，見 checkname_contract_eval.json）。
2) trigger：嘗試找到 PR#2 的相關 runs 並重新觸發（若可），或使用 workflow_dispatch 觸發；若無法自動觸發，產生 HITL 卡片（hitl_trigger_card.md）。
3) verifier：收集 check-runs 與 workflow runs，驗證是否出現精確的 check-run 名稱 `omoc-mvu / quality-gates`，產出 gate_report.json 與 checks_by_sha_matrix.json。

目前狀態：
- explore 完成並已產出 checkname_contract_eval.json
- trigger 與 librarian 背景任務仍在執行中（系統 background agent），結果將在完成後自動整合到此目錄

下一步（自動）：當 trigger 任務完成後，verifier 會解析 API 回傳並產出 gate_report.json 與 checks_by_sha_matrix.json；若 trigger 無法自動進行，hitl_trigger_card.md 會指示使用者在 GitHub UI 上手動 Re-run。
