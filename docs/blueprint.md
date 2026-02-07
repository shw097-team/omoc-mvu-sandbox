# OMOC-MVU Blueprint

## Overview
此藍圖整合 OMOC (One Moment of Change) 與 MVU (Model-View-Update) 的核心決策與架構參考。

## Core Architecture References
\# Hybrid Model Dispatch（OMOCMVU-EP-MODEL-DISPATCH）— Contract v0.2.0-r1  
\> 前言：這份是「契約」，不是施工手冊。你可以不喜歡它，但你不能不遵守它。

\#\# TOC  
\- \[Scope & Non-goals\](\#omocmvu-ref-hmd-scope)  
\- \[OMOCMVU-EP-MODEL-DISPATCH（Normative）\](\#omocmvu-ref-hmd-dispatch-law)  
\- \[Profiles（Default / Advanced-A / Advanced-B / Optional Module）\](\#omocmvu-ref-hmd-profiles)  
\- \[Router Decision Contract（決策輸出/覆蓋優先序）\](\#omocmvu-ref-hmd-router-decision)  
\- \[Upgrade Gate Contract（Environment Required Reviewers）\](\#omocmvu-ref-hmd-upgrade-gate)  
\- \[Stable Anchors（本檔）\](\#omocmvu-ref-hmd-anchors)

\---

\#\# Scope & Non-goals  
\#\#\# \[ANCHOR:OMOCMVU-REF-HMD-SCOPE\]  
\*\*Scope\*\*  
\- 定義 OMOC-MVU 的「混合模型調度」：模型集合限制、預設/進階配置、Router 決策輸出、以及升級閘門（GitHub Environment Required Reviewers）之契約。

\*\*Non-goals\*\*  
\- 不在此檔描述 UI 點哪裡、workflow 怎麼寫、怎麼驗收（這些一律 Route-Out 到 RUNBOOK / WI）。

\---

\#\# OMOCMVU-EP-MODEL-DISPATCH（Normative）  
\#\#\# \[ANCHOR:OMOCMVU-REF-HMD-DISPATCH-LAW\]

\*\*(1) 模型集合限制（硬性）\*\*  
\- 本系統「所有可被調度之模型」\*\*MUST\*\* 為「GitHub Copilot Pro（含）當日支援模型清單」之子集。  
\- 若 Copilot 支援清單變更導致某模型不可用：\*\*MUST\*\* 走 \`TT-COPILOT-MODELS\` 立案並降級（Fail-Closed：不允許偷偷換到 Copilot 清單外的模型）。

\*\*(2) Default Profile（硬性）\*\*  
\- Default Profile 的 L0 Chef（戰略主控）\*\*MUST\*\* 使用 \`gpt-5-mini\`（在 Copilot UI 常顯示為 GPT-5 mini；此處以 repo 的「模型 ID」記載）。  
\- Default Profile 的設計目標：\*\*低流量、高 CP、低延遲\*\*，優先完成「路徑正確、可驗收、可回溯」。

\*\*(3) Advanced Profiles（硬性）\*\*  
\- 僅當 Router Decision 判定 \`needs\_upgrade\_gate=true\` 且完成 Upgrade Gate（Environment reviewers）批准後，才允許切到 Advanced Profiles。  
\- Advanced Profiles \*\*MUST\*\* 使用「預先定義」的配置；\*\*MUST NOT\*\* 讓 AI 自行亂選模型（避免成本/輸出飄移不可控）。

\*\*(4) Upgrade Gate（硬性）\*\*  
\- \`needs\_upgrade\_gate=true\` 時，GitHub Actions workflow \*\*MUST\*\* 切到 \`environment: omoc-advanced\`，並由該 environment 的 required reviewers 核准後才能繼續。

\---

\#\# Profiles  
\#\#\# \[ANCHOR:OMOCMVU-REF-HMD-PROFILES\]

\> 註：以下是「契約等級的 Profiles 名稱與用途」，實際施工與設定檔路徑請看 RUNBOOK。

\#\#\# Default Profile（低流量高 CP）  
\- L0 Chef: \`gpt-5-mini\`  
\- 使用時機：日常修補、文件/規格整理、低風險小改動、可快速收斂的 PR。

\#\#\# Advanced-A Profile（推理/架構型）  
\- 建議模型：\`gpt-5.1\`（或 Copilot 當日對應之「深推理/除錯」等級模型）  
\- 使用時機：跨模組架構改動、複雜依賴、需要多步推理與一致性檢查。

\#\#\# Advanced-B Profile（長上下文/大改動型）  
\- 建議模型：\`gpt-5.2\`（或 Copilot 當日對應之「更強/更長上下文」等級模型）  
\- 使用時機：大範圍文件/規格合併、跨多檔案長鏈路對齊、需要長上下文一致性。

\#\#\# Optional Module（可選模組，不單獨成套）  
\- 目的：用「可插拔」方式補強特定任務（例如：深度除錯/跨 repo 對照），但\*\*不改變\*\* Default/Advanced 主套的治理規則。  
\- 啟用條件：若模組導致成本或風險顯著上升，仍受 Upgrade Gate 管控。

\---

\#\# Router Decision Contract（決策輸出/覆蓋優先序）  
\#\#\# \[ANCHOR:OMOCMVU-REF-HMD-ROUTER-DECISION\]

\#\#\# Router 決策輸出（Repo SSOT）  
\- Router 決策結果 \*\*MUST\*\* 落地為單一 JSON 檔並可被 CI 讀取：  
  \- Path: \`.omoc/router\_decision.json\`  
\- Schema（最小必要欄位）：  
\`\`\`json  
{  
  "schema": "omocmvu.router\_decision.v1",  
  "ts\_utc": "2026-02-07T00:00:00Z",  
  "needs\_upgrade\_gate": false,  
  "dispatch\_profile": "default",  
  "target\_environment": "omoc-default",  
  "reasons": \["short free-text list"\],  
  "signals": {  
    "changed\_files": 0,  
    "changed\_lines\_est": 0,  
    "touched\_workflows": false,  
    "touched\_contracts": false  
  }  
}

### **覆蓋優先序（Fail-Closed）**

1. `workflow_dispatch` 手動輸入（僅限 repo owner/maintainer）  
2. `.omoc/router_decision.json`（repo 內 SSOT）  
3. PR label `omoc-advanced`（pull\_request event 才可用）  
4. CI heuristic（僅當以上都不存在時；保守偏向 false）

你想把它做成「一鍵 Y/N」：Upgrade Gate 就是那個 Y/N。Router 只負責把球踢到 gate 前面。

---

## **Upgrade Gate Contract（Environment Required Reviewers）**

### **\[ANCHOR:OMOCMVU-REF-HMD-UPGRADE-GATE\]**

### **Environment naming（固定，不可改名）**

* `omoc-default`：無 required reviewers（或完全不設保護規則），用於 Default Profile。  
* `omoc-advanced`：**必須**啟用 required reviewers \+ prevent self-review，用於 Advanced Profiles。

### **Gate 行為（硬性）**

* 若 Router 決策輸出 `needs_upgrade_gate=true`：  
  * workflow job **MUST** 使用 `environment: omoc-advanced`  
  * job **MUST** 在開始前被 reviewers 阻擋，直到批准或拒絕  
* 若 `needs_upgrade_gate=false`：  
  * workflow job **MUST** 使用 `environment: omoc-default`（保持行為一致與 check name 穩定）

---

## **Stable Anchors（本檔）**

### **\[ANCHOR:OMOCMVU-REF-HMD-ANCHORS\]**

* OMOCMVU-REF-HMD-SCOPE  
* OMOCMVU-REF-HMD-DISPATCH-LAW  
* OMOCMVU-REF-HMD-PROFILES  
* OMOCMVU-REF-HMD-ROUTER-DECISION  
* OMOCMVU-REF-HMD-UPGRADE-GATE  
* OMOCMVU-REF-HMD-ANCHORS

\---

\#\# FILE: \`docs/wi/WI\_OMOC-MVU\_Acceptance\_Checklist.md\`  （整檔上取代）

\`\`\`markdown  
\# WI — OMOC-MVU Acceptance Checklist（v0.2.0-r1）

\#\# TOC  
\- \[DoD Map（驗收條目→證據）\](\#omocmvu-wi-dod-map)  
\- \[Evidence Check（機械檢核）\](\#omocmvu-wi-evidence-check)  
\- \[Hybrid Model Dispatch Upgrade Gate（Environment Gate 驗收）\](\#omocmvu-wi-hmd-gate)  
\- \[Stable Anchors（本檔）\](\#omocmvu-wi-anchors)

\---

\#\# DoD Map（驗收條目→證據）  
\#\#\# \[ANCHOR:OMOCMVU-WI-DOD-MAP\]

| DoD Item | Evidence | How to Verify | Pass/Fail |  
|---|---|---|---|  
| Local acceptance produces verdict.json & bundle | evidence/\_acceptance/\<utc\>/verdict.json \+ evidence\_bundle.tgz | scripts/acceptance\_local.sh | PASS/FAIL |  
| CI check-run exists for PR and merge\_group | GitHub Checks show “omoc-mvu / quality-gates” | open PR \+ enqueue merge queue | PASS/FAIL |  
| Required check name is stable | check name EXACT \= \`omoc-mvu / quality-gates\` | compare ControlPlane Appendix | PASS/FAIL |  
| Evidence index is present | evidence/\_acceptance/\<utc\>/evidence\_index.md | artifact download | PASS/FAIL |  
| Fail→Fix→Rerun leaves old evidence intact | multiple evidence/\_acceptance/\<utc\>/ dirs | list dirs | PASS/FAIL |  
| \*\*Hybrid Model Dispatch Upgrade Gate works\*\* | Router job summary \+ “Waiting for review” (omoc-advanced) \+ approved continuation | set needs\_upgrade\_gate=true → job must block until approved | PASS/FAIL |

\---

\#\# Evidence Check（機械檢核）  
\#\#\# \[ANCHOR:OMOCMVU-WI-EVIDENCE-CHECK\]

\*\*Must exist\*\*  
\- \`evidence/\_acceptance/\<utc\>/verdict.json\`  
\- \`evidence/\_acceptance/\<utc\>/evidence\_bundle.tgz\`  
\- \`evidence/\_acceptance/\<utc\>/evidence\_index.md\`

\*\*Must include\*\*  
\- verdict.json has:  
  \- schema\_id  
  \- git\_sha  
  \- event  
  \- pass/fail with reasons  
\- evidence\_index.md lists artifacts and logs

\*\*CI must show\*\*  
\- check-run name: \`omoc-mvu / quality-gates\`  
\- triggers: pull\_request and merge\_group both produce runs

\---

\#\# Hybrid Model Dispatch Upgrade Gate（Environment Gate 驗收）  
\#\#\# \[ANCHOR:OMOCMVU-WI-HMD-GATE\]

\#\#\# Test Case A — Default path（不升級）  
\*\*Setup\*\*  
\- \`.omoc/router\_decision.json\` 不存在，或 \`needs\_upgrade\_gate=false\`

\*\*Expected\*\*  
\- Router 輸出 \`target\_environment=omoc-default\`  
\- \`omoc-mvu / quality-gates\` 不需要人工審核即可跑完

\#\#\# Test Case B — Advanced path（需要升級）  
\*\*Setup（擇一即可）\*\*  
1\) 在 repo 放入 \`.omoc/router\_decision.json\` 且 \`needs\_upgrade\_gate=true\`  
2\) PR 加 label：\`omoc-advanced\`（僅 pull\_request 事件有效；merge\_group 仍以檔案為準）

\*\*Expected\*\*  
\- Router 輸出 \`target\_environment=omoc-advanced\`  
\- \`omoc-mvu / quality-gates\` 進入 “Waiting for review”  
\- required reviewer approve 後才繼續；reject 則整體 FAIL（Fail-Closed）

\*\*Fail-Closed guard\*\*  
\- 若 \`needs\_upgrade\_gate=true\` 但 \`omoc-advanced\` 未配置 required reviewers / prevent self-review：  
  \- Router job 必須提前 FAIL（避免「看起來有 gate，其實沒 gate」的假安全）

\---

\#\# Stable Anchors（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-WI-ANCHORS\]  
\- OMOCMVU-WI-DOD-MAP  
\- OMOCMVU-WI-EVIDENCE-CHECK  
\- OMOCMVU-WI-HMD-GATE  
\- OMOCMVU-WI-ANCHORS

---

## Stable Anchor Registry
\# Stable Anchor Registry（v0.2.0-r1）

\> 前言：穩定錨點是 RAG 的地基。沒有錨點，就沒有可檢索性；沒有可檢索性，就沒有可治理。

\#\# Anchor 規約  
\- 格式：\`OMOCMVU-\<DOC\>-\<TOPIC\>\`（全大寫，短、可穩定）  
\- 每個檔案至少：  
  \- TOC 可點  
  \- Stable Anchors（列出本檔 anchors）  
\- 任何重要條文必須有 anchor（Fail-Closed：缺 anchor 視為不可檢索缺陷）

\#\# 全套 anchors（節錄）  
\#\#\# \[ANCHOR:OMOCMVU-REF-ANCHORS\]  
\- README：OMOCMVU-READ-QUICKSTART / ROUTE / TRIPLANE / FAILCLOSED / RAG  
\- Blueprint：OMOCMVU-BP-SCOPE / AUTHORITY / TRIPLANE / DOD / FAILCLOSED  
\- RUNBOOK：  
  \- OMOCMVU-RB-CODESPACES-HARDEN  
  \- OMOCMVU-RB-MERGEQUEUE  
  \- OMOCMVU-RB-COPILOT  
  \- OMOCMVU-RB-ENV-UPGRADE-GATE  
\- WI：  
  \- OMOCMVU-WI-DOD-MAP  
  \- OMOCMVU-WI-EVIDENCE-CHECK  
  \- OMOCMVU-WI-HMD-GATE  
\- Reference：  
  \- OMOCMVU-REF-EVID-CONTRACT  
  \- OMOCMVU-REF-GH-MQ / RULESETS / CHECKNAMES / ENV-GATE  
  \- OMOCMVU-REF-OC-PERM / AGENT-GOV / CONFIG-COMPAT  
  \- OMOCMVU-REF-MCP-GUARD / CONSENT  
  \- OMOCMVU-REF-OWASP-MAP  
  \- OMOCMVU-REF-HMD-DISPATCH-LAW / ROUTER-DECISION / UPGRADE-GATE

\---

---
