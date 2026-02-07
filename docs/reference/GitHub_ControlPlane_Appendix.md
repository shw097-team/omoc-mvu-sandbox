\# GitHub Control Plane Appendix（v0.2.0-r1）

\> 前言：這份是專治「我以為勾了 required checks 就能開 merge queue」的病。    
\> 你忘了 merge\_group，就像把安全帶鎖在車庫：車子照開，出事照飛。    
\> 你忘了 environment gate，就像在門口貼 “請敲門” 但門根本沒鎖：壞人看了更開心。

\#\# TOC  
\- \[Merge Queue / merge\_group（必備知識）\](\#omocmvu-ref-gh-mq)  
\- \[Rulesets 與 required checks 的關係\](\#omocmvu-ref-gh-rulesets)  
\- \[Required checks 命名規約（穩定化）\](\#omocmvu-ref-gh-checknames)  
\- \[Environment Required Reviewers（omoc-advanced 升級閘門）\](\#omocmvu-ref-gh-env-gate)  
\- \[踩雷矩陣（Symptom→Cause→Fix）\](\#omocmvu-ref-gh-pitfalls)  
\- \[Stable Anchors（本檔）\](\#omocmvu-ref-gh-anchors)

\---

\#\# Merge Queue / merge\_group（必備知識）  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-MQ\]  
\- Merge Queue 啟用後，GitHub 會用 merge\_group 事件在隊列測試合併結果（workflow 必須支援）。  
\- 先決條件（高風險可變動 → 以 TT-GH-MQ-AVAIL 驗證）：公有 org repo 才較可保證可用。

\---

\#\# Rulesets 與 required checks 的關係  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-RULESETS\]  
\- Rulesets 可設定 required status checks、限制 merge 方法等（以官方 docs 為準；可變動→TT）。  
\- 若 rulesets 與 branch protection 並存：以 “最嚴格者” 視為有效（Fail-Closed：不確定就當作會擋你）。

\---

\#\# Required checks 命名規約（穩定化）  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-CHECKNAMES\]  
\*\*規約：\*\*  
\- check 名稱固定採：\`omoc-mvu / quality-gates\`  
\- workflow \`name:\` 與 job \`name:\` 不隨便改（改名等同改 required checks）

\---

\#\# Environment Required Reviewers（omoc-advanced 升級閘門）  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-ENV-GATE\]

\*\*目的\*\*  
\- 把「成本/風險更高的進階配置」變成一個可治理的門：需要 reviewer 按下 Approve 才能繼續。

\*\*契約來源\*\*  
\- \`docs/reference/Hybrid\_Model\_Dispatch.md\` → \`OMOCMVU-REF-HMD-UPGRADE-GATE\`

\*\*設定要點（UI）\*\*  
\- Settings → Environments → \`omoc-advanced\`  
  \- Required reviewers：至少 1 位（建議用 Team）  
  \- Prevent self-review：ON  
  \-（建議）Disable admin bypass  
  \-（選用）Wait timer

\*\*workflow 串接要點\*\*  
\- \`jobs.\<job\_id\>.environment.name\` 用 expression 指向：  
  \- \`omoc-default\`（不需要審核）  
  \- \`omoc-advanced\`（需要審核）

\*\*Fail-Closed guard（強烈建議）\*\*  
\- 在 workflow router job 先打 GitHub REST API 檢查 \`omoc-advanced\` 是否真的有 required\_reviewers \+ prevent\_self\_review=true，  
  避免環境不存在時被自動建立成「無保護規則」的假 gate。

\---

\#\# 踩雷矩陣（Symptom→Cause→Fix）  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-PITFALLS\]  
| 症狀 | 常見原因 | 修補 |  
|---|---|---|  
| 入隊後一直 pending | 沒有 merge\_group workflow | 補 on: merge\_group；required checks 加上對應 check |  
| PR 綠、入隊紅 | merge\_group 跑的 checks 名稱不同 | 固定 check name，別重命名 job |  
| 找不到 Merge Queue 設定 | repo 不在 org 或功能未開放 | 走 TT-GH-MQ-AVAIL 驗證；必要時改用 required checks-only |  
| needs\_upgrade\_gate=true 卻沒被卡關 | omoc-advanced 沒設 required reviewers / env 不存在被自動建立 | 先設 env 保護規則；加 router API 檢查（Fail-Closed） |

\---

\#\# Stable Anchors（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-ANCHORS\]  
\- OMOCMVU-REF-GH-MQ  
\- OMOCMVU-REF-GH-RULESETS  
\- OMOCMVU-REF-GH-CHECKNAMES  
\- OMOCMVU-REF-GH-ENV-GATE  
\- OMOCMVU-REF-GH-PITFALLS  
\- OMOCMVU-REF-GH-ANCHORS

---
