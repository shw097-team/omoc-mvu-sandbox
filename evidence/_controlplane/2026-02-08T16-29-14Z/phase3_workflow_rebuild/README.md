# Phase3: workflow rebuild — evidence

目標:
- 讓 GitHub 在 PR 與 Merge Queue (merge_group: checks_requested) 兩種情境都能回報 required check `omoc-mvu / quality-gates`。

裁決:
- 採用最小且安全的 workflow 作為權威回報來源，避免外部呼叫或變更系統。

風險:
- 可能出現複數相同 check-name（若 repository 已存在相同 workflow name/job name）。
- 如需移除舊版 workflow，將在後續 patch rounds 處理（每輪一變更）。
