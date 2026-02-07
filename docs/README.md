\# OMOC-MVU 套件入口（v0.2.0-r1）

\> 前言：給「剛建好新 repo、準備用 Codespaces 落地」的人。你要的是：最短路徑、最少踩雷、可機械驗收、Fail-Closed。    
\> 如果你現在只想要 2 分鐘看懂：看「Quickstart」。如果你要法條：看 Blueprint。你要施工：看 RUNBOOK。你要驗收：看 WI。

\#\# TOC  
\- \[Quickstart（2 分鐘最短路徑）\](\#omocmvu-read-quickstart)  
\- \[四象限路由（Diátaxis）\](\#omocmvu-read-route)  
\- \[三平面總覽（Control/Execution/Peripheral）\](\#omocmvu-read-triplane)  
\- \[Fail-Closed：怎麼裁決、怎麼結案\](\#omocmvu-read-failclosed)  
\- \[RAG/檢索使用法（先看哪幾節）\](\#omocmvu-read-rag)  
\- \[檔案總索引\](\#omocmvu-read-index)  
\- \[Stable Anchor Registry（本檔）\](\#omocmvu-read-anchors)  
\- \[Glossary（本檔）\](\#omocmvu-read-glossary)

\---

\#\# Quickstart（2 分鐘最短路徑）  
\#\#\# \[ANCHOR:OMOCMVU-READ-QUICKSTART\]  
1\) \*\*先決條件（最容易被忽略的那個）\*\*：若你必須用 GitHub Merge Queue，\*\*請先用 organization 建立 public repo\*\*（個人帳號 repo 可能沒有此功能）。    
2\) 進 Codespaces 後，先跑：  
   \- \`bash scripts/step\_00\_bootstrap.sh\`  
   \- \`bash scripts/acceptance\_local.sh\`  
3\) 你應該得到：  
   \- \`evidence/\_acceptance/\<UTC\>/verdict.json\`  
   \- \`evidence/\_acceptance/\<UTC\>/evidence\_bundle.tgz\`  
   \- \`evidence/\_acceptance/\<UTC\>/evidence\_index.md\`  
4\) 要啟用 Merge Queue（含 merge\_group gates）：照 RUNBOOK 的 Control Plane 章節做完，再把 workflow/required checks 釘死。

\---

\#\# 四象限路由（Diátaxis）  
\#\#\# \[ANCHOR:OMOCMVU-READ-ROUTE\]  
\- Tutorial（帶你做）：RUNBOOK  
\- How-to（怎麼做）：RUNBOOK  
\- Reference（契約/附錄/踩雷）：Reference  
\- Explanation（為什麼）：Blueprint/Reference

\---

\#\# 三平面總覽（Control/Execution/Peripheral）  
\#\#\# \[ANCHOR:OMOCMVU-READ-TRIPLANE\]  
\- Control Plane（GitHub）：Rulesets / Required checks / Merge Queue / Environments（Upgrade Gate）  
\- Execution Plane（OpenCode/OMOC）：多代理、權限矩陣、模型鎖、Router  
\- Peripheral Plane（MCP/OpenClaw）：default deny \+ allowlist \+ sandbox \+ post-scan

\---

\#\# Fail-Closed：怎麼裁決、怎麼結案  
\#\#\# \[ANCHOR:OMOCMVU-READ-FAILCLOSED\]  
\- PASS：證據齊全且可機械驗證  
\- FAIL：缺證據/不一致/漂移  
\- TEMP\_CLOSED：可變動事實尚未驗證，但已建立 TEST\_TRACK 與撤銷條件

\---

\#\# RAG/檢索使用法（先看哪幾節）  
\#\#\# \[ANCHOR:OMOCMVU-READ-RAG\]  
\- 先看 README 的索引 → 找到對應 Plane  
\- 再看 Blueprint 的 DoD/Fail-Closed → 看裁決口徑  
\- 施工只看 RUNBOOK  
\- 驗收只看 WI  
\- 契約/踩雷只看 Reference

\---

\#\# 檔案總索引  
\#\#\# \[ANCHOR:OMOCMVU-READ-INDEX\]  
\- Blueprint：\`docs/blueprint/OMOC-MVU\_Blueprint.md\`  
\- RUNBOOK：\`docs/runbook/RUNBOOK\_OMOC-MVU\_Delivery.md\`  
\- WI：\`docs/wi/WI\_OMOC-MVU\_Acceptance\_Checklist.md\`  
\- Reference：  
  \- Evidence Contract：\`docs/reference/Evidence\_Contract.md\`  
  \- Control Plane Appendix：\`docs/reference/GitHub\_ControlPlane\_Appendix.md\`  
  \- Permissions & Agents：\`docs/reference/OpenCode\_OMOC\_Permissions\_and\_Agents.md\`  
  \- Peripheral/MCP：\`docs/reference/Peripheral\_MCP\_OpenClaw\_Enable\_Contract.md\`  
  \- \*\*Hybrid Model Dispatch：\`docs/reference/Hybrid\_Model\_Dispatch.md\`\*\*  
  \- OWASP Mapping：\`docs/reference/OWASP\_LLM\_Mapping.md\`  
  \- Anchor Registry：\`docs/reference/Stable\_Anchor\_Registry.md\`  
  \- Web Evidence Appendix：\`docs/reference/Web\_Evidence\_Appendix.md\`

\---

\#\# Stable Anchor Registry（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-READ-ANCHORS\]  
\- OMOCMVU-READ-QUICKSTART  
\- OMOCMVU-READ-ROUTE  
\- OMOCMVU-READ-TRIPLANE  
\- OMOCMVU-READ-FAILCLOSED  
\- OMOCMVU-READ-RAG  
\- OMOCMVU-READ-INDEX

\---

\#\# Glossary（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-READ-GLOSSARY\]  
\- \*\*MVU\*\*：Minimum Viable Unit（最小可用交付單元；可驗收+可回退）  
\- \*\*Full OMOC\*\*：在 MVU 之上擴建 Peripheral/供應鏈/安全等完整治理  
\- \*\*merge\_group\*\*：Merge Queue 產生的測試合併事件（workflow 必須支援）  
\- \*\*Required checks\*\*：保護分支/規則集要求的狀態檢查  
\- \*\*Evidence Triplet\*\*：verdict.json \+ evidence\_bundle.tgz \+ evidence\_index.md

---

# **你會問的「這套真的不造輪子嗎？」—裁決（帶證據）**

* **一鍵 Y/N 升級**不是你自己寫互動器：你是把「升級」變成 GitHub 原生 **Environment Required Reviewers** 的核准閘門（最省工程、最少試錯）。([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment?utm_source=chatgpt.com))  
* **模型清單與倍率**不靠腦補：Copilot 官方的「Supported models / multipliers / retirement」就是唯一 SSOT；你文件只做「白名單 \+ TEST\_TRACK 快照」。([GitHub Docs](https://docs.github.com/zh/copilot/reference/ai-models/supported-models?utm_source=chatgpt.com))  
* **為什麼 default 用 gpt-5-mini / gpt-4.1 / gpt-4o**：官方 multipliers 表明這些在付費方案可用且 multiplier=0（省流量）。([GitHub Docs](https://docs.github.com/zh/copilot/reference/ai-models/supported-models?utm_source=chatgpt.com))  
* **為什麼 advanced 用 gpt-5.2 / gpt-5.2-codex**：Copilot 官方模型條目與 hosting/變更日誌已明示支援與上架。([GitHub Docs](https://docs.github.com/en/copilot/reference/ai-models/model-hosting?utm_source=chatgpt.com))  
* **Router/Skill 低門檻落地**：OpenCode 已有 rules/skills 的原生能力與社群實作（不用你自造框架）。([opencode.ai](https://opencode.ai/docs/rules/?utm_source=chatgpt.com))

---

## **來源索引（用於 TT / 審計；高可信）**

1. GitHub Docs — Supported AI models in GitHub Copilot（models/multipliers/retirement）([GitHub Docs](https://docs.github.com/zh/copilot/reference/ai-models/supported-models?utm_source=chatgpt.com))  
2. GitHub Docs — Hosting of models for GitHub Copilot Chat（含 GPT-5.2 / GPT-5.2-Codex）([GitHub Docs](https://docs.github.com/en/copilot/reference/ai-models/model-hosting?utm_source=chatgpt.com))  
3. GitHub Blog Changelog — GPT-5.2-Codex GA in Copilot([The GitHub Blog](https://github.blog/changelog/2026-01-14-gpt-5-2-codex-is-now-generally-available-in-github-copilot/?utm_source=chatgpt.com))  
4. GitHub Docs — Requests in GitHub Copilot（premium requests 概念）([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests?utm_source=chatgpt.com))  
5. GitHub Docs — About Copilot auto model selection（避免隱性自動升級）([GitHub Docs](https://docs.github.com/en/copilot/concepts/auto-model-selection?utm_source=chatgpt.com))  
6. GitHub Docs/Guide — Environment protection rules / required reviewers（升級閘門依據）([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment?utm_source=chatgpt.com))  
7. OpenCode Docs — Rules（規則檔優先序/治理入口）([opencode.ai](https://opencode.ai/docs/rules/?utm_source=chatgpt.com))  
8. GitHub Repo — opencode-skills（skills 已演進為 OpenCode 原生能力的社群證據）([GitHub](https://github.com/malhashemi/opencode-skills?utm_source=chatgpt.com))

---

## **6.3 附錄C 完整文本補釘包-2**

以下補丁包用到的「可變動事實」我已用 GitHub 官方文件查證：

* **Environment Required Reviewers**、**Prevent self-review**、**Review deployments** 的行為與限制。([GitHub Docs](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments))  
* `jobs.<job_id>.environment` **可用 expression**，且可配合 `concurrency` 避免一堆 pending。([GitHub Docs](https://docs.github.com/actions/using-workflows/workflow-syntax-for-github-actions))  
* 可用 REST API **Fail-Closed 驗證** `omoc-advanced` 是否真的有 `required_reviewers` 與 `prevent_self_review=true`。([GitHub Docs](https://docs.github.com/en/rest/deployments/environments))  
* Copilot Chat **有 GPT-5 mini / GPT-5.1 / GPT-5.2** 等（屬於 Copilot 支援模型集合；你要求的「只用 Copilot Pro 模型清單內」可成立）。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

下面給你 **可直接提交** 的整包文本（全部是「整檔上取代」）。我同時把 **Route-Out** 做到位：

* 施工/落地 → RUNBOOK  
* 驗收 → WI  
* 契約/規範 → REF

---
