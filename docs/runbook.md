\# RUNBOOK — OMOC-MVU Delivery（v0.2.0-r1）

\> 前言：給要「從零到可驗收產線」的人。你會踩雷的點我先講：    
\> (1) Merge Queue 不是個人 repo 的保證功能；(2) 沒有 merge\_group workflow，隊列等同假動作；    
\> (3) Codespaces 終端最怕輸出洪水與互動式彈窗——所以本 RUNBOOK 強制 step-runner。    
\> (4) 你要的「一鍵升級」其實是「一鍵卡關」：Environment Required Reviewers 就是那顆 Y/N 按鈕。

\#\# TOC  
\- \[Phase 0：新帳號→新 Org→新 Public Repo\](\#omocmvu-rb-boot)  
\- \[Phase 0.5：Preflight（權限/Actions/Codespaces）\](\#omocmvu-rb-preflight)  
\- \[Phase 1：Codespaces Bash Hardening（終端不自殺）\](\#omocmvu-rb-codespaces-harden)  
\- \[Phase 2：落地檔案與本機驗收（evidence/\_acceptance）\](\#omocmvu-rb-local-accept)  
\- \[Phase 3：GitHub Actions/Required checks（PR \+ merge\_group）\](\#omocmvu-rb-ci-gates)  
\- \[Phase 3.5：Hybrid Model Dispatch 升級閘門（Environment Required Reviewers）\](\#omocmvu-rb-env-upgrade-gate)  
\- \[Phase 4：Rulesets / Merge Queue 設定與踩雷診斷\](\#omocmvu-rb-mergequeue)  
\- \[Fail→Fix→Rerun 閉環\](\#omocmvu-rb-closed-loop)  
\- \[Copilot Pro 治理（模型策略/鎖模/省額度）\](\#omocmvu-rb-copilot)  
\- \[RAG/檢索強制引導（防遺漏/防幻覺）\](\#omocmvu-rb-rag)  
\- \[Stable Anchors（本檔）\](\#omocmvu-rb-anchors)  
\- \[Glossary（本檔）\](\#omocmvu-rb-glossary)

\---

\#\# Phase 0：新帳號→新 Org→新 Public Repo  
\#\#\# \[ANCHOR:OMOCMVU-RB-BOOT\]  
1\) 建立 GitHub 帳號（個人）    
2\) \*\*建立 Organization（Free 也可）\*\*    
3\) 在 Organization 下建立 \*\*Public Repo\*\*（因 Merge Queue / Environments 功能在不同方案可能有前置條件）    
4\) 打開 Actions（允許 workflow 跑）    
5\) 建立 Codespaces（建議預設機型即可）

\---

\#\# Phase 0.5：Preflight（權限/Actions/Codespaces）  
\#\#\# \[ANCHOR:OMOCMVU-RB-PREFLIGHT\]  
在 Codespaces 終端執行：    
\- \`bash scripts/step\_00\_bootstrap.sh\`    
\- \`bash scripts/step\_05\_preflight.sh\`

預期輸出（Fail-Closed）：    
\- 若缺 \`git/gh/jq\` → FAIL    
\- 若 Actions 不可用 → TEMP\_CLOSED（轉 TT-GH-\*，需補 UI 截圖入 evidence）

\---

\#\# Phase 1：Codespaces Bash Hardening（終端不自殺）  
\#\#\# \[ANCHOR:OMOCMVU-RB-CODESPACES-HARDEN\]  
\*\*強制規範（本套件唯一允許的執行樣板）：\*\*  
\- 所有步驟透過 \`scripts/step\_runner.sh\`  
\- 每一步：  
  \- \`timeout \<sec\>\` 限時  
  \- \`tee\` 到 \`evidence/\_local/\<utc\>/logs/\<step\>.log\`  
  \- 輸出量控制：必要時 \`| sed \-n '1,200p'\` 或 \`| tail \-n 200\`  
\- \`set \-euo pipefail\` \+ \`trap\`：失敗時自動印最後 200 行 log  
\- 禁止互動式 TUI：能用 \`--non-interactive\`/環境變數就用；不能就降級 ask 並記錄

\---

\#\# Phase 2：落地檔案與本機驗收（evidence/\_acceptance）  
\#\#\# \[ANCHOR:OMOCMVU-RB-LOCAL-ACCEPT\]  
1\) 把本套件檔案放進 repo（docs/, scripts/, .github/workflows/, evidence/\_templates）  
2\) 執行一鍵本機驗收：  
   \- \`bash scripts/acceptance\_local.sh\`  
3\) 驗收輸出：  
   \- evidence/\_acceptance/\<UTC\>/verdict.json  
   \- evidence/\_acceptance/\<UTC\>/evidence\_bundle.tgz  
   \- evidence/\_acceptance/\<UTC\>/evidence\_index.md

\---

\#\# Phase 3：GitHub Actions/Required checks（PR \+ merge\_group）  
\#\#\# \[ANCHOR:OMOCMVU-RB-CI-GATES\]  
1\) 推送到遠端    
2\) 開 PR（觸發 \`pull\_request\`）    
3\) 確認 workflow 產生 check-run：\`omoc-mvu / quality-gates\`    
4\) 若要 Merge Queue：workflow 必須也支援 \`merge\_group\`（此套件已提供）

\---

\#\# Phase 3.5：Hybrid Model Dispatch 升級閘門（Environment Required Reviewers）  
\#\#\# \[ANCHOR:OMOCMVU-RB-ENV-UPGRADE-GATE\]

\> 這一步是你要的「折衷一鍵切換」：不是讓 AI 自己升級，而是讓它把流程停在門口，等人按 Y/N。

\#\#\# 3.5.1 契約依據（先讀）  
\- Contract：\`docs/reference/Hybrid\_Model\_Dispatch.md\`  
  \- \`OMOCMVU-REF-HMD-ROUTER-DECISION\`  
  \- \`OMOCMVU-REF-HMD-UPGRADE-GATE\`

\#\#\# 3.5.2 建立並配置 \`omoc-advanced\` Environment（必做）  
Repo → Settings → Environments → New environment：\`omoc-advanced\`

\*\*必選\*\*  
\- Required reviewers：加入至少 1 個 reviewer（建議用 Team）  
\- Prevent self-review：開（避免自己核准自己）

\*\*強烈建議（Fail-Closed 思維）\*\*  
\- 管理員繞過（Allow administrators to bypass）：關  
\- Wait timer：可選（避免 “剛 push 就立刻跑貴的”）

\> 註：\`omoc-default\` 不需要手動建；workflow 參照到它時 GitHub 會自動建立（且不設保護規則）。

\#\#\# 3.5.3 Router 如何觸發升級（你要的三段式：建議→卡關→Y/N）  
升級觸發來源（優先序見 Contract）：  
1\) \`.omoc/router\_decision.json\` 設 \`needs\_upgrade\_gate=true\`  
2\) PR label \`omoc-advanced\`（pull\_request event 才有效；merge\_group 仍以檔案為準）

\#\#\# 3.5.4 審核者如何按 Y/N（一次就夠）  
當 \`omoc-mvu / quality-gates\` 顯示 “Waiting for review”：  
\- required reviewer 進入 workflow run → Review deployments → Approve / Reject

\#\#\# 3.5.5 Fail-Closed Guard（避免假 gate）  
\- workflow 的 router job 會先用 GitHub REST API 檢查：  
  \- \`omoc-advanced\` 是否真的有 \`required\_reviewers\`  
  \- \`prevent\_self\_review\` 是否為 true    
\- 沒配置好就直接 FAIL（不允許把門拆了還假裝有保全）。

\---

\#\# Phase 4：Rulesets / Merge Queue 設定與踩雷診斷  
\#\#\# \[ANCHOR:OMOCMVU-RB-MERGEQUEUE\]  
\- 設定 required checks：以 workflow job 的 check name 為準（見 ControlPlane Appendix）  
\- 啟用 Merge Queue（若 UI 可用）：  
  \- Require merge queue  
  \- required checks 必須包含 merge\_group 的對應 check  
\- 常見踩雷：  
  \- \*\*只設定 pull\_request checks\*\*：入隊後 merge\_group 不跑 → 卡死或假綠燈  
  \- required check 名稱不一致（workflow/job 重命名導致）

\---

\#\# Fail→Fix→Rerun 閉環  
\#\#\# \[ANCHOR:OMOCMVU-RB-CLOSED-LOOP\]  
\- FAIL：verdict.json=FAIL \+ logs  
\- FIX：只做最小可稽核修補（變更寫入 evidence\_bundle）  
\- RERUN：重跑 acceptance；產生新 evidence/\<utc\>；舊 evidence 不覆蓋

\---

\#\# Copilot Pro 治理（模型策略/鎖模/省額度）  
\#\#\# \[ANCHOR:OMOCMVU-RB-COPILOT\]  
\*\*官方能力快照（以當日 GitHub Docs 為準）：\*\*  
\- Copilot Chat 可手動切換模型；也可選 Auto（自動選模）  
\- premium requests 依模型有倍數；部分模型不消耗 premium（依官方定義）

\*\*本套件治理策略（可變動 → TT-COPILOT-\*）：\*\*  
1\) \*\*鎖模方法（Chat）\*\*：在 Copilot Chat 底部的 model dropdown 明確選擇（不要 Auto）以避免輸出漂移與成本不可控。  
2\) \*\*任務→模型分流\*\*（只用“官方可用模型集合”中的子集；清單每日可能變）：  
   \- Doc/結構化改寫：選「速度型/含括模型」（低倍數）  
   \- 規則/推理/審計：選「推理型」（高倍數，但只用在關鍵 gate）  
3\) \*\*省額度\*\*：把“長上下文”工作移到本地 RAG（先讀 docs/…），再讓 Copilot 做“引用+結論”，減少 premium 互動。

\---

\#\# RAG/檢索強制引導（防遺漏/防幻覺）  
\#\#\# \[ANCHOR:OMOCMVU-RB-RAG\]  
\- 先讀 Authority Stack（Blueprint 的 Authority 章）  
\- 任何 MUST 必須引用到：  
  \- docs/reference/Web\_Evidence\_Appendix.md 的 URL（官方優先）  
  \- 或上游 DOC-ID 條文  
\- 不確定：寫入 TEST\_TRACK，不得硬寫在主線

\---

\#\# Stable Anchors（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-RB-ANCHORS\]  
\- OMOCMVU-RB-BOOT  
\- OMOCMVU-RB-PREFLIGHT  
\- OMOCMVU-RB-CODESPACES-HARDEN  
\- OMOCMVU-RB-LOCAL-ACCEPT  
\- OMOCMVU-RB-CI-GATES  
\- OMOCMVU-RB-ENV-UPGRADE-GATE  
\- OMOCMVU-RB-MERGEQUEUE  
\- OMOCMVU-RB-CLOSED-LOOP  
\- OMOCMVU-RB-COPILOT  
\- OMOCMVU-RB-RAG  
\- OMOCMVU-RB-ANCHORS

\---

\#\# Glossary（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-RB-GLOSSARY\]  
\- \*\*step-runner\*\*：每步限時+tee log+trap 的執行器  
\- \*\*non-interactive\*\*：避免 TUI/彈窗；不能避免就降級 ask 並記錄  
\- \*\*upgrade gate\*\*：需要人工 reviewer 的環境閘門（Y/N）

---
