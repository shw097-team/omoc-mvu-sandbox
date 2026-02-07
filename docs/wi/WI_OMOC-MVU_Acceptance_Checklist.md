\# WI — OMOC-MVU Acceptance Checklist（v0.2.0-r1）

\> 前言：給驗收裁決官。你只做兩件事：    
\> (1) 對照 DoD→證據→裁決；(2) 缺任何一項就 FAIL/TEMP\_CLOSED（Fail-Closed）。

\#\# TOC  
\- \[DoD→Evidence→Verdict 對照表\](\#omocmvu-wi-dod-map)  
\- \[Evidence Triplet 檢查\](\#omocmvu-wi-evidence-check)  
\- \[Control Plane 驗收\](\#omocmvu-wi-control)  
\- \[Execution Plane 驗收\](\#omocmvu-wi-execution)  
\- \[Peripheral Plane 驗收\](\#omocmvu-wi-peripheral)  
\- \[Hybrid Model Dispatch 驗收\](\#omocmvu-wi-model-dispatch)  
\- \[TEST\_TRACK 檢查\](\#omocmvu-wi-testtrack)  
\- \[Stable Anchors（本檔）\](\#omocmvu-wi-anchors)

\---

\#\# DoD→Evidence→Verdict 對照表  
\#\#\# \[ANCHOR:OMOCMVU-WI-DOD-MAP\]

| DoD | 必備證據（路徑） | 驗收命令 | 裁決 |  
|---|---|---|---|  
| required checks 可穩定 PASS（PR） | evidence/\_ci/\<utc\>/gate\_report.json 或 Actions run 證據 | CI runs 截圖/下載 artifacts | PASS/FAIL |  
| merge queue（若啟用）支援 merge\_group | workflow 有 on: merge\_group；且實際跑過 merge\_group | GitHub UI \+ artifacts | PASS/TEMP\_CLOSED |  
| permission deny-by-default 生效 | evidence/\_local/\<utc\>/opencode\_doctor.json | \`bash scripts/step\_25\_opencode\_doctor.sh\` | PASS/FAIL |  
| evidence triplet 每次必出 | evidence/\_acceptance/\<utc\>/{verdict,bundle,index} | \`bash scripts/acceptance\_local.sh\` | PASS/FAIL |  
| Gate fail 自動停止 | verdict.json=FAIL 且 logs 有 tail-200 | step-runner logs | PASS/FAIL |  
| Hybrid Model Dispatch（若觸發升級） | evidence/\_acceptance/\<utc\>/decision.json \+（環境核准證據） | 本 WI「Hybrid Model Dispatch 驗收」 | PASS/FAIL/TEMP\_CLOSED |

\---

\#\# Evidence Triplet 檢查  
\#\#\# \[ANCHOR:OMOCMVU-WI-EVIDENCE-CHECK\]

必須同時存在（缺一 FAIL）：  
\- verdict.json  
\- evidence\_bundle.tgz  
\- evidence\_index.md

\---

\#\# Control Plane 驗收  
\#\#\# \[ANCHOR:OMOCMVU-WI-CONTROL\]

\- required checks 名稱與 workflow job 名稱一致  
\- 若啟用 merge queue：  
  \- merge\_group 事件觸發 workflow  
  \- required checks 也涵蓋 merge\_group 跑出的 check

\---

\#\# Execution Plane 驗收  
\#\#\# \[ANCHOR:OMOCMVU-WI-EXECUTION\]

\- OpenCode config key：\`permission\`（非 permissions）  
\- MCP：若開啟，必須明示 allowlist/sandbox/consent；否則必須 RADAR\_ONLY

\---

\#\# Peripheral Plane 驗收  
\#\#\# \[ANCHOR:OMOCMVU-WI-PERIPHERAL\]

\- default deny/disabled  
\- allowlist \+ sandbox \+ post-scan  
\- 設計若因權限或 repo 型態受限：必須標 RADAR\_ONLY（並有 evidence）

\---

\#\# Hybrid Model Dispatch 驗收  
\#\#\# \[ANCHOR:OMOCMVU-WI-MODEL-DISPATCH\]

\> 核心精神：    
\> \- DEFAULT 不逼你交「升級證據」；但一旦出現升級跡證，就必須 Fail-Closed 地把證據補齊。    
\> \- 你不能一邊用 premium/advanced，一邊假裝自己還在省流量模式。

\#\#\# 1\) 觸發判定（是否進入本段嚴格驗收）  
任一成立 → 進入「嚴格驗收」：  
\- A) \`evidence/\_acceptance/\<utc\>/decision.json\` 存在  
\- B) GitHub Actions run 使用了 environment \`omoc-advanced\`  
\- C) logs/證據顯示使用了 \`gpt-5.2\*\` 或 \`\*-codex\*\`

若以上皆不成立 → 本段裁決 \*\*TEMP\_CLOSED\*\*（表示：本次 run 未啟用/未觸發 Hybrid Dispatch）。

\#\#\# 2\) 嚴格驗收（Fail-Closed）  
嚴格驗收下，缺任一項 → FAIL：

\- 必備證據 \#1：\`decision.json\`  
  \- 路徑：\`evidence/\_acceptance/\<utc\>/decision.json\`  
  \- 必須能用 \`evidence/\_templates/router\_decision.schema.json\` 驗證通過（schema validate PASS）  
  \- decision.json 內 \`requested\_models\[\]\` 必須全部是 \`github-copilot/\<model\>\`，不得出現其他 provider

\- 必備證據 \#2：升級閘門核准/拒絕可追溯  
  \- 至少其一：  
    \- Actions run log 內可見環境核准步驟（包含 reviewer 與時間）  
    \- 或 evidence\_index.md 內有指向該次 run 的「環境核准」描述與可追溯線索

\- 必備證據 \#3：model/provider lock  
  \- 至少其一：  
    \- 產出「實際使用 provider/model」的 run dump（或 \`opencode models\` 快照落 evidence）  
    \- 或 decision.json 內 \`constraints.provider\_lock \== \["github-copilot"\]\` 且 run 中沒有漂移跡證

\#\#\# 3\) Profile 合規性裁決  
\- 若 \`decision.json.profile \== DEFAULT\`：  
  \- PASS（但若你又用了 advanced/premium 的跡證，則視為矛盾 → FAIL）  
\- 若 \`profile in {ADV\_R, ADV\_C}\`：  
  \- 必須同時滿足「嚴格驗收」全部證據 → PASS  
\- 若 profile 不在枚舉內 → FAIL（schema 應該先擋下）

\---

\#\# TEST\_TRACK 檢查  
\#\#\# \[ANCHOR:OMOCMVU-WI-TESTTRACK\]

\- 每個 TT 必須有：  
  \- 外部來源 URL（官方優先）  
  \- 驗證命令/腳本  
  \- 撤銷條件  
  \- owner/狀態  
\- 不允許 CR\_OPEN

\---

\#\# Stable Anchors（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-WI-ANCHORS\]

\- OMOCMVU-WI-DOD-MAP  
\- OMOCMVU-WI-EVIDENCE-CHECK  
\- OMOCMVU-WI-CONTROL  
\- OMOCMVU-WI-EXECUTION  
\- OMOCMVU-WI-PERIPHERAL  
\- OMOCMVU-WI-MODEL-DISPATCH  
\- OMOCMVU-WI-TESTTRACK

---
