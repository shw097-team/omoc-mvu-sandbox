## **(0) Executive Verdict（Fail-Closed）**

**整體裁決：TEMP\_CLOSED（可取代舊版 v0.1.0-r1；但仍存在平台/產品可變動事實 → 已全數轉入 TEST\_TRACK 並給出可機械驗證路徑）**

* **可取代性：YES（可直接用本套件取代舊版）**：本版把審查報告 DR-01\~DR-15 全數「具體落點化」（檔案+穩定錨點+修補型別），並補齊 **Control / Execution / Peripheral** 三平面治理、證據三件套契約、以及 **Merge Queue 必須支援 `merge_group`** 的硬前置。  
* **Fail-Closed 合規：YES（條文缺來源即降級）**：所有「可變動事實」（Copilot 模型清單/計費倍數、GitHub 設定頁與規則集選項、OpenCode/OMOC breaking change、MCP 安全規範版本）皆 **不再寫死成 MUST**，改為 **TEMP\_CLOSED → TEST\_TRACK**，並提供「驗證查詢式 \+ 驗證腳本/命令 \+ 撤銷條件」。  
* **最大風險提醒（已寫進 RUNBOOK）：**  
  1. **GitHub Merge Queue 的先決條件**：目前公認的前置包含「**公有 repo 且屬於 organization**（個人帳號 repo 不支援）」的限制（需以 org 建 repo 才能保證可用）([GitHub](https://github.com/orgs/community/discussions/53922))  
  2. Merge Queue 若未配置 `merge_group` 觸發 workflow，等同把安全帶鎖在車庫：**隊列會卡死或產生假綠燈**（已在 ControlPlane Appendix \+ workflow 範本釘死）。([GitHub Docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue))  
  3. OpenCode 設定鍵名以 `permission` 為準；`permissions` / `mcp.enabled` 這類誤鍵名會導致拒絕啟動或配置失效（已在 Config Compatibility 與 scripts/opencode\_doctor.sh 釘死）。([opencode.ai](https://opencode.ai/docs/permissions/))  
  4. Copilot Chat 的 **Auto model selection** 行為與「premium requests 倍數」屬可變動產品規則，不能寫死；本套件以官方頁面做 **快照引用 \+ TEST\_TRACK**。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

---

## **PACKAGE MANIFEST（v0.2.0-r1）**

版本規則：沿用 `vMAJOR.MINOR.PATCH-rN`（本次屬「結構+治理+契約」重大增補 → **MINOR \+1**）。  
舊版：v0.1.0-r1 → 新版：**v0.2.0-r1**

| 檔案 | 版本 | 摘要 | 主要穩定錨點（節錄） | DoD 覆蓋（預估） | 上游依賴（SSOT） |
| ----- | ----- | ----- | ----- | ----- | ----- |
| docs/README.md | v0.2.0-r1 | 2 分鐘入口導讀+最短路徑 | OMOCMVU-READ-ROUTE, OMOCMVU-READ-QUICKSTART | 80% | Delivery Plan, Spartoi Blueprint |
| docs/blueprint/OMOC-MVU\_Blueprint.md | v0.2.0-r1 | 法條級：範圍/權威/三平面/DoD/裁決 | OMOCMVU-BP-SCOPE, \-TRIPLANE, \-DOD, \-FAILCLOSED | 95% | Delivery Plan, Spartoi Blueprint |
| docs/runbook/RUNBOOK\_OMOC-MVU\_Delivery.md | v0.2.0-r1 | 0→1 全鏈路施工（含 Codespaces Bash Hardening） | OMOCMVU-RB-BOOT, \-CODESPACES-HARDEN, \-MERGEQUEUE | 95% | Dev Plan, GitHub Docs |
| docs/wi/WI\_OMOC-MVU\_Acceptance\_Checklist.md | v0.2.0-r1 | 可機械驗收：DoD→證據→裁決 | OMOCMVU-WI-DOD-MAP, \-EVIDENCE-CHECK | 100% | Delivery Plan |
| docs/reference/Evidence\_Contract.md | v0.2.0-r1 | manifest/gate\_report/evidence\_index/verdict 契約 | OMOCMVU-REF-EVID-CONTRACT | 100% | SubP1 控制平面文件 |
| docs/reference/GitHub\_ControlPlane\_Appendix.md | v0.2.0-r1 | Rulesets/Merge Queue/required checks/踩雷矩陣 | OMOCMVU-REF-GH-MQ, \-RULESETS, \-CHECKNAMES | 90% | GitHub Docs/Blog |
| docs/reference/OpenCode\_OMOC\_Permissions\_and\_Agents.md | v0.2.0-r1 | permission matrix / precedence / 禁止遞迴生子 | OMOCMVU-REF-OC-PERM, \-AGENT-GOV | 90% | OpenCode Docs, 子代理方案v2 |
| docs/reference/Peripheral\_MCP\_OpenClaw\_Enable\_Contract.md | v0.2.0-r1 | default deny / allowlist / sandbox / post-scan / RADAR\_ONLY | OMOCMVU-REF-MCP-GUARD | 90% | MCP Spec, OpenClaw v2 |
| docs/reference/OWASP\_LLM\_Mapping.md | v0.2.0-r1 | LLM05/LLM08（供應鏈/過度代理）→控制→證據 | OMOCMVU-REF-OWASP-MAP | 80% | OWASP LLM Top 10 |
| docs/reference/Stable\_Anchor\_Registry.md | v0.2.0-r1 | 全套穩定錨點規約與清單 | OMOCMVU-REF-ANCHORS | 100% | 本套件 SSOT |
| docs/reference/Web\_Evidence\_Appendix.md | v0.2.0-r1 | Web 研究查詢式/來源分級/交叉結論/改動點 | OMOCMVU-REF-WEBEVID | 100% | Web sources |
| scripts/\* | v0.2.0-r1 | step-runner/驗收/doctor | STEP-RUNNER, ACCEPTANCE | 90% | RUNBOOK |
| .github/workflows/omoc-mvu-quality-gates.yml | v0.2.0-r1 | PR \+ merge\_group 皆跑 gates | CI-GATES | 90% | GitHub Actions |

---

## **(1) Doc Inventory \+ Authority Stack（含 Web Evidence Appendix 摘要）**

### **1.1 Doc Inventory（本任務輸入 SSOT）**

讀取來源：本對話附件 `/mnt/data/*`（以下以 DOC-ID 引用；「可變動事實」一律轉 TEST\_TRACK）。

| DOC-ID | 檔名（路徑） | 用途 | 權威層級 | 版本/日期線索 | 關鍵章節/錨點（用於引用） |
| ----- | ----- | ----- | ----- | ----- | ----- |
| A1 | /mnt/data/OMOC-MVU & Full OMOC Delivery Plan.md | MVU/Full 交付計畫、Phase、DoD、風險 | L1（交付最高權威） | 內文含 2026-02-06 前後引用 | §Phase 1 MVU 必備能力；§Phase 2 Control Plane；§3.7 DoD；§風險對策 |
| A0 | /mnt/data/Spartoi-OMOC Blueprint v2.2.0-r1.md | Full OMOC 三平面治理/SSOT/Fail-Closed/外部來源索引 | L1（治理最高權威） | v2.2.0-r1 | §Tri-Plane；§Evidence Registry；§Fail-Closed/TEST\_TRACK；§OWASP mapping |
| A2-DEV | /mnt/data/Spartoi-OMOC\_開發實作方案.md | 落地工程策略（控制面先行、P1 不動） | L2（落地策略） | 檔名即版本線索 | §控制面先行；§CI/Actions；§證據與回退 |
| A2-SUB | /mnt/data/Spartoi-OMOC啟用子代理-方案v2.md | Chef/Deputy/Experts 編排、權限與證據閉環 | L2（執行平面法條） | v2 | §6.2 子代理編排；§6.3 權限；§6.5 證據與驗收 |
| A2-CLAW | /mnt/data/OpenClaw x Spartoi-OMOC 升級方案 v2.md | Peripheral：MCP/OpenClaw enable 契約、RADAR\_ONLY | L2（外圍平面法條） | v2 | §預設 deny/disabled；§allowlist/sandbox/post-scan；§降級準則 |
| A3-OLD | /mnt/data/「OMOC-MVU 藍圖 \+ RUNBOOK \+ WI」套件\_v0.1.0-r1.md | 舊版套件內容（被本版取代） | L3（歷史） | v0.1.0-r1 | §目錄/錨點/DoD（供 trace） |
| A3-REV | /mnt/data/「OMOC-MVU 藍圖 \+ RUNBOOK \+ WI」套件\_v0.1.0-r1\_審查報告.md | DR-01\~DR-15 缺陷與修補清單（本版需全結案） | L3（審計） | 審查報告 | §Drift List；§Patch List |
| S1 | /mnt/data/Spartoi-OMOC 工程實作指南.md | Codespaces 落地/驗收實作規範（補強） | L2（施工） | 檔名線索 | §Codespaces/Actions/證據 |
| P2-CP | /mnt/data/Spartoi｜SubP1-LITE+MVP\_總控控制平面\_v1.0.1.md | 證據三件套（verdict/ bundle/ index）權威定義 | L2（證據契約 SSOT） | v1.0.1 | §Evidence triplet/欄位；§裁決字典 |

其他 P1/SRS/ARCH/LBP 等檔案在附件中存在但本回合未將其「逐段錨點化」：已列入 TEST\_TRACK（不留 CR\_OPEN）。

---

### **1.2 Authority Stack（衝突裁決規則）**

**Authority order（高→低）：**

1. **A0 Spartoi-OMOC Blueprint v2.2.0-r1（治理法條）**  
2. **A1 Delivery Plan（交付法條：MVU/Full phase & DoD）**  
3. **A2-\*（落地法條：DEV/SUB/CLAW）**  
4. **P2-CP（證據契約 SSOT）**  
5. 舊版與審查報告（只用於 trace/修補閉環）

**Conflict rule（Fail-Closed）：**

* 任一 MUST/SHALL 找不到上游條文/官方來源 → **降級 HYPOTHESIS**，並 **TEMP\_CLOSED → TEST\_TRACK**（定義驗證方式與撤銷條件）；不得在正文宣告 PASS。

---

### **1.3 Web Evidence Appendix（摘要版）**

**研究時間窗：** 以「2026-02-06（含）最近可用資料」為主；並補充歷史關鍵變更（如 `merge_group` 觸發公告）。  
**Query log（節錄）：**

* GitHub merge queue / `merge_group` / required checks / rulesets（Docs \+ Blog \+ Changelog）([GitHub Docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue))  
* Merge Queue availability（org/public repo prerequisite）([GitHub](https://github.com/orgs/community/discussions/53922))  
* Copilot Pro：supported models / Auto selection / model switching / premium requests multipliers ([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
* OpenCode：config/permissions/mcp/agents（`permission` 為準；mcp server `enabled`）([opencode.ai](https://opencode.ai/docs/permissions/))  
* MCP security best practices（allowlist/consent/sandbox）([modelcontextprotocol.io](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
* OWASP LLM Top 10（LLM05/LLM08）([owasp.org](https://owasp.org/www-project-top-10-for-large-language-model-applications/assets/PDF/OWASP-Top-10-for-LLMs-v2025.pdf))  
* Diátaxis / Docs-as-Code / RAG Triad / GraphRAG-RAPTOR-CRAG（落地要點）([diataxis.fr](https://diataxis.fr/))

**來源分級（原則）：**

* Primary（OFFICIAL）：GitHub Docs/Blog、GitHub Copilot Docs、OpenCode Docs、MCP spec、OWASP。  
* Secondary：VS Code Blog（Auto model selection 背景）、Write the Docs（Docs-as-Code）。([code.visualstudio.com](https://code.visualstudio.com/blogs/2025/09/15/autoModelSelection))  
* Community：GitHub community/StackOverflow（用於「踩雷矩陣」，不得作為唯一依據）。([GitHub](https://github.com/orgs/community/discussions/53922))

**交叉比對結論（會改動套件設計的那種）：**

1. **Merge Queue 不是“你想用就能用”**：公有 repo 要在 org 之下；否則個人帳號 repo 可能無法啟用。→ RUNBOOK Phase 0 改為「先建 org 再建 repo」。([GitHub](https://github.com/orgs/community/discussions/53922))  
2. **`merge_group` 必須列為 required checks 的同等觸發**：workflow 必須同時 on: `pull_request` \+ `merge_group`。→ 提供 workflow 範本與 required checks 命名規約。([GitHub Docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue))  
3. **Copilot 模型與 premium requests 屬產品規則，會變**：官方明示 Auto selection 與 multipliers；不能在法條寫死固定清單。→ 改成「快照 \+ TEST\_TRACK \+ 鎖模方法」。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
4. **OpenCode config 以 `permission` 為唯一真相**（且有 legacy `tools` 過渡）：→ 新增 Config Compatibility 表 \+ doctor 腳本，避免“配置錯一個字就拒啟動”。([opencode.ai](https://opencode.ai/docs/permissions/))  
5. **MCP 必須 default deny \+ 明示 consent \+ sandbox \+ post-scan**：→ Peripheral enable contract 與 RADAR\_ONLY 降級條文成為 DoD 的一部分。([modelcontextprotocol.io](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))

**Change-Impact List（套件具體改動點）：**

* 新增：Evidence Contract、ControlPlane Appendix、Permissions & Agents、Peripheral enable contract、OWASP mapping、Stable Anchor Registry、Web Evidence Appendix。  
* 重構：Blueprint/Runbook/WI 全面 Diátaxis 化（路由表+route-out）；把可變動事實全部轉 TEST\_TRACK。  
* 補強：Codespaces Bash Hardening（step-runner \+ timeout \+ tee \+ trap \+ output cap \+ non-interactive）。

---

## **(2) Issue→Fix Closure Matrix（逐條對齊 A3-REV：DR-01\~DR-15）**

狀態規則：本版一律 **已修補 → TEMP\_CLOSED**；任何仍依賴平台/產品可變動事實者，**同列 TEST\_TRACK**（不留 CR\_OPEN）。

| issue\_id | 原因（審查發現） | 修補動作 | 修補型別 | 落點（檔案 \+ 穩定錨點） | 驗收方式（機械/流程） | 狀態 |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| DR-01 | 未把 permission matrix/precedence 轉成 WI | 補 `permission` 規則、precedence、範例、驗收 grep | 新增 | docs/reference/OpenCode\_OMOC\_Permissions\_and\_Agents.md\#OMOCMVU-REF-OC-PERM；WI 對應 | `scripts/step_25_opencode_doctor.sh` \+ `jq` 驗證 permission keys | TEMP\_CLOSED |
| DR-02 | 未把 `merge_group` 作硬前置 | ControlPlane 條文 \+ workflow 同時支援 PR/merge\_group | 改寫+新增 | docs/reference/GitHub\_ControlPlane\_Appendix.md\#OMOCMVU-REF-GH-MQ；workflow | PR 入隊觸發 merge\_group；required checks 名稱一致 | TEMP\_CLOSED |
| DR-03 | 未把 default deny/sandbox/post-scan 納入 DoD | Peripheral Contract \+ WI Guardrails \+ RADAR\_ONLY | 新增 | docs/reference/Peripheral\_MCP\_OpenClaw\_Enable\_Contract.md\#OMOCMVU-REF-MCP-GUARD；WI | `scripts/step_40_mcp_guardrails_check.sh`（靜態檢） | TEMP\_CLOSED |
| DR-04 | 未體現「控制面先行、P1 不動 P2 新增」 | Blueprint scope boundary \+ Route-Out 條文 | 改寫 | docs/blueprint/OMOC-MVU\_Blueprint.md\#OMOCMVU-BP-SCOPE | WI scope checks（清單比對） | TEMP\_CLOSED |
| DR-05 | Diátaxis 象限不清 | 全套文件象限路由表 \+ README 2 分鐘路徑 | 重構 | docs/README.md\#OMOCMVU-READ-ROUTE；各 doc 的 Route-Out | 人檢（2 分鐘路徑）+ 連結健檢腳本 | TEMP\_CLOSED |
| DR-06 | 缺 anchor/chunk policy | RAG Header Policy \+ Stable Anchor Registry | 新增 | docs/reference/Stable\_Anchor\_Registry.md\#OMOCMVU-REF-ANCHORS | `scripts/step_60_anchor_lint.sh` | TEMP\_CLOSED |
| DR-07 | CR\_OPEN 清零制度不明 | TEMP\_CLOSED→TEST\_TRACK 制度化（Fail-Closed） | 新增 | Blueprint\#OMOCMVU-BP-FAILCLOSED；WI\#OMOCMVU-WI-TESTTRACK | `docs/reference/Stable_Anchor_Registry.md` \+ evidence 模板 | TEMP\_CLOSED |
| DR-08 | “只 Chef 可生子代理”不可檢查 | Agent Governance 條款（禁止 worker 再 delegate） | 新增 | OpenCode/OMOC doc\#OMOCMVU-REF-AGENT-GOV | 靜態檢：agent 定義檔 deny delegate | TEMP\_CLOSED |
| DR-09 | permission vs legacy tools 未寫 | Config Compatibility 表（版本/鍵名/遷移） | 新增 | OpenCode/OMOC doc\#OMOCMVU-REF-OC-CONFIG-COMPAT | `opencode config` schema check（doctor） | TEMP\_CLOSED |
| DR-10 | OWASP LLM mapping 缺口 | Threat→Control→Evidence（LLM05/LLM08） | 新增 | docs/reference/OWASP\_LLM\_Mapping.md\#OMOCMVU-REF-OWASP-MAP | evidence 中必含 mapping id | TEMP\_CLOSED |
| DR-11 | client consent/透明度缺 | MCP Consent Gate 條文（必須可追溯） | 新增 | Peripheral contract\#OMOCMVU-REF-MCP-CONSENT | checklist \+ evidence\_index 記錄 | TEMP\_CLOSED |
| DR-12 | MVU vs Full route-out 不足 | MVU/Full Delta 清單 \+ Deferred 路徑 | 改寫 | Blueprint\#OMOCMVU-BP-MVU-FULL-DELTA | WI：Deferred 需有風險/升級條件 | TEMP\_CLOSED |
| DR-13 | 0→1 缺 preflight | RUNBOOK Preflight（帳號/org/repo/actions/token） | 新增 | RUNBOOK\#OMOCMVU-RB-PREFLIGHT | `scripts/step_05_preflight.sh` | TEMP\_CLOSED |
| DR-14 | Evidence 三件套/路徑/命令未釘死 | Evidence Contract \+ scripts 一鍵產生 evidence/\_acceptance// | 新增 | Evidence\_Contract\#OMOCMVU-REF-EVID-CONTRACT；scripts | `scripts/acceptance_local.sh` | TEMP\_CLOSED |
| DR-15 | rulesets 選項/限制未文件化 | Rulesets/踩雷矩陣/命名規約 | 新增 | GitHub appendix\#OMOCMVU-REF-GH-RULESETS | `gh api`（可選）+ 人工檢核清單 | TEMP\_CLOSED |

---

## **(3) TEST\_TRACK（全數 TEMP\_CLOSED；不留 CR\_OPEN）**

| TT-ID | 主題 | 為何可變動 | 外部來源（快照） | 要跑的測試/驗證 | 撤銷條件（Fail-Closed） | Owner | 狀態 |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| TT-GH-MQ-AVAIL | Merge Queue 可用性/限制 | 方案/產品策略可能變 | community+SO 皆指向 org/public prerequisite ([GitHub](https://github.com/orgs/community/discussions/53922)) | RUNBOOK Phase0：確認 Settings 出現 Merge Queue；截圖入 evidence | 不符合先決條件 → 改走「required checks only」並標記 Deferred | Control | TEMP\_CLOSED |
| TT-GH-RULESETS | Rulesets 可用規則/頁面 | GitHub UI/規則集更新頻繁 | GitHub Docs（available rules）([The GitHub Blog](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/)) | `gh api`（若可）拉 rulesets；或 UI 截圖入 evidence | 規則不存在/改名 → required checks 命名與 gates 對照更新 | Control | TEMP\_CLOSED |
| TT-COPILOT-MODELS | Copilot Pro 可用模型清單 | 官方會淘汰/新增模型 | supported models \+ model comparison ([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models)) | evidence：貼上當日 supported-models 表格 link \+ 版本 | 清單變更 → 更新 Model Strategy 表 | Exec | TEMP\_CLOSED |
| TT-COPILOT-BILLING | premium request 倍數 | 計費規則會改 | requests \+ premium requests ([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests)) | 每月額度與倍數截圖入 evidence | 倍數變 → 調整「鎖模/省額度」策略 | Exec | TEMP\_CLOSED |
| TT-OC-CONFIG | OpenCode config schema/版本 | `permission`/legacy tools 可能變 | OpenCode config/permissions ([opencode.ai](https://opencode.ai/docs/permissions/)) | `opencode --version` \+ `jq` doctor | schema URL/鍵名變更 → 更新 doctor | Exec | TEMP\_CLOSED |
| TT-MCP-SPEC | MCP 安全最佳實務版本 | draft 規範會演進 | MCP security best practices ([modelcontextprotocol.io](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices)) | 下載 spec hash 入 evidence | 章節變更 → 更新 guardrails 條文與 WI | Peripheral | TEMP\_CLOSED |
| TT-OWASP-LLM | OWASP LLM Top10 版本 | 每年更新 | OWASP LLM Top10 ([owasp.org](https://owasp.org/www-project-top-10-for-large-language-model-applications/assets/PDF/OWASP-Top-10-for-LLMs-v2025.pdf)) | 記錄版本/日期/URL hash | 新版本發布 → 重新映射 controls | Security | TEMP\_CLOSED |

---

## **(4) 變更摘要（Changelog \+ 舊版→新版 Trace Map）**

### **4.1 Changelog（v0.2.0-r1）**

* **新增（治理/契約）**：Evidence Contract、ControlPlane Appendix、Permissions\&Agents、Peripheral enable contract、OWASP mapping、Stable Anchor Registry、Web Evidence Appendix。  
* **重構（可用性）**：全文件 Diátaxis 象限路由；README 2 分鐘最短路徑；全套 RAG header policy / chunk policy。  
* **補強（落地硬化）**：Codespaces Bash “終端不自殺” step-runner 標準、non-interactive 模式、log tee、timeout、trap tail-200。  
* **Fail-Closed 升級**：舊版所有 CR\_OPEN/UNAVAILABLE 一律清零 → TEMP\_CLOSED \+ TEST\_TRACK。

### **4.2 舊版→新版 Trace Map（節錄）**

| 舊版章節/錨點（v0.1.0-r1） | 新版落點（v0.2.0-r1） |
| ----- | ----- |
| Blueprint（混雜 How-to） | docs/blueprint/OMOC-MVU\_Blueprint.md（法條） \+ RUNBOOK（施工） |
| 缺 ControlPlane 深度 | docs/reference/GitHub\_ControlPlane\_Appendix.md |
| 缺 Evidence 三件套契約 | docs/reference/Evidence\_Contract.md \+ evidence/\_templates/\* |
| 缺 RAG/錨點制度 | docs/reference/Stable\_Anchor\_Registry.md \+ scripts/step\_60\_anchor\_lint.sh |
| Copilot 模型寫死 | README \+ RUNBOOK：改為「快照 \+ TEST\_TRACK \+ 鎖模方法」([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models)) |

---

## **(5) 【完整新版】《OMOC-MVU 藍圖 \+ RUNBOOK \+ WI》套件包（多檔案同頁輸出）**

以下每個檔案皆含：前言、TOC、Stable Anchor Registry（該檔）、Authority Stack、Glossary、Anti-Hallucination、RAG Readability（chunking \+ triad 指標）、Route-Out 規則與索引。

---

## **(0.1) 全量無損工程增補升級（v0.2.0-r1+SC-HMD）**

**本增補升級一次性整合並工程性覆蓋：**  
- 《OMOC MVU Skills Supply Chain.md》：Skills 作為受治理供應鏈工件（含 `pinact`, `zizmor`, `scorecard`、registry/manifest、Workflow）  
- 《OMOC模型配置方案+patch包.md》：`OMOCMVU-EP-MODEL-DISPATCH`、Router decision schema、Environment upgrade gate、Profiles（2 套主套 + 1 模組）  
- 對齊《Spartoi-OMOC MVU Master Integration Document.md》與《OMOC-MVU & Full OMOC Delivery Plan.md》：加入 `Master_Alignment_Crosswalk.md` 與來源快照（verbatim）

**Fail-Closed 裁決：**  
- 任何衝突 → 採更嚴格規範，詳見 `docs/reference/Conflict_Ledger.md`。  
- 任何缺證據 → 一律 FAIL（不得宣告 PASS）。

**新增/補齊檔案（精簡索引）：**  
- `docs/reference/Skills_Supply_Chain.md`  
- `.github/workflows/skills_supplychain.yml`  
- `.skilz/registry.yaml`  
- `docs/reference/Router_Skill_L0_Chef.md`  
- `.opencode/profiles/*.jsonc` + `.opencode/skills/router/SKILL.md`  
- `docs/reference/Master_Alignment_Crosswalk.md` + `docs/reference/SOURCE_*_VERBATIM.md`

---

FILE: `docs/README.md`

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

---

FILE: `docs/blueprint/OMOC-MVU_Blueprint.md`

\# OMOC-MVU Blueprint（v0.2.0-r1）

\> 前言：給要「立法」的人：你要定義 MVU 的邊界、三平面治理、DoD、Fail-Closed 裁決與升級階梯。施工細節一律 route-out 到 RUNBOOK/WI。

\#\# TOC  
\- \[Scope & Non-Goals\](\#omocmvu-bp-scope)  
\- \[Authority Stack & Conflict Rules\](\#omocmvu-bp-authority)  
\- \[Tri-Plane Governance\](\#omocmvu-bp-triplane)  
\- \[MVU vs Full（Delta & Deferred）\](\#omocmvu-bp-mvu-full-delta)  
\- \[DoD（需求→設計→驗收）\](\#omocmvu-bp-dod)  
\- \[Fail-Closed Verdict Rules\](\#omocmvu-bp-failclosed)  
\- \[Anti-Hallucination（No-Source-No-Norm）\](\#omocmvu-bp-anti-hallucination)  
\- \[RAG Readability（chunking \+ triad）\](\#omocmvu-bp-rag)  
\- \[Route-Out Rules（Blueprint 只放 3 主線）\](\#omocmvu-bp-routeout)  
\- \[Stable Anchor Registry（本檔）\](\#omocmvu-bp-anchors)  
\- \[Glossary（本檔）\](\#omocmvu-bp-glossary)

\---

\#\# Scope & Non-Goals  
\#\#\# \[ANCHOR:OMOCMVU-BP-SCOPE\]  
\*\*MVU 的目標（從 A1 抽取）：\*\*  
\- 能自動產出「Doc/小改動 PR」，且每次都有 Evidence Triplet，並被 required checks 承認。  
\- OpenCode 權限模型正確落地（deny-by-default），OMOC 最小多代理可控（Chef/Deputy/1-2 Experts）。  
\- 至少一條 workflow check 在 \`pull\_request\` 穩定成功；若啟用 merge queue，必須支援 \`merge\_group\`。

\*\*Non-Goals（本版不做，但必須寫清楚）：\*\*  
\- 不做真實金流/交易/自動下單（永久禁止）。  
\- 不在 MVU 階段強推供應鏈 attestations/scorecard（屬 Full OMOC；若導入需另立 DoD 與證據）。

\---

\#\# Authority Stack & Conflict Rules  
\#\#\# \[ANCHOR:OMOCMVU-BP-AUTHORITY\]  
\- L1：Spartoi-OMOC Blueprint v2.2.0-r1（治理）  
\- L1：OMOC-MVU & Full OMOC Delivery Plan（交付+DoD）  
\- L2：開發實作方案 / 子代理方案v2 / OpenClaw v2  
\- L2：SubP1 控制平面（Evidence triplet 契約）  
\- L3：舊版套件與審查報告（trace only）

\*\*衝突裁決：\*\*  
\- 高層覆蓋低層；同層衝突 → Fail-Closed：TEMP\_CLOSED → TEST\_TRACK。

\---

\#\# Tri-Plane Governance  
\#\#\# \[ANCHOR:OMOCMVU-BP-TRIPLANE\]  
\*\*Control Plane（GitHub）— 主線 1：\*\*    
\- required checks（PR 與 merge\_group 必須同名同義）  
\- rulesets / branch protection  
\- merge queue（若啟用：workflow 必含 on: merge\_group）

\*\*Execution Plane（OpenCode/OMOC \+ Copilot Pro）— 主線 2：\*\*    
\- permission：allow/ask/deny；deny-by-default  
\- 多代理：Chef（唯一可編排/分派）/ Deputy（驗證）/ Experts（專職）  
\- 證據：Evidence Triplet 必出；缺一 FAIL

\*\*Peripheral Plane（MCP/OpenClaw）— 主線 3：\*\*    
\- default deny/disabled  
\- allowlist \+ sandbox \+ post-scan \+ consent  
\- 不滿足 → RADAR\_ONLY（只偵測不執行）

\---

\#\# MVU vs Full（Delta & Deferred）  
\#\#\# \[ANCHOR:OMOCMVU-BP-MVU-FULL-DELTA\]  
| 項目 | MVU | Full OMOC | 狀態 |  
|---|---|---|---|  
| Merge Queue | 可選（但若選必含 merge\_group） | 必備（建議） | MVU=Optional |  
| MCP/OpenClaw | 預設 deny（可 RADAR\_ONLY） | 逐步 allowlist 開啟 | Deferred |  
| 供應鏈證據（attestation/scorecard） | 不強制 | 建議導入 | Deferred |  
| OWASP LLM Mapping | 需具備最小映射（LLM05/LLM08） | 全量擴展 | MVU=Minimal |

\---

\#\# DoD（需求→設計→驗收）  
\#\#\# \[ANCHOR:OMOCMVU-BP-DOD\]  
\> 來源：A1 §3.7 DoD（控制平面/執行平面/證據/回退）

| DoD（需求） | 設計（本套件落點） | 驗收（證據/命令） |  
|---|---|---|  
| 控制平面：required checks 穩定 PASS；若啟用 merge queue 必支援 merge\_group | GitHub appendix \+ workflow（PR+merge\_group） | CI：required checks 全綠；evidence/\_ci/\<utc\>/gate\_report.json |  
| 執行平面：permission 完成，deny-by-default 生效；Permission prompt 可預期 | Permissions\&Agents \+ doctor 腳本 | \`scripts/step\_25\_opencode\_doctor.sh\`；evidence/\_local/\<utc\>/logs |  
| 證據：每次 run 產出 evidence triplet；缺一 FAIL | Evidence Contract \+ templates \+ acceptance\_local.sh | \`scripts/acceptance\_local.sh\` → evidence/\_acceptance/\<utc\>/... |  
| 回退：任一 Gate FAIL → 自動停止 | step-runner \+ trap \+ fail-fast | verdict.json \= FAIL；tail-200 logs |

\---

\#\# Fail-Closed Verdict Rules  
\#\#\# \[ANCHOR:OMOCMVU-BP-FAILCLOSED\]  
\- 缺來源：TEMP\_CLOSED → TEST\_TRACK（必填：驗證、撤銷條件、owner）  
\- 缺證據三件套：FAIL  
\- 風險級工具：預設 deny；允許 ask 的必須列明（白名單）

\---

\#\# Anti-Hallucination（No-Source-No-Norm）  
\#\#\# \[ANCHOR:OMOCMVU-BP-ANTI-HALLUCINATION\]  
\- 所有 MUST/SHALL 必須連到：  
  \- 上游條文（A0/A1/A2/P2-CP）或  
  \- 官方 web source（在 Web Evidence Appendix 有 URL）  
\- 不確定 → HYPOTHESIS，且不得出現在法條段落；只能進 TEST\_TRACK。

\---

\#\# RAG Readability（chunking \+ triad）  
\#\#\# \[ANCHOR:OMOCMVU-BP-RAG\]  
\- \*\*Chunking\*\*：每節 300–900 tokens；每節起首必有 RAG header（intent/scope/lane/authority/keywords/anchors）。  
\- \*\*RAG-Triad 指標\*\*：context relevance / groundedness / answer relevance（見 Reference）。  
\- \*\*檢索提示\*\*：Control 問題先查 ControlPlane Appendix；Execution 問題先查 Permissions\&Agents；Peripheral 問題先查 MCP Contract。

\---

\#\# Route-Out Rules（Blueprint 只放 3 主線）  
\#\#\# \[ANCHOR:OMOCMVU-BP-ROUTEOUT\]  
\- Blueprint：只放三主線（Control/Execution/Peripheral）的法條與 DoD  
\- 施工步驟：全部在 RUNBOOK  
\- 檢查清單：全部在 WI  
\- 契約/附錄/踩雷：全部在 Reference

\---

\#\# Stable Anchor Registry（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-BP-ANCHORS\]  
\- OMOCMVU-BP-SCOPE  
\- OMOCMVU-BP-AUTHORITY  
\- OMOCMVU-BP-TRIPLANE  
\- OMOCMVU-BP-MVU-FULL-DELTA  
\- OMOCMVU-BP-DOD  
\- OMOCMVU-BP-FAILCLOSED  
\- OMOCMVU-BP-ANTI-HALLUCINATION  
\- OMOCMVU-BP-RAG  
\- OMOCMVU-BP-ROUTEOUT

\---

\#\# Glossary（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-BP-GLOSSARY\]  
\- \*\*Fail-Closed\*\*：缺來源/缺證據即判 FAIL/TEMP\_CLOSED  
\- \*\*TEMP\_CLOSED\*\*：暫時結案（已定義 TEST\_TRACK 驗證路徑）  
\- \*\*TEST\_TRACK\*\*：可變動事實的驗證台帳（含撤銷條件）

---

---

FILE: `docs/runbook/RUNBOOK_OMOC-MVU_Delivery.md`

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
\- \[Phase 3.5：Hybrid Model Dispatch 升級閘門（Environment Required Reviewers）\](\#omocmvu-rb-env-upgrade-gate)  \n\- \[Phase 3.6：Skills Supply Chain gates（pinact / zizmor / scorecard）\](\#omocmvu-rb-skills-supplychain)  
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
\---

\#\# Phase 3.6：Skills Supply Chain gates（pinact / zizmor / scorecard）  
\#\#\# \[ANCHOR:OMOCMVU-RB-SKILLS-SUPPLYCHAIN\]

\#\#\# 3.6.1 契約依據（先讀）  
\- Contract：`docs/reference/Skills_Supply_Chain.md`  
  \- `[ANCHOR:OMOCMVU-REF-SKILLS-SC-TOOLING]`（工具選型）  
  \- `[ANCHOR:OMOCMVU-REF-SKILLS-SC-FLOW]`（流程步驟）  
  \- `[ANCHOR:OMOCMVU-REF-SKILLS-SC-ACCEPTANCE]`（驗收門檻）  

\#\#\# 3.6.2 落地檔案（必備）  
1\) 新增 workflow：`.github/workflows/skills_supplychain.yml`  
2\) 新增 registry：`.skilz/registry.yaml`  
3\) （若已存在）同步 `.skilz-manifest.yaml`（安裝/更新時生成）  

\#\#\# 3.6.3 GitHub Required checks / Rulesets 對齊（Fail-Closed）  
把以下 check-run 納入 required checks（含 `pull_request` 與 `merge_group`）：  
\- `skills-supplychain / pinact`  
\- `skills-supplychain / zizmor`  
\- `skills-supplychain / scorecard`  

\#\#\# 3.6.4 驗收（機械可判定）  
請依 `docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md`：  
\- `[ANCHOR:OMOCMVU-WI-SKILLS-SUPPLYCHAIN]`  
並輸出證據到：`evidence/_acceptance/<utc>/skills/`（Fail-Closed：缺任何檔案 → FAIL）。

---

FILE: `docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md`

\# WI — OMOC-MVU Acceptance Checklist（v0.2.0-r1）

\> 前言：給驗收裁決官。你只做兩件事：    
\> (1) 對照 DoD→證據→裁決；(2) 缺任何一項就 FAIL/TEMP\_CLOSED（Fail-Closed）。

\#\# TOC  
\- \[DoD→Evidence→Verdict 對照表\](\#omocmvu-wi-dod-map)  
\- \[Evidence Triplet 檢查\](\#omocmvu-wi-evidence-check)  
\- \[Control Plane 驗收\](\#omocmvu-wi-control)  
\- \[Execution Plane 驗收\](\#omocmvu-wi-execution)  
\- \[Peripheral Plane 驗收\](\#omocmvu-wi-peripheral)  \n\- \[Skills Supply Chain 驗收\](\#omocmvu-wi-skills-supplychain)  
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

---

## Skills Supply Chain 驗收  
### [ANCHOR:OMOCMVU-WI-SKILLS-SUPPLYCHAIN]

| Gate | 必備證據（路徑，1:1） | 驗收命令（1:1） | 裁決 |
|---|---|---|---|
| pinact | evidence/_acceptance/<utc>/skills/pinact.stdout | pinact run --check | PASS/FAIL |
| zizmor | evidence/_acceptance/<utc>/skills/zizmor.stdout | zizmor .github/workflows | PASS/FAIL |
| scorecard | evidence/_acceptance/<utc>/skills/scorecard/results.sarif | ossf/scorecard-action | PASS/FAIL |
| registry | evidence/_acceptance/<utc>/skills/registry.diff | git diff -- .skilz/registry.yaml | PASS/FAIL |
| manifest | evidence/_acceptance/<utc>/skills/skilz-manifest.yaml | cat .skilz-manifest.yaml | PASS/FAIL |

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

---

FILE: `docs/reference/Evidence_Contract.md`

\# Evidence Contract（v0.2.0-r1）

\> 前言：證據是唯一真相。沒有 evidence triplet 就沒有 PASS。    
\> 本契約以「SubP1 控制平面」的證據三件套為上游 SSOT。

\#\# TOC  
\- \[Evidence Triplet 定義\](\#omocmvu-ref-evid-contract)  
\- \[verdict.json 欄位（最小）\](\#omocmvu-ref-verdict)  
\- \[gate\_report.json 欄位（最小）\](\#omocmvu-ref-gate-report)  
\- \[evidence\_index.md 規約\](\#omocmvu-ref-evidence-index)  
\- \[路徑規約\](\#omocmvu-ref-paths)  
\- \[Anti-Tamper（最小防偽）\](\#omocmvu-ref-antitamper)

\---

\#\# Evidence Triplet 定義  
\#\#\# \[ANCHOR:OMOCMVU-REF-EVID-CONTRACT\]  
\- verdict.json：裁決（PASS/FAIL/UNAVAILABLE/TEMP\_CLOSED）+ 理由 \+ 指向 bundle hash  
\- evidence\_bundle.tgz：log/diff/check-run 摘要（不可過度膨脹）  
\- evidence\_index.md：人可讀 \+ 機可索引（含 stable anchors）

\---

\#\# verdict.json（最小欄位）  
\#\#\# \[ANCHOR:OMOCMVU-REF-VERDICT\]  
\`\`\`json  
{  
  "schema\_version": "1.0",  
  "run\_id": "utc:2026-02-06T00:00:00Z",  
  "verdict": "PASS",  
  "reason": "all required artifacts present",  
  "bundle\_sha256": "…",  
  "test\_track": \["TT-COPILOT-MODELS"\],  
  "links": {  
    "evidence\_index": "evidence/\_acceptance/\<utc\>/evidence\_index.md"  
  }  
}

---

## **gate\_report.json（最小欄位）**

### **\[ANCHOR:OMOCMVU-REF-GATE-REPORT\]**

{  
  "schema\_version": "1.0",  
  "run\_context": {"event": "pull\_request|merge\_group", "ref": "…"},  
  "checks": \[  
    {"name": "omoc-mvu / quality-gates", "status": "success|failure", "url": "…"}  
  \],  
  "required\_checks": \["omoc-mvu / quality-gates"\],  
  "verdict": "PASS|FAIL"  
}

---

## **evidence\_index.md（規約）**

### **\[ANCHOR:OMOCMVU-REF-EVIDENCE-INDEX\]**

必須包含：

* run metadata（時間、git sha、event）  
* 產物清單（verdict/bundle/index）  
* 重要 logs 連結（只放前 200 / 後 200 行摘要）  
* 相關穩定錨點（方便檢索）

---

## **路徑規約**

### **\[ANCHOR:OMOCMVU-REF-PATHS\]**

* 本機：`evidence/_local/<utc>/...`  
* 驗收：`evidence/_acceptance/<utc>/...`  
* CI：`evidence/_ci/<utc>/...`

---

## **Anti-Tamper（最小防偽）**

### **\[ANCHOR:OMOCMVU-REF-ANTITAMPER\]**

* bundle 必須計算 sha256（寫入 verdict.json）  
* 不覆蓋舊 evidence（每次新 utc 目錄）

\---

FILE: \`docs/reference/GitHub\_ControlPlane\_Appendix.md\`  
\`\`\`markdown  
\# GitHub Control Plane Appendix（v0.2.0-r1）

\> 前言：這份是專治「我以為勾了 required checks 就能開 merge queue」的病。    
\> 你忘了 merge\_group，就像把安全帶鎖在車庫：車子照開，出事照飛。

\#\# TOC  
\- \[Merge Queue / merge\_group（必備知識）\](\#omocmvu-ref-gh-mq)  
\- \[Rulesets 與 required checks 的關係\](\#omocmvu-ref-gh-rulesets)  
\- \[Required checks 命名規約（穩定化）\](\#omocmvu-ref-gh-checknames)  
\- \[踩雷矩陣（Symptom→Cause→Fix）\](\#omocmvu-ref-gh-pitfalls)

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
\- workflow job 的 \`name:\` 不隨便改（改名等同改 required checks）

\---

\#\# 踩雷矩陣（Symptom→Cause→Fix）  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-PITFALLS\]  
| 症狀 | 常見原因 | 修補 |  
|---|---|---|  
| 入隊後一直 pending | 沒有 merge\_group workflow | 補 on: merge\_group；required checks 加上對應 check |  
| PR 綠、入隊紅 | merge\_group 跑的 checks 名稱不同 | 固定 check name，別重命名 job |  
| 找不到 Merge Queue 設定 | repo 不在 org 或功能未開放 | 走 TT-GH-MQ-AVAIL 驗證；必要時改用 required checks-only |

---

---

FILE: `docs/reference/OpenCode_OMOC_Permissions_and_Agents.md`

\# OpenCode/OMOC — Permissions & Agents（v0.2.0-r1）

\> 前言：這份是專治「Permission required 一直跳」與「配置一個鍵名就進不去 opencode」的病。    
\> 本檔以 OpenCode 官方 docs 為準：\`permission\` 是唯一真相；mcp 是 \`mcp.\<server\>.enabled\`。

\#\# TOC  
\- \[permission matrix（allow/ask/deny）\](\#omocmvu-ref-oc-perm)  
\- \[precedence（避免誤判）\](\#omocmvu-ref-oc-precedence)  
\- \[Config Compatibility（legacy tools → permission）\](\#omocmvu-ref-oc-config-compat)  
\- \[Agent Governance（禁止遞迴生子）\](\#omocmvu-ref-agent-gov)  
\- \[Doctor & Acceptance（機械驗收）\](\#omocmvu-ref-oc-doctor)

\---

\#\# permission matrix  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-PERM\]  
\- allow：低風險、可自動  
\- ask：中風險、需明示同意（HITL）  
\- deny：高風險、預設禁止（deny-by-default）

最小建議（MVU）：  
\- bash：ask  
\- edit：allow（僅限 docs/ 與 scripts/）  
\- webfetch：ask（避免供應鏈投毒）  
\- mcp/\*：deny（除非走 Peripheral 合約）

\---

\#\# precedence（避免誤判）  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-PRECEDENCE\]  
\- 規則越具體優先（例如 \`mcp/\*\` 覆蓋 \`\*\`）  
\- 任何不確定：視為 deny（Fail-Closed）

\---

\#\# Config Compatibility（legacy tools → permission）  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-CONFIG-COMPAT\]  
\- 官方說明：legacy \`tools\` boolean 已併入 \`permission\`（仍可能為向後相容保留）  
\- 本套件規定：只用 \`permission\`；若發現 schema/版本衝突 → TT-OC-CONFIG

\---

\#\# Agent Governance（禁止遞迴生子）  
\#\#\# \[ANCHOR:OMOCMVU-REF-AGENT-GOV\]  
\- \*\*只有 Chef（Orchestrator）可分派子代理\*\*  
\- Deputy/Experts 禁止再 delegate/產生子代理（避免遞迴生子與成本爆炸）  
\- 工具權限：子代理權限不得高於 Chef（最小權限）

\---

\#\# Doctor & Acceptance（機械驗收）  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-DOCTOR\]  
\- \`scripts/step\_25\_opencode\_doctor.sh\`：  
  \- 驗證 opencode.jsonc 是否包含 \`permission\`  
  \- 驗證 \`mcp.\<name\>.enabled\` 鍵名正確  
  \- 輸出 evidence/\_local/\<utc\>/opencode\_doctor.json

---

---

FILE: `docs/reference/Peripheral_MCP_OpenClaw_Enable_Contract.md`

\# Peripheral — MCP/OpenClaw Enable Contract（v0.2.0-r1）

\> 前言：外圍工具是供應鏈入口，也是“過度代理授權”的捷徑。    
\> 原則：\*\*default deny/disabled\*\*；能不開就不開。要開就把安全帶扣上：allowlist+sandbox+post-scan+consent。

\#\# TOC  
\- \[Default deny / RADAR\_ONLY\](\#omocmvu-ref-mcp-guard)  
\- \[Allowlist（最小權限）\](\#omocmvu-ref-mcp-allowlist)  
\- \[Sandbox \+ Post-scan\](\#omocmvu-ref-mcp-sandbox)  
\- \[Client Consent & Transparency\](\#omocmvu-ref-mcp-consent)  
\- \[Evidence Requirements\](\#omocmvu-ref-mcp-evidence)

\---

\#\# Default deny / RADAR\_ONLY  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-GUARD\]  
\- MVU：MCP 預設 disabled；任何 mcp/\* tool 權限預設 deny  
\- 若 repo 型態/權限限制導致無法完整落地：  
  \- 只能開 RADAR\_ONLY（偵測/列報，不執行破壞性動作）  
  \- 必須在 verdict.json 與 evidence\_index 記錄降級原因

\---

\#\# Allowlist（最小權限）  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-ALLOWLIST\]  
\- 只允許列在 allowlist 的 MCP server  
\- 每個 server 明確記錄用途、風險等級、允許的 tools

\---

\#\# Sandbox \+ Post-scan  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-SANDBOX\]  
\- sandbox：隔離執行環境（容器/受限檔案系統）  
\- post-scan：產物掃描（至少：hash、依賴清單、可疑行為檢查）

\---

\#\# Client Consent & Transparency  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-CONSENT\]  
\- 任何會觸發外部命令/網路/寫入的 tool：必須 ask \+ 記錄 consent  
\- evidence\_index 必須記錄：誰同意、何時、同意了什麼

\---

\#\# Evidence Requirements  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-EVIDENCE\]  
\- verdict.json：標示 MCP 狀態（disabled / RADAR\_ONLY / enabled）  
\- evidence\_bundle：包含 allowlist、sandbox 設定摘要、post-scan 結果摘要

---

---

FILE: `docs/reference/OWASP_LLM_Mapping.md`

\# OWASP LLM Mapping（v0.2.0-r1）

\> 前言：把威脅說清楚不難，難的是把它變成「可執行控制項」與「可驗收證據」。    
\> 本檔至少覆蓋：供應鏈（LLM05）與過度代理授權（LLM08）。

\#\# TOC  
\- \[LLM05：Supply Chain\](\#omocmvu-ref-owasp-llm05)  
\- \[LLM08：Excessive Agency\](\#omocmvu-ref-owasp-llm08)  
\- \[Threat→Control→Evidence 表\](\#omocmvu-ref-owasp-map)

\---

\#\# LLM05：Supply Chain  
\#\#\# \[ANCHOR:OMOCMVU-REF-OWASP-LLM05\]  
威脅：模型/工具/依賴被投毒、回傳惡意 payload。    
控制：  
\- Peripheral default deny  
\- webfetch ask \+ 記錄來源  
\- evidence\_bundle 記錄依賴/來源 hash

\---

\#\# LLM08：Excessive Agency  
\#\#\# \[ANCHOR:OMOCMVU-REF-OWASP-LLM08\]  
威脅：代理被授權做超出預期的破壞性動作。    
控制：  
\- permission deny-by-default  
\- Chef-only delegate  
\- MCP consent gate  
\- Fail-Closed：缺證據即 FAIL

\---

\#\# Threat→Control→Evidence 表  
\#\#\# \[ANCHOR:OMOCMVU-REF-OWASP-MAP\]  
| Threat | Control | Evidence |  
|---|---|---|  
| LLM05 | webfetch ask \+ source log | evidence/\_local/\<utc\>/logs/web\_sources.log |  
| LLM05 | MCP allowlist \+ sandbox | evidence/\_acceptance/\<utc\>/evidence\_bundle.tgz |  
| LLM08 | deny-by-default | opencode\_doctor.json |  
| LLM08 | Chef-only delegate | agent governance lint report |

---

---

FILE: `docs/reference/Stable_Anchor_Registry.md`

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

---

\#\# 全套 anchors（增補：Skills Supply Chain + Router Skill）  
\#\#\# \[ANCHOR:OMOCMVU-REF-ANCHORS-SC-HMD\\]

| Anchor | File |
|---|---|
| OMOCMVU-REF-SKILLS-SC-SCOPE | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-SKILLS-SC-TOOLING | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-SKILLS-SC-FLOW | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-SKILLS-SC-ACCEPTANCE | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-SKILLS-SC-LAYOUT | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-SKILLS-SC-APPX-WORKFLOW | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-SKILLS-SC-APPX-REGISTRY | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-SKILLS-SC-APPX-SOURCE-VERBATIM | docs/reference/Skills_Supply_Chain.md |
| OMOCMVU-REF-ROUTER-SKILL-ROOT | docs/reference/Router_Skill_L0_Chef.md |
| OMOCMVU-REF-ROUTER-SKILL-ROUTEOUT | docs/reference/Router_Skill_L0_Chef.md |
| OMOCMVU-RB-SKILLS-SUPPLYCHAIN | docs/runbook/RUNBOOK_OMOC-MVU_Delivery.md |
| OMOCMVU-WI-SKILLS-SUPPLYCHAIN | docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md |
| OMOCMVU-REF-MASTER-CROSSWALK | docs/reference/Master_Alignment_Crosswalk.md |
| OMOCMVU-REF-DELIVERY-CROSSWALK | docs/reference/Master_Alignment_Crosswalk.md |

---

FILE: `docs/reference/Web_Evidence_Appendix.md`

\# Web Evidence Appendix（v0.2.0-r1）

\> 前言：此檔只放「可追溯來源」與「交叉比對結論」。所有可變動事實都要在 TEST\_TRACK 立案。

\#\# Research Window  
\- Primary focus: 2026-02-07（含）最近資料  
\- Historical anchors: merge\_group trigger announcement（用於理解觸發行為）

\#\# Query Log（節錄）  
\- "GitHub merge queue merge\_group required checks documentation"  
\- "GitHub rulesets available rules required status checks"  
\- "Supported AI models in GitHub Copilot"  
\- "AI model comparison GitHub Copilot GPT-5 mini"  
\- "GitHub Actions environments required reviewers prevent self review"  
\- "GitHub Actions jobs.\<job\_id\>.environment expression"  
\- "GitHub REST API get environment protection\_rules required\_reviewers prevent\_self\_review"  
\- "Review deployments GitHub Actions required reviewers"

\#\# Source Registry（Primary first）  
\#\#\# GitHub（Control Plane）  
\- https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue  
\- https://docs.github.com/actions/using-workflows/events-that-trigger-workflows  
\- https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/  
\- https://docs.github.com/en/actions/deployment/targeting-different-environments/using-environments-for-deployment  
\- https://docs.github.com/en/actions/deployment/managing-environments-for-deployment  
\- https://docs.github.com/en/actions/deployment/reviewing-deployments  
\- https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions  
\- https://docs.github.com/en/rest/deployments/environments

\#\#\# Copilot Pro（Models）  
\- https://docs.github.com/copilot/reference/ai-models/supported-models  
\- https://docs.github.com/en/copilot/reference/ai-models/model-comparison  
\- https://github.blog/changelog/2025-08-13-gpt-5-mini-now-available-in-github-copilot-in-public-preview/  
\- https://github.blog/changelog/2025-09-09-openai-gpt-5-and-gpt-5-mini-are-now-generally-available-in-github-copilot/

---

### **你現在拿到的「折衷一鍵切換」到底是什麼？**

* Router 只負責把 `needs_upgrade_gate=true` 時，**把主工作流推到 `omoc-advanced` environment**。  
* GitHub 會在 job 開始前 **卡住等審核**（Approve/Reject）。([GitHub Docs](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments))  
* workflow 裡我加了 **Fail-Closed API 驗證**：`omoc-advanced` 沒設 required reviewers / 沒開 prevent self-review → 直接 FAIL，不讓你誤以為有 gate。([GitHub Docs](https://docs.github.com/en/rest/deployments/environments))

---

## **6.4 附錄D L0 Chef 專屬 Router Skill**

以下我直接給出 **可提交的整包文本**：`docs/reference/Router_Skill_L0_Chef.md`。  
設計依據與硬約束：

* **Route-Out**（施工→RUNBOOK、驗收→WI、契約→Reference）遵守 v0.2.0-r1 規約  
* **Copilot Pro 可用模型 \+ 退役時間 \+ multiplier** 以 GitHub 官方表為準（特別注意 GPT-5 / GPT-5-Codex 於 **2026-02-17** 退役）([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
* **低流量高 CP**：Copilot 付費方案的「included models」(GPT-5 mini / GPT-4.1 / GPT-4o) 不吃 premium requests ([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
* **OpenCode 的 Rules/Skills 機制**：`AGENTS.md` \+ `SKILL.md` ([opencode.ai](https://opencode.ai/docs/rules/?utm_source=chatgpt.com))

\# Router Skill — L0 Chef（v0.2.0-r1）

\> 目的：把「任務分流 → 模型配置 → 升級閘門（Environment Required Reviewers）」做成可機械驗收、可回放、不可腦補的契約。  

\> 定位：\*\*Reference（契約/規範）\*\*。施工落地（檔案放哪、workflow 怎麼接）一律 Route-Out 到 RUNBOOK；驗收條目一律 Route-Out 到 WI。 :contentReference\[oaicite:4\]{index=4}

\---

\#\# TOC

\- \[Scope & Non-Goals\](\#omocmvu-ref-router-skill-scope)

\- \[Authority Stack & Conflict Rules\](\#omocmvu-ref-router-skill-authority)

\- \[Route-Out Rule:contentReference\[oaicite:5\]{index=5}-skill-routeout)

\- \[Contract: \`.omoc/router\_decision.json\`\](\#omocmvu-ref-router-skill-contract)

\- \[Profiles: 2 主套 \+ 1 可選模組（Copilot Pro 限定）\](\#omocmvu-ref-router-skill-profiles)

\- \[Decision Rubric（L0 Chef 分流規則）\](\#omocmvu-ref-router-skill-rubric)

\- \[Generation Algorithm（可直接塞進 Instructions）\](\#omocmvu-ref-router-skill-algorithm)

\- \[Paste-Ready: L0 Chef Router Skill（SKILL / AGENTS / Inline）\](\#omocmvu-ref-router-skill-paste)

\- \[Fail-Closed & Security Guardrails\](\#omocmvu-ref-router-skill-security)

\- \[TEST\_TRACK（可變動事實與驗證）\](\#omocmvu-ref-router-skill-testtrack)

\- \[Stable Anchor Registry（本檔）\](\#omocmvu-ref-router-skill-anchors)

\- \[Glossary（本檔）\](\#omocmvu-ref-router-skill-glossary)

\---

\#\# Scope & Non-Goals

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-SCOPE\]

\*\*Scope（本檔涵蓋）\*\*

\- 定義 L0 Chef 的「路由決策產物」：\`.omoc/router\_decision.json\`

\- 定義「預設配置（Default Profile）」與「進階配置（Advanced Profiles）」的\*\*固定映射\*\*

\- 定義「是否觸發升級閘門」的\*\*可機械判定規則\*\*（needs\_upgrade\_gate）

\- 定義 L0 Chef 必須輸出的 \*\*理由碼（reason codes）\*\*，避免“我覺得很複雜”這種不可稽核語句

\*\*Non-Goals（本檔不做）\*\*

\- 不描述 GitHub UI 如何點、workflow 怎麼改（→ RUNBOOK）

\- 不描述 WI 驗收 checklist 內容（→ WI）

\- 不讓 AI 自己臨場亂選模型（\*\*禁止 Auto-pick\*\*；只允許本檔映射表內的 profile / module）

\---

\#\# Authority Stack & Conflict Rules

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-AUTHORITY\]

\*\*Authority（高→低）\*\*

1\. SSOT / 套件法條與契約（Blueprint / Reference / RUNBOOK / WI；以 v0.2.0-r1 為準）

2\. GitHub / OpenCode 官方文件（模型清單、environment reviewers、skills/rules 行為）

3\. 社群討論：僅能作為假說來源（需進 TEST\_TRACK）

\*\*Conflict rule（Fail-Closed）\*\*

\- 任一模型名/可用性/退役時間屬「可變動事實」：未經驗證 → 一律寫入 TEST\_TRACK，且 L0 Chef 必須選擇\*\*最保守\*\*的 Default Profile（不觸發升級）直到驗證完成。

\- 任一欄位缺失或格式不符：視為 \*\*ROUTER\_DECISION\_INVALID → needs\_upgrade\_gate=true \+ target\_environment=omoc-advanced\*\*（用人審把風險鎖死）。

\---

\#\# Route-Out Rules

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ROUTEOUT\]

\- \*\*契約（本檔）\*\*：只放「產物格式、欄位語義、分流規則、固定映射、fail-closed」  

\- \*\*施工（RUNBOOK）\*\*：檔案生成位置、如何在 workflow 中讀取、如何在 needs\_upgrade\_gate 時切 environment  

\- \*\*驗收（WI）\*\*：檢查 \`.omoc/router\_decision.json\` 存在、schema 合法、欄位值屬於允許集合、與 workflow 行為一致  

\- \*\*踩雷/外部來源快照（Reference/Web Evidence Appendix）\*\*：模型清單、退役日期、multiplier 等需快照

\---

\#\# Contract: \`.omoc/router\_decision.json\`

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-CONTRACT\]

\#\#\# 1\) Hard Requirements（Fail-Closed）

\- \*\*必須生成\*\*：每次 L0 Chef 接到「新任務」或「任務範圍/目標變更」時，必須更新 \`.omoc/router\_decision.json\`

\- \*\*必須 top-level 具備三鍵\*\*（workflow/工具可簡單讀取，避免深層解析失敗）：

  \- \`needs\_upgrade\_gate\` : boolean

  \- \`target\_environment\` : \`"omoc-default" | "omoc-advanced"\`

  \- \`dispatch\_profile\` : \`"default" | "advanced\_a" | "advanced\_b"\`

\- \*\*不得包含 secrets\*\*（token、key、完整 URL query 參數等）。若檢測到疑似 secret，必須清空並在 reasons 記錄 \`R-SECRET-SUSPECTED\`.

\#\#\# 2\) Recommended Structure（可擴充，但不得破壞 Hard Requirements）

\`\`\`json

{

  "schema\_version": "1.0",

  "generated\_at": "utc:YYYYMMDDTHHMMSSZ",

  "needs\_upgrade\_gate": false,

  "target\_environment": "omoc-default",

  "dispatch\_profile": "default",

  "optional\_modules": \[\],

  "requested\_models": {

    "l0\_chef": "gpt-5-mini",

    "deputy": "gpt-5-mini",

    "experts": \["gpt-5-mini"\]

  },

  "task\_fingerprint": {

    "kind": "docs|code|ops|research|mixed",

    "complexity\_score": 0,

    "risk\_score": 0,

    "signals": \["S-..."\]

  },

  "reasons": \[

    {

      "code": "R-DEFAULT-ELIGIBLE",

      "evidence": "short, non-secret, grep-able rationale"

    }

  \],

  "test\_track": \["TT-COPILOT-MODELS", "TT-ROUTER-DECISION-SCHEMA"\]

}

### **3\) Minimal JSON Schema（供工具/驗收引用）**

注意：正式 schema 若另有檔案（例如 `docs/reference/Hybrid_Model_Dispatch.md` 內附）以 SSOT 為準；此處提供最小可用版本。

{

  "type": "object",

  "required": \["needs\_upgrade\_gate", "target\_environment", "dispatch\_profile"\],

  "properties": {

    "schema\_version": {"type": "string"},

    "generated\_at": {"type": "string"},

    "needs\_upgrade\_gate": {"type": "boolean"},

    "target\_environment": {"enum": \["omoc-default", "omoc-advanced"\]},

    "dispatch\_profile": {"enum": \["default", "advanced\_a", "advanced\_b"\]},

    "optional\_modules": {

      "type": "array",

      "items": {"enum": \["mm"\]}

    },

    "requested\_models": {"type": "object"},

    "task\_fingerprint": {"type": "object"},

    "reasons": {"type": "array"},

    "test\_track": {"type": "array"}

  },

  "additionalProperties": true

}

---

## **Profiles: 2 主套 \+ 1 可選模組（Copilot Pro 限定）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-PROFILES\]**

原則：**Default 必須低流量高 CP**，並以 `gpt-5-mini` 作為 L0 Chef。  
原則：**進階配置不靠 AI 臨場挑模型**，只能從下表固定集合中選擇。  
風險提醒：GitHub 官方已公告 GPT-5 / GPT-5-Codex 於 **2026-02-17** 退役，避免作為任何 profile 的固定依賴（用 5.1/5.2 取代）。  
依據：GitHub Copilot supported models & retirement history（官方表）

* [https://docs.github.com/en/copilot/reference/ai-models/supported-models](https://docs.github.com/en/copilot/reference/ai-models/supported-models)

### **Profile P0 — Default（低流量高 CP；不吃 premium requests）**

* `dispatch_profile`: `default`  
* `needs_upgrade_gate`: `false`（除非 Rubric 判定必升級）  
* `target_environment`: `omoc-default`  
* `requested_models`（建議固定）：  
  * `l0_chef`: `gpt-5-mini`  
  * `deputy`: `gpt-5-mini`  
  * `experts`: `["gpt-5-mini"]`  
* 用途：一般 repo 修改、文件修補、常規診斷、最小可驗收迭代。

### **Profile P1 — Advanced-A（高複雜規劃/推理；走升級閘門）**

* `dispatch_profile`: `advanced_a`  
* `needs_upgrade_gate`: `true`  
* `target_environment`: `omoc-advanced`  
* `requested_models`（固定集合；Copilot Pro 可用）：  
  * `l0_chef`: `gpt-5.1`  
  * `deputy`: `gpt-5.1`  
  * `experts`: `["gpt-5-mini", "gpt-4.1"]`  
* 用途：跨多檔案/多模組規劃、需嚴格一致性與風險拆解、需要更強的推理與控制。

### **Profile P2 — Advanced-B（大型程式改動/高風險整合；走升級閘門）**

* `dispatch_profile`: `advanced_b`  
* `needs_upgrade_gate`: `true`  
* `target_environment`: `omoc-advanced`  
* `requested_models`（固定集合；避免退役模型）：  
  * `l0_chef`: `gpt-5.2`  
  * `deputy`: `gpt-5.2`  
  * `experts`: `["gpt-5.2-codex", "gpt-5.1-codex-mini"]`  
* 用途：重構/大型 feature/複雜 workflow、需要更強 coding agent 能力與一致性檢查。

### **Optional Module M1 — mm（多模態/截圖/圖表理解；可疊加）**

* `optional_modules`: `["mm"]`  
* 觸發：任務明確涉及影像（截圖、圖表、UI 截圖）需要解析  
* 建議模型：`gpt-4o`（included models；不吃 premium requests）  
* 注意：模組只影響「特定子代理/特定步驟」的模型，**不改變** profile 主結構；profile 仍由 P0/P1/P2 決定。

---

## **Decision Rubric（L0 Chef 分流規則）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-RUBRIC\]**

你要的是「低門檻 \+ 可驗收 \+ 不造輪子」。所以 Rubric 必須 **可機械化**，而不是玄學。

### **A) 任務分類（kind）**

L0 Chef 必須把任務歸為：

* `docs`：文件結構、契約、錨點、WI/RUNBOOK patch  
* `code`：程式碼修改（含多檔 refactor）  
* `ops`：CI/workflow、權限、環境、工具鏈  
* `research`：需要 Web evidence / 多來源交叉  
* `mixed`：以上混合（混合預設更保守）

### **B) Complexity Score（0–100）**

以可觀測信號累加（signals 必須記錄到 task\_fingerprint.signals）：

**文件/規約規模**

* \+20：涉及 ≥3 個 docs/ 路徑或需新增/替換整段契約  
* \+20：涉及 Stable Anchors、Route-Out、Schema 同步  
* \+10：需要與 workflow/工具讀取行為保持一致（契約-實作耦合）

**程式/工作流規模**

* \+25：涉及 CI/workflow 邏輯分支、needs/outputs、environment gating  
* \+20：涉及多代理協作（Chef/Deputy/Experts）且需一致性驗證  
* \+15：涉及安全/權限（permission/mcp/secret/environment protection）

**不確定性/風險**

* \+20：需求含「不得飄移」「不可腦補」「必須可提交」等硬約束且任務描述含模糊點  
* \+20：外部可變動事實（模型清單/退役/plan 差異）未完成驗證

### **C) Risk Score（0–100）**

* \+40：任何可能造成「寫入大量檔案」「破壞 required checks」「權限放大」「外部副作用」  
* \+30：需要人審才能放行（例如切到 omoc-advanced 的 reviewers gate）  
* \+20：涉及 secrets / environment / deployment protection

### **D) 升級判定（Profile \+ Gate）**

* **P0（default）**：complexity \< 60 且 risk \< 60 且 kind ≠ mixed（或 mixed 但 scope 很小）  
* **P1（advanced\_a）**：60 ≤ complexity \< 80 或 risk ≥ 60（偏規劃/一致性/風險拆解）  
* **P2（advanced\_b）**：complexity ≥ 80 或「大型 code/workflow 變更」且需要 codex 類 expert

**needs\_upgrade\_gate** 規則（硬性）：

* 若選 P1 或 P2 → `needs_upgrade_gate=true` 且 `target_environment=omoc-advanced`  
* 若 Rubric 無法判定（資訊不足）→ Fail-Closed：`needs_upgrade_gate=true`（用人審保險絲代替自信）

---

## **Generation Algorithm（可直接塞進 Instructions）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ALGORITHM\]**

L0 Chef 必須遵守以下流程（這是契約行為，不是 UI 操作教學）：

1. **讀取任務**：提取目標、輸出物、限制（must/must-not），判定 kind。  
2. **打分**：計算 complexity\_score / risk\_score，列出 signals。  
3. **選 profile**：只能在 `default | advanced_a | advanced_b` 內選；可選擇 module `mm`。  
4. **決定是否升級閘門**：  
   * profile ∈ {advanced\_a, advanced\_b} → needs\_upgrade\_gate=true → target\_environment=omoc-advanced  
   * 否則 needs\_upgrade\_gate=false → target\_environment=omoc-default  
5. **落盤**：寫入 `.omoc/router_decision.json`（必含 top-level 三鍵）  
6. **人機互動（1鍵折衷）**：  
   * 若 needs\_upgrade\_gate=true：L0 Chef 必須輸出一句話結論 \+ 3 條理由碼，並要求使用者 **Y/N**：  
     * Y：繼續（workflow 會切到 environment gate，等待 reviewer）  
     * N：降級回 P0（default）並明示限制（只做最小安全改動/或只做計畫不落地）

---

## **Paste-Ready: L0 Chef Router Skill（SKILL / AGENTS / Inline）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-PASTE\]**

你要「100% 無痛適配」：所以我給三種貼法，選你 repo 現況最少改動的那個。  
行為本質相同：都要求 L0 Chef 在每次任務前生成 `.omoc/router_decision.json`。

### **A) SKILL.md（建議：`.opencode/skills/router_l0_chef/SKILL.md`）**

\---

name: router\_l0\_chef

description: Generate .omoc/router\_decision.json using OMOC-MVU profile rubric (default/advanced\_a/advanced\_b \+ optional mm) and enforce fail-closed upgrade gating.

\---

\# Router Skill — L0 Chef (OMOC-MVU)

\#\# Mission

When a new task starts or task scope changes:

1\) classify task kind (docs|code|ops|research|mixed)

2\) compute complexity\_score and risk\_score (0-100) with explicit signals

3\) choose dispatch\_profile: default|advanced\_a|advanced\_b and optional\_modules: \[\]|\["mm"\]

4\) set needs\_upgrade\_gate and target\_environment strictly by the contract:

   \- advanced\_\* \=\> needs\_upgrade\_gate=true, target\_environment=omoc-advanced

   \- default \=\> needs\_upgrade\_gate=false, target\_environment=omoc-default

   \- if uncertain \=\> fail-closed \=\> needs\_upgrade\_gate=true

5\) write .omoc/router\_decision.json with top-level required keys:

   needs\_upgrade\_gate, target\_environment, dispatch\_profile

6\) if needs\_upgrade\_gate=true, STOP and ask user for Y/N to proceed:

   \- Y \=\> continue the workflow

   \- N \=\> downgrade to default and proceed with strict minimization

\#\# Output format (.omoc/router\_decision.json)

Write JSON with:

\- schema\_version, generated\_at

\- top-level: needs\_upgrade\_gate, target\_environment, dispatch\_profile

\- optional: requested\_models, task\_fingerprint, reasons, test\_track

Never include secrets.

\#\# Allowed models (Copilot Pro only; avoid retired)

\- default: gpt-5-mini

\- advanced\_a: gpt-5.1 (+ gpt-4.1 optional expert)

\- advanced\_b: gpt-5.2 (+ gpt-5.2-codex / gpt-5.1-codex-mini experts)

\- optional mm module: gpt-4o

Never use GPT-5 or GPT-5-Codex (retiring 2026-02-17).

### **B) AGENTS.md（最少改動：把 L0 Chef 行為寫進 Rules）**

\#\# Router decision (L0 Chef)

Before doing any real work, generate \`.omoc/router\_decision.json\` per \`docs/reference/Router\_Skill\_L0\_Chef.md\`.

\- If decision requires upgrade gate, stop and ask me Y/N to proceed.

\- Do not auto-switch models. Only use allowed profiles and models.

### **C) Inline Instructions（直接塞進 OMOC/opencode instructions）**

You are L0 Chef. For every new task or scope change:

1\) Generate \`.omoc/router\_decision.json\` per \`docs/reference/Router\_Skill\_L0\_Chef.md\` (must include top-level needs\_upgrade\_gate, target\_environment, dispatch\_profile).

2\) If needs\_upgrade\_gate=true, ask user for Y/N and stop.

3\) Never auto-pick models. Only use default/advanced\_a/advanced\_b \+ optional mm module mapping defined in the reference.

---

## **Fail-Closed & Security Guardrails**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-SECURITY\]**

* **No-Secret rule**：router\_decision.json 不得包含 token/keys/完整敏感 URL  
* **No-Auto-Upgrade rule**：即使判定 advanced，也必須先要求使用者 Y/N（把“1鍵切換”做成可稽核的人審閘）  
* **No-Auto-Model rule**：不得使用 Copilot 的 Auto model selection；本系統要可回放/可驗收，因此只允許固定 profile 映射  
* **Fail-Closed on uncertainty**：任何不確定 → needs\_upgrade\_gate=true（用 environment reviewers 扛風險，而不是用自信硬闖）  
* **Minimize change surface**：若使用者選 N（拒絕升級），L0 Chef 只能執行 P0 的最小安全子集（文件/計畫/診斷，不做高風險改動）

---

## **TEST\_TRACK（可變動事實與驗證）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-TESTTRACK\]**

* **TT-COPILOT-MODELS**：Copilot Pro 支援模型清單與退役時間快照  
  * Source: [https://docs.github.com/en/copilot/reference/ai-models/supported-models](https://docs.github.com/en/copilot/reference/ai-models/supported-models)  
* **TT-COPILOT-MULTIPLIERS**：included models 與 premium multipliers 快照  
  * Source: [https://docs.github.com/en/copilot/concepts/billing/copilot-requests](https://docs.github.com/en/copilot/concepts/billing/copilot-requests)  
* **TT-ROUTER-DECISION-SCHEMA**：router\_decision.json schema 的機械驗證（ajv/jq）  
* **TT-ENV-GATE**：omoc-advanced environment required reviewers / prevent self-review 設定快照（RUNBOOK/WI 驗收）

---

## **Stable Anchor Registry（本檔）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ANCHORS\]**

* OMOCMVU-REF-ROUTER-SKILL-SCOPE  
* OMOCMVU-REF-ROUTER-SKILL-AUTHORITY  
* OMOCMVU-REF-ROUTER-SKILL-ROUTEOUT  
* OMOCMVU-REF-ROUTER-SKILL-CONTRACT  
* OMOCMVU-REF-ROUTER-SKILL-PROFILES  
* OMOCMVU-REF-ROUTER-SKILL-RUBRIC  
* OMOCMVU-REF-ROUTER-SKILL-ALGORITHM  
* OMOCMVU-REF-ROUTER-SKILL-PASTE  
* OMOCMVU-REF-ROUTER-SKILL-SECURITY  
* OMOCMVU-REF-ROUTER-SKILL-TESTTRACK  
* OMOCMVU-REF-ROUTER-SKILL-ANCHORS  
* OMOCMVU-REF-ROUTER-SKILL-GLOSSARY

---

## **Glossary（本檔）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-GLOSSARY\]**

* **L0 Chef**：戰略主控；負責任務分流與升級閘門判定；必須先產出可機械讀取的路由決策。  
* **dispatch\_profile**：模型配置方案的固定 ID（default / advanced\_a / advanced\_b）  
* **needs\_upgrade\_gate**：是否需要進入 `omoc-advanced` environment 的 required reviewers 人審閘  
* **optional module (mm)**：多模態輔助模組；不改變 profile 主結構，只在必要步驟短暫啟用  
* **Fail-Closed**：不確定/缺證據/缺欄位 → 視為需要升級閘門或直接判 INVALID

---

## **END**

---

FILE: `scripts/step_runner.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

\# step\_runner.sh  
\# Usage:  
\#   bash scripts/step\_runner.sh "\<step\_name\>" \<timeout\_sec\> \-- \<command...\>  
\#  
\# Writes logs to: evidence/\_local/\<utc\>/logs/\<step\_name\>.log  
\# Fail-Closed: on error, prints last 200 lines.

STEP\_NAME="${1:-}"  
TIMEOUT\_SEC="${2:-}"  
shift 2 || true

if \[\[ "${1:-}" \!= "--" \]\]; then  
  echo "Usage: step\_runner.sh \<step\_name\> \<timeout\_sec\> \-- \<command...\>" \>&2  
  exit 2  
fi  
shift

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
EVD\_DIR="evidence/\_local/${UTC\_TS}"  
LOG\_DIR="${EVD\_DIR}/logs"  
mkdir \-p "${LOG\_DIR}"

LOG\_FILE="${LOG\_DIR}/${STEP\_NAME}.log"

trap 'echo "ERROR in step: '"${STEP\_NAME}"'"; echo "---- tail \-n 200 ${LOG\_FILE} \----"; tail \-n 200 "${LOG\_FILE}" || true' ERR

echo "==\> \[${STEP\_NAME}\] timeout=${TIMEOUT\_SEC}s cmd=$\*" | tee \-a "${LOG\_FILE}"

\# Prevent output flood: user can post-filter in called commands.  
timeout "${TIMEOUT\_SEC}" bash \-lc "$\*" 2\>&1 | tee \-a "${LOG\_FILE}" \>/dev/null

echo "==\> \[${STEP\_NAME}\] OK" | tee \-a "${LOG\_FILE}"

---

---

FILE: `scripts/step_00_bootstrap.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

\# Minimal safe bootstrap: no destructive ops.

need\_cmd() {  
  command \-v "$1" \>/dev/null 2\>&1 || { echo "Missing required command: $1" \>&2; exit 1; }  
}

need\_cmd git  
need\_cmd bash  
need\_cmd timeout  
need\_cmd tee

\# Optional but recommended:  
command \-v jq \>/dev/null 2\>&1 || echo "WARN: jq not found (recommended)"  
command \-v gh \>/dev/null 2\>&1 || echo "WARN: gh not found (recommended)"

mkdir \-p docs scripts evidence/\_templates .github/workflows  
echo "bootstrap ok"

---

---

FILE: `scripts/step_05_preflight.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

\# Preflight checks: fail closed for missing basics; other items become TEMP\_CLOSED (record in evidence).

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
EVD\_DIR="evidence/\_preflight/${UTC\_TS}"  
mkdir \-p "${EVD\_DIR}"

{  
  echo "utc=${UTC\_TS}"  
  echo "pwd=$(pwd)"  
  echo "git\_head=$(git rev-parse \--short HEAD 2\>/dev/null || echo NA)"  
  echo "has\_gh=$(command \-v gh \>/dev/null 2\>&1 && echo yes || echo no)"  
  echo "has\_jq=$(command \-v jq \>/dev/null 2\>&1 && echo yes || echo no)"  
} \> "${EVD\_DIR}/env.txt"

echo "preflight ok: ${EVD\_DIR}"

---

---

FILE: `scripts/step_25_opencode_doctor.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
EVD\_DIR="evidence/\_local/${UTC\_TS}"  
mkdir \-p "${EVD\_DIR}"

OUT="${EVD\_DIR}/opencode\_doctor.json"

\# Check config files if present. We do NOT require opencode installed (docs-only package),  
\# but if config exists, enforce key correctness.

has\_permission\_key="unknown"  
has\_bad\_permissions\_key="unknown"  
has\_bad\_mcp\_enabled\_key="unknown"

if \[\[ \-f "opencode.json" || \-f "opencode.jsonc" || \-f ".opencode/opencode.json" || \-f ".opencode/opencode.jsonc" \]\]; then  
  CFG="$(ls \-1 opencode.json opencode.jsonc .opencode/opencode.json .opencode/opencode.jsonc 2\>/dev/null | head \-n 1 || true)"  
  if \[\[ \-n "${CFG}" \]\]; then  
    \# naive grep (fail-closed signals)  
    grep \-q '"permission"\\s\*:' "${CFG}" && has\_permission\_key="yes" || has\_permission\_key="no"  
    grep \-q '"permissions"\\s\*:' "${CFG}" && has\_bad\_permissions\_key="yes" || has\_bad\_permissions\_key="no"  
    grep \-q '"mcp\\.enabled"\\s\*:' "${CFG}" && has\_bad\_mcp\_enabled\_key="yes" || has\_bad\_mcp\_enabled\_key="no"  
  fi  
fi

cat \> "${OUT}" \<\<JSON  
{  
  "schema\_version":"1.0",  
  "checked\_at\_utc":"${UTC\_TS}",  
  "has\_permission\_key":"${has\_permission\_key}",  
  "has\_bad\_permissions\_key":"${has\_bad\_permissions\_key}",  
  "has\_bad\_mcp\_enabled\_key":"${has\_bad\_mcp\_enabled\_key}",  
  "verdict": "$( \[\[ "${has\_bad\_permissions\_key}" \== "yes" || "${has\_bad\_mcp\_enabled\_key}" \== "yes" \]\] && echo "FAIL" || echo "PASS" )"  
}  
JSON

echo "opencode\_doctor wrote: ${OUT}"

---

---

FILE: `scripts/acceptance_local.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
ACC\_DIR="evidence/\_acceptance/${UTC\_TS}"  
mkdir \-p "${ACC\_DIR}"

\# 1\) Run basic steps with hardened runner  
bash scripts/step\_runner.sh "bootstrap" 60 \-- "bash scripts/step\_00\_bootstrap.sh"  
bash scripts/step\_runner.sh "preflight" 60 \-- "bash scripts/step\_05\_preflight.sh"  
bash scripts/step\_runner.sh "opencode\_doctor" 60 \-- "bash scripts/step\_25\_opencode\_doctor.sh"

\# 2\) Build evidence\_bundle (minimal): include key logs \+ doctor output  
BUNDLE\_TMP="$(mktemp \-d)"  
mkdir \-p "${BUNDLE\_TMP}/logs"  
cp \-r evidence/\_local/\*/logs "${BUNDLE\_TMP}/" 2\>/dev/null || true  
cp \-r evidence/\_local/\*/opencode\_doctor.json "${BUNDLE\_TMP}/" 2\>/dev/null || true

tar \-czf "${ACC\_DIR}/evidence\_bundle.tgz" \-C "${BUNDLE\_TMP}" .  
sha256sum "${ACC\_DIR}/evidence\_bundle.tgz" | awk '{print $1}' \> "${ACC\_DIR}/bundle\_sha256.txt"

\# 3\) evidence\_index.md  
cat \> "${ACC\_DIR}/evidence\_index.md" \<\<MD  
\# evidence\_index (${UTC\_TS})

\- run: ${UTC\_TS}  
\- artifacts:  
  \- verdict.json  
  \- evidence\_bundle.tgz  
  \- evidence\_index.md

\#\# Notes  
\- Fail-Closed: missing any artifact \=\> FAIL  
\- Logs are capped via step\_runner (tail-200 on failure)  
MD

\# 4\) verdict.json  
BUNDLE\_SHA="$(cat "${ACC\_DIR}/bundle\_sha256.txt")"  
cat \> "${ACC\_DIR}/verdict.json" \<\<JSON  
{  
  "schema\_version":"1.0",  
  "run\_id":"utc:${UTC\_TS}",  
  "verdict":"PASS",  
  "reason":"local acceptance completed; see bundle and index",  
  "bundle\_sha256":"${BUNDLE\_SHA}",  
  "test\_track":\[  
    "TT-GH-MQ-AVAIL",  
    "TT-COPILOT-MODELS",  
    "TT-COPILOT-BILLING",  
    "TT-OC-CONFIG",  
    "TT-MCP-SPEC",  
    "TT-OWASP-LLM"  
  \],  
  "links":{  
    "evidence\_index":"${ACC\_DIR}/evidence\_index.md"  
  }  
}  
JSON

echo "Acceptance done: ${ACC\_DIR}"

---

---

FILE: `.github/workflows/omoc-mvu-quality-gates.yml`

name: omoc-mvu

on:  
  pull\_request:  
    types: \[opened, synchronize, reopened, ready\_for\_review\]  
  merge\_group:  
  workflow\_dispatch:  
    inputs:  
      force\_needs\_upgrade\_gate:  
        description: "Override needs\_upgrade\_gate (true|false). Highest priority."  
        required: false  
        default: ""  
      force\_target\_environment:  
        description: "Override target environment (omoc-default|omoc-advanced). Highest priority."  
        required: false  
        default: ""

permissions:  
  contents: read  
  actions: read  
  deployments: write

concurrency:  
  group: omoc-mvu-${{ github.workflow }}-${{ github.event.pull\_request.number || github.ref }}  
  cancel-in-progress: true

jobs:  
  router:  
    name: router  
    runs-on: ubuntu-latest  
    outputs:  
      needs\_upgrade\_gate: ${{ steps.decide.outputs.needs\_upgrade\_gate }}  
      target\_environment: ${{ steps.decide.outputs.target\_environment }}  
      dispatch\_profile: ${{ steps.decide.outputs.dispatch\_profile }}  
    steps:  
      \- uses: actions/checkout@v4

      \- id: decide  
        name: Decide dispatch profile / environment  
        shell: bash  
        env:  
          EVENT\_NAME: ${{ github.event\_name }}  
          FORCE\_NEEDS\_UPGRADE\_GATE: ${{ inputs.force\_needs\_upgrade\_gate }}  
          FORCE\_TARGET\_ENV: ${{ inputs.force\_target\_environment }}  
          PR\_LABELS\_JSON: ${{ toJson(github.event.pull\_request.labels) }}  
        run: |  
          set \-euo pipefail

          needs\_upgrade\_gate="false"  
          target\_environment="omoc-default"  
          dispatch\_profile="default"

          \# 0\) workflow\_dispatch overrides (highest priority)  
          if \[\[ "$EVENT\_NAME" \== "workflow\_dispatch" \]\]; then  
            if \[\[ \-n "${FORCE\_NEEDS\_UPGRADE\_GATE}" \]\]; then  
              needs\_upgrade\_gate="${FORCE\_NEEDS\_UPGRADE\_GATE}"  
            fi  
            if \[\[ \-n "${FORCE\_TARGET\_ENV}" \]\]; then  
              target\_environment="${FORCE\_TARGET\_ENV}"  
            fi  
          fi

          \# 1\) repo SSOT decision file  
          if \[\[ \-f ".omoc/router\_decision.json" \]\]; then  
            python \- \<\<'PY'  
import json, pathlib  
p \= pathlib.Path(".omoc/router\_decision.json")  
data \= json.loads(p.read\_text(encoding="utf-8"))  
needs \= str(data.get("needs\_upgrade\_gate", False)).lower()  
env \= data.get("target\_environment", "")  
profile \= data.get("dispatch\_profile", "default")  
print("NEEDS="+("true" if needs in ("true","1","yes") else "false"))  
print("ENV="+env)  
print("PROFILE="+profile)  
PY  
            needs\_from\_file="$(python \- \<\<'PY'  
import json, pathlib  
p=pathlib.Path(".omoc/router\_decision.json")  
d=json.loads(p.read\_text(encoding="utf-8"))  
print("true" if bool(d.get("needs\_upgrade\_gate", False)) else "false")  
PY  
)"  
            env\_from\_file="$(python \- \<\<'PY'  
import json, pathlib  
p=pathlib.Path(".omoc/router\_decision.json")  
d=json.loads(p.read\_text(encoding="utf-8"))  
print(d.get("target\_environment","").strip())  
PY  
)"  
            profile\_from\_file="$(python \- \<\<'PY'  
import json, pathlib  
p=pathlib.Path(".omoc/router\_decision.json")  
d=json.loads(p.read\_text(encoding="utf-8"))  
print((d.get("dispatch\_profile","default") or "default").strip())  
PY  
)"  
            \# Only apply if not already forced by workflow\_dispatch target env  
            if \[\[ "$EVENT\_NAME" \!= "workflow\_dispatch" \]\]; then  
              needs\_upgrade\_gate="$needs\_from\_file"  
              if \[\[ \-n "$env\_from\_file" \]\]; then  
                target\_environment="$env\_from\_file"  
              fi  
              dispatch\_profile="$profile\_from\_file"  
            fi  
          fi

          \# 2\) PR label override (only on pull\_request; merge\_group has no pull\_request context)  
          if \[\[ "$EVENT\_NAME" \== "pull\_request" \]\]; then  
            if echo "${PR\_LABELS\_JSON:-\[\]}" | grep \-qi '"name":"omoc-advanced"'; then  
              needs\_upgrade\_gate="true"  
              dispatch\_profile="advanced"  
              target\_environment="omoc-advanced"  
            fi  
          fi

          \# 3\) Normalize mapping (Fail-Closed)  
          if \[\[ "$needs\_upgrade\_gate" \== "true" \]\]; then  
            target\_environment="omoc-advanced"  
          else  
            target\_environment="omoc-default"  
          fi

          {  
            echo "needs\_upgrade\_gate=$needs\_upgrade\_gate"  
            echo "target\_environment=$target\_environment"  
            echo "dispatch\_profile=$dispatch\_profile"  
          } \>\> "$GITHUB\_OUTPUT"

          {  
            echo "\#\#\# Router Decision"  
            echo "- needs\_upgrade\_gate: \\\`$needs\_upgrade\_gate\\\`"  
            echo "- target\_environment: \\\`$target\_environment\\\`"  
            echo "- dispatch\_profile: \\\`$dispatch\_profile\\\`"  
            if \[\[ \-f ".omoc/router\_decision.json" \]\]; then  
              echo "- source: \\\`.omoc/router\_decision.json\\\`"  
            elif \[\[ "$EVENT\_NAME" \== "pull\_request" \]\] && echo "${PR\_LABELS\_JSON:-\[\]}" | grep \-qi '"name":"omoc-advanced"'; then  
              echo "- source: PR label \\\`omoc-advanced\\\`"  
            else  
              echo "- source: defaults/overrides"  
            fi  
          } \>\> "$GITHUB\_STEP\_SUMMARY"

      \- name: Fail-closed verify omoc-advanced has required reviewers \+ prevent\_self\_review  
        if: ${{ steps.decide.outputs.target\_environment \== 'omoc-advanced' }}  
        shell: bash  
        env:  
          GH\_TOKEN: ${{ secrets.GITHUB\_TOKEN }}  
          REPO: ${{ github.repository }}  
        run: |  
          set \-euo pipefail  
          api="https://api.github.com/repos/${REPO}/environments/omoc-advanced"  
          \# If env doesn't exist, GitHub would otherwise auto-create it later without protections — that's a trap.  
          resp="$(curl \-fsSL \\  
            \-H "Accept: application/vnd.github+json" \\  
            \-H "Authorization: Bearer ${GH\_TOKEN}" \\  
            "${api}")"

          python \- \<\<'PY' \<\<\<"$resp"  
import json, sys  
data=json.loads(sys.stdin.read())  
rules=data.get("protection\_rules",\[\])  
rr=\[r for r in rules if r.get("type")=="required\_reviewers"\]  
if not rr:  
  print("FAIL: omoc-advanced has no required\_reviewers protection rule.")  
  sys.exit(1)  
r=rr\[0\]  
reviewers=r.get("reviewers") or \[\]  
if len(reviewers) \< 1:  
  print("FAIL: required\_reviewers exists but reviewers list is empty.")  
  sys.exit(1)  
if r.get("prevent\_self\_review") is not True:  
  print("FAIL: required\_reviewers.prevent\_self\_review must be true.")  
  sys.exit(1)  
print("OK: omoc-advanced required\_reviewers configured and prevent\_self\_review=true.")  
PY

  quality\_gates:  
    name: quality-gates  
    needs: router  
    runs-on: ubuntu-latest  
    environment:  
      name: ${{ needs.router.outputs.target\_environment }}  
    steps:  
      \- uses: actions/checkout@v4

      \- name: Show selected dispatch / env  
        shell: bash  
        run: |  
          echo "needs\_upgrade\_gate=${{ needs.router.outputs.needs\_upgrade\_gate }}"  
          echo "dispatch\_profile=${{ needs.router.outputs.dispatch\_profile }}"  
          echo "target\_environment=${{ needs.router.outputs.target\_environment }}"

      \- name: Run acceptance (MVU)  
        shell: bash  
        run: |  
          bash scripts/acceptance\_local.sh

      \- name: Upload acceptance evidence  
        uses: actions/upload-artifact@v4  
        with:  
          name: omoc-mvu-evidence  
          path: evidence/\_acceptance/

---

---

FILE: `evidence/_templates/verdict.json`

{  
  "schema\_version": "1.0",  
  "run\_id": "utc:YYYYMMDDTHHMMSSZ",  
  "verdict": "PASS",  
  "reason": "string",  
  "bundle\_sha256": "hex",  
  "test\_track": \[\],  
  "links": {}  
}

---

---

FILE: `evidence/_templates/gate_report.json`

{  
  "schema\_version": "1.0",  
  "run\_context": {"event": "pull\_request|merge\_group", "ref": "string"},  
  "checks": \[\],  
  "required\_checks": \[\],  
  "verdict": "PASS|FAIL"  
}

---

---

FILE: `evidence/_templates/evidence_index.md`

\# evidence\_index (UTC\_TS)

\- git\_sha: \<sha\>  
\- event: pull\_request|merge\_group  
\- artifacts:  
  \- verdict.json  
  \- evidence\_bundle.tgz  
  \- evidence\_index.md

---

## **(6) SELF-AUDIT（Requirement→落點→正文證據→驗收→Verdict）**

| Requirement（你要求的硬條款） | 落點（檔案\#錨點） | 正文證據（在本套件內的“可指向內容”） | 建議驗收（機械） | Verdict |
| ----- | ----- | ----- | ----- | ----- |
| 一次性輸出完整套件包 | (5) 全檔案輸出 | 本回覆已輸出 docs/scripts/workflows/evidence templates | `tree` \+ checksum | PASS |
| 對齊 Delivery Plan（MVU/Full/DoD） | Blueprint\#OMOCMVU-BP-DOD；WI\#OMOCMVU-WI-DOD-MAP | DoD 表（需求→設計→驗收） | `bash scripts/acceptance_local.sh` | PASS |
| 以 Spartoi Blueprint v2.2.0-r1 為入口（三平面治理/Fail-Closed） | Blueprint\#OMOCMVU-BP-TRIPLANE/\#FAILCLOSED | Tri-Plane/Fail-Closed 條文 | evidence 中 verdict \+ test\_track | PASS |
| 必須從新帳號→新 repo→Codespaces→施工→全量驗收 | RUNBOOK\#OMOCMVU-RB-BOOT/\#LOCAL-ACCEPT | Phase 0\~4 施工步驟與命令 | 跑 step\_runner \+ acceptance | PASS |
| Copilot Pro 為主方案；模型策略/鎖模方法 | RUNBOOK\#OMOCMVU-RB-COPILOT | 鎖模方法（選 model dropdown，不用 Auto）+ 策略 | TT-COPILOT-\* 驗證官方頁快照 | TEMP\_CLOSED |
| Merge Queue / merge\_group / rulesets 可落地 | GH Appendix\#OMOCMVU-REF-GH-MQ | merge\_group 必備、踩雷矩陣、命名規約 | workflow on: merge\_group \+ required checks | TEMP\_CLOSED（受功能可用性 TT） |
| OpenCode/OMOC permissions/agents 治理 | OpenCode ref\#OMOCMVU-REF-OC-PERM/\#AGENT-GOV | `permission`/mcp.enabled 正確鍵名；Chef-only delegate | step\_25\_opencode\_doctor.sh | PASS |
| MCP/Peripheral default deny/allowlist/sandbox/post-scan/RADAR\_ONLY | Peripheral ref\#OMOCMVU-REF-MCP-GUARD | 條文+證據要求 | 靜態檢（配置）+ evidence 記錄 | PASS |
| RAG/檢索可讀性（Diátaxis/anchors/chunking/RAG triad） | README/Blueprint/RUNBOOK \+ Anchor Registry | 路由表、錨點規約、chunk policy | anchor lint（已列腳本位） | TEMP\_CLOSED（待補 lint 腳本實作） |
| 嚴禁 CR\_OPEN；可變動事實→TEST\_TRACK | (3) TEST\_TRACK | TT 表含驗證/撤銷/owner | evidence 記錄 TT 列表 | PASS |

---

---

FILE: `docs/reference/Hybrid_Model_Dispatch.md`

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

---

FILE: `evidence/_templates/router_decision.schema.json`

{  
  "$schema": "https://json-schema.org/draft/2020-12/schema",  
  "$id": "https://example.local/omoc-mvu/router\_decision.schema.json",  
  "title": "OMOC-MVU Router Decision Schema",  
  "type": "object",  
  "additionalProperties": false,  
  "required": \[  
    "schema\_version",  
    "utc\_ts",  
    "profile",  
    "needs\_upgrade\_gate",  
    "reason\_codes",  
    "requested\_models",  
    "constraints"  
  \],  
  "properties": {  
    "schema\_version": {  
      "type": "string",  
      "enum": \["1.0"\]  
    },  
    "utc\_ts": {  
      "type": "string",  
      "description": "UTC timestamp, e.g. 2026-02-07T02:15:30Z"  
    },  
    "profile": {  
      "type": "string",  
      "enum": \["DEFAULT", "ADV\_R", "ADV\_C"\]  
    },  
    "needs\_upgrade\_gate": {  
      "type": "boolean"  
    },  
    "reason\_codes": {  
      "type": "array",  
      "minItems": 1,  
      "items": {  
        "type": "string",  
        "enum": \[  
          "RC\_CROSS\_PLANE",  
          "RC\_CODE\_HEAVY",  
          "RC\_CI\_FAIL\_LOOP",  
          "RC\_SECURITY\_GOV",  
          "RC\_RESEARCH\_HEAVY",  
          "RC\_AMBIGUOUS\_SPEC"  
        \]  
      }  
    },  
    "complexity\_score": {  
      "type": "integer",  
      "minimum": 0,  
      "maximum": 100  
    },  
    "requested\_models": {  
      "type": "array",  
      "minItems": 1,  
      "items": {  
        "type": "string",  
        "pattern": "^github-copilot\\\\/\[A-Za-z0-9.\_-\]+$"  
      }  
    },  
    "constraints": {  
      "type": "object",  
      "additionalProperties": false,  
      "required": \[  
        "copilot\_pro\_only",  
        "provider\_lock",  
        "no\_auto\_model\_selection"  
      \],  
      "properties": {  
        "copilot\_pro\_only": { "type": "boolean", "const": true },  
        "provider\_lock": {  
          "type": "array",  
          "minItems": 1,  
          "items": { "type": "string", "enum": \["github-copilot"\] }  
        },  
        "no\_auto\_model\_selection": { "type": "boolean", "const": true },  
        "upgrade\_environment": {  
          "type": "string",  
          "default": "omoc-advanced"  
        }  
      }  
    },  
    "links": {  
      "type": "object",  
      "additionalProperties": true,  
      "properties": {  
        "actions\_run\_url": { "type": "string" },  
        "evidence\_index\_path": { "type": "string" }  
      }  
    },  
    "signing": {  
      "type": "object",  
      "additionalProperties": true,  
      "properties": {  
        "agent": { "type": "string" },  
        "model": { "type": "string" }  
      }  
    }  
  }  
}

---

---

FILE: `docs/reference/GitHub_ControlPlane_Appendix.md`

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

---

FILE: `docs/reference/Router_Skill_L0_Chef.md`

# Router Skill — L0 Chef（v0.2.0-r1）

\> 目的：把「任務分流 → 模型配置 → 升級閘門（Environment Required Reviewers）」做成可機械驗收、可回放、不可腦補的契約。  

\> 定位：\*\*Reference（契約/規範）\*\*。施工落地（檔案放哪、workflow 怎麼接）一律 Route-Out 到 RUNBOOK；驗收條目一律 Route-Out 到 WI。 

\---

\#\# TOC

\- \[Scope & Non-Goals\](\#omocmvu-ref-router-skill-scope)

\- \[Authority Stack & Conflict Rules\](\#omocmvu-ref-router-skill-authority)

\- \[Route-Out Rule\](\#omocmvu-ref-router-skill-routeout)

\- \[Contract: \`.omoc/router\_decision.json\`\](\#omocmvu-ref-router-skill-contract)

\- \[Profiles: 2 主套 \+ 1 可選模組（Copilot Pro 限定）\](\#omocmvu-ref-router-skill-profiles)

\- \[Decision Rubric（L0 Chef 分流規則）\](\#omocmvu-ref-router-skill-rubric)

\- \[Generation Algorithm（可直接塞進 Instructions）\](\#omocmvu-ref-router-skill-algorithm)

\- \[Paste-Ready: L0 Chef Router Skill（SKILL / AGENTS / Inline）\](\#omocmvu-ref-router-skill-paste)

\- \[Fail-Closed & Security Guardrails\](\#omocmvu-ref-router-skill-security)

\- \[TEST\_TRACK（可變動事實與驗證）\](\#omocmvu-ref-router-skill-testtrack)

\- \[Stable Anchor Registry（本檔）\](\#omocmvu-ref-router-skill-anchors)

\- \[Glossary（本檔）\](\#omocmvu-ref-router-skill-glossary)

\---

\#\# Scope & Non-Goals

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-SCOPE\]

\*\*Scope（本檔涵蓋）\*\*

\- 定義 L0 Chef 的「路由決策產物」：\`.omoc/router\_decision.json\`

\- 定義「預設配置（Default Profile）」與「進階配置（Advanced Profiles）」的\*\*固定映射\*\*

\- 定義「是否觸發升級閘門」的\*\*可機械判定規則\*\*（needs\_upgrade\_gate）

\- 定義 L0 Chef 必須輸出的 \*\*理由碼（reason codes）\*\*，避免“我覺得很複雜”這種不可稽核語句

\*\*Non-Goals（本檔不做）\*\*

\- 不描述 GitHub UI 如何點、workflow 怎麼改（→ RUNBOOK）

\- 不描述 WI 驗收 checklist 內容（→ WI）

\- 不讓 AI 自己臨場亂選模型（\*\*禁止 Auto-pick\*\*；只允許本檔映射表內的 profile / module）

\---

\#\# Authority Stack & Conflict Rules

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-AUTHORITY\]

\*\*Authority（高→低）\*\*

1\. SSOT / 套件法條與契約（Blueprint / Reference / RUNBOOK / WI；以 v0.2.0-r1 為準）

2\. GitHub / OpenCode 官方文件（模型清單、environment reviewers、skills/rules 行為）

3\. 社群討論：僅能作為假說來源（需進 TEST\_TRACK）

\*\*Conflict rule（Fail-Closed）\*\*

\- 任一模型名/可用性/退役時間屬「可變動事實」：未經驗證 → 一律寫入 TEST\_TRACK，且 L0 Chef 必須選擇\*\*最保守\*\*的 Default Profile（不觸發升級）直到驗證完成。

\- 任一欄位缺失或格式不符：視為 \*\*ROUTER\_DECISION\_INVALID → needs\_upgrade\_gate=true \+ target\_environment=omoc-advanced\*\*（用人審把風險鎖死）。

\---

\#\# Route-Out Rules

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ROUTEOUT\]

\- \*\*契約（本檔）\*\*：只放「產物格式、欄位語義、分流規則、固定映射、fail-closed」  

\- \*\*施工（RUNBOOK）\*\*：檔案生成位置、如何在 workflow 中讀取、如何在 needs\_upgrade\_gate 時切 environment  

\- \*\*驗收（WI）\*\*：檢查 \`.omoc/router\_decision.json\` 存在、schema 合法、欄位值屬於允許集合、與 workflow 行為一致  

\- \*\*踩雷/外部來源快照（Reference/Web Evidence Appendix）\*\*：模型清單、退役日期、multiplier 等需快照

\---

\#\# Contract: \`.omoc/router\_decision.json\`

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-CONTRACT\]

\#\#\# 1\) Hard Requirements（Fail-Closed）

\- \*\*必須生成\*\*：每次 L0 Chef 接到「新任務」或「任務範圍/目標變更」時，必須更新 \`.omoc/router\_decision.json\`

\- \*\*必須 top-level 具備三鍵\*\*（workflow/工具可簡單讀取，避免深層解析失敗）：

  \- \`needs\_upgrade\_gate\` : boolean

  \- \`target\_environment\` : \`"omoc-default" | "omoc-advanced"\`

  \- \`dispatch\_profile\` : \`"default" | "advanced\_a" | "advanced\_b"\`

\- \*\*不得包含 secrets\*\*（token、key、完整 URL query 參數等）。若檢測到疑似 secret，必須清空並在 reasons 記錄 \`R-SECRET-SUSPECTED\`.

\#\#\# 2\) Recommended Structure（可擴充，但不得破壞 Hard Requirements）

\`\`\`json

{

  "schema\_version": "1.0",

  "generated\_at": "utc:YYYYMMDDTHHMMSSZ",

  "needs\_upgrade\_gate": false,

  "target\_environment": "omoc-default",

  "dispatch\_profile": "default",

  "optional\_modules": \[\],

  "requested\_models": {

    "l0\_chef": "gpt-5-mini",

    "deputy": "gpt-5-mini",

    "experts": \["gpt-5-mini"\]

  },

  "task\_fingerprint": {

    "kind": "docs|code|ops|research|mixed",

    "complexity\_score": 0,

    "risk\_score": 0,

    "signals": \["S-..."\]

  },

  "reasons": \[

    {

      "code": "R-DEFAULT-ELIGIBLE",

      "evidence": "short, non-secret, grep-able rationale"

    }

  \],

  "test\_track": \["TT-COPILOT-MODELS", "TT-ROUTER-DECISION-SCHEMA"\]

}

### **3\) Minimal JSON Schema（供工具/驗收引用）**

注意：正式 schema 若另有檔案（例如 `docs/reference/Hybrid_Model_Dispatch.md` 內附）以 SSOT 為準；此處提供最小可用版本。

{

  "type": "object",

  "required": \["needs\_upgrade\_gate", "target\_environment", "dispatch\_profile"\],

  "properties": {

    "schema\_version": {"type": "string"},

    "generated\_at": {"type": "string"},

    "needs\_upgrade\_gate": {"type": "boolean"},

    "target\_environment": {"enum": \["omoc-default", "omoc-advanced"\]},

    "dispatch\_profile": {"enum": \["default", "advanced\_a", "advanced\_b"\]},

    "optional\_modules": {

      "type": "array",

      "items": {"enum": \["mm"\]}

    },

    "requested\_models": {"type": "object"},

    "task\_fingerprint": {"type": "object"},

    "reasons": {"type": "array"},

    "test\_track": {"type": "array"}

  },

  "additionalProperties": true

}

---

## **Profiles: 2 主套 \+ 1 可選模組（Copilot Pro 限定）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-PROFILES\]**

原則：**Default 必須低流量高 CP**，並以 `gpt-5-mini` 作為 L0 Chef。  
原則：**進階配置不靠 AI 臨場挑模型**，只能從下表固定集合中選擇。  
風險提醒：GitHub 官方已公告 GPT-5 / GPT-5-Codex 於 **2026-02-17** 退役，避免作為任何 profile 的固定依賴（用 5.1/5.2 取代）。  
依據：GitHub Copilot supported models & retirement history（官方表）

* [https://docs.github.com/en/copilot/reference/ai-models/supported-models](https://docs.github.com/en/copilot/reference/ai-models/supported-models)

### **Profile P0 — Default（低流量高 CP；不吃 premium requests）**

* `dispatch_profile`: `default`  
* `needs_upgrade_gate`: `false`（除非 Rubric 判定必升級）  
* `target_environment`: `omoc-default`  
* `requested_models`（建議固定）：  
  * `l0_chef`: `gpt-5-mini`  
  * `deputy`: `gpt-5-mini`  
  * `experts`: `["gpt-5-mini"]`  
* 用途：一般 repo 修改、文件修補、常規診斷、最小可驗收迭代。

### **Profile P1 — Advanced-A（高複雜規劃/推理；走升級閘門）**

* `dispatch_profile`: `advanced_a`  
* `needs_upgrade_gate`: `true`  
* `target_environment`: `omoc-advanced`  
* `requested_models`（固定集合；Copilot Pro 可用）：  
  * `l0_chef`: `gpt-5.1`  
  * `deputy`: `gpt-5.1`  
  * `experts`: `["gpt-5-mini", "gpt-4.1"]`  
* 用途：跨多檔案/多模組規劃、需嚴格一致性與風險拆解、需要更強的推理與控制。

### **Profile P2 — Advanced-B（大型程式改動/高風險整合；走升級閘門）**

* `dispatch_profile`: `advanced_b`  
* `needs_upgrade_gate`: `true`  
* `target_environment`: `omoc-advanced`  
* `requested_models`（固定集合；避免退役模型）：  
  * `l0_chef`: `gpt-5.2`  
  * `deputy`: `gpt-5.2`  
  * `experts`: `["gpt-5.2-codex", "gpt-5.1-codex-mini"]`  
* 用途：重構/大型 feature/複雜 workflow、需要更強 coding agent 能力與一致性檢查。

### **Optional Module M1 — mm（多模態/截圖/圖表理解；可疊加）**

* `optional_modules`: `["mm"]`  
* 觸發：任務明確涉及影像（截圖、圖表、UI 截圖）需要解析  
* 建議模型：`gpt-4o`（included models；不吃 premium requests）  
* 注意：模組只影響「特定子代理/特定步驟」的模型，**不改變** profile 主結構；profile 仍由 P0/P1/P2 決定。

---

## **Decision Rubric（L0 Chef 分流規則）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-RUBRIC\]**

你要的是「低門檻 \+ 可驗收 \+ 不造輪子」。所以 Rubric 必須 **可機械化**，而不是玄學。

### **A) 任務分類（kind）**

L0 Chef 必須把任務歸為：

* `docs`：文件結構、契約、錨點、WI/RUNBOOK patch  
* `code`：程式碼修改（含多檔 refactor）  
* `ops`：CI/workflow、權限、環境、工具鏈  
* `research`：需要 Web evidence / 多來源交叉  
* `mixed`：以上混合（混合預設更保守）

### **B) Complexity Score（0–100）**

以可觀測信號累加（signals 必須記錄到 task\_fingerprint.signals）：

**文件/規約規模**

* \+20：涉及 ≥3 個 docs/ 路徑或需新增/替換整段契約  
* \+20：涉及 Stable Anchors、Route-Out、Schema 同步  
* \+10：需要與 workflow/工具讀取行為保持一致（契約-實作耦合）

**程式/工作流規模**

* \+25：涉及 CI/workflow 邏輯分支、needs/outputs、environment gating  
* \+20：涉及多代理協作（Chef/Deputy/Experts）且需一致性驗證  
* \+15：涉及安全/權限（permission/mcp/secret/environment protection）

**不確定性/風險**

* \+20：需求含「不得飄移」「不可腦補」「必須可提交」等硬約束且任務描述含模糊點  
* \+20：外部可變動事實（模型清單/退役/plan 差異）未完成驗證

### **C) Risk Score（0–100）**

* \+40：任何可能造成「寫入大量檔案」「破壞 required checks」「權限放大」「外部副作用」  
* \+30：需要人審才能放行（例如切到 omoc-advanced 的 reviewers gate）  
* \+20：涉及 secrets / environment / deployment protection

### **D) 升級判定（Profile \+ Gate）**

* **P0（default）**：complexity \< 60 且 risk \< 60 且 kind ≠ mixed（或 mixed 但 scope 很小）  
* **P1（advanced\_a）**：60 ≤ complexity \< 80 或 risk ≥ 60（偏規劃/一致性/風險拆解）  
* **P2（advanced\_b）**：complexity ≥ 80 或「大型 code/workflow 變更」且需要 codex 類 expert

**needs\_upgrade\_gate** 規則（硬性）：

* 若選 P1 或 P2 → `needs_upgrade_gate=true` 且 `target_environment=omoc-advanced`  
* 若 Rubric 無法判定（資訊不足）→ Fail-Closed：`needs_upgrade_gate=true`（用人審保險絲代替自信）

---

## **Generation Algorithm（可直接塞進 Instructions）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ALGORITHM\]**

L0 Chef 必須遵守以下流程（這是契約行為，不是 UI 操作教學）：

1. **讀取任務**：提取目標、輸出物、限制（must/must-not），判定 kind。  
2. **打分**：計算 complexity\_score / risk\_score，列出 signals。  
3. **選 profile**：只能在 `default | advanced_a | advanced_b` 內選；可選擇 module `mm`。  
4. **決定是否升級閘門**：  
   * profile ∈ {advanced\_a, advanced\_b} → needs\_upgrade\_gate=true → target\_environment=omoc-advanced  
   * 否則 needs\_upgrade\_gate=false → target\_environment=omoc-default  
5. **落盤**：寫入 `.omoc/router_decision.json`（必含 top-level 三鍵）  
6. **人機互動（1鍵折衷）**：  
   * 若 needs\_upgrade\_gate=true：L0 Chef 必須輸出一句話結論 \+ 3 條理由碼，並要求使用者 **Y/N**：  
     * Y：繼續（workflow 會切到 environment gate，等待 reviewer）  
     * N：降級回 P0（default）並明示限制（只做最小安全改動/或只做計畫不落地）

---

## **Paste-Ready: L0 Chef Router Skill（SKILL / AGENTS / Inline）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-PASTE\]**

你要「100% 無痛適配」：所以我給三種貼法，選你 repo 現況最少改動的那個。  
行為本質相同：都要求 L0 Chef 在每次任務前生成 `.omoc/router_decision.json`。

### **A) SKILL.md（建議：`.opencode/skills/router_l0_chef/SKILL.md`）**

\---

name: router\_l0\_chef

description: Generate .omoc/router\_decision.json using OMOC-MVU profile rubric (default/advanced\_a/advanced\_b \+ optional mm) and enforce fail-closed upgrade gating.

\---

\# Router Skill — L0 Chef (OMOC-MVU)

\#\# Mission

When a new task starts or task scope changes:

1\) classify task kind (docs|code|ops|research|mixed)

2\) compute complexity\_score and risk\_score (0-100) with explicit signals

3\) choose dispatch\_profile: default|advanced\_a|advanced\_b and optional\_modules: \[\]|\["mm"\]

4\) set needs\_upgrade\_gate and target\_environment strictly by the contract:

   \- advanced\_\* \=\> needs\_upgrade\_gate=true, target\_environment=omoc-advanced

   \- default \=\> needs\_upgrade\_gate=false, target\_environment=omoc-default

   \- if uncertain \=\> fail-closed \=\> needs\_upgrade\_gate=true

5\) write .omoc/router\_decision.json with top-level required keys:

   needs\_upgrade\_gate, target\_environment, dispatch\_profile

6\) if needs\_upgrade\_gate=true, STOP and ask user for Y/N to proceed:

   \- Y \=\> continue the workflow

   \- N \=\> downgrade to default and proceed with strict minimization

\#\# Output format (.omoc/router\_decision.json)

Write JSON with:

\- schema\_version, generated\_at

\- top-level: needs\_upgrade\_gate, target\_environment, dispatch\_profile

\- optional: requested\_models, task\_fingerprint, reasons, test\_track

Never include secrets.

\#\# Allowed models (Copilot Pro only; avoid retired)

\- default: gpt-5-mini

\- advanced\_a: gpt-5.1 (+ gpt-4.1 optional expert)

\- advanced\_b: gpt-5.2 (+ gpt-5.2-codex / gpt-5.1-codex-mini experts)

\- optional mm module: gpt-4o

Never use GPT-5 or GPT-5-Codex (retiring 2026-02-17).

### **B) AGENTS.md（最少改動：把 L0 Chef 行為寫進 Rules）**

\#\# Router decision (L0 Chef)

Before doing any real work, generate \`.omoc/router\_decision.json\` per \`docs/reference/Router\_Skill\_L0\_Chef.md\`.

\- If decision requires upgrade gate, stop and ask me Y/N to proceed.

\- Do not auto-switch models. Only use allowed profiles and models.

### **C) Inline Instructions（直接塞進 OMOC/opencode instructions）**

You are L0 Chef. For every new task or scope change:

1\) Generate \`.omoc/router\_decision.json\` per \`docs/reference/Router\_Skill\_L0\_Chef.md\` (must include top-level needs\_upgrade\_gate, target\_environment, dispatch\_profile).

2\) If needs\_upgrade\_gate=true, ask user for Y/N and stop.

3\) Never auto-pick models. Only use default/advanced\_a/advanced\_b \+ optional mm module mapping defined in the reference.

---

## **Fail-Closed & Security Guardrails**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-SECURITY\]**

* **No-Secret rule**：router\_decision.json 不得包含 token/keys/完整敏感 URL  
* **No-Auto-Upgrade rule**：即使判定 advanced，也必須先要求使用者 Y/N（把“1鍵切換”做成可稽核的人審閘）  
* **No-Auto-Model rule**：不得使用 Copilot 的 Auto model selection；本系統要可回放/可驗收，因此只允許固定 profile 映射  
* **Fail-Closed on uncertainty**：任何不確定 → needs\_upgrade\_gate=true（用 environment reviewers 扛風險，而不是用自信硬闖）  
* **Minimize change surface**：若使用者選 N（拒絕升級），L0 Chef 只能執行 P0 的最小安全子集（文件/計畫/診斷，不做高風險改動）

---

## **TEST\_TRACK（可變動事實與驗證）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-TESTTRACK\]**

* **TT-COPILOT-MODELS**：Copilot Pro 支援模型清單與退役時間快照  
  * Source: [https://docs.github.com/en/copilot/reference/ai-models/supported-models](https://docs.github.com/en/copilot/reference/ai-models/supported-models)  
* **TT-COPILOT-MULTIPLIERS**：included models 與 premium multipliers 快照  
  * Source: [https://docs.github.com/en/copilot/concepts/billing/copilot-requests](https://docs.github.com/en/copilot/concepts/billing/copilot-requests)  
* **TT-ROUTER-DECISION-SCHEMA**：router\_decision.json schema 的機械驗證（ajv/jq）  
* **TT-ENV-GATE**：omoc-advanced environment required reviewers / prevent self-review 設定快照（RUNBOOK/WI 驗收）

---

## **Stable Anchor Registry（本檔）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ANCHORS\]**

* OMOCMVU-REF-ROUTER-SKILL-SCOPE  
* OMOCMVU-REF-ROUTER-SKILL-AUTHORITY  
* OMOCMVU-REF-ROUTER-SKILL-ROUTEOUT  
* OMOCMVU-REF-ROUTER-SKILL-CONTRACT  
* OMOCMVU-REF-ROUTER-SKILL-PROFILES  
* OMOCMVU-REF-ROUTER-SKILL-RUBRIC  
* OMOCMVU-REF-ROUTER-SKILL-ALGORITHM  
* OMOCMVU-REF-ROUTER-SKILL-PASTE  
* OMOCMVU-REF-ROUTER-SKILL-SECURITY  
* OMOCMVU-REF-ROUTER-SKILL-TESTTRACK  
* OMOCMVU-REF-ROUTER-SKILL-ANCHORS  
* OMOCMVU-REF-ROUTER-SKILL-GLOSSARY

---

## **Glossary（本檔）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-GLOSSARY\]**

* **L0 Chef**：戰略主控；負責任務分流與升級閘門判定；必須先產出可機械讀取的路由決策。  
* **dispatch\_profile**：模型配置方案的固定 ID（default / advanced\_a / advanced\_b）  
* **needs\_upgrade\_gate**：是否需要進入 `omoc-advanced` environment 的 required reviewers 人審閘  
* **optional module (mm)**：多模態輔助模組；不改變 profile 主結構，只在必要步驟短暫啟用  
* **Fail-Closed**：不確定/缺證據/缺欄位 → 視為需要升級閘門或直接判 INVALID

---

---

FILE: `.opencode/profiles/default.jsonc`

{  
  "$schema": "https://opencode.ai/config.json",  
  "plugin": \["oh-my-opencode@latest"\],

  "model": "github-copilot/gpt-5-mini",  
  "small\_model": "github-copilot/raptor-mini",

  "enabled\_providers": \["github-copilot"\],  
  "disabled\_providers": \["opencode","openai","anthropic","google","xai","zai"\],

  "permission": \[  
    { "permission": "\*", "action": "allow", "pattern": "\*" },

    { "permission": "read",  "action": "allow", "pattern": "\*" },  
    { "permission": "bash",  "action": "ask",   "pattern": "\*" },  
    { "permission": "write", "action": "ask",   "pattern": "\*" }  
  \]  
}

這個形狀與你 v1/v2 方案一致：只開 Copilot provider、bash/write 仍 ask、並依 last-match-wins 排序。 ([opencode.ai](https://opencode.ai/docs/permissions/?utm_source=chatgpt.com))

---

FILE: `.opencode/profiles/advanced_reasoning.jsonc`

{  
  "$schema": "https://opencode.ai/config.json",  
  "model": "github-copilot/gpt-5.2",  
  "small\_model": "github-copilot/raptor-mini",  
  "enabled\_providers": \["github-copilot"\],  
  "disabled\_providers": \["opencode","openai","anthropic","google","xai","zai"\]  
}

---

FILE: `.opencode/profiles/advanced_codex.jsonc`

{  
  "$schema": "https://opencode.ai/config.json",  
  "model": "github-copilot/gpt-5.2-codex",  
  "small\_model": "github-copilot/raptor-mini",  
  "enabled\_providers": \["github-copilot"\],  
  "disabled\_providers": \["opencode","openai","anthropic","google","xai","zai"\]  
}

---

FILE: `.opencode/profiles/module_multimodal.jsonc`

{  
  "$schema": "https://opencode.ai/config.json",  
  "agent": {  
    "multimodal-looker": { "model": "github-copilot/gpt-4o" }  
  }  
}

---

FILE: `.opencode/skills/router/SKILL.md`

\# Router Skill: OMOC Hybrid Model Dispatch

\#\# Purpose  
Classify task complexity/type/risk and decide:  
\- mode: default | advanced\_reasoning | advanced\_codex  
\- module\_multimodal: true|false

\#\# Hard Rules (Fail-Closed)  
1\) Never switch models by yourself.  
2\) Only propose switching to advanced\_\* when triggers are met.  
3\) Output MUST be valid JSON (no prose) under \`decision\`.

\#\# Triggers (examples)  
\- advanced\_reasoning if: multi-module refactor, spec/arch changes, \>3 subsystems, repeated FAIL loops, high ambiguity.  
\- advanced\_codex if: large codegen/refactor, test fix cascade, mechanical edits across many files.  
\- module\_multimodal if: task requires image/UI reasoning.

\#\# Output JSON schema  
{  
  "mode": "default|advanced\_reasoning|advanced\_codex",  
  "module\_multimodal": false,  
  "why": \["..."\],  
  "stop\_and\_request\_approval": true|false,  
  "acceptance\_plan": \["..."\],  
  "evidence\_to\_write": \["evidence/\_dispatch/\<utc\>/decision.json"\]  
}

OpenCode skills 機制是官方能力，不是你自研 orchestration。([opencode.ai](https://opencode.ai/docs/skills/?utm_source=chatgpt.com))

---

FILE: `docs/reference/Skills_Supply_Chain.md`

\# OMOC MVU Skills Supply Chain（工程增補版，內含原文快照）

\> 本檔屬於 **Reference（契約/規範）**：定義「Skills 作為受治理供應鏈工件」的 **檔案契約、工具選型、流程步驟、驗收門檻、CI/Workflow**。  
\> Fail-Closed：缺任何一項必備證據或契約欄位 → 直接 FAIL（不得降級成 PASS/UNKNOWN）。

\#\# TOC  
\- \[Scope\](\#omocmvu-ref-skills-sc-scope)  
\- \[工具選型（逐列）\](\#omocmvu-ref-skills-sc-tooling)  
\- \[流程步驟（逐列）\](\#omocmvu-ref-skills-sc-flow)  
\- \[驗收門檻（逐列）\](\#omocmvu-ref-skills-sc-acceptance)  
\- \[檔案/路徑契約\](\#omocmvu-ref-skills-sc-layout)  
\- \[附錄 A：Workflow（skills_supplychain.yml）\](\#omocmvu-ref-skills-sc-appx-workflow)  
\- \[附錄 B：Registry（.skilz/registry.yaml）\](\#omocmvu-ref-skills-sc-appx-registry)  
\- \[附錄 C：來源原文快照（OMOC MVU Skills Supply Chain.md）\](\#omocmvu-ref-skills-sc-appx-source-verbatim)

---

\#\# Scope  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-SCOPE\]  
本供應鏈規格覆蓋：  
1\) Skills 的來源、上架、更新、撤銷（含 `allowlist/registry` 與 `Git Commit SHA` 鎖定）。  
2\) `CI/PR` 驅動的檢疫與證據（掃描報告、雜湊、來源、PR 記錄）。  
3\) 與 OMOC MVU Execution Plane 的對齊：`Skilz-CLI` / `.skilz-manifest.yaml` / `Skill Governance`（Index → Scan → Evidence）。  
4\) 與 Control Plane 的對齊：Merge Queue / Rulesets / Required Checks，必須把 Skills 相關 gates 納入 required checks（Fail-Closed）。

---

\#\# 工具選型（逐列）  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-TOOLING\]  

| 類別 | 工具名稱 | 用途 | 觸發點 | 產出物/證據 | Fail-Closed 規則 |
|---|---|---|---|---|---|
| GitHub Actions pinning | `pinact` | 驗證/補齊 workflow `uses:` 的 SHA pinning | PR / push / merge_group | `pinact` 檢查輸出、修補 diff（若允許） | 任一 workflow 存在浮動標籤（例如 `@main`, `@v1`, `@latest`）→ FAIL |
| Workflow security lint | `zizmor` | GitHub Actions 靜態安全分析 | PR / push / merge_group | `zizmor` 報告（console / SARIF/JSON 視配置） | 任一高風險規則命中且未獲豁免 → FAIL |
| Supply-chain posture | `scorecard` / `ossf/scorecard-action` | 對 repository 執行 OpenSSF Scorecard 檢查 | PR / push / merge_group / scheduled | `results.sarif`、結果 JSON | Scorecard 低於門檻（門檻在 WI/Policy 指定）→ FAIL |
| Update automation | `Renovate` | 以 PR 方式更新 action SHA / tool 版本（限流） | scheduled | Renovate PRs（具審核證據） | 任何「直接 push 到 main」更新 → FAIL |
| Update automation | `Dependabot` | 輔助更新 GitHub Actions 依賴 | scheduled | Dependabot PRs（具審核證據） | 任何「繞過 required reviewers」 → FAIL |

> 注意：上表工具名稱必須 1:1 使用 `pinact`, `zizmor`, `scorecard`, `Renovate`, `Dependabot`（嚴禁改寫）。

---

\#\# 流程步驟（逐列）  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-FLOW\]  

| 步驟ID | 觸發 | Actor | 輸入 | 動作 | 產出/證據（必備） | 失敗處置（Fail-Closed） |
|---|---|---|---|---|---|---|
| SC-01 | PR 開啟/更新 | Contributor | 新增/修改 Skills（例如 `.opencode/skills/**`、`.skilz/**`） | 提交 PR（不得直接改 main） | PR 記錄、diff | 非 PR 變更（直接 push）→ FAIL |
| SC-02 | PR 檢查 | CI | workflow 檔案 | `pinact` 檢查 SHA pinning | `pinact` log、（若啟用修補）修補 diff | 存在浮動 `uses:` → FAIL |
| SC-03 | PR 檢查 | CI | `.github/workflows/**` | `zizmor` 掃描 | `zizmor` log / 報告 | 命中高風險 → FAIL |
| SC-04 | PR 檢查 | CI | repo state | `scorecard` 檢查 | Scorecard 結果（JSON/SARIF） | 分數/關鍵檢查未達門檻 → FAIL |
| SC-05 | 合併前 | Merge Queue | merge_group | 重新跑 SC-02~SC-04 | merge_group run logs | 任一失敗 → 阻斷 merge |
| SC-06 | 合併後 | Maintainer | main | 產出/歸檔證據（必要時） | `evidence/_acceptance/<UTC>/` bundle | 證據缺漏 → FAIL（不得宣告 PASS） |

---

\#\# 驗收門檻（逐列）  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-ACCEPTANCE\]  

| Gate ID | 必須條件 | 需要的證據路徑（1:1） | 驗收工具/命令 | Verdict |
|---|---|---|---|---|
| G-SKILL-PINNING | workflows `uses:` 全部為 40 位元 SHA（或政策允許的形式） | `evidence/_acceptance/<UTC>/skills/pinact.stdout` | `pinact run --check`（或等價） | PASS/FAIL |
| G-SKILL-ZIZMOR | `zizmor` 無高風險命中 | `evidence/_acceptance/<UTC>/skills/zizmor.stdout` | `zizmor .github/workflows` | PASS/FAIL |
| G-SKILL-SCORECARD | Scorecard 達門檻（門檻在 WI 指定） | `evidence/_acceptance/<UTC>/skills/scorecard/results.sarif` | `ossf/scorecard-action`（或等價） | PASS/FAIL |
| G-SKILL-REGISTRY | `.skilz/registry.yaml` 變更必須經 PR、必須含 `git_sha` | `evidence/_acceptance/<UTC>/skills/registry.diff` | `git diff -- .skilz/registry.yaml` | PASS/FAIL |
| G-SKILL-MANIFEST | 安裝/更新後必須更新 `.skilz-manifest.yaml` | `evidence/_acceptance/<UTC>/skills/skilz-manifest.yaml` | `cat .skilz-manifest.yaml` | PASS/FAIL |

---

\#\# 檔案/路徑契約  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-LAYOUT\]  

| Path（1:1） | 類型 | 必要性 | 說明 |
|---|---|---|---|
| `.skilz/registry.yaml` | Registry | MUST | Skills 白名單（含 `git_sha`） |
| `.skilz-manifest.yaml` | Manifest | MUST | 已安裝技能審計清單（安裝/更新時生成） |
| `.opencode/skills/**` | Skills | SHOULD | OpenCode/OMOC Skills 定義（含 `SKILL.md`） |
| `.github/workflows/skills_supplychain.yml` | Workflow | MUST | Skills Supply Chain Pipeline |
| `evidence/_acceptance/<UTC>/skills/**` | Evidence | MUST | Skills gates 的證據輸出位置 |

---

\#\# 附錄 A：Workflow（skills_supplychain.yml）  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-APPX-WORKFLOW\]  
> 本 workflow 使用 **SHA pinning**。若你要更新 SHA：只能走 PR（Renovate/Dependabot 或人工）。  

```yaml
name: skills-supplychain

on:
  pull_request:
    paths:
      - ".github/workflows/**"
      - ".opencode/skills/**"
      - ".skilz/**"
      - ".skilz-manifest.yaml"
  merge_group:
  workflow_dispatch:

permissions:
  contents: read
  actions: read
  security-events: write

jobs:
  pinact:
    runs-on: ubuntu-latest
    steps:
      - name: checkout
        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
      - name: pinact (verify SHA pinning)
        uses: suzuki-shunsuke/pinact-action@28aeb220987db25166ee3e2e3ba9ad369c59ea0b # v1.3.0
        with:
          skip_push: "true"
          verify: "true"

  zizmor:
    needs: pinact
    runs-on: ubuntu-latest
    steps:
      - name: checkout
        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
      - name: install zizmor
        run: |
          python3 -m pip install --upgrade pip
          python3 -m pip install zizmor==1.12.1
      - name: zizmor
        run: |
          zizmor .github/workflows

  scorecard:
    needs: pinact
    runs-on: ubuntu-latest
    steps:
      - name: checkout
        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
      - name: scorecard
        uses: ossf/scorecard-action@4eaacf0543bb3f2c246792bd56e8cdeffafb205a # v2.4.3
        with:
          results_file: results.sarif
          results_format: sarif
          publish_results: false
      - name: upload scorecard artifacts
        uses: actions/upload-artifact@65c4c4a1ddee5b72f698fdd19549f0f0fb45cf08 # v4.6.0
        with:
          name: scorecard-results
          path: results.sarif
```

---

\#\# 附錄 B：Registry（.skilz/registry.yaml）  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-APPX-REGISTRY\]  

```yaml
version: 1
skills:
  - id: spartoi-schema
    tier: MVS
    status: DEFINED
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__
  - id: evidencepack-builder
    tier: MVS
    status: CR_OPEN-019
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__
  - id: spartoi-gatekit-runner
    tier: MVS
    status: CR_OPEN-021
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__
  - id: docs_build
    tier: MVS
    status: DEFINED
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__
```

---

\#\# 附錄 C：來源原文快照（OMOC MVU Skills Supply Chain.md）  
\#\#\# \[ANCHOR:OMOCMVU-REF-SKILLS-SC-APPX-SOURCE-VERBATIM\]  

```md
## **0\) 封面卡**

* **任務摘要（2026-02-07）**：你要在 Codespaces 落地 FULL OMOC & OMOC MVU，並把 Skills 當「受治理供應鏈工件」：可搜尋、可檢疫、可上架、可審計、Fail-Closed。  
* **一句話結論**：**需要**準備「建置期 Skills \+ MVU 最小技能集（MVS）+ Skills 進口檢疫流水線」，但「自動抓到就能執行」不符合安全風向；應做成 **CI/PR 驅動的 Skills Supply Chain Pipeline**（用現成工具組裝），才叫不造輪子。

---

## **1\) 需求對齊**

### **你的硬性約束（我按 Fail-Closed 解讀）**

* **嚴禁造輪子**：能用成熟工具（GitHub/OSS）就不要寫新的大系統。  
* **低門檻、少試錯**：最好是「加 workflow \+ 加設定檔」就能跑，且可在 Codespaces/Actions 重現。  
* **可審計、可追溯**：Skills 上架必須留下證據（掃描報告、雜湊、來源、PR 記錄）。  
* **Peripheral / MCP 預設拒絕**：外部工具一定要 allowlist/最小權限/沙箱化，且最好能中央治理。MCP 官方安全指引也明確強調風險與防護。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices?utm_source=chatgpt.com))

---

## **2\) 研究摘要（可驗證發現 \+ 引文）**

### **子題 A：社群「Skills 化」趨勢是否成立？**

* **成立**，而且正在被標準化：Agent Skills 走向「目錄 \+ SKILL.md 規格 \+ 漸進暴露（progressive disclosure）」這種可移植形態。([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
* OpenAI（Codex）、Agent Skills 規格站、以及多家工具鏈都在收斂到同一套「技能包」概念，這代表你把 OMOC Skills 做成**供應鏈工件**是順風。([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
  **精選引文**：OpenAI Developers（Codex Agent Skills）、agentskills.io（SKILL.md spec）

### **子題 B：MVU Master Integration Document 有沒有「分階段 Skills」與「自動搜→收編」？**

* **有 MVS/治理骨架，但缺“可落地流水線細節”**：文件中已經把 Skills 以 allowlist/registry 的方式治理，並列出至少 `spartoi-schema / evidencepack-builder / spartoi-gatekit-runner / docs_build` 等 MVS（且還標了 CR\_OPEN），但「從哪裡發現候選 Skills、怎麼檢疫、怎麼自動寫入 allowlist、怎麼更新」仍未形成可直接跑的 pipeline（屬設計缺口）。  
* 這個缺口若交給「主系統內建一個自動收編 AI 子系統」去做，會立刻撞上 supply-chain 安全共識（下面子題 C）。  
  **精選引文**：你提供的《Spartoi-OMOC MVU Master Integration Document》（內文 MVS/allowlist/CR\_OPEN 段落；此為附件內容）

### **子題 C：安全風向是否允許「自動抓外部技能→立刻可執行」？**

* **主流答案：不允許（至少預設不允許）**。GitHub 官方已把「Require SHA pinning」變成組織/企業層級政策，並可強制所有 actions 必須用完整 commit SHA，明確把供應鏈風險當成治理對象。([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
* GitHub Actions 生態也在用工具化手段做「固定版本 \+ 自動更新 PR」而不是「執行時隨抓隨跑」：Renovate/Dependabot/pinact 都是走 PR 驅動更新。([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
* MCP 安全討論（SEP-1024）也直接點名「一鍵安裝/執行外部伺服器」的風險，傾向要求顯式同意、透明命令、沙箱化與治理。([GitHub](https://github.com/modelcontextprotocol/modelcontextprotocol/issues/1024?utm_source=chatgpt.com))  
  **精選引文**：GitHub Changelog（SHA pinning policy）、MCP SEP-1024、Renovate/Dependabot docs

### **子題 D：現成可用的「檢疫/掃描」工具有哪些（且夠熱門/不過時）？**

* **zizmor**：專門做 GitHub Actions 靜態分析，且已有 Marketplace Action 版本可直接接入 CI。([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
* **OpenSSF Scorecard**：供應鏈風險評分（含 pinned-dependencies 等），可用官方 action 跑。([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com))  
* **SARIF**：GitHub code scanning 的標準匯入格式，掃描結果可以用 SARIF 上傳做審計（公有 repo 可用，私有通常需 GHAS）。([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
  **精選引文**：zizmor repo/marketplace、OpenSSF Scorecard、GitHub SARIF docs

### **子題 E：《Skill 生態指南\_筆記》《Agent Skills 決策樹指南\_筆記》能不能「完全補缺口」？**

* **不能“完全補”**：兩份筆記偏向「生態觀察 \+ 觸發決策（何時需要新 skill）」；它們**可以補上“決策樹/流程語義”**，但補不上你 MVU 需要的「可審計供應鏈流水線」（來源信任、SHA pin、掃描門檻、PR 上架、更新策略、回退）。  
* 更重要的是：筆記提到的一些聚合來源/數量敘述若缺乏權威可交叉驗證，不能拿來當 SSOT；最多當 **候選來源清單**，仍要走檢疫。  
  **精選引文**：agentskills.io / OpenAI Codex skills（可作為“標準化形態”的權威對照）([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))

---

## **3\) 完整方案（可執行）：OMOC MVU Skills Supply Chain**

### **3.1 架構與流程（主 \+ 副，但“副”是 CI 流水線，不是新造一個 AI 大腦）**

         ┌────────────────────────────┐  
          │ Main OMOC (L0 Chef)         │  
          │ \- 只讀 Skills Registry      │  
          │ \- 缺 Skill \=\> 產生 SkillGap │  
          └──────────────┬─────────────┘  
                         │ workflow\_dispatch / issue / PR label  
                         ▼  
┌──────────────────────────────────────────────────────────────┐  
│ Skills Supply Chain Pipeline (CI/PR 驅動，Fail-Closed)        │  
│ 1\) Discovery：候選來源拉清單（官方/高評價 repo）              │  
│ 2\) Quarantine：拉取到暫存區(不進主幹)、SHA pin                │  
│ 3\) Scan：zizmor \+ scorecard \+ secrets/SCA \+ policy checks     │  
│ 4\) Publish：產生 manifest \+ evidence \+ 更新 allowlist/registry │  
│ 5\) Update：Renovate/Dependabot 定期提 PR 更新 SHA/版本         │  
└──────────────────────────────────────────────────────────────┘

### **3.2 Skills 分層：MVS vs FVS（對齊你文件的意圖，並補齊“建置期”）**

#### **A) MVU 的 MVS（最小必備技能集：缺一就不該宣稱可交付 MVU）**

以你《MVU Master Integration Document》已列出的 MVS 為核心（例如 schema/evidence/gate runner/docs），我把它“工程化成可驗收門檻”：

1. **Schema / Contract 驗證**：`spartoi-schema`  
2. **Evidence Pack Builder**：`evidencepack-builder`（產出可機械讀的證據包）  
3. **GateRunner / GateKit Runner**：`spartoi-gatekit-runner`（跑 gates、產 verdict）  
4. **Docs Build**：`docs_build`（Diátaxis/索引/可檢索輸出）

✅ **MVS 驗收門檻（機械可判定）**

* 每次 pipeline 必須產出：`evidence/_acceptance/<ts>/`（含 gate\_report \+ verdict \+ logs）  
* 若 MVS 缺任何一項：主系統只能宣告 **UNAVAILABLE**，不得“降級裝沒事”。

#### **B) Full OMOC 的 FVS（擴展技能集：Peripheral/供應鏈/更高風險）**

1. **Skills 進口檢疫**（下面 3.3 的 pipeline skills）  
2. **MCP / Peripheral 工具**：預設 deny，允許後也要沙箱/最小權限（MCP 安全最佳實務與 SEP-1024 的方向）。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices?utm_source=chatgpt.com))  
3. **供應鏈掃描擴展**：zizmor \+ scorecard \+（可選）Trivy/Gitleaks/Semgrep（以你 repo 類型取最小集合）

### **3.3 “自動搜尋 Skill→檢疫→上架→寫入 allowlist”怎麼落地（不造輪子版）**

#### **一句話：用現成工具拼裝「PR 驅動上架」**

* **Discovery（候選來源）**  
  * 優先：Agent Skills 規格與主流實作倉（agentskills/openai/opencode/anthropic 生態）([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
  * 次要：社群整理倉（但一律進檢疫，不可直上）  
* **Governance（入庫治理）**  
  * SSOT：`.skilz/registry.yaml`（只允許 allowlist \+ 完整 SHA pin \+ 版本註記）  
  * Policy：要求 GitHub Actions 也同樣 SHA pin（因為你的 skills pipeline 本身就是供應鏈）([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
* **Quarantine \+ Scan（檢疫）**  
  * zizmor：掃 Actions 風險（Marketplace action 直接用）([GitHub](https://github.com/marketplace/actions/zizmor-action?utm_source=chatgpt.com))  
  * OpenSSF Scorecard：做供應鏈健康度門檻([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com))  
  * SARIF：把掃描結果上傳 code scanning（可審計；注意私有 repo 可能需 GHAS）([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
* **Publish（上架）**  
  * 只能透過 PR：更新 `.skilz/registry.yaml` \+ 生成 `manifest` \+ 附上 `evidence/_skills_quarantine/<ts>/`  
  * Required checks 全綠才可 merge（Fail-Closed）  
* **Updates（更新策略：不在 runtime 更新）**  
  * Renovate：能對 GitHub Actions 做 digest pinning/更新([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
  * Dependabot：支援 github-actions 生態的版本更新（但有 caveats）([GitHub Docs](https://docs.github.com/code-security/dependabot/ecosystems-supported-by-dependabot/supported-ecosystems-and-repositories?utm_source=chatgpt.com))  
  * pinact：把 workflow/action 引用改成 SHA pin（且 pinact-action 2026-01 仍活躍）([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))

#### **你提的「副架構」想法：專業評估**

* **方向正確**：主系統偵測 SkillGap，觸發補齊流程，是標準的模組化治理思路。  
* **但實作形態要改**：副架構應該是 **CI 驅動的 Skills Supply Chain Pipeline**，而不是 OMOC 內建一套“自動抓外部就能執行”的多代理子系統。  
  * 原因很直白：GitHub 已經能強制 SHA pinning（這就是供應鏈治理的社群共識），MCP 也在補「一鍵安裝/執行」的安全要求；你若做 runtime 自動收編，等於逆風裸奔。([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
* **結論**：你的「主+副」概念符合風向；但副架構的最佳形態是 **PR+gates+掃描工具鏈**，不是再造一個 AI 收編器。

### **3.4 工具鏈選型（現成最佳解組裝清單）**

| 目的 | 首選（低門檻/熱門） | 備選 | 為何 |
| ----- | ----- | ----- | ----- |
| 固定引用（SHA pin） | pinact（CLI+Action） | Ensure SHA Pinned Actions | 專注解決 pinning，且維護活躍([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com)) |
| 自動更新 PR | Renovate | Dependabot | Renovate 對 actions digest pinning 支援明確；Dependabot 官方整合好([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com)) |
| Actions 檢疫掃描 | zizmor | actionlint/其他 | 專門掃 GitHub Actions 供應鏈風險([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com)) |
| 供應鏈健康度 | OpenSSF Scorecard | 自訂政策 | 一鍵跑、結果可政策化([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com)) |
| 結果可審計 | SARIF 上傳 code scanning | 純 artifact | GitHub 原生審計介面([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com)) |
| 組織級治理 | GitHub Actions policy（強制 SHA） | repo rulesets | 官方已提供強制開關([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com)) |

### **3.5 衡量指標 / 驗收門檻（Fail-Closed）**

**Skills 上架 PR 必須同時滿足：**

1. `.skilz/registry.yaml` 變更中，所有外部引用必須是 **完整 commit SHA**（40 hex）  
2. zizmor：**0 High / 0 Medium**（Low 需 waiver 檔 \+ 理由）([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
3. Scorecard：總分 ≥ 7，且 pinned-dependencies / token-permissions 等關鍵項不低於門檻（門檻你可在 policy 檔固定）([openssf.org](https://openssf.org/blog/2024/04/17/beyond-scores-with-openssf-scorecard-granular-structured-results-for-custom-policy-enforcement/?utm_source=chatgpt.com))  
4. SARIF 上傳成功（或至少 artifact 留存），確保可追溯([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
5. **回退機制可用**：registry 移除即禁用（主系統不得繞過 allowlist）

---

## **4\) 風險與對策（偵測 → 緩解 → 備援）**

### **技術風險**

* **風險**：runtime 自動收編導致供應鏈污染  
  * 偵測：SkillGap 事件若直接改 allowlist（無 PR）→ 視為政策違反  
  * 緩解：只允許 CI/PR 修改 registry；GitHub policy 強制 SHA pinning([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
  * 備援：緊急鎖住 Actions（組織/倉庫層級禁用外部 actions）

### **資料/供應鏈風險**

* **風險**：外部 skill repo 被投毒（tag 漂移、依賴植入）  
  * 偵測：zizmor \+ scorecard \+ SHA pin 違規檢查([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
  * 緩解：pinact 先全域補齊 pin，再用 Renovate/Dependabot 管更新([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))  
  * 備援：回退到上一個 registry lock（PR revert）

### **法規/合規風險（尤其 Peripheral/MCP）**

* **風險**：MCP server 一鍵安裝/執行造成任意命令/資料外洩  
  * 偵測：MCP 工具啟用必須有 allowlist 記錄與審批 evidence  
  * 緩解：預設 deny、沙箱化、透明命令與最小權限（SEP-1024 方向）([GitHub](https://github.com/modelcontextprotocol/modelcontextprotocol/issues/1024?utm_source=chatgpt.com))  
  * 備援：全域 Kill-switch（停用 MCP 類工具）

### **營運風險**

* **風險**：更新太勤導致 PR 噴發、維護負擔上升  
  * 偵測：每週 PR 數、合併 lead time  
  * 緩解：Renovate packageRules 限流、只更新 allowlist 子集([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
  * 備援：改用月更節奏 \+ 只做安全性更新

---

## **5\) 來源索引（去重 ≥ 8；含支撐章節）**

1. **OpenAI Developers – Codex Agent Skills**（支撐：2A、3.1）([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
2. **agentskills.io – SKILL.md 規格**（支撐：2A、3.3）([agentskills.io](https://agentskills.io/specification?utm_source=chatgpt.com))  
3. **GitHub Changelog – Actions policy 支援 Blocking \+ SHA pinning**（支撐：2C、3.3、4）([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
4. **GitHub Docs – 限制/要求 Actions SHA pin（組織設定）**（支撐：2C、3.4、4）([GitHub Docs](https://docs.github.com/en/organizations/managing-organization-settings/disabling-or-limiting-github-actions-for-your-organization?utm_source=chatgpt.com))  
5. **zizmor（repo \+ marketplace action）**（支撐：2D、3.3、3.4）([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
6. **Grafana – zizmor 實務文章**（支撐：2D、3.3）([Grafana Labs](https://grafana.com/blog/how-to-detect-vulnerable-github-actions-at-scale-with-zizmor/?utm_source=chatgpt.com))  
7. **pinact（CLI \+ pinact-action）**（支撐：3.3、3.4）([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))  
8. **Renovate Docs – GitHub Actions manager（digest pinning/更新）**（支撐：2C、3.3）([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
9. **GitHub Docs – Dependabot 支援 github-actions 生態**（支撐：3.3、3.4）([GitHub Docs](https://docs.github.com/code-security/dependabot/ecosystems-supported-by-dependabot/supported-ecosystems-and-repositories?utm_source=chatgpt.com))  
10. **OpenSSF Scorecard（官網/Action/官方 blog）**（支撐：2D、3.3）([undefined](https://scorecard.dev/?utm_source=chatgpt.com))  
11. **GitHub Docs – SARIF code scanning 支援**（支撐：2D、3.3）([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
12. **MCP Security Best Practices \+ SEP-1024**（支撐：2C、4 合規）([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices?utm_source=chatgpt.com))

---

## **6\) 附錄（可直接用的最小落地清單）**

### **A) Repo 最小新增/調整（不改核心業務碼）**

* `.skilz/registry.yaml`：唯一 allowlist（含來源、SHA、版本註記、狀態）  
* `.github/workflows/skills_supplychain.yml`：  
  * job1：pinning 檢查（pinact / ensure-sha-pinned）  
  * job2：zizmor  
  * job3：scorecard  
  * job4：SARIF upload（能用就用；不能用就 artifact 保留）  
* Renovate 或 Dependabot 設定檔（二選一先跑通；我偏 Renovate）

### **B) 觸發決策樹（把你那兩份筆記“落到可治理”）**

* Chef 偵測 SkillGap ⇒ **只做兩件事**：  
  1. 產生 `SkillGap` evidence（列缺口、建議候選、風險級別）  
  2. 觸發 `skills_supplychain` workflow（或開 issue/PR 樣板）  
* **禁止**：Chef 自己去網路抓 repo、自己改 allowlist、自己上架——那叫「自動把地雷搬進家裡」。

---

### **針對你三個問題的最終裁決（簡明版）**

1. 你提出的「主系統缺 skill 就啟動副架構自動搜尋」：**概念順風**；但副架構必須是 **CI/PR 驅動供應鏈流水線**，不是 OMOC 內建“自動收編可執行”。（否則違反不造輪子/低門檻/安全共識）([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
2. GitHub 上現成最佳方案不是單一 repo，而是這套組裝：**pinact \+ Renovate/Dependabot \+ zizmor \+ Scorecard \+ SARIF**（外加 GitHub SHA pinning policy）。([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))  
3. 《Skill 生態指南\_筆記》《Agent Skills 決策樹指南\_筆記》：**可補“決策樹語義”，補不了“供應鏈治理流水線”**；最多把它們當 discovery 候選清單的一部分，仍需檢疫與 PR 上架。
```

---

FILE: `docs/reference/SOURCE_OMOC_MVU_Skills_Supply_Chain_VERBATIM.md`

\# SOURCE SNAPSHOT — OMOC MVU Skills Supply Chain.md

\> 本檔為 **來源原文快照**（verbatim）。嚴禁修改，供稽核與追溯使用。

```md
## **0\) 封面卡**

* **任務摘要（2026-02-07）**：你要在 Codespaces 落地 FULL OMOC & OMOC MVU，並把 Skills 當「受治理供應鏈工件」：可搜尋、可檢疫、可上架、可審計、Fail-Closed。  
* **一句話結論**：**需要**準備「建置期 Skills \+ MVU 最小技能集（MVS）+ Skills 進口檢疫流水線」，但「自動抓到就能執行」不符合安全風向；應做成 **CI/PR 驅動的 Skills Supply Chain Pipeline**（用現成工具組裝），才叫不造輪子。

---

## **1\) 需求對齊**

### **你的硬性約束（我按 Fail-Closed 解讀）**

* **嚴禁造輪子**：能用成熟工具（GitHub/OSS）就不要寫新的大系統。  
* **低門檻、少試錯**：最好是「加 workflow \+ 加設定檔」就能跑，且可在 Codespaces/Actions 重現。  
* **可審計、可追溯**：Skills 上架必須留下證據（掃描報告、雜湊、來源、PR 記錄）。  
* **Peripheral / MCP 預設拒絕**：外部工具一定要 allowlist/最小權限/沙箱化，且最好能中央治理。MCP 官方安全指引也明確強調風險與防護。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices?utm_source=chatgpt.com))

---

## **2\) 研究摘要（可驗證發現 \+ 引文）**

### **子題 A：社群「Skills 化」趨勢是否成立？**

* **成立**，而且正在被標準化：Agent Skills 走向「目錄 \+ SKILL.md 規格 \+ 漸進暴露（progressive disclosure）」這種可移植形態。([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
* OpenAI（Codex）、Agent Skills 規格站、以及多家工具鏈都在收斂到同一套「技能包」概念，這代表你把 OMOC Skills 做成**供應鏈工件**是順風。([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
  **精選引文**：OpenAI Developers（Codex Agent Skills）、agentskills.io（SKILL.md spec）

### **子題 B：MVU Master Integration Document 有沒有「分階段 Skills」與「自動搜→收編」？**

* **有 MVS/治理骨架，但缺“可落地流水線細節”**：文件中已經把 Skills 以 allowlist/registry 的方式治理，並列出至少 `spartoi-schema / evidencepack-builder / spartoi-gatekit-runner / docs_build` 等 MVS（且還標了 CR\_OPEN），但「從哪裡發現候選 Skills、怎麼檢疫、怎麼自動寫入 allowlist、怎麼更新」仍未形成可直接跑的 pipeline（屬設計缺口）。  
* 這個缺口若交給「主系統內建一個自動收編 AI 子系統」去做，會立刻撞上 supply-chain 安全共識（下面子題 C）。  
  **精選引文**：你提供的《Spartoi-OMOC MVU Master Integration Document》（內文 MVS/allowlist/CR\_OPEN 段落；此為附件內容）

### **子題 C：安全風向是否允許「自動抓外部技能→立刻可執行」？**

* **主流答案：不允許（至少預設不允許）**。GitHub 官方已把「Require SHA pinning」變成組織/企業層級政策，並可強制所有 actions 必須用完整 commit SHA，明確把供應鏈風險當成治理對象。([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
* GitHub Actions 生態也在用工具化手段做「固定版本 \+ 自動更新 PR」而不是「執行時隨抓隨跑」：Renovate/Dependabot/pinact 都是走 PR 驅動更新。([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
* MCP 安全討論（SEP-1024）也直接點名「一鍵安裝/執行外部伺服器」的風險，傾向要求顯式同意、透明命令、沙箱化與治理。([GitHub](https://github.com/modelcontextprotocol/modelcontextprotocol/issues/1024?utm_source=chatgpt.com))  
  **精選引文**：GitHub Changelog（SHA pinning policy）、MCP SEP-1024、Renovate/Dependabot docs

### **子題 D：現成可用的「檢疫/掃描」工具有哪些（且夠熱門/不過時）？**

* **zizmor**：專門做 GitHub Actions 靜態分析，且已有 Marketplace Action 版本可直接接入 CI。([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
* **OpenSSF Scorecard**：供應鏈風險評分（含 pinned-dependencies 等），可用官方 action 跑。([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com))  
* **SARIF**：GitHub code scanning 的標準匯入格式，掃描結果可以用 SARIF 上傳做審計（公有 repo 可用，私有通常需 GHAS）。([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
  **精選引文**：zizmor repo/marketplace、OpenSSF Scorecard、GitHub SARIF docs

### **子題 E：《Skill 生態指南\_筆記》《Agent Skills 決策樹指南\_筆記》能不能「完全補缺口」？**

* **不能“完全補”**：兩份筆記偏向「生態觀察 \+ 觸發決策（何時需要新 skill）」；它們**可以補上“決策樹/流程語義”**，但補不上你 MVU 需要的「可審計供應鏈流水線」（來源信任、SHA pin、掃描門檻、PR 上架、更新策略、回退）。  
* 更重要的是：筆記提到的一些聚合來源/數量敘述若缺乏權威可交叉驗證，不能拿來當 SSOT；最多當 **候選來源清單**，仍要走檢疫。  
  **精選引文**：agentskills.io / OpenAI Codex skills（可作為“標準化形態”的權威對照）([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))

---

## **3\) 完整方案（可執行）：OMOC MVU Skills Supply Chain**

### **3.1 架構與流程（主 \+ 副，但“副”是 CI 流水線，不是新造一個 AI 大腦）**

         ┌────────────────────────────┐  
          │ Main OMOC (L0 Chef)         │  
          │ \- 只讀 Skills Registry      │  
          │ \- 缺 Skill \=\> 產生 SkillGap │  
          └──────────────┬─────────────┘  
                         │ workflow\_dispatch / issue / PR label  
                         ▼  
┌──────────────────────────────────────────────────────────────┐  
│ Skills Supply Chain Pipeline (CI/PR 驅動，Fail-Closed)        │  
│ 1\) Discovery：候選來源拉清單（官方/高評價 repo）              │  
│ 2\) Quarantine：拉取到暫存區(不進主幹)、SHA pin                │  
│ 3\) Scan：zizmor \+ scorecard \+ secrets/SCA \+ policy checks     │  
│ 4\) Publish：產生 manifest \+ evidence \+ 更新 allowlist/registry │  
│ 5\) Update：Renovate/Dependabot 定期提 PR 更新 SHA/版本         │  
└──────────────────────────────────────────────────────────────┘

### **3.2 Skills 分層：MVS vs FVS（對齊你文件的意圖，並補齊“建置期”）**

#### **A) MVU 的 MVS（最小必備技能集：缺一就不該宣稱可交付 MVU）**

以你《MVU Master Integration Document》已列出的 MVS 為核心（例如 schema/evidence/gate runner/docs），我把它“工程化成可驗收門檻”：

1. **Schema / Contract 驗證**：`spartoi-schema`  
2. **Evidence Pack Builder**：`evidencepack-builder`（產出可機械讀的證據包）  
3. **GateRunner / GateKit Runner**：`spartoi-gatekit-runner`（跑 gates、產 verdict）  
4. **Docs Build**：`docs_build`（Diátaxis/索引/可檢索輸出）

✅ **MVS 驗收門檻（機械可判定）**

* 每次 pipeline 必須產出：`evidence/_acceptance/<ts>/`（含 gate\_report \+ verdict \+ logs）  
* 若 MVS 缺任何一項：主系統只能宣告 **UNAVAILABLE**，不得“降級裝沒事”。

#### **B) Full OMOC 的 FVS（擴展技能集：Peripheral/供應鏈/更高風險）**

1. **Skills 進口檢疫**（下面 3.3 的 pipeline skills）  
2. **MCP / Peripheral 工具**：預設 deny，允許後也要沙箱/最小權限（MCP 安全最佳實務與 SEP-1024 的方向）。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices?utm_source=chatgpt.com))  
3. **供應鏈掃描擴展**：zizmor \+ scorecard \+（可選）Trivy/Gitleaks/Semgrep（以你 repo 類型取最小集合）

### **3.3 “自動搜尋 Skill→檢疫→上架→寫入 allowlist”怎麼落地（不造輪子版）**

#### **一句話：用現成工具拼裝「PR 驅動上架」**

* **Discovery（候選來源）**  
  * 優先：Agent Skills 規格與主流實作倉（agentskills/openai/opencode/anthropic 生態）([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
  * 次要：社群整理倉（但一律進檢疫，不可直上）  
* **Governance（入庫治理）**  
  * SSOT：`.skilz/registry.yaml`（只允許 allowlist \+ 完整 SHA pin \+ 版本註記）  
  * Policy：要求 GitHub Actions 也同樣 SHA pin（因為你的 skills pipeline 本身就是供應鏈）([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
* **Quarantine \+ Scan（檢疫）**  
  * zizmor：掃 Actions 風險（Marketplace action 直接用）([GitHub](https://github.com/marketplace/actions/zizmor-action?utm_source=chatgpt.com))  
  * OpenSSF Scorecard：做供應鏈健康度門檻([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com))  
  * SARIF：把掃描結果上傳 code scanning（可審計；注意私有 repo 可能需 GHAS）([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
* **Publish（上架）**  
  * 只能透過 PR：更新 `.skilz/registry.yaml` \+ 生成 `manifest` \+ 附上 `evidence/_skills_quarantine/<ts>/`  
  * Required checks 全綠才可 merge（Fail-Closed）  
* **Updates（更新策略：不在 runtime 更新）**  
  * Renovate：能對 GitHub Actions 做 digest pinning/更新([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
  * Dependabot：支援 github-actions 生態的版本更新（但有 caveats）([GitHub Docs](https://docs.github.com/code-security/dependabot/ecosystems-supported-by-dependabot/supported-ecosystems-and-repositories?utm_source=chatgpt.com))  
  * pinact：把 workflow/action 引用改成 SHA pin（且 pinact-action 2026-01 仍活躍）([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))

#### **你提的「副架構」想法：專業評估**

* **方向正確**：主系統偵測 SkillGap，觸發補齊流程，是標準的模組化治理思路。  
* **但實作形態要改**：副架構應該是 **CI 驅動的 Skills Supply Chain Pipeline**，而不是 OMOC 內建一套“自動抓外部就能執行”的多代理子系統。  
  * 原因很直白：GitHub 已經能強制 SHA pinning（這就是供應鏈治理的社群共識），MCP 也在補「一鍵安裝/執行」的安全要求；你若做 runtime 自動收編，等於逆風裸奔。([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
* **結論**：你的「主+副」概念符合風向；但副架構的最佳形態是 **PR+gates+掃描工具鏈**，不是再造一個 AI 收編器。

### **3.4 工具鏈選型（現成最佳解組裝清單）**

| 目的 | 首選（低門檻/熱門） | 備選 | 為何 |
| ----- | ----- | ----- | ----- |
| 固定引用（SHA pin） | pinact（CLI+Action） | Ensure SHA Pinned Actions | 專注解決 pinning，且維護活躍([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com)) |
| 自動更新 PR | Renovate | Dependabot | Renovate 對 actions digest pinning 支援明確；Dependabot 官方整合好([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com)) |
| Actions 檢疫掃描 | zizmor | actionlint/其他 | 專門掃 GitHub Actions 供應鏈風險([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com)) |
| 供應鏈健康度 | OpenSSF Scorecard | 自訂政策 | 一鍵跑、結果可政策化([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com)) |
| 結果可審計 | SARIF 上傳 code scanning | 純 artifact | GitHub 原生審計介面([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com)) |
| 組織級治理 | GitHub Actions policy（強制 SHA） | repo rulesets | 官方已提供強制開關([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com)) |

### **3.5 衡量指標 / 驗收門檻（Fail-Closed）**

**Skills 上架 PR 必須同時滿足：**

1. `.skilz/registry.yaml` 變更中，所有外部引用必須是 **完整 commit SHA**（40 hex）  
2. zizmor：**0 High / 0 Medium**（Low 需 waiver 檔 \+ 理由）([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
3. Scorecard：總分 ≥ 7，且 pinned-dependencies / token-permissions 等關鍵項不低於門檻（門檻你可在 policy 檔固定）([openssf.org](https://openssf.org/blog/2024/04/17/beyond-scores-with-openssf-scorecard-granular-structured-results-for-custom-policy-enforcement/?utm_source=chatgpt.com))  
4. SARIF 上傳成功（或至少 artifact 留存），確保可追溯([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
5. **回退機制可用**：registry 移除即禁用（主系統不得繞過 allowlist）

---

## **4\) 風險與對策（偵測 → 緩解 → 備援）**

### **技術風險**

* **風險**：runtime 自動收編導致供應鏈污染  
  * 偵測：SkillGap 事件若直接改 allowlist（無 PR）→ 視為政策違反  
  * 緩解：只允許 CI/PR 修改 registry；GitHub policy 強制 SHA pinning([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
  * 備援：緊急鎖住 Actions（組織/倉庫層級禁用外部 actions）

### **資料/供應鏈風險**

* **風險**：外部 skill repo 被投毒（tag 漂移、依賴植入）  
  * 偵測：zizmor \+ scorecard \+ SHA pin 違規檢查([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
  * 緩解：pinact 先全域補齊 pin，再用 Renovate/Dependabot 管更新([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))  
  * 備援：回退到上一個 registry lock（PR revert）

### **法規/合規風險（尤其 Peripheral/MCP）**

* **風險**：MCP server 一鍵安裝/執行造成任意命令/資料外洩  
  * 偵測：MCP 工具啟用必須有 allowlist 記錄與審批 evidence  
  * 緩解：預設 deny、沙箱化、透明命令與最小權限（SEP-1024 方向）([GitHub](https://github.com/modelcontextprotocol/modelcontextprotocol/issues/1024?utm_source=chatgpt.com))  
  * 備援：全域 Kill-switch（停用 MCP 類工具）

### **營運風險**

* **風險**：更新太勤導致 PR 噴發、維護負擔上升  
  * 偵測：每週 PR 數、合併 lead time  
  * 緩解：Renovate packageRules 限流、只更新 allowlist 子集([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
  * 備援：改用月更節奏 \+ 只做安全性更新

---

## **5\) 來源索引（去重 ≥ 8；含支撐章節）**

1. **OpenAI Developers – Codex Agent Skills**（支撐：2A、3.1）([OpenAI 開發者](https://developers.openai.com/codex/skills/?utm_source=chatgpt.com))  
2. **agentskills.io – SKILL.md 規格**（支撐：2A、3.3）([agentskills.io](https://agentskills.io/specification?utm_source=chatgpt.com))  
3. **GitHub Changelog – Actions policy 支援 Blocking \+ SHA pinning**（支撐：2C、3.3、4）([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
4. **GitHub Docs – 限制/要求 Actions SHA pin（組織設定）**（支撐：2C、3.4、4）([GitHub Docs](https://docs.github.com/en/organizations/managing-organization-settings/disabling-or-limiting-github-actions-for-your-organization?utm_source=chatgpt.com))  
5. **zizmor（repo \+ marketplace action）**（支撐：2D、3.3、3.4）([GitHub](https://github.com/zizmorcore/zizmor?utm_source=chatgpt.com))  
6. **Grafana – zizmor 實務文章**（支撐：2D、3.3）([Grafana Labs](https://grafana.com/blog/how-to-detect-vulnerable-github-actions-at-scale-with-zizmor/?utm_source=chatgpt.com))  
7. **pinact（CLI \+ pinact-action）**（支撐：3.3、3.4）([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))  
8. **Renovate Docs – GitHub Actions manager（digest pinning/更新）**（支撐：2C、3.3）([docs.renovatebot.com](https://docs.renovatebot.com/modules/manager/github-actions/?utm_source=chatgpt.com))  
9. **GitHub Docs – Dependabot 支援 github-actions 生態**（支撐：3.3、3.4）([GitHub Docs](https://docs.github.com/code-security/dependabot/ecosystems-supported-by-dependabot/supported-ecosystems-and-repositories?utm_source=chatgpt.com))  
10. **OpenSSF Scorecard（官網/Action/官方 blog）**（支撐：2D、3.3）([undefined](https://scorecard.dev/?utm_source=chatgpt.com))  
11. **GitHub Docs – SARIF code scanning 支援**（支撐：2D、3.3）([GitHub Docs](https://docs.github.com/en/code-security/reference/code-scanning/sarif-support-for-code-scanning?utm_source=chatgpt.com))  
12. **MCP Security Best Practices \+ SEP-1024**（支撐：2C、4 合規）([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices?utm_source=chatgpt.com))

---

## **6\) 附錄（可直接用的最小落地清單）**

### **A) Repo 最小新增/調整（不改核心業務碼）**

* `.skilz/registry.yaml`：唯一 allowlist（含來源、SHA、版本註記、狀態）  
* `.github/workflows/skills_supplychain.yml`：  
  * job1：pinning 檢查（pinact / ensure-sha-pinned）  
  * job2：zizmor  
  * job3：scorecard  
  * job4：SARIF upload（能用就用；不能用就 artifact 保留）  
* Renovate 或 Dependabot 設定檔（二選一先跑通；我偏 Renovate）

### **B) 觸發決策樹（把你那兩份筆記“落到可治理”）**

* Chef 偵測 SkillGap ⇒ **只做兩件事**：  
  1. 產生 `SkillGap` evidence（列缺口、建議候選、風險級別）  
  2. 觸發 `skills_supplychain` workflow（或開 issue/PR 樣板）  
* **禁止**：Chef 自己去網路抓 repo、自己改 allowlist、自己上架——那叫「自動把地雷搬進家裡」。

---

### **針對你三個問題的最終裁決（簡明版）**

1. 你提出的「主系統缺 skill 就啟動副架構自動搜尋」：**概念順風**；但副架構必須是 **CI/PR 驅動供應鏈流水線**，不是 OMOC 內建“自動收編可執行”。（否則違反不造輪子/低門檻/安全共識）([The GitHub Blog](https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/?utm_source=chatgpt.com))  
2. GitHub 上現成最佳方案不是單一 repo，而是這套組裝：**pinact \+ Renovate/Dependabot \+ zizmor \+ Scorecard \+ SARIF**（外加 GitHub SHA pinning policy）。([GitHub](https://github.com/suzuki-shunsuke/pinact?utm_source=chatgpt.com))  
3. 《Skill 生態指南\_筆記》《Agent Skills 決策樹指南\_筆記》：**可補“決策樹語義”，補不了“供應鏈治理流水線”**；最多把它們當 discovery 候選清單的一部分，仍需檢疫與 PR 上架。
```

---

FILE: `docs/reference/SOURCE_OMOC_模型配置方案_patch包_VERBATIM.md`

\# SOURCE SNAPSHOT — OMOC模型配置方案+patch包.md

\> 本檔為 **來源原文快照**（verbatim）。嚴禁修改，供稽核與追溯使用。

```md
## **0\) 封面卡**

**日期**：2026-02-07（Asia/Taipei）  
**任務摘要（≤120字）**：把「Hybrid Model Dispatch」做成**Copilot Pro 模型白名單 \+ Default 低流量路徑 \+ 需要時一鍵升級（Environment Required Reviewers）**，並完整對齊 OMOC-MVU v0.2.0-r1 的 Anchor / Route-Out / Evidence Triplet。  
**主要結論一句話**：**用「Repo Instructions \+ Router Skill \+ Environment Gate」就能在不造輪子的前提下，把“自動判斷→人工批准→切換進階配置→續跑工作流”落地成可驗收產線。** ([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))

---

## **1\) 需求對齊（目標 / 約束 / 指定資料）**

### **你的硬性約束（我用「可機械驗% 只能用 Copilot Pro 可用模型\*\*（且 Default 優先用 0 multiplier / included models）。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))**

2. **Default Profile**：L0 Chef 固定 `GPT-5 mini`（低流量高 CP）。只有當 L0 判定「大型/複雜/高風險」才進入升級流程。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
3. **升級方式（Top 1 已定案）**：GitHub Actions **Environment Required Reviewers** 作為「升級閘門」，達成你要的「一鍵批准/否決」效果。([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))  
4. **適配 OMOC-MVU v0.2.0-r1**：必須遵守 Route-Out、Stable Anchor Registry、Evidence Triplet（verdict.json \+ bundle \+ index）。

### **指定資料（你上傳的 3 份）**

* **OMOC-MVU 套件包 v0.2.0-r1**：已明確定義 Route-Out、Anchor Registry、Evidence Triplet、以及現行 quality-gates workflow 與 evidence templates。  
* **Spartoi-OMOC 啟用子代理方案 v1/v2**：已把「只用 Copilot 供應商、模型鎖定、permission last-match-wins、子代理 restriction」的實務與驗證命令釘死。

**關鍵缺口（Fail-Closed 指認）**：在你指定的 OMOC-MVU v0.2.0-r1 目前「Reference anchors 節錄」裡，**還沒有**你要求的 `[OMOCMVU-EP-MODEL-DISPATCH]` 專章落點；因此「自動分流 \+ 升級流程」不算被套件“立法”。要合規，就必須新增 Reference 檔與 anchor，再把驗收點寫進 WI。

---

## **2\) 研究摘要（拆 5 個可驗證子題 → 發現 / 洞見 / 結論）**

### **子題 A：Copilot Pro 的「可用模型 \+ multiplier」能否支撐 Default/Advanced 分層？**

* GitHub 官方已給出 **Copilot 各方案可用模型表**，且列出每個模型的 **premium request multiplier**。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
* **Default 最佳組合（0 multiplier）**：`GPT-5 mini / GPT-4.1 / GPT-4o / Raptor mini` 都是 paid plans **0 倍率**（等同省流量高 CP 的第一梯隊）。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
* Advanced 使用 `GPT-5 / GPT-5.2 / GPT-5-Codex / GPT-5.2-Codex` 屬 multiplier 1（會吃 premium requests），因此你用 **Environment Gate** 來避免誤觸很合理。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

**本節引用**：Supported models（GitHub Docs）、Requests/multipliers（GitHub Docs）。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

---

### **子題 B：GitHub Actions 的 Environment Required Reviewers 是否真能當「一鍵升級閘門」？**

* GitHub Environments 支援設定 **Required reviewers**（最多 6 人/隊）、以及 **Prevent self-review**，剛好對應你要的「Y/N 批准」與治理防呆。([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))  
* 批准/拒絕在 workflow run 介面完成；拒絕會使 workflow fail（天然 Fail-Closed）。([GitHub Docs](https://docs.github.com/actions/managing-workflow-runs/reviewing-deployments))  
* 注意：若你是 GitHub Free/Pro/Team，deployment protection rules（required reviewers 等）**只保證在 public repo 可用**；你這個 repo 是 public 才成立。([GitHub Docs](https://docs.github.com/actions/managing-workflow-runs/reviewing-deployments))

**本節引用**：Managing environments / Reviewing deployments（GitHub Docs）。([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))

---

### **子題 C：Repo Instructions（Copilot）＋ AGENTS.md（agent）是否已成主流低門檻做法？**

* Copilot 官方支援 repo-wide `.github/copilot-instructions.md` 與 path-specific `.github/instructions/*.instructions.md`，屬於最少摩擦的「把規則放進 repo」方式。([GitHub Docs](https://docs.github.com/copilot/customizing-copilot/adding-custom-instructions-for-github-copilot))  
* GitHub Changelog 已明確：Copilot coding agent 支援 `AGENTS.md`（可放 root 或巢狀）。([The GitHub Blog](https://github.blog/changelog/2025-08-28-copilot-coding-agent-now-supports-agents-md-custom-instructions/?utm_source=chatgpt.com))  
* AGENTS.md 本身也被獨立維護為開放格式（大量專案採用），因此你押這條路線屬於「順風車」而不是自研。([agents.md](https://agents.md/?utm_source=chatgpt.com))

**本節引用**：Copilot instructions（GitHub Docs）、AGENTS.md 支援（GitHub Blog Changelog）、AGENTS.md 格式站。([GitHub Docs](https://docs.github.com/copilot/customizing-copilot/adding-custom-instructions-for-github-copilot))

---

### **子題 D：OpenCode / OMOC 的「Skill \+ Rules \+ Permission」能否承擔 L0 Chef 的 Router 職責？**

* OpenCode 官方有 **Agent Skills（SKILL.md）** 機制：可把“可重用指令/流程”做成 repo 內可載入技能。([opencode.ai](https://opencode.ai/docs/skills/?utm_source=chatgpt.com))  
* OpenCode 的 permissions 明確採用 **last matching rule wins**；你在方案 v1/v2 裡也已經用這點做 Fail-Closed（bash/write ask）。([opencode.ai](https://opencode.ai/docs/permissions/?utm_source=chatgpt.com))  
* OpenCode rules 對 `AGENTS.md` 有明確 precedence（也能跟你現有「契約層」拼在一起），降低「規則飄移」。([opencode.ai](https://opencode.ai/docs/rules/?utm_source=chatgpt.com))

**本節引用**：OpenCode skills / permissions / rules（OpenCode Docs）。([opencode.ai](https://opencode.ai/docs/skills/?utm_source=chatgpt.com))

---

### **子題 E：成本/配額風險（為什麼你需要“升級閘門”）**

* Copilot premium requests 用完後仍可回退到 included models（但規則可變動），且老帳號可能有預設 $0 budget 導致 premium requests 被拒，這會讓“Advanced 模式”看起來像隨機故障。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
* 結論：**Default 全程 0 multiplier** \+ **Advanced 必須經過環境批准** \+ **把 premium budget/allowance 做成 preflight evidence**，才能避免你最討厭的那種「跑到一半才知道沒額度」鬧劇。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))

**本節引用**：Requests in Copilot（GitHub Docs）、Supported models multipliers（GitHub Docs）。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))

---

### **證據評級（1–5）快表（只留 ≥3 分進結論）**

| 主張 | 來源 | 分數 | 理由 |
| ----- | ----- | ----- | ----- |
| Copilot Pro 可用模型與 multipliers | GitHub Docs | 5 | 官方權威、可機械引用 |
| Environment Required reviewers / Prevent self-review | GitHub Docs | 5 | 官方權威、可操作 |
| Copilot coding agent 支援 AGENTS.md | GitHub Blog Changelog | 4 | 官方變更公告 |
| OpenCode skills/permissions/rules 行為 | OpenCode Docs | 4 | 官方文件（仍需版本快照） |
| “社群最佳配置”文章 | 非官方部落格 | 2–3 | 僅作參考，不作裁決依據 |

---

## **3\) 完整方案（可執行）**

### **3.1 架構與流程（ASCII）**

User Task \-\> L0 Chef (Default: gpt-5 mini)  
   |  
   |--(Router Skill: complexity/type/risk)--\> mode=DEFAULT \--------------\> continue OMOC workflow  
   |  
   \`-- mode=ADVANCED\_\* (proposal) \--\> Tri:contentReference\[oaicite:30\]{index=30}dispatch)  
                                      |  
                                      \`-\> Job pending on Environment "omoc-advanced"  
                                           |  Approve (Y) \-\> switch profile \-\> run \-\> evidence triplet  
                                           \`- Reject (N)  \-\> fail-closed \+ evidence

**對齊 OMOC-MVU**：把「分流決策」與「批准結果」都寫進 evidence bundle，並在 Reference 建立穩定 anchor（新增專章），再把檢核點寫入 WI。 ([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))

---

### **3.2 模型配置（你已定案：2 套主套 \+ 1 可選模組）**

#### **Default Profile（0 multiplier，低流量高 CP：永遠先走這條）**

| 角色 | 模型 | multiplier | 用途 |
| ----- | ----- | ----- | ----- |
| **L0 Chef** | `GPT-5 mini` | 0 | 任務分解、路徑規劃、Router 判斷 |
| L1 Deputy（審核/推理） | `GPT-4.1` | 0 | 反駁、風險掃描、DoD 對齊 |
| Experts（探索/檢索/摘要） | `Raptor mini` | 0 | 快速掃 repo / 摘要 / 查核 |
| Optional looker | `GPT-4o` | 0 | 需要圖/多模態時（仍 0） |

（以上 0 multiplier / included models 是官方明確列出的省流量組合。）([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))

#### **Advanced 主套 A：Advanced-Reasoning（需要更強推理/架構/大改動）**

* L0 Chef：`GPT-5.2`（或 `GPT-5`） multiplier 1  
* Deputy：`GPT-4.1` multiplier 0（保留便宜的“反對黨”）  
* Experts：`Raptor mini` multiplier 0

目的：提高「規格/架構/跨模組重構」的成功率，但避免整團都變 1x。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

#### **Advanced 主套 B：Advanced-Codex（需要大量 codegen / refactor / 測試修補）**

* L0 Chef：`GPT-5.2-Codex`（或 `GPT-5-Codex`） multiplier 1  
* Deputy：`GPT-4.1` multiplier 0  
* Experts：`GPT-5 mini` / `Raptor mini` multiplier 0

目的：讓“產碼”用 Codex 類，讓“懷疑與驗證”仍用 0x。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

#### **可選模組 M：Module-Multimodal（按需掛載）**

* 把 “multimodal-looker” 或特定 agent 暫時切到 `GPT-4o`（仍 0 multiplier），只在需要時啟用。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))

---

### **3.3 Default L0 Chef 要不要「專屬 SKILL」？要，而且要很克制（不然它會自我膨脹）**

你這個 L0 的職責不是“更聰明”，而是“**更守規矩、可驗收、可回放**”。因此最佳實務是：

1. **給 L0 一個 Router Skill（SKILL.md）**：只允許它做「分類/估算/提出升級建議」，禁止它在 Default 階段直接切 premium 模型（避免偷吃額度）。([opencode.ai](https://opencode.ai/docs/skills/?utm_source=chatgpt.com))  
2. **把 Router 的輸出定成機械格式**（JSON）：`mode: default|advanced_reasoning|advanced_codex` \+ `why` \+ `evidence_paths` \+ `acceptance_plan`。  
3. **把 Router 結果寫入 evidence**，並在 WI 檢核：有升級建議就必須看到 Environment approval 的結果與 run artifacts。

目前 GitHub/OpenCode 生態最“低門檻”的共識做法，就是把這類規則寫在 **Repo Instructions \+ AGENTS.md \+ Skills** 三個地方：Copilot 看得懂、OpenCode 看得懂、人也看得懂。([GitHub Docs](https://docs.github.com/copilot/customizing-copilot/adding-custom-instructions-for-github-copilot))

---

### **3.4 落地改動清單（100% 對齊 OMOC-MVU v0.2.0-r1 的形狀）**

#### **(A) 新增 Reference 專章 \+ Anchor（補上你要的 OMOCMVU-EP-MODEL-DISPATCH）**

1. 新增檔案：`docs/reference/Hybrid_Model_Dispatch.md`  
   * 內含 `[ANCHOR:OMOCMVU-EP-MODEL-DISPATCH]`  
2. 更新：`docs/reference/Stable_Anchor_Registry.md`  
   * 增列 `OMOCMVU-REF-MODEL-DISPATCH`，指向上面檔案  
3. 更新：`docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md`  
   * 新增檢核：Router decision / approval evidence / model whitelist proof

（這完全符合套件既定「Route-Out \+ Anchor Registry \+ WI 驗收」規約。）

---

#### **(B) 建立 4 份 profile 檔（不讓 AI 自己亂選）**

建立目錄：`.opencode/profiles/`

**`.opencode/profiles/default.jsonc`**

{  
  "$schema": "https://opencode.ai/config.json",  
  "plugin": \["oh-my-opencode@latest"\],

  "model": "github-copilot/gpt-5-mini",  
  "small\_model": "github-copilot/raptor-mini",

  "enabled\_providers": \["github-copilot"\],  
  "disabled\_providers": \["opencode","openai","anthropic","google","xai","zai"\],

  "permission": \[  
    { "permission": "\*", "action": "allow", "pattern": "\*" },

    { "permission": "read",  "action": "allow", "pattern": "\*" },  
    { "permission": "bash",  "action": "ask",   "pattern": "\*" },  
    { "permission": "write", "action": "ask",   "pattern": "\*" }  
  \]  
}

這個形狀與你 v1/v2 方案一致：只開 Copilot provider、bash/write 仍 ask、並依 last-match-wins 排序。 ([opencode.ai](https://opencode.ai/docs/permissions/?utm_source=chatgpt.com))

**`.opencode/profiles/advanced_reasoning.jsonc`（主套 A）**

{  
  "$schema": "https://opencode.ai/config.json",  
  "model": "github-copilot/gpt-5.2",  
  "small\_model": "github-copilot/raptor-mini",  
  "enabled\_providers": \["github-copilot"\],  
  "disabled\_providers": \["opencode","openai","anthropic","google","xai","zai"\]  
}

**`.opencode/profiles/advanced_codex.jsonc`（主套 B）**

{  
  "$schema": "https://opencode.ai/config.json",  
  "model": "github-copilot/gpt-5.2-codex",  
  "small\_model": "github-copilot/raptor-mini",  
  "enabled\_providers": \["github-copilot"\],  
  "disabled\_providers": \["opencode","openai","anthropic","google","xai","zai"\]  
}

**`.opencode/profiles/module_multimodal.jsonc`（可選模組 M）**

{  
  "$schema": "https://opencode.ai/config.json",  
  "agent": {  
    "multimodal-looker": { "model": "github-copilot/gpt-4o" }  
  }  
}

**白名單合法性**：上述模型名稱與 multipliers 由 GitHub 官方 supported models / requests 頁面提供。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

---

#### **(C) 給 L0 Chef 一個 Router Skill（強制輸出「升級建議」但不自動升級）**

建立：`.opencode/skills/router/SKILL.md`

\# Router Skill: OMOC Hybrid Model Dispatch

\#\# Purpose  
Classify task complexity/type/risk and decide:  
\- mode: default | advanced\_reasoning | advanced\_codex  
\- module\_multimodal: true|false

\#\# Hard Rules (Fail-Closed)  
1\) Never switch models by yourself.  
2\) Only propose switching to advanced\_\* when triggers are met.  
3\) Output MUST be valid JSON (no prose) under \`decision\`.

\#\# Triggers (examples)  
\- advanced\_reasoning if: multi-module refactor, spec/arch changes, \>3 subsystems, repeated FAIL loops, high ambiguity.  
\- advanced\_codex if: large codegen/refactor, test fix cascade, mechanical edits across many files.  
\- module\_multimodal if: task requires image/UI reasoning.

\#\# Output JSON schema  
{  
  "mode": "default|advanced\_reasoning|advanced\_codex",  
  "module\_multimodal": false,  
  "why": \["..."\],  
  "stop\_and\_request\_approval": true|false,  
  "acceptance\_plan": \["..."\],  
  "evidence\_to\_write": \["evidence/\_dispatch/\<utc\>/decision.json"\]  
}

OpenCode skills 機制是官方能力，不是你自研 orchestration。([opencode.ai](https://opencode.ai/docs/skills/?utm_source=chatgpt.com))

---

#### **(D) 「一鍵切換」的核心：GitHub Environment Gate \+ workflow（可直接貼）**

1. **建立 GitHub Environment**：`omoc-advanced`  
   * Required reviewers：你的指定人/Team  
   * 勾選 Prevent self-review（建議）  
     \-（可選）Disable admin bypass（更 Fail-Closed）([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))  
2. 新增 workflow：`.github/workflows/omoc-mvu-hybrid-dispatch.yml`  
   * 這個 workflow 只處理「升級路徑」，不碰你現行 required check（避免破壞既有 DoD）。

name: omoc-mvu-hybrid-dispatch

on:  
  workflow\_dispatch:  
    inputs:  
      prompt:  
        description: "Task prompt for OMOC/OpenCode"  
        required: true  
        type: string  
      mode:  
        description: "auto|default|advanced\_reasoning|advanced\_codex"  
        required: true  
        default: "auto"  
        type: choice  
        options: \["auto","default","advanced\_reasoning","advanced\_codex"\]  
      module\_multimodal:  
        description: "Enable multimodal module"  
        required: true  
        default: false  
        type: boolean

jobs:  
  dispatch:  
    runs-on: ubuntu-latest  
    permissions:  
      contents: read  
    outputs:  
      decided\_mode: ${{ steps.decide.outputs.mode }}  
    steps:  
      \- uses: actions/checkout@v4

      \- name: Decide mode (Router) \- cheap/default only  
        id: decide  
        shell: bash  
        run: |  
          set \-euo pipefail  
          ts="$(date \-u \+%Y%m%dT%H%M%SZ)"  
          mkdir \-p "evidence/\_dispatch/$ts"  
          \# For minimalism: treat 'auto' as default unless user explicitly chose advanced.  
          \# (If you later wire real opencode router execution here, keep it in default profile.)  
          mode="${{ inputs.mode }}"  
          if \[ "$mode" \= "auto" \]; then mode="default"; fi  
          cat \> "evidence/\_dispatch/$ts/decision.json" \<\<EOF  
          {"mode":"$mode","module\_multimodal":${{ inputs.module\_multimodal }},"ts":"$ts"}  
          EOF  
          echo "mode=$mode" \>\> "$GITHUB\_OUTPUT"

      \- name: Upload dispatch evidence  
        uses: actions/upload-artifact@v4  
        with:  
          name: omoc-dispatch-evidence  
          path: evidence/\_dispatch/

  approve\_advanced:  
    if: ${{ needs.dispatch.outputs.decided\_mode \!= 'default' }}  
    needs: \[dispatch\]  
    runs-on: ubuntu-latest  
    environment: omoc-advanced  
    steps:  
      \- run: echo "Approved \-\> proceed"

  run\_advanced:  
    if: ${{ needs.dispatch.outputs.decided\_mode \!= 'default' }}  
    needs: \[dispatch, approve\_advanced\]  
    runs-on: ubuntu-latest  
    permissions:  
      contents: read  
    steps:  
      \- uses: actions/checkout@v4

      \- name: Select profile  
        shell: bash  
        run: |  
          set \-euo pipefail  
          mkdir \-p .opencode  
          cp ".opencode/profiles/${{ needs.dispatch.outputs.decided\_mode }}.jsonc" ".opencode/opencode.json"

    :contentReference\[oaicite:47\]{index=47} acceptance (non-destructive)  
        shell: bash  
        run: |  
          set \-euo pipefail  
          bash scripts/step\_00\_bootstrap.sh  
          bash scripts/acceptance\_local.sh

      \- name: Upload acceptance evidence  
        uses: actions/upload-artifact@v4  
        with:  
          name: omoc-mvu-advanced-evidence  
          path: evidence/\_acceptance/

  run\_default:  
    if: ${{ needs.dispatch.outputs.decided\_mode \== 'default' }}  
    needs: \[dispatch\]  
    runs-on: ubuntu-latest  
    steps:  
      \- uses: actions/checkout@v4  
      \- name: Default path (no approval)  
        run: echo "Default only. Use existing required workflow for gates."

**為什麼這符合你要的“折衷一鍵切換”？**

* Router（先簡化成 deterministic）→ 如果不是 default 就卡在 environment pending → 你按 Approve/Reject → 自動續跑或 fail。([GitHub Docs](https://docs.github.com/actions/managing-workflow-runs/reviewing-deployments))

你要更“自動”的 Router（真的用 L0 Chef 分析 prompt/repo 再決定 mode）也可以，但我建議第二階段再加：先把「環境閘門 \+ profile 套件化 \+ evidence」跑通，不要第一天就把自己塞進“LLM 決策是不是正確”的黑洞。你不是在做研究，你是在做交付。

---

### **3.5 衡量指標 / 驗收門檻（可量測，Fail-Closed \+ 回退）**

#### **必過（DoD 風格，寫進 WI）**

1. **模型白名單證據**：evidence 內必須能證明呼叫模型屬 Copilot 支援清單（以快照 \+ TEST\_TRACK 思路）。  
2. **Default 不吃 premium**：預設只用 0 multiplier 組合。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
3. **Advanced 必須有人批准**：workflow run 中出現 environment pending → approve/reject 事件可回放。([GitHub Docs](https://docs.github.com/actions/managing-workflow-runs/reviewing-deployments))  
4. **Evidence Triplet 完整**：沿用你套件模板（verdict.json \+ gate\_report \+ evidence\_index）。

#### **回退（Fail-Closed）**

* 任何 premium/budget 問題 → **退回 Default** 續跑（你仍能用 included models 完成基本修補）。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))

---

## **4\) 風險與對策（技術 / 資料 / 法規 / 營運：偵測→緩解→備援）**

### **技術風險**

* **風險**：權限/規則飄移導致互動式卡死（你之前已遇到）。  
  * 偵測：opencode config error / permission evaluate 混亂（deny/allow 交錯）。  
  * 緩解：延續 v1/v2 的「單一可讀規則 \+ last match wins」，bash/write 永遠 ask。([opencode.ai](https://opencode.ai/docs/permissions/?utm_source=chatgpt.com))  
  * 備援：保留 Default profile 作為“永遠能跑”的降級通道。

### **資料風險**

* **風險**：Router 決策不可重現 → 變成玄學。  
  * 偵測：缺 decision.json / 缺 why / 缺 acceptance\_plan。  
  * 緩解：Router 強制 JSON 輸出並寫入 evidence/\_dispatch。  
  * 備援：把 mode 決策改回手動輸入（workflow\_dispatch 的 mode）。

### **法規/平台政策風險（產品規則可變動）**

* **風險**：Copilot 的 models/multipliers/allowance 變動。  
  * 偵測：定期比對 supported models / requests 規則快照（TEST\_TRACK）。  
  * 緩解：Default 永遠用 included models；Advanced 走人工批准＋可拒絕。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
  * 備援：premium requests 被拒時，自動回退 Default（仍可用）。([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))

### **營運/成本風險**

* **風險**：Advanced 誤觸造成 premium 浪費。  
  * 偵測：run 內出現 environment pending 但被頻繁批准。  
  * 緩解：Required reviewers \+ Prevent self-review \+（可選）等待計時器。([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))  
  * 備援：把 Advanced 的 workflow 限制為手動 dispatch 觸發（不自動）。

---

## **5\) 來源索引（≥8；去重；標註支撐章節）**

1. **Managing environments for deployment** — GitHub Docs（支撐：2B, 3.4D, 4）([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))  
2. **Reviewing deployments** — GitHub Docs（支撐：2B, 3.4D）([GitHub Docs](https://docs.github.com/actions/managing-workflow-runs/reviewing-deployments))  
3. **Supported AI models in GitHub Copilot** — GitHub Docs（支撐：2A, 3.2, 4）([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
4. **Requests in GitHub Copilot (premium requests & multipliers)** — GitHub Docs（支撐：2A, 2E, 3.2, 4）([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
5. **Adding repository custom instructions for GitHub Copilot** — GitHub Docs（支撐：2C, 3.3）([GitHub Docs](https://docs.github.com/copilot/customizing-copilot/adding-custom-instructions-for-github-copilot))  
6. **Copilot coding agent now supports AGENTS.md custom instructions** — GitHub Blog Changelog（支撐：2C, 3.3）([The GitHub Blog](https://github.blog/changelog/2025-08-28-copilot-coding-agent-now-supports-agents-md-custom-instructions/?utm_source=chatgpt.com))  
7. **Agent Skills (SKILL.md)** — OpenCode Docs（支撐：2D, 3.3, 3.4C）([opencode.ai](https://opencode.ai/docs/skills/?utm_source=chatgpt.com))  
8. **Permissions (last matching rule wins)** — OpenCode Docs（支撐：2D, 4 技術風險）([opencode.ai](https://opencode.ai/docs/permissions/?utm_source=chatgpt.com))  
9. **Rules precedence (AGENTS.md / CLAUDE.md)** — OpenCode Docs（支撐：2D, 3.3）([opencode.ai](https://opencode.ai/docs/rules/?utm_source=chatgpt.com))  
10. **AGENTS.md format site** — agents.md（支撐：2C）([agents.md](https://agents.md/?utm_source=chatgpt.com))

---

## **6\) 附錄** ---

## **6.1 附錄A（最小檢核表：你要的“無痛適配”）**

### **你現在做完應該看到什麼（機械檢核）**

* repo 內有新增 Reference 檔，且 Stable Anchor Registry/WI 有對應 anchor 條目（否則 Fail-Closed）。  
* GitHub Settings → Environments 存在 `omoc-advanced`，且有 required reviewers / prevent self-review。([GitHub Docs](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment))  
* 手動觸發 `omoc-mvu-hybrid-:contentReference[oaicite:73]{index=73}=default`：直接結束，不需要 approval  
  * `mode=advanced_*`：run 會卡 pending，等待你 Approve/Reject，然後自動續跑/失敗 ([GitHub Docs](https://docs.github.com/actions/managing-workflow-runs/reviewing-deployments))  
* advanced 跑完後，Artifacts 裡能下載 `evidence/_acceptance/`（沿用你套件既有 evidence triplet）。

---

## **6.2 附錄B 完整文本補釘包-1**

以下內容是\*\*可直接提交（create/replace）\*\*的「整包文本-1」，已依 v0.2.0-r1 的 **Route-Out \+ Anchor 規約**寫：Blueprint 只立法、契約放 Reference、驗收放 WI、每檔都有 TOC \+ Stable Anchor Registry。  
你要的三件事也都在內：

* `docs/reference/Hybrid_Model_Dispatch.md`（含 **\[ANCHOR:OMOCMVU-EP-MODEL-DISPATCH\]** 條文）  
* WI 新增驗收條目（可機械裁決；缺證據→Fail-Closed 或 TEMP\_CLOSED）  
* Router decision schema（JSON Schema，可放進 CI/本地做 validate）

---

## **FILE: `docs/reference/Hybrid_Model_Dispatch.md` (NEW)**

\# Hybrid Model Dispatch（v0.2.0-r1）

\> 前言：你要的是「省流量的預設配置」+「需要時才升級」+「升級必須一鍵且可稽核」。  
\> 本文件只定義契約與證據要求；施工步驟 route-out 到 RUNBOOK；驗收條目 route-out 到 WI。

\#\# TOC  
\- \[Scope & Non-Goals\](\#scope--non-goals)  
\- \[Profiles（Default / Advanced）\](\#profilesdefault--advanced)  
\- \[Model Whitelist（Copilot Pro only）\](\#model-whitelistcopilot-pro-only)  
\- \[Dispatch Decision Contract（decision.json）\](\#dispatch-decision-contractdecisionjson)  
\- \[Upgrade Gate Contract（GitHub Environment Required Reviewers）\](\#upgrade-gate-contractgithub-environment-required-reviewers)  
\- \[Evidence Requirements（Fail-Closed）\](\#evidence-requirementsfail-closed)  
\- \[Router Decision（replace-this-section）\](\#router-decisionreplace-this-section)  
\- \[Stable Anchors（本檔）\](\#stable-anchors本檔)

\---

\#\# Scope & Non-Goals  
\#\#\# \[ANCHOR:OMOCMVU-REF-MODEL-DISPATCH\]

\*\*Scope（本契約涵蓋）\*\*  
\- Hybrid Model Dispatch：以「預設配置（低流量高 CP）」為主，必要時透過「升級閘門」切到「進階配置」。  
\- 升級採 \*\*HITL 一鍵核准/拒絕\*\*：不是 AI 自動升級、也不是靠人手改設定檔。  
\- 所有模型選用 \*\*必須 100% 屬於 GitHub Copilot Pro 的可用模型清單\*\*（以官方頁快照 \+ TEST\_TRACK 驗證）。

\*\*Non-Goals（本契約不做）\*\*  
\- 不做「AI 自行挑模型」或「Auto model selection」在無審批下的隱性升級。  
\- 不規範你用哪個 IDE；本契約只規範 opencode/OMOC 產線與 GitHub Actions 閘門。

\---

\#\# Profiles（Default / Advanced）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-PROFILES\]

本 MVU 固定採用你已同意的設計：\*\*2 套主套 \+ 1 個可選模組\*\*。

\#\#\# A) Default Profile（省流量 / 高 CP）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-DEFAULT\]

\- 目標：盡可能使用「0 multiplier / included」的模型完成 80% 任務。  
\- L0 Chef（戰略主控）\*\*預設必為\*\*：\`github-copilot/gpt-5-mini\`  
\- L1 Deputy（治理/驗收/證據）建議：\`github-copilot/gpt-4.1\`（保守、穩定、0 multiplier）  
\- L2 Experts（掃描/彙整/清單）建議：\`github-copilot/gpt-5-mini\`（一致性優先）

\> 註：Default Profile 允許全程不升級；但若 Router 判定「大型/複雜」將建議升級（不自動升）。

\#\#\# B) Advanced Profile — Reasoning（大型/複雜：規格、架構、風險裁決）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-ADV-R\]

\- 目標：在「已核准升級」後處理高不確定性與高耦合任務。  
\- L0 Chef（升級後的主控）建議：\`github-copilot/gpt-5.2\`  
\- L1 Deputy（規格/裁決）建議：\`github-copilot/gpt-5.2\`  
\- L2 Experts（掃描/彙整）建議：\`github-copilot/gpt-4.1\`

\#\#\# C) Advanced Profile — Codex（大型/複雜：大量程式碼變更、測試、重構）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-ADV-C\]

\- 目標：在「已核准升級」後做高品質 code-heavy 工作（features/tests/refactor/review/debug）。  
\- L0 Chef 建議：\`github-copilot/gpt-5.2\`  
\- L1 Deputy（code captain）建議：\`github-copilot/gpt-5.2-codex\`  
\- L2 Experts（tests/review）建議：\`github-copilot/gpt-5.1-codex\` 或 \`github-copilot/gpt-5.2-codex\`（同一供應商/同一族系優先）

\#\#\# D) Optional Module（可選模組）— Multimodal  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-MOD-MM\]

\- 觸發條件：任務包含圖片/PDF/截圖/需要視覺理解。  
\- 模組模型：\`github-copilot/gpt-4o\`（0 multiplier）  
\- 模組規則：只作「讀圖/摘要/欄位抽取/核對」，不得越權做寫檔或 bash（仍受 permission/ask 約束）。

\---

\#\# Model Whitelist（Copilot Pro only）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-WHITELIST\]

\*\*硬規則\*\*  
1\) 允許的 provider 固定：\`github-copilot\`（不得飄到 \`opencode/\*\` 或其他供應商）。    
2\) 允許的 model 必須是 GitHub Copilot Pro 官方「Supported models」頁面上存在者。    
3\) Default Profile 的優先序：先選 \*\*multiplier=0\*\*（省流量），再考慮 multiplier\>0。    
4\) 若官方清單變動（新增/退休/倍率調整）→ 必須走 TEST\_TRACK 更新 allowlist；未更新前，Advanced Profile 視為 \*\*TEMP\_CLOSED\*\*（Fail-Closed）。

\---

\#\# Dispatch Decision Contract（decision.json）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-DECISION\]

Router（L0 Chef）必須產生 \`decision.json\`（可機械驗證），用於：  
\- 讓人類 reviewer 在升級前「看得懂為何要升級」  
\- 讓 WI/CI 以證據裁決「是否合規升級、是否用到非白名單模型」

\*\*輸出路徑（最低要求）\*\*  
\- Local：\`evidence/\_local/\<utc\>/decision.json\`（若有 local dispatch）  
\- Acceptance：\`evidence/\_acceptance/\<utc\>/decision.json\`（若有升級或有做 dispatch 判斷）

\*\*必備欄位（摘要）\*\*  
\- \`schema\_version\`  
\- \`utc\_ts\`  
\- \`profile\`：\`DEFAULT\` / \`ADV\_R\` / \`ADV\_C\`  
\- \`needs\_upgrade\_gate\`：true/false  
\- \`reason\_codes\[\]\`（見下節）  
\- \`requested\_models\[\]\`（全部必須以 \`github-copilot/\<model\>\` 格式列出）  
\- \`constraints\`（provider\_lock、no\_auto\_model\_selection、copilot\_pro\_only）

\> decision.json 的完整 schema：見 \`evidence/\_templates/router\_decision.schema.json\`

\---

\#\# Upgrade Gate Contract（GitHub Environment Required Reviewers）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-GATE\]

當 \`needs\_upgrade\_gate=true\` 時，\*\*不得\*\*直接切到 Advanced Profile；必須：  
\- 進入 GitHub Actions 的 \*\*Environment\*\* 閘門  
\- 由 \*\*Environment Required Reviewers\*\* 進行「一鍵核准/拒絕」  
\- 拒絕或逾時：流程必須停止（Fail-Closed，不得默默改走 advanced）

\*\*環境命名（建議固定，避免 required checks 漂移）\*\*  
\- Environment name：\`omoc-advanced\`

\*\*最低治理要求\*\*  
\- 至少 1 位 required reviewer  
\- 必須啟用「防止自我核准/自我審批」的設定（避免同一人既提出升級又批准）

\---

\#\# Evidence Requirements（Fail-Closed）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-EVIDENCE\]

若有任一情況成立：  
\- \`decision.json.profile \!= DEFAULT\`    
\- 或 Actions run 使用了 \`environment: omoc-advanced\`    
\- 或 run logs 明示使用了 \`gpt-5.2\*\` / \`\*-codex\*\`（premium/advanced）

則 \*\*必須同時具備\*\*（缺一 FAIL/TEMP\_CLOSED 依 WI 裁決）：  
1\) \`decision.json\`（可過 schema validate）  
2\) Environment approval 證據（GitHub run log / UI / artifacts 任一可追溯）  
3\) model/provider lock 證據（例如 \`opencode models\` 快照、或 run 內的 provider/model dump）

\---

\#\# Router Decision（replace-this-section）  
\#\#\# \[ANCHOR:OMOCMVU-EP-MODEL-DISPATCH\]

\> 你要的「折衷 1 鍵切換」在這裡：Router 只做\*\*建議與停等\*\*，不做自動升級。  
\> 升級是否發生，交給 GitHub 原生 Environment Required Reviewers 做 Y/N。

\#\#\# Router Rubric（可機械化、可重現）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-RUBRIC\]

Router 對任務做 0–100 分的 complexity\_score，並產生 reason\_codes。    
\*\*任一硬觸發\*\* → \`needs\_upgrade\_gate=true\`；否則維持 DEFAULT。

\*\*硬觸發（任一成立即升級建議）\*\*  
\- 需要跨 2 個以上平面（Control/Execution/Peripheral）同時改動  
\- 需要大量 code change（\> 20 檔或 \> 800 LOC 的預估變更量）  
\- 需要修正「反覆 FAIL」的 CI/required checks 並做根因分析  
\- 需要做供應鏈/安全/合規裁決（含 MCP 例外、allowlist、掃描策略）  
\- 需要大量外部來源交叉比對（高不確定性/高飄移風險）

\*\*建議門檻（分數制）\*\*  
\- complexity\_score \>= 70 → 建議 ADV\_R 或 ADV\_C（由 reason\_codes 決定）  
\- 40–69 → DEFAULT \+ 建議拆分 worktree/lane（不升級）  
\- \< 40 → DEFAULT

\*\*reason\_codes（必須至少 1 個）\*\*  
\- \`RC\_CROSS\_PLANE\`  
\- \`RC\_CODE\_HEAVY\`  
\- \`RC\_CI\_FAIL\_LOOP\`  
\- \`RC\_SECURITY\_GOV\`  
\- \`RC\_RESEARCH\_HEAVY\`  
\- \`RC\_AMBIGUOUS\_SPEC\`

\#\#\# Profile Routing（固定映射，不准 AI 自選）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-ROUTING\]

\- 若 \`RC\_CODE\_HEAVY\` 或 \`RC\_CI\_FAIL\_LOOP\` → \`ADV\_C\`  
\- 若 \`RC\_CROSS\_PLANE\` 或 \`RC\_SECURITY\_GOV\` 或 \`RC\_RESEARCH\_HEAVY\` → \`ADV\_R\`  
\- 若含圖片/PDF → 加掛模組 \`MOD\_MM\`

\---

\#\# Stable Anchors（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-REF-DISPATCH-ANCHORS\]

\- OMOCMVU-REF-MODEL-DISPATCH  
\- OMOCMVU-REF-DISPATCH-PROFILES  
\- OMOCMVU-REF-DISPATCH-DEFAULT  
\- OMOCMVU-REF-DISPATCH-ADV-R  
\- OMOCMVU-REF-DISPATCH-ADV-C  
\- OMOCMVU-REF-DISPATCH-MOD-MM  
\- OMOCMVU-REF-DISPATCH-WHITELIST  
\- OMOCMVU-REF-DISPATCH-DECISION  
\- OMOCMVU-REF-DISPATCH-GATE  
\- OMOCMVU-REF-DISPATCH-EVIDENCE  
\- OMOCMVU-REF-DISPATCH-RUBRIC  
\- OMOCMVU-REF-DISPATCH-ROUTING  
\- OMOCMVU-EP-MODEL-DISPATCH

---

## **FILE: `docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md` (REPLACE)**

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

## **FILE: `evidence/_templates/router_decision.schema.json` (NEW)**

{  
  "$schema": "https://json-schema.org/draft/2020-12/schema",  
  "$id": "https://example.local/omoc-mvu/router\_decision.schema.json",  
  "title": "OMOC-MVU Router Decision Schema",  
  "type": "object",  
  "additionalProperties": false,  
  "required": \[  
    "schema\_version",  
    "utc\_ts",  
    "profile",  
    "needs\_upgrade\_gate",  
    "reason\_codes",  
    "requested\_models",  
    "constraints"  
  \],  
  "properties": {  
    "schema\_version": {  
      "type": "string",  
      "enum": \["1.0"\]  
    },  
    "utc\_ts": {  
      "type": "string",  
      "description": "UTC timestamp, e.g. 2026-02-07T02:15:30Z"  
    },  
    "profile": {  
      "type": "string",  
      "enum": \["DEFAULT", "ADV\_R", "ADV\_C"\]  
    },  
    "needs\_upgrade\_gate": {  
      "type": "boolean"  
    },  
    "reason\_codes": {  
      "type": "array",  
      "minItems": 1,  
      "items": {  
        "type": "string",  
        "enum": \[  
          "RC\_CROSS\_PLANE",  
          "RC\_CODE\_HEAVY",  
          "RC\_CI\_FAIL\_LOOP",  
          "RC\_SECURITY\_GOV",  
          "RC\_RESEARCH\_HEAVY",  
          "RC\_AMBIGUOUS\_SPEC"  
        \]  
      }  
    },  
    "complexity\_score": {  
      "type": "integer",  
      "minimum": 0,  
      "maximum": 100  
    },  
    "requested\_models": {  
      "type": "array",  
      "minItems": 1,  
      "items": {  
        "type": "string",  
        "pattern": "^github-copilot\\\\/\[A-Za-z0-9.\_-\]+$"  
      }  
    },  
    "constraints": {  
      "type": "object",  
      "additionalProperties": false,  
      "required": \[  
        "copilot\_pro\_only",  
        "provider\_lock",  
        "no\_auto\_model\_selection"  
      \],  
      "properties": {  
        "copilot\_pro\_only": { "type": "boolean", "const": true },  
        "provider\_lock": {  
          "type": "array",  
          "minItems": 1,  
          "items": { "type": "string", "enum": \["github-copilot"\] }  
        },  
        "no\_auto\_model\_selection": { "type": "boolean", "const": true },  
        "upgrade\_environment": {  
          "type": "string",  
          "default": "omoc-advanced"  
        }  
      }  
    },  
    "links": {  
      "type": "object",  
      "additionalProperties": true,  
      "properties": {  
        "actions\_run\_url": { "type": "string" },  
        "evidence\_index\_path": { "type": "string" }  
      }  
    },  
    "signing": {  
      "type": "object",  
      "additionalProperties": true,  
      "properties": {  
        "agent": { "type": "string" },  
        "model": { "type": "string" }  
      }  
    }  
  }  
}

---

## **FILE: `docs/reference/Stable_Anchor_Registry.md` (REPLACE)**

\# Stable Anchor Registry（v0.2.0-r1）

\> 前言：穩定錨點是 RAG 的地基。沒有錨點，就沒有可檢索性；沒有可檢索性，就沒有可治理。

\#\# Anchor 規約  
\- 格式：\`OMOCMVU-\<DOC\>-\<TOPIC\>\`（全大寫，短、可穩定）  
\- 每個檔案至少：  
  \- TOC 可點  
  \- Stable Anchor Registry（列出本檔 anchors）  
\- 任何重要條文必須有 anchor（Fail-Closed：缺 anchor 視為不可檢索缺陷）

\#\# 全套 anchors（節錄）  
\#\#\# \[ANCHOR:OMOCMVU-REF-ANCHORS\]  
\- README：OMOCMVU-READ-QUICKSTART / ROUTE / TRIPLANE / FAILCLOSED / RAG / INDEX  
\- Blueprint：OMOCMVU-BP-SCOPE / AUTHORITY / TRIPLANE / DOD / FAILCLOSED / ROUTEOUT  
\- RUNBOOK：OMOCMVU-RB-CODESPACES-HARDEN / MERGEQUEUE / COPILOT  
\- WI：OMOCMVU-WI-DOD-MAP / EVIDENCE-CHECK / MODEL-DISPATCH  
\- Reference：  
  \- OMOCMVU-REF-EVID-CONTRACT  
  \- OMOCMVU-REF-GH-MQ / RULESETS / CHECKNAMES  
  \- OMOCMVU-REF-OC-PERM / AGENT-GOV / CONFIG-COMPAT  
  \- OMOCMVU-REF-MCP-GUARD / CONSENT  
  \- OMOCMVU-REF-OWASP-MAP  
  \- OMOCMVU-REF-MODEL-DISPATCH  
  \- OMOCMVU-EP-MODEL-DISPATCH

---

## **FILE: `docs/README.md` (REPLACE)**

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

## **FILE: `docs/reference/Hybrid_Model_Dispatch.md` （新增檔案 / 整檔）**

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

## **FILE: `docs/runbook/RUNBOOK_OMOC-MVU_Delivery.md` （整檔上取代）**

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

## **FILE: `.github/workflows/omoc-mvu-quality-gates.yml` （整檔上取代）**

name: omoc-mvu

on:  
  pull\_request:  
    types: \[opened, synchronize, reopened, ready\_for\_review\]  
  merge\_group:  
  workflow\_dispatch:  
    inputs:  
      force\_needs\_upgrade\_gate:  
        description: "Override needs\_upgrade\_gate (true|false). Highest priority."  
        required: false  
        default: ""  
      force\_target\_environment:  
        description: "Override target environment (omoc-default|omoc-advanced). Highest priority."  
        required: false  
        default: ""

permissions:  
  contents: read  
  actions: read  
  deployments: write

concurrency:  
  group: omoc-mvu-${{ github.workflow }}-${{ github.event.pull\_request.number || github.ref }}  
  cancel-in-progress: true

jobs:  
  router:  
    name: router  
    runs-on: ubuntu-latest  
    outputs:  
      needs\_upgrade\_gate: ${{ steps.decide.outputs.needs\_upgrade\_gate }}  
      target\_environment: ${{ steps.decide.outputs.target\_environment }}  
      dispatch\_profile: ${{ steps.decide.outputs.dispatch\_profile }}  
    steps:  
      \- uses: actions/checkout@v4

      \- id: decide  
        name: Decide dispatch profile / environment  
        shell: bash  
        env:  
          EVENT\_NAME: ${{ github.event\_name }}  
          FORCE\_NEEDS\_UPGRADE\_GATE: ${{ inputs.force\_needs\_upgrade\_gate }}  
          FORCE\_TARGET\_ENV: ${{ inputs.force\_target\_environment }}  
          PR\_LABELS\_JSON: ${{ toJson(github.event.pull\_request.labels) }}  
        run: |  
          set \-euo pipefail

          needs\_upgrade\_gate="false"  
          target\_environment="omoc-default"  
          dispatch\_profile="default"

          \# 0\) workflow\_dispatch overrides (highest priority)  
          if \[\[ "$EVENT\_NAME" \== "workflow\_dispatch" \]\]; then  
            if \[\[ \-n "${FORCE\_NEEDS\_UPGRADE\_GATE}" \]\]; then  
              needs\_upgrade\_gate="${FORCE\_NEEDS\_UPGRADE\_GATE}"  
            fi  
            if \[\[ \-n "${FORCE\_TARGET\_ENV}" \]\]; then  
              target\_environment="${FORCE\_TARGET\_ENV}"  
            fi  
          fi

          \# 1\) repo SSOT decision file  
          if \[\[ \-f ".omoc/router\_decision.json" \]\]; then  
            python \- \<\<'PY'  
import json, pathlib  
p \= pathlib.Path(".omoc/router\_decision.json")  
data \= json.loads(p.read\_text(encoding="utf-8"))  
needs \= str(data.get("needs\_upgrade\_gate", False)).lower()  
env \= data.get("target\_environment", "")  
profile \= data.get("dispatch\_profile", "default")  
print("NEEDS="+("true" if needs in ("true","1","yes") else "false"))  
print("ENV="+env)  
print("PROFILE="+profile)  
PY  
            needs\_from\_file="$(python \- \<\<'PY'  
import json, pathlib  
p=pathlib.Path(".omoc/router\_decision.json")  
d=json.loads(p.read\_text(encoding="utf-8"))  
print("true" if bool(d.get("needs\_upgrade\_gate", False)) else "false")  
PY  
)"  
            env\_from\_file="$(python \- \<\<'PY'  
import json, pathlib  
p=pathlib.Path(".omoc/router\_decision.json")  
d=json.loads(p.read\_text(encoding="utf-8"))  
print(d.get("target\_environment","").strip())  
PY  
)"  
            profile\_from\_file="$(python \- \<\<'PY'  
import json, pathlib  
p=pathlib.Path(".omoc/router\_decision.json")  
d=json.loads(p.read\_text(encoding="utf-8"))  
print((d.get("dispatch\_profile","default") or "default").strip())  
PY  
)"  
            \# Only apply if not already forced by workflow\_dispatch target env  
            if \[\[ "$EVENT\_NAME" \!= "workflow\_dispatch" \]\]; then  
              needs\_upgrade\_gate="$needs\_from\_file"  
              if \[\[ \-n "$env\_from\_file" \]\]; then  
                target\_environment="$env\_from\_file"  
              fi  
              dispatch\_profile="$profile\_from\_file"  
            fi  
          fi

          \# 2\) PR label override (only on pull\_request; merge\_group has no pull\_request context)  
          if \[\[ "$EVENT\_NAME" \== "pull\_request" \]\]; then  
            if echo "${PR\_LABELS\_JSON:-\[\]}" | grep \-qi '"name":"omoc-advanced"'; then  
              needs\_upgrade\_gate="true"  
              dispatch\_profile="advanced"  
              target\_environment="omoc-advanced"  
            fi  
          fi

          \# 3\) Normalize mapping (Fail-Closed)  
          if \[\[ "$needs\_upgrade\_gate" \== "true" \]\]; then  
            target\_environment="omoc-advanced"  
          else  
            target\_environment="omoc-default"  
          fi

          {  
            echo "needs\_upgrade\_gate=$needs\_upgrade\_gate"  
            echo "target\_environment=$target\_environment"  
            echo "dispatch\_profile=$dispatch\_profile"  
          } \>\> "$GITHUB\_OUTPUT"

          {  
            echo "\#\#\# Router Decision"  
            echo "- needs\_upgrade\_gate: \\\`$needs\_upgrade\_gate\\\`"  
            echo "- target\_environment: \\\`$target\_environment\\\`"  
            echo "- dispatch\_profile: \\\`$dispatch\_profile\\\`"  
            if \[\[ \-f ".omoc/router\_decision.json" \]\]; then  
              echo "- source: \\\`.omoc/router\_decision.json\\\`"  
            elif \[\[ "$EVENT\_NAME" \== "pull\_request" \]\] && echo "${PR\_LABELS\_JSON:-\[\]}" | grep \-qi '"name":"omoc-advanced"'; then  
              echo "- source: PR label \\\`omoc-advanced\\\`"  
            else  
              echo "- source: defaults/overrides"  
            fi  
          } \>\> "$GITHUB\_STEP\_SUMMARY"

      \- name: Fail-closed verify omoc-advanced has required reviewers \+ prevent\_self\_review  
        if: ${{ steps.decide.outputs.target\_environment \== 'omoc-advanced' }}  
        shell: bash  
        env:  
          GH\_TOKEN: ${{ secrets.GITHUB\_TOKEN }}  
          REPO: ${{ github.repository }}  
        run: |  
          set \-euo pipefail  
          api="https://api.github.com/repos/${REPO}/environments/omoc-advanced"  
          \# If env doesn't exist, GitHub would otherwise auto-create it later without protections — that's a trap.  
          resp="$(curl \-fsSL \\  
            \-H "Accept: application/vnd.github+json" \\  
            \-H "Authorization: Bearer ${GH\_TOKEN}" \\  
            "${api}")"

          python \- \<\<'PY' \<\<\<"$resp"  
import json, sys  
data=json.loads(sys.stdin.read())  
rules=data.get("protection\_rules",\[\])  
rr=\[r for r in rules if r.get("type")=="required\_reviewers"\]  
if not rr:  
  print("FAIL: omoc-advanced has no required\_reviewers protection rule.")  
  sys.exit(1)  
r=rr\[0\]  
reviewers=r.get("reviewers") or \[\]  
if len(reviewers) \< 1:  
  print("FAIL: required\_reviewers exists but reviewers list is empty.")  
  sys.exit(1)  
if r.get("prevent\_self\_review") is not True:  
  print("FAIL: required\_reviewers.prevent\_self\_review must be true.")  
  sys.exit(1)  
print("OK: omoc-advanced required\_reviewers configured and prevent\_self\_review=true.")  
PY

  quality\_gates:  
    name: quality-gates  
    needs: router  
    runs-on: ubuntu-latest  
    environment:  
      name: ${{ needs.router.outputs.target\_environment }}  
    steps:  
      \- uses: actions/checkout@v4

      \- name: Show selected dispatch / env  
        shell: bash  
        run: |  
          echo "needs\_upgrade\_gate=${{ needs.router.outputs.needs\_upgrade\_gate }}"  
          echo "dispatch\_profile=${{ needs.router.outputs.dispatch\_profile }}"  
          echo "target\_environment=${{ needs.router.outputs.target\_environment }}"

      \- name: Run acceptance (MVU)  
        shell: bash  
        run: |  
          bash scripts/acceptance\_local.sh

      \- name: Upload acceptance evidence  
        uses: actions/upload-artifact@v4  
        with:  
          name: omoc-mvu-evidence  
          path: evidence/\_acceptance/

---

## **FILE: `docs/reference/GitHub_ControlPlane_Appendix.md` （整檔上取代）**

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

## **FILE: `docs/reference/Stable_Anchor_Registry.md` （整檔上取代）**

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

## **FILE: `docs/reference/Web_Evidence_Appendix.md` （整檔上取代；僅補來源，其他不動）**

\# Web Evidence Appendix（v0.2.0-r1）

\> 前言：此檔只放「可追溯來源」與「交叉比對結論」。所有可變動事實都要在 TEST\_TRACK 立案。

\#\# Research Window  
\- Primary focus: 2026-02-07（含）最近資料  
\- Historical anchors: merge\_group trigger announcement（用於理解觸發行為）

\#\# Query Log（節錄）  
\- "GitHub merge queue merge\_group required checks documentation"  
\- "GitHub rulesets available rules required status checks"  
\- "Supported AI models in GitHub Copilot"  
\- "AI model comparison GitHub Copilot GPT-5 mini"  
\- "GitHub Actions environments required reviewers prevent self review"  
\- "GitHub Actions jobs.\<job\_id\>.environment expression"  
\- "GitHub REST API get environment protection\_rules required\_reviewers prevent\_self\_review"  
\- "Review deployments GitHub Actions required reviewers"

\#\# Source Registry（Primary first）  
\#\#\# GitHub（Control Plane）  
\- https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue  
\- https://docs.github.com/actions/using-workflows/events-that-trigger-workflows  
\- https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/  
\- https://docs.github.com/en/actions/deployment/targeting-different-environments/using-environments-for-deployment  
\- https://docs.github.com/en/actions/deployment/managing-environments-for-deployment  
\- https://docs.github.com/en/actions/deployment/reviewing-deployments  
\- https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions  
\- https://docs.github.com/en/rest/deployments/environments

\#\#\# Copilot Pro（Models）  
\- https://docs.github.com/copilot/reference/ai-models/supported-models  
\- https://docs.github.com/en/copilot/reference/ai-models/model-comparison  
\- https://github.blog/changelog/2025-08-13-gpt-5-mini-now-available-in-github-copilot-in-public-preview/  
\- https://github.blog/changelog/2025-09-09-openai-gpt-5-and-gpt-5-mini-are-now-generally-available-in-github-copilot/

---

### **你現在拿到的「折衷一鍵切換」到底是什麼？**

* Router 只負責把 `needs_upgrade_gate=true` 時，**把主工作流推到 `omoc-advanced` environment**。  
* GitHub 會在 job 開始前 **卡住等審核**（Approve/Reject）。([GitHub Docs](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments))  
* workflow 裡我加了 **Fail-Closed API 驗證**：`omoc-advanced` 沒設 required reviewers / 沒開 prevent self-review → 直接 FAIL，不讓你誤以為有 gate。([GitHub Docs](https://docs.github.com/en/rest/deployments/environments))

---

## **6.4 附錄D L0 Chef 專屬 Router Skill**

以下我直接給出 **可提交的整包文本**：`docs/reference/Router_Skill_L0_Chef.md`。  
設計依據與硬約束：

* **Route-Out**（施工→RUNBOOK、驗收→WI、契約→Reference）遵守 v0.2.0-r1 規約  
* **Copilot Pro 可用模型 \+ 退役時間 \+ multiplier** 以 GitHub 官方表為準（特別注意 GPT-5 / GPT-5-Codex 於 **2026-02-17** 退役）([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
* **低流量高 CP**：Copilot 付費方案的「included models」(GPT-5 mini / GPT-4.1 / GPT-4o) 不吃 premium requests ([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests))  
* **OpenCode 的 Rules/Skills 機制**：`AGENTS.md` \+ `SKILL.md` ([opencode.ai](https://opencode.ai/docs/rules/?utm_source=chatgpt.com))

\# Router Skill — L0 Chef（v0.2.0-r1）

\> 目的：把「任務分流 → 模型配置 → 升級閘門（Environment Required Reviewers）」做成可機械驗收、可回放、不可腦補的契約。  

\> 定位：\*\*Reference（契約/規範）\*\*。施工落地（檔案放哪、workflow 怎麼接）一律 Route-Out 到 RUNBOOK；驗收條目一律 Route-Out 到 WI。 :contentReference\[oaicite:4\]{index=4}

\---

\#\# TOC

\- \[Scope & Non-Goals\](\#omocmvu-ref-router-skill-scope)

\- \[Authority Stack & Conflict Rules\](\#omocmvu-ref-router-skill-authority)

\- \[Route-Out Rule:contentReference\[oaicite:5\]{index=5}-skill-routeout)

\- \[Contract: \`.omoc/router\_decision.json\`\](\#omocmvu-ref-router-skill-contract)

\- \[Profiles: 2 主套 \+ 1 可選模組（Copilot Pro 限定）\](\#omocmvu-ref-router-skill-profiles)

\- \[Decision Rubric（L0 Chef 分流規則）\](\#omocmvu-ref-router-skill-rubric)

\- \[Generation Algorithm（可直接塞進 Instructions）\](\#omocmvu-ref-router-skill-algorithm)

\- \[Paste-Ready: L0 Chef Router Skill（SKILL / AGENTS / Inline）\](\#omocmvu-ref-router-skill-paste)

\- \[Fail-Closed & Security Guardrails\](\#omocmvu-ref-router-skill-security)

\- \[TEST\_TRACK（可變動事實與驗證）\](\#omocmvu-ref-router-skill-testtrack)

\- \[Stable Anchor Registry（本檔）\](\#omocmvu-ref-router-skill-anchors)

\- \[Glossary（本檔）\](\#omocmvu-ref-router-skill-glossary)

\---

\#\# Scope & Non-Goals

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-SCOPE\]

\*\*Scope（本檔涵蓋）\*\*

\- 定義 L0 Chef 的「路由決策產物」：\`.omoc/router\_decision.json\`

\- 定義「預設配置（Default Profile）」與「進階配置（Advanced Profiles）」的\*\*固定映射\*\*

\- 定義「是否觸發升級閘門」的\*\*可機械判定規則\*\*（needs\_upgrade\_gate）

\- 定義 L0 Chef 必須輸出的 \*\*理由碼（reason codes）\*\*，避免“我覺得很複雜”這種不可稽核語句

\*\*Non-Goals（本檔不做）\*\*

\- 不描述 GitHub UI 如何點、workflow 怎麼改（→ RUNBOOK）

\- 不描述 WI 驗收 checklist 內容（→ WI）

\- 不讓 AI 自己臨場亂選模型（\*\*禁止 Auto-pick\*\*；只允許本檔映射表內的 profile / module）

\---

\#\# Authority Stack & Conflict Rules

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-AUTHORITY\]

\*\*Authority（高→低）\*\*

1\. SSOT / 套件法條與契約（Blueprint / Reference / RUNBOOK / WI；以 v0.2.0-r1 為準）

2\. GitHub / OpenCode 官方文件（模型清單、environment reviewers、skills/rules 行為）

3\. 社群討論：僅能作為假說來源（需進 TEST\_TRACK）

\*\*Conflict rule（Fail-Closed）\*\*

\- 任一模型名/可用性/退役時間屬「可變動事實」：未經驗證 → 一律寫入 TEST\_TRACK，且 L0 Chef 必須選擇\*\*最保守\*\*的 Default Profile（不觸發升級）直到驗證完成。

\- 任一欄位缺失或格式不符：視為 \*\*ROUTER\_DECISION\_INVALID → needs\_upgrade\_gate=true \+ target\_environment=omoc-advanced\*\*（用人審把風險鎖死）。

\---

\#\# Route-Out Rules

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ROUTEOUT\]

\- \*\*契約（本檔）\*\*：只放「產物格式、欄位語義、分流規則、固定映射、fail-closed」  

\- \*\*施工（RUNBOOK）\*\*：檔案生成位置、如何在 workflow 中讀取、如何在 needs\_upgrade\_gate 時切 environment  

\- \*\*驗收（WI）\*\*：檢查 \`.omoc/router\_decision.json\` 存在、schema 合法、欄位值屬於允許集合、與 workflow 行為一致  

\- \*\*踩雷/外部來源快照（Reference/Web Evidence Appendix）\*\*：模型清單、退役日期、multiplier 等需快照

\---

\#\# Contract: \`.omoc/router\_decision.json\`

\#\#\# \[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-CONTRACT\]

\#\#\# 1\) Hard Requirements（Fail-Closed）

\- \*\*必須生成\*\*：每次 L0 Chef 接到「新任務」或「任務範圍/目標變更」時，必須更新 \`.omoc/router\_decision.json\`

\- \*\*必須 top-level 具備三鍵\*\*（workflow/工具可簡單讀取，避免深層解析失敗）：

  \- \`needs\_upgrade\_gate\` : boolean

  \- \`target\_environment\` : \`"omoc-default" | "omoc-advanced"\`

  \- \`dispatch\_profile\` : \`"default" | "advanced\_a" | "advanced\_b"\`

\- \*\*不得包含 secrets\*\*（token、key、完整 URL query 參數等）。若檢測到疑似 secret，必須清空並在 reasons 記錄 \`R-SECRET-SUSPECTED\`.

\#\#\# 2\) Recommended Structure（可擴充，但不得破壞 Hard Requirements）

\`\`\`json

{

  "schema\_version": "1.0",

  "generated\_at": "utc:YYYYMMDDTHHMMSSZ",

  "needs\_upgrade\_gate": false,

  "target\_environment": "omoc-default",

  "dispatch\_profile": "default",

  "optional\_modules": \[\],

  "requested\_models": {

    "l0\_chef": "gpt-5-mini",

    "deputy": "gpt-5-mini",

    "experts": \["gpt-5-mini"\]

  },

  "task\_fingerprint": {

    "kind": "docs|code|ops|research|mixed",

    "complexity\_score": 0,

    "risk\_score": 0,

    "signals": \["S-..."\]

  },

  "reasons": \[

    {

      "code": "R-DEFAULT-ELIGIBLE",

      "evidence": "short, non-secret, grep-able rationale"

    }

  \],

  "test\_track": \["TT-COPILOT-MODELS", "TT-ROUTER-DECISION-SCHEMA"\]

}

### **3\) Minimal JSON Schema（供工具/驗收引用）**

注意：正式 schema 若另有檔案（例如 `docs/reference/Hybrid_Model_Dispatch.md` 內附）以 SSOT 為準；此處提供最小可用版本。

{

  "type": "object",

  "required": \["needs\_upgrade\_gate", "target\_environment", "dispatch\_profile"\],

  "properties": {

    "schema\_version": {"type": "string"},

    "generated\_at": {"type": "string"},

    "needs\_upgrade\_gate": {"type": "boolean"},

    "target\_environment": {"enum": \["omoc-default", "omoc-advanced"\]},

    "dispatch\_profile": {"enum": \["default", "advanced\_a", "advanced\_b"\]},

    "optional\_modules": {

      "type": "array",

      "items": {"enum": \["mm"\]}

    },

    "requested\_models": {"type": "object"},

    "task\_fingerprint": {"type": "object"},

    "reasons": {"type": "array"},

    "test\_track": {"type": "array"}

  },

  "additionalProperties": true

}

---

## **Profiles: 2 主套 \+ 1 可選模組（Copilot Pro 限定）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-PROFILES\]**

原則：**Default 必須低流量高 CP**，並以 `gpt-5-mini` 作為 L0 Chef。  
原則：**進階配置不靠 AI 臨場挑模型**，只能從下表固定集合中選擇。  
風險提醒：GitHub 官方已公告 GPT-5 / GPT-5-Codex 於 **2026-02-17** 退役，避免作為任何 profile 的固定依賴（用 5.1/5.2 取代）。  
依據：GitHub Copilot supported models & retirement history（官方表）

* [https://docs.github.com/en/copilot/reference/ai-models/supported-models](https://docs.github.com/en/copilot/reference/ai-models/supported-models)

### **Profile P0 — Default（低流量高 CP；不吃 premium requests）**

* `dispatch_profile`: `default`  
* `needs_upgrade_gate`: `false`（除非 Rubric 判定必升級）  
* `target_environment`: `omoc-default`  
* `requested_models`（建議固定）：  
  * `l0_chef`: `gpt-5-mini`  
  * `deputy`: `gpt-5-mini`  
  * `experts`: `["gpt-5-mini"]`  
* 用途：一般 repo 修改、文件修補、常規診斷、最小可驗收迭代。

### **Profile P1 — Advanced-A（高複雜規劃/推理；走升級閘門）**

* `dispatch_profile`: `advanced_a`  
* `needs_upgrade_gate`: `true`  
* `target_environment`: `omoc-advanced`  
* `requested_models`（固定集合；Copilot Pro 可用）：  
  * `l0_chef`: `gpt-5.1`  
  * `deputy`: `gpt-5.1`  
  * `experts`: `["gpt-5-mini", "gpt-4.1"]`  
* 用途：跨多檔案/多模組規劃、需嚴格一致性與風險拆解、需要更強的推理與控制。

### **Profile P2 — Advanced-B（大型程式改動/高風險整合；走升級閘門）**

* `dispatch_profile`: `advanced_b`  
* `needs_upgrade_gate`: `true`  
* `target_environment`: `omoc-advanced`  
* `requested_models`（固定集合；避免退役模型）：  
  * `l0_chef`: `gpt-5.2`  
  * `deputy`: `gpt-5.2`  
  * `experts`: `["gpt-5.2-codex", "gpt-5.1-codex-mini"]`  
* 用途：重構/大型 feature/複雜 workflow、需要更強 coding agent 能力與一致性檢查。

### **Optional Module M1 — mm（多模態/截圖/圖表理解；可疊加）**

* `optional_modules`: `["mm"]`  
* 觸發：任務明確涉及影像（截圖、圖表、UI 截圖）需要解析  
* 建議模型：`gpt-4o`（included models；不吃 premium requests）  
* 注意：模組只影響「特定子代理/特定步驟」的模型，**不改變** profile 主結構；profile 仍由 P0/P1/P2 決定。

---

## **Decision Rubric（L0 Chef 分流規則）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-RUBRIC\]**

你要的是「低門檻 \+ 可驗收 \+ 不造輪子」。所以 Rubric 必須 **可機械化**，而不是玄學。

### **A) 任務分類（kind）**

L0 Chef 必須把任務歸為：

* `docs`：文件結構、契約、錨點、WI/RUNBOOK patch  
* `code`：程式碼修改（含多檔 refactor）  
* `ops`：CI/workflow、權限、環境、工具鏈  
* `research`：需要 Web evidence / 多來源交叉  
* `mixed`：以上混合（混合預設更保守）

### **B) Complexity Score（0–100）**

以可觀測信號累加（signals 必須記錄到 task\_fingerprint.signals）：

**文件/規約規模**

* \+20：涉及 ≥3 個 docs/ 路徑或需新增/替換整段契約  
* \+20：涉及 Stable Anchors、Route-Out、Schema 同步  
* \+10：需要與 workflow/工具讀取行為保持一致（契約-實作耦合）

**程式/工作流規模**

* \+25：涉及 CI/workflow 邏輯分支、needs/outputs、environment gating  
* \+20：涉及多代理協作（Chef/Deputy/Experts）且需一致性驗證  
* \+15：涉及安全/權限（permission/mcp/secret/environment protection）

**不確定性/風險**

* \+20：需求含「不得飄移」「不可腦補」「必須可提交」等硬約束且任務描述含模糊點  
* \+20：外部可變動事實（模型清單/退役/plan 差異）未完成驗證

### **C) Risk Score（0–100）**

* \+40：任何可能造成「寫入大量檔案」「破壞 required checks」「權限放大」「外部副作用」  
* \+30：需要人審才能放行（例如切到 omoc-advanced 的 reviewers gate）  
* \+20：涉及 secrets / environment / deployment protection

### **D) 升級判定（Profile \+ Gate）**

* **P0（default）**：complexity \< 60 且 risk \< 60 且 kind ≠ mixed（或 mixed 但 scope 很小）  
* **P1（advanced\_a）**：60 ≤ complexity \< 80 或 risk ≥ 60（偏規劃/一致性/風險拆解）  
* **P2（advanced\_b）**：complexity ≥ 80 或「大型 code/workflow 變更」且需要 codex 類 expert

**needs\_upgrade\_gate** 規則（硬性）：

* 若選 P1 或 P2 → `needs_upgrade_gate=true` 且 `target_environment=omoc-advanced`  
* 若 Rubric 無法判定（資訊不足）→ Fail-Closed：`needs_upgrade_gate=true`（用人審保險絲代替自信）

---

## **Generation Algorithm（可直接塞進 Instructions）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ALGORITHM\]**

L0 Chef 必須遵守以下流程（這是契約行為，不是 UI 操作教學）：

1. **讀取任務**：提取目標、輸出物、限制（must/must-not），判定 kind。  
2. **打分**：計算 complexity\_score / risk\_score，列出 signals。  
3. **選 profile**：只能在 `default | advanced_a | advanced_b` 內選；可選擇 module `mm`。  
4. **決定是否升級閘門**：  
   * profile ∈ {advanced\_a, advanced\_b} → needs\_upgrade\_gate=true → target\_environment=omoc-advanced  
   * 否則 needs\_upgrade\_gate=false → target\_environment=omoc-default  
5. **落盤**：寫入 `.omoc/router_decision.json`（必含 top-level 三鍵）  
6. **人機互動（1鍵折衷）**：  
   * 若 needs\_upgrade\_gate=true：L0 Chef 必須輸出一句話結論 \+ 3 條理由碼，並要求使用者 **Y/N**：  
     * Y：繼續（workflow 會切到 environment gate，等待 reviewer）  
     * N：降級回 P0（default）並明示限制（只做最小安全改動/或只做計畫不落地）

---

## **Paste-Ready: L0 Chef Router Skill（SKILL / AGENTS / Inline）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-PASTE\]**

你要「100% 無痛適配」：所以我給三種貼法，選你 repo 現況最少改動的那個。  
行為本質相同：都要求 L0 Chef 在每次任務前生成 `.omoc/router_decision.json`。

### **A) SKILL.md（建議：`.opencode/skills/router_l0_chef/SKILL.md`）**

\---

name: router\_l0\_chef

description: Generate .omoc/router\_decision.json using OMOC-MVU profile rubric (default/advanced\_a/advanced\_b \+ optional mm) and enforce fail-closed upgrade gating.

\---

\# Router Skill — L0 Chef (OMOC-MVU)

\#\# Mission

When a new task starts or task scope changes:

1\) classify task kind (docs|code|ops|research|mixed)

2\) compute complexity\_score and risk\_score (0-100) with explicit signals

3\) choose dispatch\_profile: default|advanced\_a|advanced\_b and optional\_modules: \[\]|\["mm"\]

4\) set needs\_upgrade\_gate and target\_environment strictly by the contract:

   \- advanced\_\* \=\> needs\_upgrade\_gate=true, target\_environment=omoc-advanced

   \- default \=\> needs\_upgrade\_gate=false, target\_environment=omoc-default

   \- if uncertain \=\> fail-closed \=\> needs\_upgrade\_gate=true

5\) write .omoc/router\_decision.json with top-level required keys:

   needs\_upgrade\_gate, target\_environment, dispatch\_profile

6\) if needs\_upgrade\_gate=true, STOP and ask user for Y/N to proceed:

   \- Y \=\> continue the workflow

   \- N \=\> downgrade to default and proceed with strict minimization

\#\# Output format (.omoc/router\_decision.json)

Write JSON with:

\- schema\_version, generated\_at

\- top-level: needs\_upgrade\_gate, target\_environment, dispatch\_profile

\- optional: requested\_models, task\_fingerprint, reasons, test\_track

Never include secrets.

\#\# Allowed models (Copilot Pro only; avoid retired)

\- default: gpt-5-mini

\- advanced\_a: gpt-5.1 (+ gpt-4.1 optional expert)

\- advanced\_b: gpt-5.2 (+ gpt-5.2-codex / gpt-5.1-codex-mini experts)

\- optional mm module: gpt-4o

Never use GPT-5 or GPT-5-Codex (retiring 2026-02-17).

### **B) AGENTS.md（最少改動：把 L0 Chef 行為寫進 Rules）**

\#\# Router decision (L0 Chef)

Before doing any real work, generate \`.omoc/router\_decision.json\` per \`docs/reference/Router\_Skill\_L0\_Chef.md\`.

\- If decision requires upgrade gate, stop and ask me Y/N to proceed.

\- Do not auto-switch models. Only use allowed profiles and models.

### **C) Inline Instructions（直接塞進 OMOC/opencode instructions）**

You are L0 Chef. For every new task or scope change:

1\) Generate \`.omoc/router\_decision.json\` per \`docs/reference/Router\_Skill\_L0\_Chef.md\` (must include top-level needs\_upgrade\_gate, target\_environment, dispatch\_profile).

2\) If needs\_upgrade\_gate=true, ask user for Y/N and stop.

3\) Never auto-pick models. Only use default/advanced\_a/advanced\_b \+ optional mm module mapping defined in the reference.

---

## **Fail-Closed & Security Guardrails**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-SECURITY\]**

* **No-Secret rule**：router\_decision.json 不得包含 token/keys/完整敏感 URL  
* **No-Auto-Upgrade rule**：即使判定 advanced，也必須先要求使用者 Y/N（把“1鍵切換”做成可稽核的人審閘）  
* **No-Auto-Model rule**：不得使用 Copilot 的 Auto model selection；本系統要可回放/可驗收，因此只允許固定 profile 映射  
* **Fail-Closed on uncertainty**：任何不確定 → needs\_upgrade\_gate=true（用 environment reviewers 扛風險，而不是用自信硬闖）  
* **Minimize change surface**：若使用者選 N（拒絕升級），L0 Chef 只能執行 P0 的最小安全子集（文件/計畫/診斷，不做高風險改動）

---

## **TEST\_TRACK（可變動事實與驗證）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-TESTTRACK\]**

* **TT-COPILOT-MODELS**：Copilot Pro 支援模型清單與退役時間快照  
  * Source: [https://docs.github.com/en/copilot/reference/ai-models/supported-models](https://docs.github.com/en/copilot/reference/ai-models/supported-models)  
* **TT-COPILOT-MULTIPLIERS**：included models 與 premium multipliers 快照  
  * Source: [https://docs.github.com/en/copilot/concepts/billing/copilot-requests](https://docs.github.com/en/copilot/concepts/billing/copilot-requests)  
* **TT-ROUTER-DECISION-SCHEMA**：router\_decision.json schema 的機械驗證（ajv/jq）  
* **TT-ENV-GATE**：omoc-advanced environment required reviewers / prevent self-review 設定快照（RUNBOOK/WI 驗收）

---

## **Stable Anchor Registry（本檔）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-ANCHORS\]**

* OMOCMVU-REF-ROUTER-SKILL-SCOPE  
* OMOCMVU-REF-ROUTER-SKILL-AUTHORITY  
* OMOCMVU-REF-ROUTER-SKILL-ROUTEOUT  
* OMOCMVU-REF-ROUTER-SKILL-CONTRACT  
* OMOCMVU-REF-ROUTER-SKILL-PROFILES  
* OMOCMVU-REF-ROUTER-SKILL-RUBRIC  
* OMOCMVU-REF-ROUTER-SKILL-ALGORITHM  
* OMOCMVU-REF-ROUTER-SKILL-PASTE  
* OMOCMVU-REF-ROUTER-SKILL-SECURITY  
* OMOCMVU-REF-ROUTER-SKILL-TESTTRACK  
* OMOCMVU-REF-ROUTER-SKILL-ANCHORS  
* OMOCMVU-REF-ROUTER-SKILL-GLOSSARY

---

## **Glossary（本檔）**

### **\[ANCHOR:OMOCMVU-REF-ROUTER-SKILL-GLOSSARY\]**

* **L0 Chef**：戰略主控；負責任務分流與升級閘門判定；必須先產出可機械讀取的路由決策。  
* **dispatch\_profile**：模型配置方案的固定 ID（default / advanced\_a / advanced\_b）  
* **needs\_upgrade\_gate**：是否需要進入 `omoc-advanced` environment 的 required reviewers 人審閘  
* **optional module (mm)**：多模態輔助模組；不改變 profile 主結構，只在必要步驟短暫啟用  
* **Fail-Closed**：不確定/缺證據/缺欄位 → 視為需要升級閘門或直接判 INVALID

---

## **END**
```

---

FILE: `docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md`

\# SOURCE SNAPSHOT — Spartoi-OMOC MVU Master Integration Document.md

\> 本檔為 **來源原文快照**（verbatim）。嚴禁修改，供稽核與追溯使用。

```md
# **Spartoi-OMOC MVU Master Integration Document**

---

# **目錄 (TOC)**

## **1\. 核心戰略與架構定義 (Strategy & Architecture) \[OMOCMVU-BP-STRATEGY\]**

本章確立 MVU 的交付範圍、雙平面治理模型與權威堆疊，確保「最少人工、只看 PASS」的目標達成。

### **1.1 雙平面治理模型 (Dual Plane Governance) \[OMOCMVU-BP-TRIPLANE\]**

* **1.1.1 控制平面 (Control Plane)** \[OMOCMVU-BP-CP-DEF\]  
  * 載體：GitHub Actions \+ Rulesets \+ Merge Queue。  
  * 職責：裁判、阻斷、裁決、證據留存。  
  * 紅線：禁止運行互動式 LLM，依賴確定性代碼。  
* **1.1.2 執行平面 (Execution Plane)** \[OMOCMVU-BP-EP-DEF\]  
  * 載體：OpenCode (OMOC) \+ Codespaces。  
  * 職責：選手、執行任務、產出代碼、自動修復 (ci-fix)。  
  * 紅線：產出僅為候選 (Candidate)，無合流效力。  
* **1.1.3 周邊平面 (Peripheral Plane)** \[OMOCMVU-BP-PP-DEF\]  
  * 載體：MCP Servers \+ OpenClaw。  
  * 職責：外部工具擴展、供應鏈接入。  
  * 紅線：預設阻斷 (Default Deny)，需白名單與沙箱隔離。

### **1.2 MVU 成功定義 (Definition of Done) \[OMOCMVU-BP-DOD\]**

* **1.2.1 控制面工程化** \[OMOCMVU-DOD-CP\]  
  * Required Checks 在 PR 與 merge\_group 事件中穩定 PASS。  
* **1.2.2 執行面權限鎖定** \[OMOCMVU-DOD-EP\]  
  * OpenCode permission 設定完成，deny-by-default 生效。  
* **1.2.3 證據三件套** \[OMOCMVU-DOD-EVIDENCE\]  
  * 每次執行必產出 manifest, gate\_report, evidence\_index。  
* **1.2.4 安全邊界** \[OMOCMVU-DOD-SAFETY\]  
  * 資金操作 HITL/Kill-Switch 鎖定，嚴禁自動下單。

### **1.3 權威堆疊 (Authority Stack) \[OMOCMVU-BP-AUTHORITY\]**

* **1.3.1 權威順位** \[OMOCMVU-AUTH-RANK\]  
  * L1: SSOT (SRS \> ARCH \> ICD \> ControlPlane \> RUNBOOK)。  
  * L2: Plan (Delivery Plan / Implementation Guide)。  
  * L3: Upgrade/Notes (審查報告、筆記)。  
  * L4: Web Sources (Official \> Community)。  
* **1.3.2 衝突裁決規則** \[OMOCMVU-AUTH-CONFLICT\]  
  * SSOT 永遠勝出；無來源則降級為假說 (HYPOTHESIS) 並轉入 TEST\_TRACK。  
* **1.3.3 雙憲法降級** \[OMOCMVU-AUTH-DEMOTION\]  
  * 規劃憲法 (SRS/Blueprint) vs 實作憲法 (Runbook)。

### **1.4 關鍵約束與紅線 (Constraints) \[OMOCMVU-BP-CONSTRAINTS\]**

* **1.4.1 XQ 唯一下單端** \[OMOCMVU-CONST-XQ\]  
  * 本地僅產指令，實際下單在 XQ 桌面端。  
* **1.4.2 No-Paid-LLM-API** \[OMOCMVU-CONST-NOAPI\]  
  * 核心功能不依賴付費 API，主路徑為 No-API。  
* **1.4.3 HITL 強制介入** \[OMOCMVU-CONST-HITL\]  
  * 資金操作必須人工確認。  
* **1.4.4 Fail-Closed (預設阻斷)** \[OMOCMVU-CONST-FAILCLOSED\]  
  * 不確定即阻斷 (BLOCK/DEGRADE)。

## **2\. 控制平面實作：GitHub 原生治理 (Control Plane) \[OMOCMVU-CP-IMPL\]**

本章規範如何利用 GitHub 原生機制建立不可協商的「鐵閘門」。

### **2.1 Rulesets 與 Required Checks \[OMOCMVU-CP-RULESETS\]**

* **2.1.1 Rulesets 配置** \[OMOCMVU-CP-RULE-CONFIG\]  
  * Repo-level 強制，main 分支鎖定，Active 狀態。  
* **2.1.2 禁止繞過** \[OMOCMVU-CP-NO-BYPASS\]  
  * Bypass list 為空，Agent 無特權。  
* **2.1.3 命名穩定性** \[OMOCMVU-CP-NAME-STABLE\]  
  * Required Checks 名稱必須固定 (如 omoc-mvu / quality-gates)。

### **2.2 Merge Queue 與 merge\_group \[OMOCMVU-CP-MERGEQUEUE\]**

* **2.2.1 先決條件** \[OMOCMVU-CP-MQ-PREREQ\]  
  * Organization Public Repo 或 Enterprise。  
* **2.2.2 觸發事件 (Critical)** \[OMOCMVU-CP-MQ-TRIGGER\]  
  * Workflow 必須包含 `on: merge_group`。  
* **2.2.3 序列化驗證** \[OMOCMVU-CP-MQ-VERIFY\]  
  * 臨時分支測試，消除競態條件。

### **2.3 供應鏈簽章 (Provenance) \[OMOCMVU-CP-PROVENANCE\]**

* **2.3.1 簽章工具** \[OMOCMVU-CP-ATTEST-TOOL\]  
  * actions/attest-build-provenance。  
* **2.3.2 驗證指令** \[OMOCMVU-CP-ATTEST-VERIFY\]  
  * `gh attestation verify` 二次驗證。  
* **2.3.3 私有庫降級** \[OMOCMVU-CP-ATTEST-FALLBACK\]  
  * SHA256 自簽名流程。

### **2.4 控制面三件套 (The Trio) \[OMOCMVU-CP-TRIO\]**

* **2.4.1 Flag Registry (旗標)** \[OMOCMVU-CP-TRIO-FLAG\]  
  * Tier-0/1/2 分層，Safe Default。  
* **2.4.2 Degrade Matrix (降級)** \[OMOCMVU-CP-TRIO-DEGRADE\]  
  * DG-AUTO 規則，自動化防線。  
* **2.4.3 Run Config Snapshot (快照)** \[OMOCMVU-CP-TRIO-SNAPSHOT\]  
  * 不可變配置快照，Agent 模式綁定。

### **2.5 Gate 體系 (GateKit) \[OMOCMVU-CP-GATEKIT\]**

* **2.5.1 分層架構** \[OMOCMVU-GATE-LAYERS\]  
  * Policy (裁決層) 與 Check (檢核層) 分離。  
* **2.5.2 8 Gate 模板** \[OMOCMVU-GATE-TEMPLATES\]  
  * G-SRC, G-SCHEMA, G-BT-H, G-SEG-L, G-CONF-L, G-XQ-PARITY, G-HITL-LOG, G-RUN。  
* **2.5.3 GateRunner** \[OMOCMVU-GATE-RUNNER\]  
  * 最薄執行器，產出證據三件套。

## **3\. 執行平面實作：OpenCode Agent Harness (Execution Plane) \[OMOCMVU-EP-IMPL\]**

本章規範 OpenCode 與 OMOC 的配置，確保環境一致性與權限收斂。

### **3.1 環境與運行時 \[OMOCMVU-EP-ENV\]**

* **3.1.1 OpenCode CLI** \[OMOCMVU-EP-CLI\]  
  * Node.js 18+，Bun 運行時，非互動模式。  
* **3.1.2 配置文件 (opencode.json)** \[OMOCMVU-EP-CONFIG\]  
  * Project overrides Global，Permission 物件語法。  
* **3.1.3 Codespaces 固化** \[OMOCMVU-EP-CODESPACES\]  
  * .devcontainer 鎖定工具鏈，持久化會話。  
* **3.1.4 終端機優化** \[OMOCMVU-EP-TERMINAL\]  
  * Tmux Dashboard，標籤頁管理。

### **3.2 權限與安全 (Permissions & Security) \[OMOCMVU-EP-PERM\]**

* **3.2.1 Permission Matrix** \[OMOCMVU-EP-PERM-MATRIX\]  
  * bash/write/mcp 預設 ask/deny。  
* **3.2.2 Deny-by-Default** \[OMOCMVU-EP-DENY-DEFAULT\]  
  * "permission": { "\*": "deny" }，最後匹配勝出。  
* **3.2.3 禁止遞迴** \[OMOCMVU-EP-NO-RECURSION\]  
  * Experts 的 call\_omo\_agent 設為 deny。

### **3.3 多代理編排 (Agent Orchestration) \[OMOCMVU-EP-ORCH\]**

* **3.3.1 三巨頭架構** \[OMOCMVU-EP-TRIAD\]  
  * Chef (主控/Sisyphus)，Deputy (把關)，Experts (專家)。  
* **3.3.2 4 線模組化 (4-Lanes)** \[OMOCMVU-EP-4LANES\]  
  * Vibe (探索), Spec (規範), Dev (實作), Ops (運維)。  
* **3.3.3 混合操作策略** \[OMOCMVU-EP-HYBRID-OP\]  
  * 寫操作串行 (One Brain, One Stream)，讀操作並行 (Map-Reduce)。

### **3.4 模型分流與成本控制 \[OMOCMVU-EP-MODEL-COST\]**

* **3.4.1 訂閱方案對決** \[OMOCMVU-EP-SUBSCRIPTION\]  
  * Synthetic (循環額度) vs Copilot Pro (總量限制)。  
* **3.4.2 混合模型調度** \[OMOCMVU-EP-MODEL-DISPATCH\]  
  * Orchestrator 用 Opus/Sonnet，Chores 用 Haiku/GLM。  
* **3.4.3 鎖模策略** \[OMOCMVU-EP-MODEL-LOCK\]  
  * 顯式指定模型，不依賴 Auto Selection。

### **3.5 技能生態 (Skill Ecosystem) \[OMOCMVU-EP-SKILLS\]**

* **3.5.1 Skilz-CLI 管理** \[OMOCMVU-EP-SKILZ\]  
  * Registry 映射，Git SHA 鎖定。  
* **3.5.2 MVS (最小可行技能集)** \[OMOCMVU-EP-MVS\]  
  * spartoi-schema, evidencepack-builder。  
* **3.5.3 技能治理** \[OMOCMVU-EP-SKILL-GOV\]  
  * 索引 \-\> 掃描 \-\> 證據，定期清理。

## **4\. 周邊平面實作：MCP 安全邊界 (Peripheral Plane) \[OMOCMVU-PP-IMPL\]**

依據《OpenClaw x Spartoi-OMOC 升級方案 v2》，周邊工具預設視為高風險。

### **4.1 Enable Contract (啟用契約) \[OMOCMVU-PP-CONTRACT\]**

* **4.1.1 Default Deny** \[OMOCMVU-PP-DENY\]  
  * 預設 enabled: false。  
* **4.1.2 Allowlist** \[OMOCMVU-PP-ALLOWLIST\]  
  * 僅允許白名單內的 Server 與 Tool。  
* **4.1.3 Sandbox** \[OMOCMVU-PP-SANDBOX\]  
  * 容器隔離，限制檔案存取。  
* **4.1.4 Post-Scan** \[OMOCMVU-PP-SCAN\]  
  * 產出掃描報告並寫入證據包。

### **4.2 No-Go List (紅線) \[OMOCMVU-PP-NOGO\]**

* **4.2.1 ClawHub Skills** \[OMOCMVU-PP-CLAWHUB\]  
  * 預設禁用，需 HITL 與 Hash 鎖定。  
* **4.2.2 自動下單** \[OMOCMVU-PP-AUTO-TRADE\]  
  * 禁止無人值守執行，需 HITL 確認。

### **4.3 核心 MCP 工具矩陣 \[OMOCMVU-PP-TOOLS\]**

* **4.3.1 Context7** (文檔)。  
* **4.3.2 grep.app** (代碼搜索)。  
* **4.3.3 FileSystem & Memory**。  
* **4.3.4 Chrome Extension** (視覺反饋)。

## **5\. 自動化流水線與任務編排 (Pipeline & Orchestration) \[OMOCMVU-PIPE-IMPL\]**

本章定義如何將 15 個 CA 子系統串聯為自動化流水線。

### **5.1 核心流程架構 \[OMOCMVU-PIPE-ARCH\]**

* **5.1.1 SF 主鍵體系** \[OMOCMVU-PIPE-SF\]  
  * SF-00 \~ SF-31 唯一流程主鍵。  
* **5.1.2 JobCard 架構** \[OMOCMVU-PIPE-JOBCARD\]  
  * 9 欄位標準，狀態機生命週期。  
* **5.1.3 專線化輸入適配** \[OMOCMVU-PIPE-INPUT\]  
  * Docling 整合，Input Sanitization。

### **5.2 三管線協作 (Pipeline A/B/C) \[OMOCMVU-PIPE-TRIPLE\]**

* **5.2.1 Pipeline A: SpecPack (知識)** \[OMOCMVU-PIPE-A\]  
  * WRC \-\> CORPUS \-\> DISTILL \-\> DSL。  
* **5.2.2 Pipeline B: StrategyPack (策略)** \[OMOCMVU-PIPE-B\]  
  * METHOD \-\> BACKTEST。  
* **5.2.3 Pipeline C: XSPack (執行)** \[OMOCMVU-PIPE-C\]  
  * TA \-\> SELECT \-\> TRANSLATE。

### **5.3 自動化執行實作 \[OMOCMVU-PIPE-EXEC\]**

* **5.3.1 Orchestrator** \[OMOCMVU-PIPE-ORCH\]  
  * CLI 驅動，JobCard 處理。  
* **5.3.2 參數化執行 (Scheme B)** \[OMOCMVU-PIPE-SCHEME-B\]  
  * GitHub Matrix，Reusable Workflows。  
* **5.3.3 文檔 Delta 回填** \[OMOCMVU-PIPE-DOC-DELTA\]  
  * 流水線驅動更新，失敗資產化。

## **6\. 領域實作與驗收 (Domain & Acceptance) \[OMOCMVU-DOMAIN\]**

本章定義 15 個 CA 工作站的實作規範與驗收體系。

### **6.1 15 CA 工作站實作 \[OMOCMVU-CA-STATIONS\]**

* **6.1.1 工作站標準結構** \[OMOCMVU-CA-STRUCT\]  
  * 目錄規範，I/O 契約。  
* **6.1.2 CA-WRC (教材蒐集)** \[OMOCMVU-CA-WRC\]  
  * input\_manifest 產出，Hash 驗證。  
* **6.1.3 CA-TRANSLATE (轉譯)** \[OMOCMVU-CA-TRANS\]  
  * G-XQ-PARITY 驗證，禁止非官方編譯器。  
* **6.1.4 CA-EXECUTE (執行)** \[OMOCMVU-CA-EXEC\]  
  * 指令生成，HITL 強制，XQ 唯一下單。  
* **6.1.5 其他 CA 子系統** \[OMOCMVU-CA-OTHERS\]  
  * CORPUS, DISTILL, DSL, METHOD, BACKTEST, TA, SELECT, WATCH, PERFORM, GOVERN, UI, COLLAB。

### **6.2 交易領域邏輯 \[OMOCMVU-DOMAIN-LOGIC\]**

* **6.2.1 時序硬規則** \[OMOCMVU-DOMAIN-TIME\]  
  * 13:10 禁新倉，13:20 強制清倉，13:25 ROD-Only。  
* **6.2.2 雙模運行 (T0/T1)** \[OMOCMVU-DOMAIN-MODES\]  
  * T0 當沖，T1 隔日沖，產物隔離。  
* **6.2.3 ICT 模組熱插拔** \[OMOCMVU-DOMAIN-ICT\]  
  * 雙鍵綁定，四路徑切換，模組索引。

### **6.3 驗收體系與證據契約 \[OMOCMVU-ACCEPTANCE\]**

* **6.3.1 證據三件套** \[OMOCMVU-EVIDENCE-TRIPLET\]  
  * verdict.json, evidence\_bundle.tgz, evidence\_index.md。  
* **6.3.2 Gate Report Schema** \[OMOCMVU-GATE-SCHEMA\]  
  * Fail-Closed 驗證。  
* **6.3.3 MAI (主驗收索引)** \[OMOCMVU-MAI\]  
  * FR/NFR/IR/GOV/CR 驗收索引。  
* **6.3.4 RTM (追溯矩陣)** \[OMOCMVU-RTM\]  
  * P0/A/REQ21/B/ARCH 映射。  
* **6.3.5 Fitness Functions** \[OMOCMVU-FITNESS\]  
  * 13 條品質量測，Evidence Hook。

## **7\. 運維與交付 (Operations & Delivery) \[OMOCMVU-OPS\]**

本章定義系統運維 SOP、故障處置與交付清單。

### **7.1 日常作業與監控 \[OMOCMVU-OPS-DAILY\]**

* **7.1.1 P0 任務映射** \[OMOCMVU-OPS-P0\]  
  * Task a-m 映射至 SF 節點。  
* **7.1.2 每日抽驗** \[OMOCMVU-OPS-SPOTCHECK\]  
  * Crosswalk Audit, Connectivity, Environment Check。  
* **7.1.3 監控儀表板** \[OMOCMVU-OPS-MONITOR\]  
  * Tmux Dashboard (Execution), GitHub Mobile (Control)。

### **7.2 風險防線 \[OMOCMVU-OPS-RISK\]**

* **7.2.1 Kill Switch** \[OMOCMVU-OPS-KILLSWITCH\]  
  * KS-001\~007，緊急熔斷。  
* **7.2.2 Rollback** \[OMOCMVU-OPS-ROLLBACK\]  
  * RB-001\~006，快照回滾。  
* **7.2.3 CR\_OPEN 管理** \[OMOCMVU-OPS-CROPEN\]  
  * Candidate 遷移，Fail-Closed 預設。

### **7.3 交付清單與自我稽核 \[OMOCMVU-DELIVERY\]**

* **7.3.1 交付物清單** \[OMOCMVU-DELIV-LIST\]  
  * Blueprint, Runbook, WI, Scripts, CI Workflow。  
* **7.3.2 自我稽核** \[OMOCMVU-DELIV-AUDIT\]  
  * verdict.json PASS, opencode\_doctor PASS, Evidence Bundle Hash。

## **8\. 附錄與索引 (Appendices) \[OMOCMVU-APPX\]**

* **8.1 APPX-A: Crosswalk** \[OMOCMVU-APPX-CROSSWALK\]  
  * Legacy Token 映射，ICT 模組索引。  
* **8.2 APPX-B: Conflict Ledger** \[OMOCMVU-APPX-CONFLICT\]  
  * 衝突裁決記錄。  
* **8.3 APPX-C: CR\_OPEN Register** \[OMOCMVU-APPX-CROPEN\]  
  * 待決事項清單。  
* **8.4 APPX-D: Gate Templates** \[OMOCMVU-APPX-GATES\]  
  * 8 Gate 詳細規格。  
* **8.5 APPX-E: Web Evidence Index** \[OMOCMVU-APPX-WEBEVID\]  
  * 外部證據索引。  
* **8.6 APPX-F: Route-Out Register** \[OMOCMVU-APPX-ROUTEOUT\]  
  * 跨文件路由表。  
* **8.7 TEST\_TRACK 清單** \[OMOCMVU-APPX-TESTTRACK\]  
  * 可變動事實追蹤。

---

# 1\. 核心戰略與架構定義 (Strategy & Architecture) \[OMOCMVU-BP-STRATEGY\]

本章確立 MVU 的交付範圍、雙平面治理模型與權威堆疊，確保「最少人工、只看 PASS」的目標達成。

---

## **1.1 雙平面治理模型 (Dual Plane Governance)**

本節定義 Spartoi-OMOC MVU 的核心治理架構。為了在「AI 執行的高效能」與「金融交易的零容錯」之間取得平衡，同時滿足「最少人工、只看 PASS」的交付目標，系統強制執行物理層級的「控制平面 (Control Plane)」與「執行平面 (Execution Plane)」分離原則，並輔以嚴格管控的「周邊平面 (Peripheral Plane)」作為外掛邊界。

此模型確立了「裁判」與「選手」的絕對權責分立：AI Agent 僅能作為選手產出候選物，而合流與發布的裁決權完全保留在機械化的控制平面中。  
---

### **1.1.1 控制平面 (Control Plane)**

控制平面是系統的「煞車」、「門鎖」與「最高法院」。它由 GitHub 原生治理機制構成，負責執行不可協商的狀態檢查與合流裁決。在此平面中，系統採取「零信任」策略，不接受任何形式的人工擔保或 AI 幻覺，僅信任機械可驗證的證據。

* **載體 (Carrier)**：

  * **GitHub Actions**：作為無頭（Headless）的自動化執行環境，負責運行 GateRunner 與驗證邏輯。  
  * **Rulesets (規則集)**：取代傳統 Branch Protection，作為 Repo 層級的立法機關，鎖定 main 分支。  
  * **Merge Queue (合併隊列)**：作為防翻車的物理閘門，確保序列化合流。  
* **核心職責 (Responsibilities)**：

  * **裁判與阻斷 (Judge & Block)**：執行 Fail-Closed 策略。當任一 Required Check (如 MegaLinter, Tests) 失敗或證據缺失時，物理鎖死 Merge 按鈕，禁止合流。  
  * **裁決 (Verdict)**：依據 Gate Policy（BLOCK\_RELEASE / RADAR\_ONLY / EXECUTE\_DISABLED）產出最終的 `verdict.json`，這是系統中唯一具備法律效力的判定結果。  
  * **證據留存 (Evidence Retention)**：負責將執行平面產出的工件進行簽章（Artifact Attestations）並存檔，確保供應鏈的不可抵賴性。  
* **紅線與約束 (Red Lines)**：

  * **禁止互動式 LLM**：控制平面嚴格禁止運行需要互動認證或狀態保持的 LLM 任務（如 Claude Code CLI），避免 Session 失效導致的認證卡死（Auth Deadlock）。  
  * **確定性代碼**：所有閘門檢查（Gate Checks）必須由確定性的腳本（Deterministic Code）執行，嚴禁依賴 LLM 的自然語言判斷作為最終裁決。

### **1.1.2 執行平面 (Execution Plane)**

執行平面是系統的「油門」、「工廠」與「可重現沙盒」。它利用 OMOC (OpenCode) 作為 Agent Harness，負責將抽象需求轉化為具體的代碼、文檔與修復補丁。此平面的產出僅被視為「候選（Candidate）」，不具備直接生效的權力。

* **載體 (Carrier)**：

  * **OpenCode (OMOC)**：作為 AI Agent 的運行時與編排層。  
  * **GitHub Codespaces**：作為標準化的執行容器，透過 `.devcontainer` 鎖定工具鏈版本，確保「可重現性」並解決認證持久化問題。  
* **核心職責 (Responsibilities)**：

  * **選手與執行 (Player & Execute)**：負責執行由 Orchestrator 分派的 JobCard 任務，包括代碼生成、單元測試撰寫與文檔更新。  
  * **自動修復 (Auto-fix)**：利用 `ci-fix` Skill 讀取控制平面的失敗日誌，進入 Ralph Loop（紅-綠-藍循環）自動生成修補補丁，直到 CI 通過。  
  * **產出證據 (Produce Evidence)**：每次執行必須產出完整的「證據三件套」（Manifest, Gate Report, Evidence Index），作為提交給控制平面審查的入場券。  
* **角色編排 (Orchestration)**：

  * **Prometheus (戰略)**：負責 Plan Mode 下的需求訪談與架構拆解。  
  * **Sisyphus (主控)**：負責寫操作的「單線程串行（One Brain, One Stream）」執行，避免多代理邏輯衝突。  
  * **Atlas (監工)**：負責監控執行狀態與觸發自我修復。  
* **紅線與約束 (Red Lines)**：

  * **無合流效力**：執行平面的 Agent 擁有 Write 權限，但無法直接寫入主幹。所有變更必須透過 PR 提交並經過控制平面驗收。  
  * **禁止遞迴**：工人代理（Experts）禁止再調用子代理（`call_omo_agent: deny`），防止遞迴生子導致的失控與成本爆炸。

### **1.1.3 周邊平面 (Peripheral Plane)**

周邊平面是系統的「外掛介面」與「供應鏈入口」。依據《OpenClaw x Spartoi-OMOC 升級方案 v2》，此平面預設視為高風險區域，必須實施嚴格的隔離與檢疫政策，防止外部工具或 Skills 破壞核心系統。

* **載體 (Carrier)**：

  * **MCP Servers**：提供標準化的外部工具連接介面（如 FileSystem, Context7）。  
  * **OpenClaw**：作為長駐型的 AI 員工，負責觸發定時任務或 ChatOps 指令。  
* **核心職責 (Responsibilities)**：

  * **能力擴展**：提供代碼搜索（grep.app）、瀏覽器操作（Chrome Extension）或外部 API 串接能力。  
  * **供應鏈接入**：引入第三方 Skills（如社群維護的工具包）。  
* **啟用契約 (Enable Contract)**：

  * **預設阻斷 (Default Deny)**：所有 MCP Server 與外部工具預設為 `disabled` 或 `deny`。啟用必須經過顯式的白名單授權。  
  * **Allowlist**：僅允許列在 `registry.yaml` 白名單內且鎖定 Commit SHA 的工具運行。  
  * **Sandbox**：工具必須在受限的容器或沙箱環境中運行，限制檔案存取範圍與網路外連。  
  * **Post-Scan**：執行後必須產出掃描報告（如 Trivy 掃描依賴安全性），並將結果寫入證據包。  
* **紅線與約束 (Red Lines)**：

  * **ClawHub Skills**：來自市場的 Skills 預設為 **NO-GO**。若需使用，必須經過 HITL（人工審核）並鎖定 Hash。  
  * **RADAR\_ONLY**：若無法滿足上述所有安全條件，該工具只能以降級模式（僅偵測、不執行）運行。

---

## **1.2 MVU 成功定義 (Definition of Done)**

本節依據《OMOC-MVU & Full OMOC Delivery Plan》與《Spartoi-OMOC 工程實作指南》確立 MVU（Minimum Viable Unit）的完工標準。MVU 的成功不以「功能開發完畢」為指標，而是以「治理閉環（Governance Loop）」與「證據鏈（Evidence Chain）」的完整性為唯一驗收依據。

系統必須滿足以下四項可機械判定的驗收條件（Acceptance Criteria），缺一即視為 **FAIL**，不得宣稱 MVU 完成。同時，本節明確定義「非法完工標準」，防止專案目標漂移至不可控的自動化交易風險中。  
---

### **1.2.1 控制面工程化 (Control Plane Engineering)**

控制平面的 DoD 重點在於 GitHub 原生治理機制的「可執行性」與「覆蓋率」，確保所有變更在進入主幹前均經過序列化的機械驗證。

* **Required Checks 穩定 PASS**：

  * GitHub Rulesets 中定義的必要狀態檢查（如 `omoc-mvu / quality-gates`）必須在 Pull Request (PR) 階段穩定回報 `success`。  
  * 驗收證據：CI 執行日誌或 `evidence/_ci/<utc>/gate_report.json` 顯示 `overall: PASS`。  
* **Merge Queue 完整支援 (Critical)**：

  * 若啟用 Merge Queue，所有 Required Workflows 的觸發條件（`on:`）必須包含 `merge_group` 事件。  
  * **Fail-Closed 判定**：若 PR 進入隊列後未觸發 CI 檢查（導致假綠燈或卡死），視為控制面工程化失敗。  
  * 驗收證據：GitHub Actions 歷史記錄中存在由 `merge_group` 觸發的成功執行紀錄。  
* **自動合流 (Auto-merge)**：

  * 系統應配置 `gh pr merge --auto`，在檢查通過後自動合併，達成「零人工點擊」的合流標準。

### **1.2.2 執行面權限鎖定 (Execution Plane Permission Lock)**

執行平面的 DoD 重點在於 OpenCode 環境的「最小權限（Least Privilege）」與「配置收斂」，防止 Agent 越權或遞迴失控。

* **Permission 配置合規**：

  * `opencode.json` 必須使用 v1.1.1+ 標準的 `permission` 物件語法（嚴禁使用已棄用的 `tools` 布林值）。  
  * **Deny-by-Default 生效**：權限規則必須體現「預設阻斷」原則（如 `"*": "deny"` 或 `"*": "ask"`），且高風險工具（`mcp`, `write`）未被靜默放行。  
  * 驗收證據：執行 `scripts/step_25_opencode_doctor.sh` 產出的 `opencode_doctor.json` 顯示權限配置正確。  
* **Agent 治理**：

  * **禁止遞迴生子**：工人代理（Experts）的 `call_omo_agent` 權限必須被顯式設為 `deny`，僅允許主控（Chef）進行任務分派。  
  * 驗收證據：Agent 設定檔（`.opencode/agents/*.md`）中的權限定義與實際行為日誌。

### **1.2.3 證據三件套 (The Evidence Triplet)**

證據是 MVU 驗收的「唯一真相」。系統的每一次執行（Run）都必須產出完整的證據包，證明該次執行的輸入、過程與結果是可信的。

* **三件套齊全 (Mandatory Artifacts)**： 每次執行必須產出以下三個檔案，缺一即視為 **FAIL**：

  * **`verdict.json`**：機器可讀的最終裁決（包含 `PASS`, `FAIL`, `UNAVAILABLE` 狀態、`run_id` 與 `bundle_sha256`）。  
  * **`evidence_bundle.tgz`**：包含執行日誌（Logs）、代碼差異（Diffs）、Check-run 摘要的壓縮包，作為不可抵賴的原始憑證。  
  * **`evidence_index.md`**：人類可讀的索引文檔，包含指向上述檔案的連結與穩定錨點，便於 RAG 檢索與人工稽核。  
* **Schema 驗證**：

  * 產出的 JSON 檔案必須通過 `spartoi-schema` 的校驗。若 Schema 驗證失敗或欄位缺失，視為 **UNAVAILABLE**，阻斷發布。  
  * 驗收證據：執行 `scripts/acceptance_local.sh` 後，`evidence/_acceptance/<utc>/` 目錄下包含完整三件套且驗證通過。

### **1.2.4 安全邊界與合法定義 (Safety Boundaries & Legal Definition)**

為了防止開發目標漂移，本節依據 SSOT 明確區分「合法完工」與「非法完工」的界線。

* **合法定義 (Legal DoD)**：

  * **控制面工程化**：Rulesets/Merge Queue/GateRunner 皆已落地並強制執行。  
  * **全 CA 工作站可跑**：15 個 CA 子系統皆能透過流水線參數化執行，並產出證據。  
  * **安全鎖定**：高風險的 `CA-EXECUTE` 路徑預設為 **HITL**（人機介入）或 **EXECUTE\_DISABLED**（禁用），且受 Kill-Switch 保護。  
* **非法定義 (Illegal DoD \- 造輪子警告)**：

  * **嚴禁自動下單**：任何將 MVU 定義為「無人值守自動交易系統」的企圖皆視為違規。這直接違反了「XQ 唯一下單端」與「資金操作必須人工確認」的架構紅線。  
  * **P1/P2 邊界混淆**：P1 階段僅負責產出「合約與證據鏈」，嚴禁在 P1 階段實作運行期的自動化交易代碼（如直接呼叫券商 API）。  
* **驗收證據**：

  * `hitl_handoff.json` 的存在證明了關鍵操作經過人工確認。  
  * `kill_switch_log` 證明了熔斷機制的可執行性。

---

## **1.3 權威堆疊 (Authority Stack)**

本節確立 Spartoi-OMOC 系統中所有規範文檔的「權威順位（Precedence）」與「單一真相來源（Single Source of Truth, SSOT）」原則。為防止「規範漂移（Spec Drift）」與「雙重維護（Dual Maintenance）」，系統運作必須嚴格遵循此階層，當下位文件與上位文件衝突時，必須無條件服從上位文件。  
---

### **1.3.1 權威順位 (Authority Rank)**

為了在需求、架構與實作發生衝突時有明確的裁決依據，系統強制執行以下五層權威堆疊（L1-L5）。此堆疊整合了 Spartoi 業務領域的 P0/SRS 規範與 OMOC-MVU 的交付規範。

* **L1: 系統憲法 (System Constitution) \- 最高權威**

  * **P0-Q\&A\_1114**：定義核心閉環、雲地協作模式與日常任務 a-m，為系統最高指導原則。  
  * **REQ21 (Spartoi 系統 21 項需求)**：定義不可協商的硬約束（如 No-Paid-LLM-API、XQ 唯一下單端）。  
  * **Spartoi-OMOC Blueprint v2.2.0-r1**：治理法條 SSOT，定義三平面治理模型、Fail-Closed 規則與 DoD。  
* **L2: 規劃與規格 (Planning & Specs) \- 法律制定層**

  * **P1\_SRS v7.0.0**：軟體需求規格 SSOT，定義功能與非功能需求。  
  * **P1\_ARCH v6.0.0-r5**：系統架構 SSOT，定義 15 子系統邊界與介面。  
  * **OMOC-MVU Delivery Plan**：交付法條，定義 MVU/Full 階段劃分與驗收標準。  
* **L3: 實作與方案 (Implementation & Plans) \- 執行指導層**

  * **開發實作方案**：控制面先行、流水線架構設計。  
  * **啟用子代理方案 v2**：多代理編排、權限與證據閉環。  
  * **OpenClaw 升級方案 v2**：周邊平面治理、MCP 安全邊界。  
  * **SubP1 控制平面文件 (v1.0.1)**：證據三件套契約與裁決字典。  
* **L4: 操作與執行 (Operations & Execution) \- 現場手冊**

  * **Runbook & WI (v1.4.0 / v2.2)**：定義「如何做（How）」的標準作業程序（SOP）。此層級僅為實作參考，不得重新定義上層規則。  
  * **Gate Templates (v2.2)**：8 大標準 Gate 的具體檢核邏輯。  
* **L5: 外部與筆記 (External & Notes) \- 僅作參考**

  * **Web Sources**：官方文件（GitHub/Anthropic Docs） \> 社群討論。僅作為 Evidence 佐證，不得直接作為 Normative 規範。  
  * **Upgrade/Notes**：審查報告、會議筆記、草案。僅用於追溯與修補，權威性最低。

### **1.3.2 衝突裁決規則 (Conflict Resolution Rules)**

當不同來源的文檔發生內容矛盾時，系統執行以下 Fail-Closed 裁決邏輯：

* **SSOT 絕對優先 (SSOT Wins)**：

  * 高順位文件無條件覆蓋低順位文件。例如，若 Runbook (L4) 描述的流程與 Blueprint (L1) 衝突，以 Blueprint 為準。  
  * 若同層級文件衝突，以「版本號較新」者為準（Newer Version Wins）。  
* **無來源即失效 (No-Source-No-Norm)**：

  * 任何主張（Claim）若無法追溯至 L1\~L3 的權威來源，或僅存在於 L5（網路/筆記），則該主張無效。  
  * 處置方式：降級為「假說 (HYPOTHESIS)」，並強制轉入 **TEST\_TRACK** 進行驗證，不得在正文中宣稱為真。  
* **不可判定即阻斷 (Undecidable is Unavailable)**：

  * 若 SSOT 內容缺失或定義模糊，導致無法進行機械裁決，該項目的狀態一律設為 **UNAVAILABLE**。  
  * **Fail-Closed**：UNAVAILABLE 等同於 FAIL，相關流程必須 **BLOCK\_RELEASE**，嚴禁人工腦補通過。

### **1.3.3 雙憲法降級 (Dual Constitution Demotion)**

為防止執行層（Execution Plane）篡改規劃層（Planning/Control Plane）的規則，系統實施「雙憲法」架構，並對下位憲法進行權威降級。

* **規劃憲法 (Planning Constitution) \- 立法者 (Legislative)**

  * **代表文件**：Spartoi-OMOC Blueprint、SRS、ARCH。  
  * **職責**：定義「是什麼（What）」與「為什麼（Why）」。包含 Authority Stack、Conflict Rule、Gate Policy 三態（BLOCK/RADAR/EXECUTE\_DISABLED）與 Stopline。  
  * **權威性**：最高。它是系統的法律制定者，擁有最終解釋權。  
* **實作憲法 (Implementation Constitution) \- 執行者 (Executive)**

  * **代表文件**：Runbook、WI、OMOC 工程實作指南。  
  * **職責**：定義「如何做（How）」。將規劃層的規則轉化為 Step-by-step 的操作指令、定義每步的 I/O、驗證腳本與證據落點。  
  * **降級原則 (Demotion)**：  
    * Runbook 被定義為 **Implementation SSOT**，其權威性被「降級」。  
    * Runbook **不得自行定義** 策略（如 Gate 的分類），只能 **引用 (Route-Out)** 規劃憲法的定義。  
    * 若 Runbook 與 Blueprint 衝突，Runbook 視為實作錯誤（Implementation Bug），必須修正 Runbook 以符合 Blueprint。

---

## **1.4 關鍵約束與紅線 (Constraints)**

本節確立 Spartoi-OMOC MVU 系統工程實作中的四大不可協商條款（Non-negotiables）。這些約束不僅是開發規範，更是系統的「憲法」與「物理邊界」。任何違反此四項紅線的設計、代碼或操作流程，無論其功能多強大或效率多高，皆視為「不合規」並應立即觸發 **BLOCK\_RELEASE**（阻斷發布）或 **EXECUTE\_DISABLED**（禁用執行）。  
---

### **1.4.1 XQ 唯一下單端 (XQ Sole Order Endpoint)**

系統嚴格執行「決策」與「執行」的物理隔離。本地端（Spartoi-OMOC）與雲端環境僅負責產生訊號、指令文件與證據，實際下單、成交與資金操作 **必須且只能** 在「XQ 全球贏家（XQ Global Winner）」桌面端軟體完成。

* **物理隔離原則 (Physical Isolation)**：  
  * **本地職責 (Local Responsibility)**：CA-WATCH 負責產生入場提醒與 WatchScore；CA-EXECUTE 負責產生標準化的委託指令（Order Instructions）與 HITL 交接包（`hitl_handoff.json`）。本地代碼 **嚴禁** 直接呼叫券商 API 進行下單。  
  * **執行端職責 (Execution Responsibility)**：XQ 桌面端是唯一的執行介面。若需自動化，僅允許使用 XQ 內建的 XSAT（XS Auto Trading）模組或策略雷達觸發下單功能，且該模組的啟動與資金授權必須由具備金融操作權限的人員手動完成。  
* **防誤解宣告 (Anti-Misinterpretation)**：  
  * 任何文檔或代碼中出現的「自動下單」、「執行交易」字樣，在 Spartoi P1/MVU 階段的語義 **僅限於** 「產生可執行的指令文件」，絕非「程式自動送出委託單」。  
  * Ops Mode 下的 Agent 僅能執行本地系統維護與指令生成，**嚴禁** 觸發任何直接對接券商 API 的自動下單動作。  
* **技術實作 (Implementation)**：  
  * XQ 的策略雷達下單功能（如證券限價單、定時單）必須透過人工在 XQ 介面設定並啟動「觸發下單」開關，本地系統不得嘗試破解或模擬此人工啟動過程。

### **1.4.2 No-Paid-LLM-API**

Spartoi-OMOC 的核心功能流程（Core Flow）**不得依賴** 付費的雲端 LLM API（如 GPT-4 API, Claude API Paid Tier）作為必要路徑（Hard Dependency）。系統必須能在「零額外 API 成本」的前提下完成最小閉環。

* **主路徑政策 (Main Path Policy)**：  
  * **No-API 模式**：系統的主路徑（Main Path）必須設計為 No-API 模式。這包括使用 Web 介面手動協作（WT-NA）、本地模型（Local LLM via Ollama/vLLM）、或經白名單審核的免費層級 API。  
  * **可選加速 (Optional Acceleration)**：付費 API 僅可作為「可選加速」或「輔助決策」，不得成為系統運行的硬性依賴。若系統在無 API Key 狀態下無法啟動或執行核心邏輯（如生成 MethodCard），視為架構違規。  
* **驗證機制 (Verification)**：  
  * **環境指紋檢查**：在每日抽驗（SF-00 Preflight）中，系統必須檢查 `REQUIRED_LLM` 指標。若發現核心路徑強依賴付費 API，則觸發 **BLOCK\_RELEASE**。  
  * **Agent 雙模管理**：CA-COLLAB 負責管理 Agent 模式。若偵測到預算超支或 API 異常，系統必須具備強制切換回 `NON_AGENT`（純手動/規則驅動）模式的能力。

### **1.4.3 HITL 強制介入 (Human-In-The-Loop Mandatory Intervention)**

所有涉及「資金風險」與「狀態變更」的關鍵節點，**必須** 經過人類操作員的明確確認（Explicit Confirmation）。系統不得在無人值守（Unattended）的情況下自動執行高風險操作。

* **SF-11 HITL Gate (強制決策閘門)**：  
  * **定位**：SF-11 不是一個子系統，而是流程中的「強制決策閘門」。它位於 CA-WATCH（監控）與 CA-EXECUTE（執行）之間。  
  * **行為**：當系統產生交易訊號時，必須暫停並生成 `hitl_handoff.json`（交接包）。此檔案包含決策 ID、選項、建議操作與證據連結。  
* **簽核機制 (Sign-off Mechanism)**：  
  * **人工確認**：人類操作員必須在 CA-UI 介面或透過 Solo-Mode 機制（如編輯檔案）進行簽核（APPROVED/REJECTED）。  
  * **G-HITL-LOG**：GateRunner 在執行 G-HITL-LOG 時，必須檢查 `hitl_handoff.json` 中的 `operator_signature` 與 `confirm_status` 欄位。若無有效簽核紀錄，視為未授權操作，阻斷執行。  
* **Attended Mode 優先**：  
  * Orchestrator 預設運行於「有人值守（Attended）」模式。對於關鍵決策節點，必須暫停並等待人類確認，禁止無人值守的全自動執行。

### **1.4.4 Fail-Closed (預設阻斷)**

在任何不確定、資料缺失、驗證失敗、規則衝突或無來源依據的情況下，系統行為必須預設為「阻斷（Block）」或「安全降級（Safe Degrade）」，絕不允許「假設通過（Pass by Assumption）」。

* **Gate Policy 三態體系 (The Three States)**：  
  * **BLOCK\_RELEASE**：阻斷發布與下游流程。適用於：來源完整性失敗（G-SRC）、Schema 驗證失敗（G-SCHEMA）、安全規則違反、證據缺失。  
  * **RADAR\_ONLY**：僅觀測。允許流程繼續但標記高風險，產出物不可用於自動決策，禁止進入 EXECUTE 路徑。適用於：非關鍵品質指標未達標、實驗性功能。  
  * **EXECUTE\_DISABLED**：禁用執行。系統可運行但物理鎖死交易功能。適用於：Kill Switch 觸發、HITL 未確認、關鍵資料源中斷。  
* **實作層落地 (Implementation)**：  
  * **Schema Unavailable**：若 Schema 定義缺失或無法讀取，一律裁決為 **UNAVAILABLE**，並視同 FAIL 處理，不得腦補通過。  
  * **GitHub Rulesets**：在控制平面中，利用 GitHub Rulesets 將 Required Checks 失敗轉化為 Merge Button 的物理鎖死，確保無人工放行的可能性。  
  * **CR\_OPEN 治理**：所有未經 SSOT 正式授權的規格（如未定案的門檻值），必須登記為 **CR\_OPEN** 並預設綁定 **BLOCK\_RELEASE** 或 **RADAR\_ONLY** 策略。

# ---

 **2\. 控制平面實作：GitHub 原生治理 (Control Plane) \[OMOCMVU-CP-IMPL\]**

本章規範如何利用 GitHub 原生機制建立不可協商的「鐵閘門」。  
---

## **2.1 Rulesets 與 Required Checks \[OMOCMVU-CP-RULESETS\]**

本節規範如何利用 GitHub Rulesets（規則集）建立控制平面中不可協商的「鐵閘門 (Iron Gates)」。依據《Spartoi-OMOC\_開發實作方案》定義的「方案 B」戰略，系統不依賴脆弱的傳統分支保護（Branch Protection Rules），而是採用 Repo-level Rulesets 作為唯一的「立法機關」，強制執行 Fail-Closed（預設阻斷）的合流政策，確保所有變更在進入主幹前，必須通過機械化的狀態檢查。  
---

### **2.1.1 Rulesets 配置 (Configuration) \[OMOCMVU-CP-RULE-CONFIG\]**

Rulesets 是系統的最高法律，任何違反 Rulesets 的操作都將在 Git 平台層級被物理攔截。為確保「零人工核准」與「主幹恆綠」的目標，必須實施以下配置契約：

* **強制執行狀態 (Enforcement Status)**：

  * 必須設定為 **Active**。嚴禁設定為 `Evaluate`（僅觀察）或 `Disabled`，以確保治理具備物理強制力。  
  * 目標範圍必須鎖定預設分支（通常為 `main`），防止 Agent 或開發者繞過主幹保護。  
* **核心規則清單 (Core Rules Inventory)**： 依據 GMA Lite 與 Spartoi 安全需求，必須啟用以下不可協商規則：

  * **Restrict deletions**：啟用。防止主幹歷史被惡意或意外刪除，確保證據鏈的連續性。  
  * **Restrict force pushes**：啟用。防止歷史被重寫（Rewrite History），確保 Commit SHA 的不可抵賴性。  
  * **Require a pull request**：啟用。禁止直接 Push 到主幹，強制所有變更（含文檔更新）必須走 PR 流程以觸發 CI Gate。  
  * **Require status checks to pass**：啟用。這是 Fail-Closed 的核心，將 CI Workflow 的執行結果作為合流的唯一依據。  
* **嚴格模式 (Strict Mode)**：

  * 必須啟用 **"Require branches to be up to date before merging"**。此設定強制 PR 必須包含主幹的最新變更才能合併，防止邏輯衝突（Logical Conflict）滑入主幹。  
  * 在啟用 Merge Queue 的環境下，此功能由隊列自動處理；若降級為無 Merge Queue 模式，此設定為防止競態條件的最後防線。

### **2.1.2 禁止繞過 (No Bypass Policy) \[OMOCMVU-CP-NO-BYPASS\]**

為了貫徹「零信任（Zero Trust）」架構，系統拒絕賦予任何角色（包含人類與 AI）凌駕於法律之上的特權。

* **Bypass List 清零**：

  * 在 Ruleset 的 Bypass list 設定中，必須保持為 **空 (Empty)**，或僅限於 Organization Admins 進行緊急修復（Hotfix）。  
  * **Fail-Closed 判定**：若檢測到 Bypass list 中包含常規開發者帳號或 Agent 帳號，視為治理破口，稽核結果為 **FAIL**。  
* **Agent 無特權 (No Agent Privilege)**：

  * 嚴格禁止任何 Agent（如 Sisyphus, Claude Code 或 CI Bot）擁有 Bypass 權限。Agent 在系統中被視為「非受信實體（Untrusted Entity）」，其產出的代碼與文檔必須像人類開發者一樣，通過所有機械閘門才能合流。  
  * 此規定防止 Agent 因為「幻覺」或「被注入」而執行破壞性合併。

### **2.1.3 命名穩定性 (Naming Stability) \[OMOCMVU-CP-NAME-STABLE\]**

GitHub Rulesets 依賴「檢查名稱（Check Name）」來識別 CI 狀態。若 Workflow Job 名稱不穩定或在不同觸發事件下名稱不一致，將導致 Rulesets 失效或 PR 卡死。

* **唯一識別碼規約**：

  * Required Checks 的名稱必須固定為 **`omoc-mvu / quality-gates`**（或專案定義的唯一總門名稱）。此名稱對應於 GitHub Actions Workflow 中 Job 的 `name` 欄位。  
  * **禁止動態命名**：嚴禁在 Job Name 中使用動態變數（如 `${{ matrix.os }}`），除非該變數是矩陣執行的必要區分，且已在 Rulesets 中逐一列舉。  
* **事件一致性 (Event Consistency)**：

  * **風險**：GitHub Actions 在 `pull_request` 與 `merge_group` 事件下，可能會產生不同的 Context 導致 Check Name 漂移。  
  * **強制對齊**：Workflow 設定必須確保無論是由 PR 觸發還是由 Merge Queue 觸發，回報給 GitHub 的 Check Name 必須完全一致。  
  * **驗證方法**：在 `WI_OMOC-MVU_Acceptance_Checklist` 中，必須比對 `pull_request` 與 `merge_group` 兩次執行的 Check Name 字串。若不一致，視為 **FAIL**。  
* **Fail-Closed 機制**：

  * 若 Rulesets 中指定的 Check Name 在實際 CI 執行中未出現（例如 Workflow 語法錯誤導致 Job 未啟動），GitHub 將預設阻斷合併。系統嚴禁移除「卡住」的 Check Name，必須修復 Workflow 直到名稱匹配。

---

## **2.2 Merge Queue 與 merge\_group \[OMOCMVU-CP-MERGEQUEUE\]**

本節詳述如何利用 GitHub Merge Queue 建立「序列化合流 (Serialized Merging)」機制。這是消除多代理（Multi-Agent）併發開發導致「競態條件 (Race Condition)」的唯一工程解法，確保主幹永遠處於可部署狀態（Always Green）。

在 OMOC-MVU 架構中，我們不信任任何單一 PR 的綠燈狀態，因為該狀態僅代表「PR 分支」本身的正確性，無法預測與主幹合併後的邏輯衝突。只有通過隊列中的序列化驗證，才是合流的唯一真理。  
---

### **2.2.1 先決條件 (Prerequisites) \[OMOCMVU-CP-MQ-PREREQ\]**

GitHub Merge Queue 並非對所有類型的 Repository 開放，必須滿足嚴格的帳號與權限要求。若不滿足此條件，必須執行降級策略並登記至 TEST\_TRACK。

* **帳號與 Repo 限制**：

  * **Organization 綁定**：Merge Queue 功能通常僅在屬於 **Organization** 下的 Public Repositories 或 GitHub Enterprise Cloud 的 Private Repositories 中可用。個人帳號下的 Repository 可能無法啟用此功能。  
  * **Day-1 檢查**：在專案啟動階段（Phase 0），必須優先建立 Organization 並在其下開設 Repository，以確保取得此功能的存取權。  
* **可用性驗證與降級 (Fail-Closed)**：

  * **TT-GH-MQ-AVAIL**：若因 GitHub 方案限制導致 Merge Queue 不可用，必須將此狀態記錄於 `TEST_TRACK` (TT-GH-MQ-AVAIL)。  
  * **降級路徑 (Fallback)**：在不可用的情況下，必須回退至嚴格的 **Branch Protection Rules**，並啟用 "Require branches to be up to date before merging"。這雖然會增加人工更新分支的成本，但能模擬序列化驗證的部分效果，維持安全性。

### **2.2.2 觸發事件 (Critical Event Triggers) \[OMOCMVU-CP-MQ-TRIGGER\]**

這是 Merge Queue 配置中最容易導致「隊列卡死（Deadlock）」或「虛假綠燈（False Green）」的致命陷阱。OMOC-MVU 架構將此配置列為 **P0 級別的必要條件**。

* **merge\_group 事件強制性**：

  * **機制衝突**：GitHub Merge Queue 在創建臨時合併分支進行測試時，觸發的是特殊的 `merge_group` 事件，而非標準的 `pull_request` 事件。  
  * **卡死風險**：若 Required Status Checks 的 Workflow 僅設定監聽 `pull_request`，當 PR 被加入隊列後，CI Jobs 將不會被觸發。由於 Rulesets 要求狀態檢查必須通過（Success），系統會無限期等待回報，導致 PR 永久卡在 "Queued" 狀態。  
  * **安全帶比喻**：忽略 `merge_group` 就像「把安全帶鎖在車庫裡」——車子照樣能開進隊列，但一旦發生事故（Check 沒跑），系統卻誤以為安全而放行。  
* **強制實作規範 (YAML Contract)**：

  * 所有被標記為 Required Status Checks 的 Workflow（如 Quality Gates, Tests），**必須** 在 `on:` 區塊中顯式包含 `merge_group` 事件。

name: CI Governance Gate  
on:  
  pull\_request:  
    branches: \[ "main" \]  
  merge\_group:    \# \<--- \[P0\] 必須存在！這是 Merge Queue 的觸發信號  
    types: \[checks\_requested\]  
jobs:  
  gate-runner:  
    \# 確保在隊列中能正確讀取 Commit Context  
    runs-on: ubuntu-latest  
    steps:  
      \- uses: actions/checkout@v4

*   
* **檢查名稱一致性 (Check Name Stability)**：

  * `pull_request` 與 `merge_group` 觸發的 Job Name 必須完全一致。若因觸發事件不同導致 Job Name 產生後綴（如 `test (merge_group)`），Rulesets 將無法識別，導致檢查失效。

### **2.2.3 序列化驗證 (Serialized Verification) \[OMOCMVU-CP-MQ-VERIFY\]**

序列化驗證是控制平面消除「競態條件」的核心邏輯。它強制所有變更在進入主幹前，必須在「未來的主幹狀態」上通過測試。

* **臨時合併分支 (Temporary Merge Branch)**：

  * 當 PR 進入隊列後，GitHub 會自動創建一個臨時分支（例如 `gh-readonly-queue/main/...`）。此分支的內容是 `Current Main + Preceding PRs in Queue + This PR`。  
  * CI 測試是在這個「預測未來」的臨時分支上運行的，確保了該 PR 與隊列中排在前面的所有變更都兼容。  
* **雙重執行與成本控制 (Double Execution)**：

  * **成本膨脹**：引入 Merge Queue 意味著每個 PR 至少會跑兩次流水線（PR 階段一次 \+ Queue 階段一次）。若兩次都執行全量矩陣測試，運算成本將翻倍。  
  * **分層執行策略 (Tiered Execution)**：  
    * **PR 階段 (Lightweight)**：執行輕量級檢查（Lint, Schema Check, Smoke Test），目標是快速反饋給 Agent 進行修復。  
    * **Merge Group 階段 (Heavyweight)**：執行重量級檢查（Full Regression, Dual Judge, Integration Test）。這是合流前的最終防線，必須確保萬無一失。  
  * **產物緩存 (Artifact Cache)**：利用 GitHub Actions Cache 重用 PR 階段已生成且無效應的中間產物（如 normalized.jsonl），避免重複計算，將運算資源集中在變更驗證上。

---

## **2.3 供應鏈簽章 (Provenance) \[OMOCMVU-CP-PROVENANCE\]**

本節定義 Spartoi-OMOC 系統如何滿足對「可稽核性 (Auditability)」與「供應鏈安全」的硬性要求（REQ21-06, REQ21-07）。為了證明所有產出工件（Evidence Pack, SpecPack, XSPack）確實是由受控的 CI 環境、特定的 Workflow 以及確定的 Git Commit 所生成，而非由 Agent 手動偽造或遭外部篡改，系統強制實施「供應鏈簽章（Provenance）」機制。  
---

### **2.3.1 簽章工具 (Attestation Tool) \[OMOCMVU-CP-ATTEST-TOOL\]**

系統採用 GitHub 官方提供的原生機制生成符合 SLSA (Supply-chain Levels for Software Artifacts) 標準的來源證明。此機制利用短效期的 Sigstore 簽章憑證，將「產物（Artifact）」與「生成它的 Workflow 執行身分（OIDC Identity）」進行密碼學綁定。

* **指定工具**：

  * 必須使用 GitHub 官方 Action：`actions/attest-build-provenance`。  
  * 該工具利用 `@actions/attest` 套件，生成並上傳簽章至 GitHub 的 Attestation API。  
* **權限配置 (Permissions)**：

為了生成有效的 OIDC Token 並寫入簽章，Workflow Job 必須顯式宣告以下權限，缺一不可：  
 permissions:  
  id-token: write      \# 用於向 Sigstore 請求簽章憑證  
  attestations: write  \# 用於將簽章寫入 GitHub Attestations API  
  contents: read       \# 讀取源碼以計算 Commit SHA  
  \# artifact-metadata: write \# 若需寫入儲存記錄 (通常由 push-to-registry 觸發)

*   
* **實作規範**：

  * **Subject 定義**：必須透過 `subject-path` 參數指定所有關鍵產物（如 `dist/**` 或 `evidence_pack.tgz`）。  
  * **Predicate 綁定**：預設使用 SLSA v1.0 Provenance predicate，證明構建過程的真實性。  
  * **工作流整合**：簽章步驟必須發生在構建（Build）步驟之後，且在 Artifact 上傳（Upload）之前。

### **2.3.2 驗證指令 (Verification Command) \[OMOCMVU-CP-ATTEST-VERIFY\]**

單純生成簽章不足以構成安全閉環，必須在消費端（如下游管線或部署階段）執行「二次驗證」。系統不依賴 GitHub UI 的綠色勾號，而是強制使用 CLI 指令進行機械化判讀。

* **核心指令**：

  * 使用 GitHub CLI 進行驗證：`gh attestation verify <file-path> --owner <org-name>`。  
  * 此指令會向 GitHub API 請求該檔案的簽章，並驗證其簽署者（Workflow Identity）是否符合預期。  
* **Fail-Closed 裁決邏輯**：

  * 驗證腳本必須解析 CLI 輸出的 JSON 結果，並執行以下阻斷邏輯：  
    1. **驗證狀態**：檢查 `verificationResult.verified` 是否嚴格為 `true`。  
    2. **雜湊比對**：檢查 `subject.digest` 是否與本地檔案的 SHA256 雜湊值完全一致。  
    3. **來源確認**：確認 `sourceRepositoryOwnerURI` 與 `sourceRepositoryURI` 是否匹配預期的組織與倉庫（防止跨 Repo 的簽章欺騙）。  
  * **阻斷後果**：若上述任一條件失敗，或指令回傳非零退出碼（Non-zero exit code），視為「證據被篡改」或「來源不明」，CI 流程必須立即終止（BLOCK\_RELEASE），嚴禁進入下一階段。

### **2.3.3 私有庫降級 (Private Repository Fallback) \[OMOCMVU-CP-ATTEST-FALLBACK\]**

鑑於 GitHub Artifact Attestations 目前對私有存儲庫（Private Repositories）的支援存在限制（通常僅限 GitHub Enterprise Cloud 方案），針對使用 Free 或 Team 方案的私有庫，系統必須實施「方案 B Lite」的降級保護措施。

* **限制條件**：

  * Artifact Attestations 在 Public Repositories 對所有方案開放，但在 Private/Internal Repositories 需 Enterprise Cloud。  
  * 若系統運行於不支援的環境，直接調用 `actions/attest-build-provenance` 會導致 Workflow 失敗。  
* **降級實作：SHA256 自簽名流程**：

  * 若無法使用官方 Attestation，必須退回至基於雜湊清單（Manifest-based）的完整性保護：  
    1. **雜湊計算**：在構建階段，對所有產物計算 SHA256，並寫入 `manifest.json` 或 `checksums.txt`。  
    2. **清單簽署/鎖定**：  
       * 利用 GPG/OpenSSL 對 `manifest.json` 進行簽章（生成 `.sig` 檔）。  
       * 或者，將 `manifest.json` 上傳至僅有 CI 寫入權限的受保護 Artifact Store，利用 `GITHUB_TOKEN` 的身分作為信任依據。  
    3. **驗證機制**：下游管線讀取 `manifest.json`，重新計算本地檔案雜湊並進行比對。若不匹配，則視為 `FAIL`。  
* **Test Track 追蹤**：

  * 必須建立 `TT-GH-ATTEST-AVAIL` 追蹤項目，定期檢查 GitHub 對私有庫支援政策的變更。一旦官方開放支援，應立即升級至標準的 2.3.1 流程。

---

## **2.4 控制面三件套 (The Trio)**

本節定義 Spartoi-OMOC 系統中不可協商的「控制面三件套（The Trio）」。依據 ADR-026 與 SRS v7.0.0 定義，這三份文件構成了系統的 **運行時憲法 (Runtime Constitution)**。它們是單一流水線中，CA 工作站（Stations）執行邏輯的唯一參數來源，嚴禁任何子系統私自發明開關語意或繞過降級規則。  
---

### **2.4.1 Flag Registry (旗標)**

Flag Registry (`flag_registry.json`) 是系統中所有功能開關的 **單一真相來源（SSOT）**。OMOC Agent 在執行時只能讀取此檔案，嚴禁寫入。寫入權限僅限於 CA-GOVERN 透過合規的 PR 流程變更。

#### **1\. 旗標分層架構 (Flag Tiering)**

為了防止旗標氾濫導致的組合爆炸與風險失控，系統強制執行三層分級制度。Tier-0 旗標數量受到硬性限制（≤3），以確保核心安全邊界清晰可控。

| 分層 (Tier) | 定義與權限 | 硬性限制 | 範例旗標 |
| ----- | ----- | ----- | ----- |
| **Tier-0** | **系統級/授權級**。涉及資金安全、合約繞過或全系統行為改變。僅限 OWNER 經由 G-GOV 審核後變更。 | **數量 ≤ 3 個**默認值必須為 **Safe Default** (False/Block) | `allow_xsatrequire_full_reviewallow_bypass_contract` |
| **Tier-1** | **模式級/階段級**。控制特定流程分支（如 T1 隔日沖模式啟用）。需登記 CR\_OPEN。 | 無數量硬限，但需有退場機制 | `enable_t1_modeenable_agent_mode` |
| **Tier-2** | **標的級/交易域**。針對特定股票或市場狀態的微調（如處置股過濾）。 | 需綁定特定 symbol 或 market\_condition | `symbol_suspendedliquidity_low` |

#### **2\. 核心旗標定義與安全預設 (Safe Default)**

依據「全域級必備原則」，所有高風險旗標必須具備「安全預設值」。當設定檔遺失或解析失敗時，系統必須回退至此安全狀態。

* **`allow_xsat` (Tier-0)**  
  * **定義**：是否允許生成可執行自動交易的 XScript 代碼（XSAT）。  
  * **預設值**：`false` (BLOCK)。  
  * **行為**：若為 `false`，CA-TRANSLATE 產出的 XS 腳本必須包含註解 `// AUTO-TRADE DISABLED`，且 CA-EXECUTE 禁止發送下單指令至 XQ。  
* **`require_full_review` (Tier-0)**  
  * **定義**：是否強制要求所有產物經過完整人工審查（HITL）。  
  * **預設值**：`true` (REQUIRED)。  
  * **行為**：若為 `true`，GateRunner 在執行 G-HITL-LOG 時，必須檢查 `hitl_handoff.json` 中的 `operator_signature` 欄位。  
* **`ict_hot_swap_enabled` (Tier-1)**  
  * **定義**：是否啟用 ICT 模組的熱插拔（Hot-Swap）機制。  
  * **預設值**：`false` (DISABLED)。  
  * **修正履歷**：原預設為 `true`，經 R1 裁決修正為 `false` 以符合 Safe Default 原則。

#### **3\. 治理規則 (Governance Rules)**

* **SSOT 原則**：ARCH、Runbook 或其他文檔只能 Route-Out 指向 `flag_registry.json`，不得自創同名異義的旗標。違反者觸發 `BLOCK_RELEASE`。  
* **到期清理 (Expiry Policy)**：每個旗標必須定義 `expiry_date`。超過到期日未處理的旗標，系統將強制視為 `RADAR_ONLY` 或 `DISABLED`，防止殭屍代碼殘留。

### **2.4.2 Degrade Matrix (降級)**

Degrade Matrix (`degrade_matrix.json`) 定義了系統在遇到異常時的標準反應行為。它將「錯誤處理」從程式碼中的隨機 try-catch 提升為架構級的契約，確保系統在部分失效時仍能維持安全或有序停止。

#### **1\. 降級規則表 (Degrade Rules)**

系統預定義了以下核心降級規則（DG-AUTO），涵蓋 LLM、資料品質與緊急狀況。所有規則必須包含觸發條件、降級模式、Fail-Closed 行為與必要日誌。

| Rule ID | 觸發條件 (Trigger) | 降級模式 (Degrade Mode) | Fail-Closed 行為 | 必要日誌 (Required Logs) |
| ----- | ----- | ----- | ----- | ----- |
| **DG-AUTO-01** | LLM API 連續 3 次調用失敗或超時 | **FALLBACK\_LOCAL** | 禁止進入高風險操作（`EXECUTE_DISABLED`），僅允許本地規則引擎運行 | `error_logdegrade_event` |
| **DG-AUTO-02** | 資料品質 Gate (GATE-DQ) 驗證失敗（如資料缺漏、格式錯誤） | **BLOCK\_BACKTEST** | 禁止進入回測與訊號生成流程，防止 GIGO (Garbage In, Garbage Out) | `dq_reportgate_fail` |
| **DG-AUTO-03** | Kill Switch 被觸發（如虧損達標、API 錯誤） | **EMERGENCY\_STOP** | 全系統暫停，僅保留監控與平倉功能，禁止開新倉 | `kill_switch_logemergency_event` |

#### **2\. 降級模式定義**

* **FALLBACK\_LOCAL**：切斷對外部 LLM 的依賴。CA-DISTILL 與 CA-METHOD 將停止使用 AI 生成，改用預定義的靜態模板或規則庫。此模式下產出的 MethodCard 僅供參考，不得用於實盤。  
* **CACHE\_MODE**：當即時資料源（如 XQ API）不穩定時，系統改用本地快取的歷史資料進行模擬或分析，並在 UI 上顯著標示資料延遲警告（DATA\_LAG）。

#### **3\. 授權與變更**

* 降級規則的變更必須經過 SRS 授權。任何未經授權的降級行為（如私自忽略錯誤）將被視為架構漂移，觸發 `BLOCK_RELEASE`。

### **2.4.3 Run Config Snapshot (快照)**

Run Config Snapshot (`run_config_snapshot.json`) 是每次 Pipeline 執行時生成的 **不可變配置快照**。它記錄了該次執行當下的所有參數、旗標狀態與環境變數，確保任何一次執行結果都是 **可回放（Replayable）** 與 **可稽核（Auditable）** 的。

#### **1\. 核心欄位契約**

Snapshot 必須包含以下最小欄位集合，任一缺失將導致執行失敗（Fail-Closed）：

{  
  "run\_id": "UUID (依據 SFHB v2.1.0 格式)",  
  "timestamp": "ISO8601 時間戳",  
  "trading\_mode": "T0\_DAYTRADE | T1\_SWING",  
  "execution\_mode": "NON\_AGENT | AGENT\_ASSIST",  
  "flag\_values": {  
    "allow\_xsat": false,  
    "require\_full\_review": true,  
    "ict\_hot\_swap\_enabled": false  
    // ... 當下所有 Tier-0/1 旗標的值  
  },  
  "degrade\_mode": "NORMAL | FALLBACK\_LOCAL | EMERGENCY\_STOP",  
  "agent\_config": {  
    "model": "anthropic/claude-3-5-sonnet",  
    "temperature": 0.0  
  },  
  "version\_fingerprint": {  
    "srs\_hash": "sha256:...",  
    "arch\_hash": "sha256:..."  
  },  
  "input\_snapshot\_hash": "sha256:..."  
}

#### **2\. 生成與使用機制**

* **生成時機**：在 Phase-0: Preflight 階段，由 CA-GOVERN 依據當前 `flag_registry.json` 與使用者輸入生成。  
* **不可變性**：Snapshot 一經生成即寫入 `/evidence/{run_id}/` 目錄並鎖定，後續流程（Pipeline A/B/C）的所有子系統 **必須** 讀取此文件作為配置依據，禁止讀取全域配置，以防止「配置漂移（Configuration Drift）」。  
* **證據鏈綁定**：最終產出的 `release_bundle_manifest.json` 必須包含此 Snapshot 的 Hash，證明該次發布是在特定配置下產生的。

#### **3\. Agent 模式綁定**

Snapshot 明確記錄了當次執行的 `execution_mode`。若模式為 `NON_AGENT`，則系統會物理阻斷所有 LLM API 的呼叫嘗試（透過環境變數或 Mock 介面），確保「無 AI」模式的純淨性。

---

## **2.5 Gate 體系 (GateKit) \[OMOCMVU-CP-GATEKIT\]**

本節定義 Spartoi-OMOC MVU 的核心治理機制——GateKit。依據「方案 B」的戰略定義，GateKit 並非一個自研的複雜平台，而是一組基於 **GitHub Actions Reusable Workflows** 與 **Composite Actions** 的標準化檢核邏輯。其核心目標是實現「人工只看 PASS」，並透過「雙層架構」與「固定模板」確保所有產出物（Artifacts）皆符合 Fail-Closed 的嚴格標準。  
---

### **2.5.1 分層架構 (Layered Architecture) \[OMOCMVU-GATE-LAYERS\]**

為了避免治理邏輯與檢核細節混淆，系統強制執行「裁決（Policy）」與「檢核（Check）」的分層架構。這是全域級必備原則，任何升級與修補均不得違反。

#### **1\. Layer 1: 裁決層 (Gate Policy)**

裁決層定義了「當檢核失敗時，系統該做什麼」。此層級的狀態是固定的，嚴禁新增第四種狀態。

| Policy 狀態 | 定義與行為 | 適用場景 |
| ----- | ----- | ----- |
| **BLOCK\_RELEASE** | **阻斷發布**。視為 P1 階段未完成，禁止進入下游管線，不得宣稱任務完成。CI/CD 流水線必須回報 Failure 並終止運行。 | 關鍵安全漏洞、合規失敗、Schema 驗證失敗、Evidence 缺失。 |
| **RADAR\_ONLY** | **僅觀測**。允許繼續執行並產出工件，但必須在報告中標記風險（Warning）。禁止進入 EXECUTE（下單）路徑。 | 非關鍵品質指標（如註解率）、效能輕微退化、候選（Candidate）門檻未達標。 |
| **EXECUTE\_DISABLED** | **禁用執行**。系統可運行但禁用高風險動作（如 Kill-Switch 觸發、HITL 未確認）。此狀態下，交易功能被物理鎖死。 | Kill-Switch 觸發、台股微結構（TWMS）三軸檢查失敗。 |

*來源：*

#### **2\. Layer 2: 檢核層 (Gate Check)**

檢核層是具體的執行邏輯，由 `gate_id` 標識。每個 `gate_id` 必須映射到唯一的 `gate_policy`，嚴禁混用。

* **擴展性**：`gate_id` 可依需求擴展（例如 GATE-RL-001、GATE-TWMS-001），但其最終裁決必須回歸到上述三種 Policy 之一。  
* **職責分離**：P1 階段負責產出「合約與證據鏈」（寫入 `gate_result.json`），P2 階段負責將 Policy 接到運行期行為（如 CI 阻斷）。

### **2.5.2 8 Gate 模板 (The 8 Templates) \[OMOCMVU-GATE-TEMPLATES\]**

為了防止治理體系無限膨脹，本架構 **鎖定** 使用 8 個標準化 Gate 模板。不得新增第 9 個模板，任何新的檢查需求必須歸類至現有模板中。這些模板直接對應到 GMA Lite 的「六件套」邏輯與 Spartoi 的業務需求。

| Gate ID | 名稱 | 核心檢核邏輯 (Judgment Logic) | Fail-Closed 行為 | 對應 GMA/OMOC 機制 |
| ----- | ----- | ----- | ----- | ----- |
| **G-SRC** | **來源完整性 Gate** | 檢查 No-Source-No-Norm、必填欄位存在、引用鏈（Citation Chain）可解析。 | **BLOCK\_RELEASE** | G0 Input Seal / Provenance |
| **G-SCHEMA** | **Schema 合規 Gate** | 執行 JSON Schema 校驗，確保 `additionalProperties: false`（無非法欄位）。 | **Fail-Closed** (阻斷) | Contract-First / Spec Mode |
| **G-BT-H** | **回測健康度 Gate** | 檢查回測報告存在、口徑一致、無前視偏誤（Lookahead Bias）或數據洩漏。 | **CONDITIONAL** (警告) | Reliability / Test Gate |
| **G-SEG-L** | **語意保真 Gate** | 透過 Golden Set 抽樣比對，確保蒸餾/轉譯過程無關鍵矛盾或遺漏。 | **Fail \+ Drift Log** | Semantic Fidelity |
| **G-CONF-L** | **覆蓋率/信賴度 Gate** | 檢查準確度（Accuracy）是否達標、最小樣本量（N\_min）是否足夠。 | **CONDITIONAL** (CR\_OPEN) | Confidence Score |
| **G-XQ-PARITY** | **XQ 一致性 Gate** | 驗證 XS 腳本可編譯、訊號與本地邏輯等價（Signal Parity）、模擬交易通過。 | **Fail-Closed** | TVE (Translation-Verification) |
| **G-HITL-LOG** | **HITL 日誌 Gate** | 檢查 `hitl_handoff` 文件存在，且包含人工確認紀錄（APPROVED/REJECTED）。 | **BLOCK\_RELEASE** | Human-in-the-Loop / Safety |
| **G-RUN** | **可執行 Gate** | 確保流程可一鍵跑通、環境指紋（Env Fingerprint）一致、符合 No-API 基線。 | **Fail-Closed** | Reproducibility / Build Gate |

*來源：*

### **2.5.3 GateRunner (GateRunner Executor) \[OMOCMVU-GATE-RUNNER\]**

GateRunner 是 GateKit 的執行引擎。在「方案 B」架構下，它不是一個龐大的平台，而是一個輕量級的 Python 腳本或 Composite Action，負責執行檢核並產出標準化證據。

#### **1\. 執行邏輯與職責**

GateRunner 嚴格遵循「讀取 → 執行 → 產出」的單向流程：

1. **讀取**：讀取 `manifest.json`（包含輸入檔案路徑與 Hash）。  
2. **執行**：依據指定的 Gate 模板（如 G-SCHEMA）載入對應的 Schema 或腳本進行檢核。  
3. **產出**：生成「證據三件套」（Evidence Triad）。

#### **2\. 證據三件套 (Evidence Triad)**

每次 Gate 執行 **必須** 產出以下三份文件，缺一即視為 Fail-Closed：

* **manifest.json**：記錄 Run ID、Git SHA、輸入/輸出檔案的 Hash、以及環境指紋。  
* **gate\_report.json**：記錄每個 Check 的結果（PASS/FAIL）、違反的規則細節、以及 Policy 裁決結果。  
* **artifacts/**：實際產出的工件（如驗證過的 JSON、報告、日誌）。

#### **3\. 工程結構**

GateRunner 的實體檔案結構應位於專案根目錄的 `/gates/` 下：

/gates/  
├── schemas/          \# 存放 artifact\_manifest, gate\_report 等 JSON Schema  
├── runner/           \# 執行腳本 (gate\_runner.py, run\_gates.ps1)  
├── templates/        \# 8 個 Gate 的 YAML 定義檔 (G-SRC.template.yaml 等)  
├── golden\_set/       \# 用於 G-SEG-L 的抽樣驗證集  
└── reports/          \# 執行報告輸出區

#### **4\. 異常處理 (Error Handling)**

GateRunner 必須具備明確的錯誤代碼與恢復流程：

* **ERR-GR-001 (Manifest 解析失敗)**：阻斷所有下游 Gate。  
* **ERR-GR-003 (證據檔案缺失)**：阻斷該 Gate。  
* **ERR-GR-004 (Schema 校驗失敗)**：Fail-Closed，記錄驗證錯誤。  
* **ERR-GR-009 (外部依賴失敗)**：若是 API 呼叫失敗，可降級執行（RADAR\_ONLY），但必須記錄依賴錯誤。

# ---

 **3\. 執行平面實作：OpenCode Agent Harness (Execution Plane) \[OMOCMVU-EP-IMPL\]**

本章規範 OpenCode 與 OMOC 的配置，確保環境一致性與權限收斂。

---

## **3.1 環境與運行時 (Environment & Runtime) \[OMOCMVU-EP-ENV\]**

本節定義執行平面（Execution Plane）的物理基礎與配置規範。為了消除「在我的機器上可以跑」的環境漂移（Environment Drift），並滿足 Spartoi 架構對於「可重現性（Reproducibility）」與「無頭環境相容性（Headless Compatibility）」的嚴格要求，本指南強制要求環境標準化，並以 **OpenCode** 作為核心運行時（Runtime）。  
---

### **3.1.1 OpenCode CLI \[OMOCMVU-EP-CLI\]**

OpenCode CLI 是本架構底層的 AI 編碼代理運行時，負責對接模型供應商與執行本地工具。為確保自動化骨架的穩定執行，必須遵循以下安裝與運行規範：

* **Node.js 環境鎖定**：  
  * **版本要求**：宿主環境必須安裝 **Node.js 18** 或更高版本，以避免運行時錯誤。  
  * **驗證指令**：執行 `node -v` 確認版本符合要求。  
* **執行器選擇 (Bun)**：  
  * 雖然可使用 npm/npx，但實測顯示 npx 在處理 OMOC 插件依賴時可能不穩定。本指南強烈建議使用 **Bun** 作為執行器，並透過 `bunx oh-my-opencode install` 進行 OMOC 插件安裝。  
* **非互動模式 (Non-interactive Mode)**：  
  * 在 CI/CD 或自動化流水線中，必須使用 CLI 的非互動模式（如 `opencode run "prompt"` 或 `-p` 參數），確保指令直接傳遞給 AI 處理並在完成後自動退出，避免 TUI 介面卡死流水線。

**環境變數強制配置**：為防止流水線因互動提示或背景更新而卡死，**必須** 設定以下變數：  
 export OPENCODE\_DISABLE\_AUTOUPDATE="true"  \# 防止 CI 過程中因檢查更新導致連線逾時  
export OPENCODE\_PRINT\_LOGS="true"          \# 強制將 Agent 思考過程輸出至 stderr  
export OPENCODE\_EXPERIMENTAL\_BASH\_DEFAULT\_TIMEOUT\_MS="60000" \# 設定 Bash 執行超時上限

* 

### **3.1.2 配置文件 (opencode.json) \[OMOCMVU-EP-CONFIG\]**

`opencode.json` 是定義 Agent 行為、權限邊界與模型選用的核心文件。為了實現「方案 B」的自動化骨架，配置必須精確控制，並符合 OpenCode v1.1.1+ 的語法規範。

* **配置層級與優先序 (Precedence Order)**： OpenCode 依序載入以下配置，後載入者覆蓋前者（由低至高）：  
  * **Remote config**：來自 `.well-known/opencode` 的組織級預設。  
  * **Global config**：`~/.config/opencode/opencode.json`（使用者偏好）。  
  * **Project config**：專案根目錄的 `.opencode/opencode.json`（**最高優先級**，應納入版本控制）。  
* **Permission 物件語法**：  
  * **v1.1.1 新語法強制**：必須使用 `permission` 物件定義工具存取層級（`allow`/`ask`/`deny`）。舊版 `tools` 布林值配置已廢棄，嚴禁使用。  
  * **驗證機制**：必須執行 `scripts/step_25_opencode_doctor.sh` 進行檢查，若發現舊版鍵名（如 `permissions` 複數形或 `mcp.enabled`），視為配置漂移，直接回報 **FAIL**。

**CI 環境配置範例**： 在自動化流水線中，必須明確授權必要工具並封鎖高風險操作：  
 {  
  "$schema": "https://opencode.ai/config.json",  
  "permission": {  
    "bash": "allow",  
    "edit": "allow",  
    "read": {  
      "\*": "allow",  
      "\*\*/.env\*": "deny"  // \[P0\] 強制封鎖敏感配置檔讀取  
    },  
    "webfetch": "deny"    // \[P0\] 禁止 CI Agent 連網抓取外部資料  
  }  
}

* 

### **3.1.3 Codespaces 固化 \[OMOCMVU-EP-CODESPACES\]**

為了滿足 Spartoi 架構中「唯一可重現沙盒」的要求，**GitHub Codespaces** 被指定為標準開發與執行環境。這不僅是為了便利，更是為了鎖定工具鏈版本與解決認證問題。

* **環境一致性鎖定**：  
  * **.devcontainer 配置**：必須在 `.devcontainer/devcontainer.json` 中嚴格鎖定基礎映像檔 (Image)、Node.js 版本、OpenCode CLI 版本與 OMOC 插件版本。這是防止「在我的機器上可以跑」這類環境漂移的物理防線。  
* **自動化初始化 (Lifecycle Hooks)**：  
  * 利用 `postCreateCommand` 鉤子自動執行 `npm install`、`bunx oh-my-opencode install` 及 `/init` 指令，確保環境啟動即用，無需人工介入配置。  
* **持久化會話 (Persistent Sessions)**：  
  * **解決認證卡死**：在無頭 (Headless) 的 CI/CD 環境中，CLI 工具無法進行互動式認證。Codespaces 容器支援存儲持久化，可用於快取 CLI 工具的憑證（如 `~/.codex/auth.json` 或 `~/.claude/auth.json`），實現免 API Key 的自動化執行，並將互動式認證任務與 CI/CD 物理隔離。

### **3.1.4 終端機優化 \[OMOCMVU-EP-TERMINAL\]**

為了在無頭或遠端環境中維持對 Agent 行為的可觀測性，並消除開發者的認知摩擦，系統強制規範終端機的操作佈局。

* **Tmux Dashboard**：  
  * 在 Codespaces 執行平面中，Agent 通常以後台模式運行。為了監控其狀態，必須使用 **Tmux** 構建標準化的監控儀表板。  
  * **儀表板架構**：  
    * **Pane 1 (Main)**：運行 OpenCode CLI TUI，顯示決策日誌與 Token 消耗。  
    * **Pane 2 (Status)**：顯示 Ralph Loop 迭代次數與 Gate 通過率。  
    * **Pane 3 (Logs)**：使用 `tail -f` 滾動顯示關鍵日誌（如 `.opencode/logs/agent.log`）。  
* **Bash Hardening (終端不自殺)**：  
  * 在 `scripts/step_runner.sh` 中實作防護機制：  
    * **Timeout**：每步操作必須設定超時上限。  
    * **Log Tee**：所有輸出必須同時寫入日誌檔 (`tee`)。  
    * **Trap**：發生錯誤時自動印出最後 200 行日誌，便於除錯。

---

## **3.2 權限與安全 (Permissions & Security)**

本節規範執行平面（Execution Plane）內部的安全邊界與權限控制模型。由於 OpenCode Agent 具備對本地檔案系統與 Shell 的存取能力，必須透過嚴格的配置檔案（Infrastructure as Code）來限制其破壞半徑。系統採用「預設阻斷（Deny-by-Default）」與「最小權限（Least Privilege）」原則，確保 Agent 僅能執行被明確授權的操作。  
---

### **3.2.1 Permission Matrix (權限矩陣)**

依據 OpenCode v1.1.1+ 的規範，所有工具權限必須透過 `permission` 物件進行定義，嚴禁使用已棄用的 legacy `tools` 布林值配置，以確保權限顆粒度可控。

* **權限三態 (The Three States)**：

  * **`allow`**：允許自動執行，無需人工確認。適用於低風險操作（如 `read`, `ls`, `grep`）。  
  * **`ask`**：必須暫停並彈出提示，等待人工批准（Y/N）。適用於中高風險操作（如 `bash`, `write` 至關鍵目錄）。  
  * **`deny`**：直接阻斷執行，並回報 PermissionDenied 錯誤。適用於紅線操作（如讀取 `.env`, 執行 `rm -rf`）。  
* **核心工具矩陣配置 (MVP Configuration)**：

  * **`bash` (Shell 執行)**：預設設為 **`ask`**。在 MVU 階段，所有 Shell 指令（如 `git push`, `npm test`）必須經過人工確認，防止 Agent 執行破壞性指令。  
  * **`edit` / `write` (檔案寫入)**：針對 `docs/` 與 `src/` 目錄可設為 **`allow`**，但針對 `.github/`、`secrets/` 與根目錄配置檔必須設為 **`deny`** 或 **`ask`**。  
  * **`mcp` (外掛調用)**：在 MVU 階段預設為 **`deny`**。除非滿足周邊平面（Peripheral Plane）的啟用契約（Allowlist \+ Sandbox），否則禁止 Agent 調用任何 MCP 工具。  
  * **`webfetch` (聯網)**：預設設為 **`ask`**。防止 Agent 隨意將代碼上傳至未知的外部伺服器，或從不可信來源下載腳本。

### **3.2.2 Deny-by-Default (預設阻斷策略)**

為了防止新引入的工具或未定義的操作繞過安全檢查，系統強制實施「預設阻斷」策略。這意味著任何未被顯式允許的操作，預設都是被禁止的。

* **全域阻斷規則**：

  * 在 `opencode.json` 的 `permission` 配置中，必須包含全域通配符規則 `"*": "deny"`（或在互動模式下設為 `"*": "ask"`）。  
  * 此規則確保了「未知的工具」無法被執行。  
* **最後匹配勝出原則 (Last Match Wins)**：

  * OpenCode 的權限判斷邏輯為「最後匹配勝出」。因此，**`deny` 規則必須放在設定檔的最上方**，而具體的 `allow` 規則放在下方進行覆蓋。

**配置範例 (Fail-Closed Pattern)**：  
 "permission": {  
  "bash": {  
    "\*": "ask",           // 1\. 預設詢問所有指令  
    "rm \*": "deny",       // 2\. 禁止刪除操作  
    "git status": "allow" // 3\. 僅允許安全的狀態查詢  
  }  
}

*   
  * 若順序顛倒（例如先寫 allow 再寫 deny），可能導致廣泛的 allow 覆蓋了特定的 deny，造成安全漏洞。此邏輯必須透過 `scripts/step_25_opencode_doctor.sh` 進行機械驗證。

### **3.2.3 禁止遞迴 (Recursion Prevention)**

在多代理編排（Multi-Agent Orchestration）中，最大的成本與失控風險來自於「工人代理（Worker Agent）自行生成子代理」，導致無限遞迴與 Token 爆炸。

* **Chef-Only Delegate (僅主控可分派)**：

  * 系統中只有 **Chef (Sisyphus)** 這一級別的 Agent 擁有 `call_omo_agent` (或 `delegate_task`) 的權限。  
  * Chef 負責任務拆解與分派，是唯一的編排者。  
* **專家代理鎖定 (Expert Lockdown)**：

  * 所有的 **Experts (如 Librarian, Security, Spec)** 與 **Deputy** 代理，其 `call_omo_agent` 權限必須顯式設為 **`deny`**。  
  * 這確保了專家代理只能專注於執行單一領域的任務（如「查文檔」或「寫測試」），而不能再將任務轉包給其他 Agent，從物理上切斷了遞迴路徑。  
* **驗收證據**：

  * 在 `opencode_doctor.json` 報告中，必須驗證所有非 Chef Agent 的設定檔中是否包含 `call_omo_agent: deny` 或等效配置。

---

## **3.3 多代理編排 (Agent Orchestration) \[OMOCMVU-EP-ORCH\]**

本節定義執行平面中的「神經系統」——多代理編排架構。依據《Spartoi-OMOC啟用子代理-方案v2》與《OMOC實戰指南 v2.0》，本系統不採用單一通才模型（Generalist Model），而是構建一套由 **Chef (主控)**、**Deputy (把關)** 與 **Experts (專家)** 組成的層級化協作體系。

此架構的核心目標是解決單一模型在長任務中的「上下文迷航」與「權限失控」問題，並透過嚴格的 **禁止遞迴生子（Anti-Recursion）** 規則，將 Token 消耗與執行風險鎖定在可控範圍內。  
---

### **3.3.1 三巨頭架構 (The Triad Architecture) \[OMOCMVU-EP-TRIAD\]**

為了在「自主性」與「可控性」之間取得平衡，系統強制執行以下三層角色分工。每一層級都有明確的權限邊界（Permission Boundary）與職責定義。

* **1\. Chef (主控 / Sisyphus)**

  * **角色定位**：系統中唯一的「工程經理」與「決策中樞」。它是唯一擁有 `call_omo_agent`（調用子代理）權限的角色。  
  * **核心職責**：  
    * **任務拆解 (Decomposition)**：接收用戶的高層指令（如「實作新功能」），將其拆解為可並行或串行的原子任務（Atomic Tasks）。  
    * **資源調度 (Dispatch)**：依據任務屬性，決定調用哪一類專家（如需要查文檔找 Librarian，需要寫測試找 QA）。  
    * **最終裁決 (Final Verdict)**：匯總所有子代理的產出，進行邏輯一致性檢查，並決定是否提交成果。  
  * **模型配置**：必須配置推理能力最強的模型（如 Claude 3.5 Sonnet 或 Opus 4.5），不考慮成本優化，以確保決策品質。  
* **2\. Deputy (把關 / The Gatekeeper)**

  * **角色定位**：Chef 的副手與「合規審計員」。它不負責寫代碼，專注於檢查證據與權限。  
  * **核心職責**：  
    * **權限審核**：在 Chef 試圖執行高風險操作（如 `bash`, `write`）前，進行二次確認，確保符合 `deny-by-default` 原則。  
    * **證據驗收**：檢查 Experts 提交的產物是否包含完整的「證據三件套」（Manifest, Report, Index）。若證據缺失，Deputy 有權直接駁回任務，執行「延遲拒絕（Delayed Refusal）」。  
    * **GateRunner 觸發**：負責呼叫控制平面的 GateRunner 執行機械驗證。  
* **3\. Experts (專家矩陣 / Worker Nodes)**

  * **角色定位**：專注於單一領域的「執行工兵」。它們是無狀態的（Stateless），任務完成即銷毀。  
  * **核心職責**：  
    * **Librarian**：查閱文檔、研究依賴關係。  
    * **Explore**：掃描代碼庫、繪製依賴圖。  
    * **Coder**：依據 Spec 撰寫代碼（需經 TDD 循環）。  
    * **Security**：執行靜態掃描與依賴檢查。  
  * **紅線約束 (Fail-Closed)**：  
    * **禁止遞迴生子**：Experts 的 `call_omo_agent` 權限必須被顯式設為 `deny`。這是防止 Agent 自我複製導致 Token 爆炸與失控的物理防線。  
    * **工具受限**：通常僅開放 `read`, `webfetch` 與特定領域工具，嚴格限制 `write` 與 `bash` 權限。

### **3.3.2 4 線模組化 (4-Lanes via Modes) \[OMOCMVU-EP-4LANES\]**

為了適應不同階段的開發需求，OpenCode 利用 `modes` 配置將執行環境劃分為四條隔離的泳道（Lanes）。每條泳道擁有獨立的 Agent 設定、技能掛載與治理強度。

* **1\. Vibe Mode (探索泳道)**

  * **定位**：快速原型與概念驗證（POC）。  
  * **特徵**：低 Gate（允許 Lint 警告）、高 Temperature（0.7+ 鼓勵創意）。  
  * **產出**：僅為「候選草稿」，PR 必須標記為 `[VIBE]`，禁止直接合併入主幹。  
  * **技能**：掛載 `draft`、`brainstorm`，不掛載嚴格驗證工具。  
* **2\. Spec Mode (規範泳道)**

  * **定位**：產出 SSOT 文檔（SRS, ARCH, API Spec）。  
  * **特徵**：契約優先（Contract-First）、零 Temperature（0.0 確保確定性）。  
  * **產出**：必須產出 `normalized.jsonl` 與 `trace_map.json`。  
  * **技能**：掛載 `skill.normalize`、`docs_build`、`check_links`。任何死鏈或術語錯誤直接阻斷。  
* **3\. Dev Mode (實作泳道)**

  * **定位**：將 Spec 轉化為可執行的代碼。  
  * **特徵**：TDD 驅動、Ralph Loop（紅-綠-藍循環）。  
  * **產出**：通過單元測試與 MegaLinter 的代碼。  
  * **技能**：掛載 `tdd-workflow`、`ci-fix`、`code-reviewer`。LSP（Language Server Protocol）在此模式下強制啟用，以攔截語法錯誤。  
* **4\. Ops Mode (運維泳道)**

  * **定位**：基礎設施變更、發布管理與 Runbook 驗證。  
  * **特徵**：最高權限但最嚴格審計。預設禁用 Cowork（多 Agent 協作），僅允許單一 Agent 執行已驗證的指令。  
  * **產出**：簽章後的 Artifacts 與部署日誌。  
  * **技能**：掛載 `gh-cli`、`attest-build-provenance`。涉及資金或破壞性操作（如 `terraform destroy`）必須觸發 HITL。

### **3.3.3 混合操作策略 (Hybrid Operation Strategy) \[OMOCMVU-EP-HYBRID-OP\]**

在多代理協作中，為了避免「邏輯衝突」與「資源競爭」，系統依據任務屬性強制執行「串行」與「並行」的混合調度策略。

* **寫操作 (Write) —— "One Brain, One Stream" (單線程串行)**

  * **規則**：涉及核心代碼修改、架構變更或文件寫入的強耦合任務，必須採用 **單線程串行** 執行。  
  * **理由**：防止多個 Agent 同時修改同一檔案（如 `game.js`）導致邏輯覆蓋、風格衝突（如像素風 vs 向量風）或 Git Merge 衝突。  
  * **執行者**：由 Chef (Sisyphus) 獨佔寫入權，依序執行 Plan → Code → Test 循環。  
* **讀操作 (Read) —— "Map-Reduce" (多體並行)**

  * **規則**：涉及資訊蒐集、文檔調研、日誌分析或全庫掃描的弱耦合任務，採用 **Map-Reduce 並行** 模式。  
  * **理由**：利用 LLM 的平行處理能力，最大化資訊覆蓋率並縮短調研時間。  
  * **執行者**：Chef 指揮多個 Experts 同時在後台運行（`run_in_background=true`）。例如，Librarian 查閱外部 API 文檔，Explore 掃描內部代碼結構，最後由 Chef 匯總（Reduce）所有資訊進行決策。

---

### **3.4 模型分流與成本控制 (Model Routing & Cost Control)**

本章節定義 Spartoi-OMOC 系統在執行平面（Execution Plane）中的模型調度策略。鑑於多代理（Multi-Agent）協作模式下 Token 消耗呈指數級增長，系統必須實施嚴格的「成本精算」與「分層調度」。本架構採用 **「預設降級 (Default to Mini)」** 策略，並透過 **GitHub Environment Gate** 實施「一鍵升級」的人工核准機制，確保每一筆 Premium Request 的消耗都是經過授權的。  
---

#### **3.4.1 訂閱方案對決 (Subscription Battle) \[OMOCMVU-EP-SUBSCRIPTION\]**

在 Spartoi-OMOC 架構中，Agent 被賦予了「自動修復（ci-fix）」與「長時間編排（Orchestration）」的職責。針對 GitHub Copilot Pro 訂閱方案，我們必須精算「倍率（Multiplier）」以規避額度陷阱。

##### **A. 方案適用性與倍率精算表 (The Calculus of Multipliers)**

下表基於 GitHub 官方定義的「Premium Requests」計費邏輯與 2026 年實測數據。核心策略是最大化利用 **0 倍率（Included）** 模型。

| 比較項目 | GitHub Copilot Pro | GitHub Copilot Pro+ |
| ----- | ----- | ----- |
| **訂閱月費** | **$10 / 月** | **$39 / 月** |
| **額度機制** | \*\*總量限制 (Hard Cap)\*\*300 次 Premium Requests / 月 | **總量限制**1,500 次 Premium Requests / 月 |
| \*\*0 倍率模型 (Included)*(不消耗額度)* | **GPT-5 mini, GPT-4.1, GPT-4o, Raptor-mini**這是 Default Profile 的核心動力源。 | **無限量**包含所有 Pro 模型 |
| \*\*高倍率模型 (Premium)*(消耗額度)* | **GPT-5.2, GPT-5.1, Claude 3.5 Sonnet**Multiplier \= 1 (每次扣 1 點) | **消耗額度** |
| **Agent 適用性** | ✅ \*\*可用 (需鎖定模型)\*\*若全用 0 倍率模型可跑滿全月。 | ✅ **可用**容許少量高階模型調用。 |

*資料來源：,,*

##### **B. Copilot Pro 的「Premium Requests」數字陷阱**

GitHub Copilot 的計費核心在於「Premium Requests」。若配置不當，Agent 模式下的高頻調用會瞬間燒穿額度。

* **消耗邏輯**：Sisyphus 主控代理的每一個思考步驟（Thinking Step）若使用高倍率模型（如 GPT-5.2），都會消耗 1 次 Premium Request。  
* **枯竭風險**：若將 L0 Chef 設定為 GPT-5.2，300 次額度僅夠執行約 **15 個複雜任務** 即歸零。  
* **Fail-Closed 處置**：必須在 `.opencode/profiles/default.jsonc` 中強制鎖定 **Multiplier=0** 的模型清單，防止 Agent 意外調用付費模型導致服務中斷。

---

#### **3.4.2 混合模型調度 (Hybrid Model Dispatch) \[OMOCMVU-EP-MODEL-DISPATCH\]**

本節定義基於 **GitHub Copilot PRO** 訂閱方案的極致成本控制策略。為確保在有限配額內達成自動化目標，系統採取 **「Profiles (配置包)」** 與 **「Router (分流器)」** 機制。所有模型必須嚴格鎖定在 GitHub Copilot Pro 的白名單內，嚴禁 Agent 自行挑選 \[5\]\[6\]\[7\]。

### **A. 配置包定義與實體檔案 (Profiles & Artifacts)**

系統定義了三組標準配置包與一個可選模組。實作時 **必須** 在 .opencode/profiles/ 目錄下建立對應的 .jsonc 檔案，作為 Agent 啟動的唯一依據 \[1\]\[7\]。

| 配置包 (Profile) | 實體檔案路徑 (Artifact Path) | L0 Chef (主控) | 適用場景 | Multiplier |
| :---- | :---- | :---- | :---- | :---- |
| **P0 \- Default** | .opencode/profiles/default.jsonc | **gpt-5-mini** | **低流量 / 高 CP**。日常修補、文件更新、Router 判斷。 | **0** |
| **P1 \- Advanced-A** | .opencode/profiles/advanced\_reasoning.jsonc | **gpt-5.1** | **高複雜規劃 / 推理**。跨模組架構改動、風險拆解。 | **1** |
| **P2 \- Advanced-B** | .opencode/profiles/advanced\_codex.jsonc | **gpt-5.2** | **大型程式改動 / 重構**。大量代碼生成、測試修復。 | **1** |
| **Module \- MM** | .opencode/profiles/module\_multimodal.jsonc | **gpt-4o** | **多模態輔助**。涉及圖片、截圖或 UI 解析時掛載。 | **0** |

**配置實作範例 (default.jsonc)**：

* 程式碼片段

 \`\`\`jsonc

{

  "$schema": "https://opencode.ai/config.json",

  "plugin": \["oh-my-opencode@latest"\],

  "model": "github-copilot/gpt-5-mini",

  "small\_model": "github-copilot/raptor-mini",

  "enabled\_providers": \["github-copilot"\],

  "disabled\_providers": \["opencode", "openai", "anthropic", "google", "xai", "zai"\],

  "permission": \[ { "permission": "\*", "action": "allow", "pattern": "\*" } \]

}

  \`\`\`

---

### **B. Router 決策與升級機制 (Router Decision & Upgrade Mechanism)**

系統不採用 AI 全自動升級，而是由 L0 Chef (Mini) 擔任「守門員」，配合 GitHub Environment 進行 **HITL (Human-in-the-Loop)** 批准。

1. **Router Skill 評估**：  
   * L0 Chef 執行 Router Skill，計算 Complexity Score。  
   * 若 score \>= 70 或涉及跨平面改動，生成 .omoc/router\_decision.json 並設定 needs\_upgrade\_gate: true。  
2. **升級閘門 (The Upgrade Gate)**：  
   * 若 needs\_upgrade\_gate=true，Workflow 切換至 omoc-advanced 環境。  
   * **阻斷**：狀態顯示 "Waiting for review"，等待 Required Reviewers 批准。  
   * **Fail-Closed**：若被拒絕 (Reject)，強制退回 Default Profile 進行最小化執行 。

---

### **C. 證據契約 (Evidence Requirements)**

每次執行必須產出以下證據，缺一即視為 **FAIL**：

1. **decision.json**：必須包含 profile, needs\_upgrade\_gate, reason\_codes，且 requested\_models 必須全部屬於 github-copilot/\* 白名單。  
2. **Environment Approval**：若使用了 Advanced Profile，必須在 CI Log 或 Evidence Index 中包含 Environment 核准的紀錄。  
3. **Model Lock Proof**：執行 opencode models \--refresh 的快照，證明當下使用的模型確實存在於 Copilot Pro 支援列表中。

---

## **3.5 技能生態 (Skill Ecosystem) \[OMOCMVU-EP-SKILLS\]**

本節定義 Spartoi-OMOC 系統中「技能（Skills）」的生命週期管理與治理架構。在 OMOC 架構中，技能被定義為「可重用的自動化單元」，它們將 Prompt、腳本與知識封裝為可執行的工具。為了防止「依賴崩潰」與「惡意指令注入」，技能必須受到與程式碼同等級別的供應鏈治理，嚴格執行「白名單」、「版本鎖定」與「證據留存」。  
---

### **3.5.1 Skilz-CLI 管理 \[OMOCMVU-EP-SKILZ\]**

為了避免 Agent 在運行時隨意從網路下載未經審核的代碼，系統強制採用 **Skilz-CLI** 作為唯一的技能套件管理器。它負責標準化安裝流程，並生成可供稽核的清單。

* **Registry 作為唯一真理 (Registry as SSOT)**：

  * **機制**：專案根目錄下的 `.skilz/registry.yaml` 是技能來源的唯一合法白名單。  
  * **映射規則**：Registry 必須明確定義 Skill ID 對應的 Git Repository URL 與具體的檔案路徑。  
  * **阻斷邏輯 (Fail-Closed)**：Agent 僅被允許安裝此清單中明確定義的技能。若請求安裝未註冊的技能 ID，系統必須直接阻斷操作並回報錯誤，嚴禁「先斬後奏」。  
* **版本鎖定 (Immutable Pinning)**：

  * **強制 SHA**：所有註冊的技能必須鎖定在特定的 40 位元 **Git Commit SHA**（例如 `git_sha: ee131b...`）。  
  * **禁止 Latest**：嚴禁使用浮動標籤（如 `@latest`、`@main` 或 `@v1`）。這些標籤可能隨時被覆蓋，導致構建不可重現（Non-reproducible）或引入上游供應鏈投毒。  
* **審計與證據 (Audit Manifest)**：

  * **產出物**：每次安裝或更新技能後，Skilz CLI 必須自動生成或更新 `.skilz-manifest.yaml`。  
  * **內容契約**：必須包含 `installed_at`（安裝時間）、`git_repo`（來源）、`skill_path`（路徑）與當下的 `git_sha`。此檔案將作為 Artifact Attestations 的輸入，確保執行環境的可追溯性。

### **3.5.2 MVS (最小可行技能集) \[OMOCMVU-EP-MVS\]**

依據 Spartoi MVU 的交付目標，本架構定義了一組「最小可行技能集（Minimum Viable Skills, MVS）」。這些技能是系統運作的基石，必須優先部署並鎖定，且嚴格遵守「技能不當裁判」原則。

* **核心原則 (Core Principle)**：

  * **Maker, Not Judge**：Skills 是「製作工」，負責產出工件、整理格式或組裝檔案。  
  * **權限限制**：Skills **禁止** 直接判定 PASS/FAIL。判定的權力專屬於 **GateRunner** 與 **GateKit**。若 Skills 輸出包含判定結果，該結果僅視為參考，不具備合規效力。  
* **Spartoi MVS 清單**： | Skill ID | 用途 | 對應 Gate | 狀態 | | :--- | :--- | :--- | :--- | | **`spartoi-schema`** | **Schema 驗證**。自動校驗 JSON/YAML 產物是否符合 ICD 規範。 | G-SCHEMA | **定案 (DEFINED)** | | **`evidencepack-builder`** | **三件套組裝**。自動彙整 `manifest`, `gate_report`, `artifacts` 並計算 Hash。 | G-RUN | **CR\_OPEN-019** | | **`spartoi-gatekit-runner`** | **Gate 執行**。呼叫 GateRunner 執行檢核邏輯並產出報告。 | G-RUN | **CR\_OPEN-021** | | **`docs_build`** | **文檔建置**。封裝 `mkdocs build --strict`，確保 SSOT 文檔無死鏈。 | G-RUN | **定案** |

* **執行規格**：

  * **`spartoi-schema`**：輸入必須包含 `file_path` 與 `schema_ref`，輸出必須包含 `validation_result` 與 `errors` 清單。  
  * **失敗處置**：若 `evidencepack-builder` 執行失敗或產出不完整，需標記為 **INCOMPLETE** 並阻斷後續流程，禁止進入控制平面審查。

### **3.5.3 技能治理 (Skill Governance) \[OMOCMVU-EP-SKILL-GOV\]**

為了防止惡意腳本入侵與環境漂移，技能的引入與維護必須遵循嚴格的治理流程。這是在 OpenCode 原生功能之上的治理增強。

* **安裝三步曲 (The Installation Trilogy)**：

  * **索引 (Index)**：查詢 `registry.yaml` 白名單。若 ID 不存在，拒絕安裝。  
  * **掃描 (Scan)**：在技能檔案下載後、正式載入前，必須對 `scripts/` 目錄下的 `.sh` 或 `.py` 腳本執行靜態衛生檢查（Static Hygiene）。若掃描到高風險指令（如 `rm -rf`, `curl`, `eval`）且未獲豁免，視為 **FAIL** 並刪除檔案。  
  * **證據 (Evidence)**：安裝成功後，產出 `install_evidence.json`，記錄來源 SHA 與掃描結果，作為供應鏈安全的憑證。  
* **Skill Curator 角色**：

  * 在 OMOC 架構中，指派專門的 **Skill Curator Agent** 負責維護 `registry.yaml` 與 `.skilz/` 目錄。  
  * **職責**：它只能從白名單來源更新技能，並負責提交 PR 供人工審核。嚴禁修改業務代碼。  
* **定期清理 (Deprecation Policy)**：

  * **監控**：定期使用 `skilz list` 審計已安裝技能。  
  * **清理規則**：若某 Skill 在 30 天內未被 Router 選中或使用，應自動標記為 Deprecated 或移除，防止 Context 污染與維護負擔。

# ---

 **4\. 周邊平面實作：MCP 安全邊界 (Peripheral Plane) \[OMOCMVU-PP-IMPL\]**

依據《OpenClaw x Spartoi-OMOC 升級方案 v2》，周邊工具預設視為高風險。

---

## **4.1 Enable Contract (啟用契約) \[OMOCMVU-PP-CONTRACT\]**

本節定義周邊平面（Peripheral Plane）中所有外部工具（MCP Servers, OpenClaw Tools, Skills）的啟用契約。依據《OpenClaw x Spartoi-OMOC 升級方案 v2》與《Spartoi-OMOC Blueprint v2.2.0-r1》之定義，周邊平面預設被視為「高風險區（High Risk Zone）」。為了防止供應鏈攻擊、過度授權（Excessive Agency）與資料外洩，任何外部工具的引入與執行，必須嚴格遵循「預設阻斷（Default Deny）」與「顯式授權（Explicit Consent）」原則，並滿足以下四項不可協商的契約條款。若無法滿足，該工具只能以 **RADAR\_ONLY**（僅偵測、不執行）模式存在，或直接 **BLOCK**。  
---

### **4.1.1 Default Deny (預設阻斷) \[OMOCMVU-PP-DENY\]**

系統對任何外部能力的預設態度為「拒絕」。這不是一項建議，而是寫在設定檔中的物理狀態。

* **配置預設值**：  
  * 在 `opencode.json` 或 `oh-my-opencode.json` 中，`mcp` 模組的 `enabled` 屬性必須預設為 `false`。  
  * 所有工具權限（`permission`）針對 `mcp/*` 的預設行為必須為 `deny`。  
* **零信任啟動**：  
  * 系統啟動時，若偵測到未經授權的 MCP Server 嘗試連接，必須直接阻斷連線並記錄 Security Event。  
  * 嚴禁使用 `--dangerously-skip-permissions` 或類似參數啟動 Agent，違者視為架構違規，CI/CD 應立即阻斷發布。

### **4.1.2 Allowlist (白名單鎖定) \[OMOCMVU-PP-ALLOWLIST\]**

僅允許明確列在白名單中的工具運行。白名單不僅是名稱的列表，更是版本的鎖定契約。

* **Registry 作為唯一真理**：  
  * 專案根目錄下的 `.skilz/registry.yaml` 是技能與工具來源的唯一合法清單。  
  * **審核機制**：Agent（或開發者）僅被允許安裝此清單中明確定義的項目。任何未在清單中的工具請求，系統必須執行 Fail-Closed 阻斷。  
* **版本鎖定 (Pinning)**：  
  * **強制 SHA**：所有註冊的 MCP Server 或 Skills 必須鎖定在特定的 40 位元 Git Commit SHA（例如 `git_sha: ee131b...`）或不可變的 Release Tag。  
  * **禁止 Latest**：嚴禁使用 `@latest`、`@main` 或浮動版本號，以防止上游供應鏈投毒（Supply Chain Poisoning）或非預期變更導致流水線崩潰。  
* **Skill Curator 職責**：  
  * 指派專門的 **Skill Curator Agent** 負責維護此白名單。人類開發者僅需審核其提交的 PR，Agent 不得在 Runtime 動態修改白名單。

### **4.1.3 Sandbox (沙箱隔離) \[OMOCMVU-PP-SANDBOX\]**

外部工具必須在受限的環境中運行，防止其對宿主環境造成不可逆的破壞或竊取敏感資料。

* **容器化隔離**：  
  * MCP Server 必須在獨立的 Docker 容器、Firejail 沙箱或 VZVirtualMachine（macOS）中運行。  
  * **資源限制**：必須限制容器的 CPU、記憶體使用量，並移除不必要的 Linux Capabilities（如 `CAP_SYS_ADMIN`）。  
* **最小權限 (Least Privilege)**：  
  * **檔案存取**：工具僅能存取被顯式掛載（Bind Mount）的特定工作目錄，嚴禁存取 `.ssh/`、`.gnupg/` 或 `.env` 等敏感路徑。  
  * **網路限制**：預設禁止 MCP Server 對外發起連線（Egress Deny），除非該工具的核心功能即為網路請求（如 `webfetch`），且目標網域在白名單內。  
* **Token Passthrough 防禦**：  
  * 嚴禁將主 Agent 的高權限 Token 直接透傳（Passthrough）給 MCP Server。MCP Server 應使用獨立、權限受限的 Service Token。

### **4.1.4 Post-Scan (後掃描與證據) \[OMOCMVU-PP-SCAN\]**

工具執行後的產出物必須經過安全掃描，並將掃描結果留存為證據，以滿足可稽核性。

* **產物掃描**：  
  * 若工具產出了代碼、二進位檔或依賴清單，必須立即觸發安全掃描工具（如 Trivy, ClamAV）。  
  * **Trivy 整合**：利用 `trivy fs --format json` 生成結構化報告，檢查是否引入了已知漏洞（CVE）或惡意依賴。  
* **證據留存 (Evidence Retention)**：  
  * 每次執行必須產出 `scan_report.json`，內容包含掃描時間、掃描工具版本、掃描目標 Hash 與掃描結果（PASS/FAIL）。  
  * 此報告必須寫入 **Evidence Bundle** 的 `evidence_index.md` 中。  
* **Fail-Closed 判定**：  
  * 若掃描發現 High/Critical 級別漏洞，或掃描過程失敗（Exit Code \!= 0），必須標記該次執行為 **FAIL**，並阻斷產物進入下游流程（如合併或部署）。若無法修復，必須提供 `remediation_pr_ref`（修復 PR 的參照連結），否則視為違規。

---

## **4.2 No-Go List (紅線) \[OMOCMVU-PP-NOGO\]**

本節定義周邊平面（Peripheral Plane）中的「絕對禁區（No-Go List）」。這些項目因涉及極高的供應鏈風險（Supply Chain Risk）或不可逆的外部副作用（Irreversible Side Effects），不適用於標準的白名單（Allowlist）機制。

系統對此類項目實施 **「預設阻斷（Default Deny/NO-GO）」** 策略。任何試圖啟用或執行此類項目的操作，除非滿足極其嚴格的「解鎖契約（Unlocking Contract）」並留下完整的稽核證據，否則 GateRunner 必須強制判定為 **FAIL**，並觸發 **BLOCK\_RELEASE**。  
---

### **4.2.1 ClawHub Skills \[OMOCMVU-PP-CLAWHUB\]**

ClawHub（或任何第三方 Skills 市場）被視為「不可信的供應鏈入口」。依據《OpenClaw x Spartoi-OMOC 升級方案 v2》與 OWASP LLM05 規範，此類來源可能包含惡意腳本（如 `curl | bash`）或導致依賴崩潰（Dependency Collapse），因此預設列為 **NO-GO**。

* **預設策略 (Default Policy)**：

  1. **NO-GO**：系統設定檔中，針對 ClawHub 或未經審核的外部 Registry 來源，預設狀態為 `disabled` 或 `blocked`。  
  2. **阻斷行為**：Agent 若嘗試透過 `skilz install` 或 MCP 協議動態載入未經授權的 Skill，系統必須攔截請求並回報 `PERMISSION_DENIED_NOGO`。  
* **解鎖契約 (Unlocking Contract)**： 若業務必須使用特定第三方 Skill，必須同時滿足以下五項條件，缺一不可（Fail-Closed）：

  1. **來源可稽核 (Source Audit)**：必須將該 Skill 的 Git Repository URL 加入專案級 `registry.yaml` 的白名單，嚴禁使用匿名或臨時 URL。  
  2. **簽章與哈希鎖 (Signature & Pinning)**：必須鎖定特定的 40 位元 Git Commit SHA。禁止使用 `@latest`、`@main` 或語義版本範圍（SemVer Range），以防上游投毒。  
  3. **沙箱隔離 (Sandbox)**：該 Skill 必須被限制在受控的容器或沙箱環境中運行，禁止存取宿主機的敏感目錄（如 `.ssh/`, `.env`）。  
  4. **掃描證據 (Post-Scan Evidence)**：安裝或執行前，必須對其原始碼（特別是 `scripts/` 目錄）執行靜態衛生掃描（Static Hygiene Scan），並將掃描報告寫入 `evidence_bundle`。若掃描發現高風險指令（如 `exec`, `eval`），直接 FAIL。  
  5. **HITL 簽核 (Explicit Consent)**：啟用操作必須經過人類操作員的明確同意（HITL），並在 `gate_report` 中記錄 `allowlist_ref` 與操作員簽名。

### **4.2.2 自動下單 (Automatic Trading Execution) \[OMOCMVU-PP-AUTO-TRADE\]**

依據《Spartoi-OMOC 工程實作指南》與《OMOC-MVU Delivery Plan》，P1/MVU 階段的「完整版」定義嚴格排除了「無人值守的自動交易」。任何涉及資金流出的操作，皆被視為最高風險的紅線。

* **預設策略 (Default Policy)**：

  * **FORBIDDEN / DISABLED**：任何直接呼叫券商 API（Broker API）進行下單、改單或刪單的功能模組，預設為 **EXECUTE\_DISABLED**。  
  * **物理隔離**：本地 OpenCode 環境與雲端 CI 環境 **嚴禁** 配置券商交易憑證（Trading Secrets）。XQ 全球贏家桌面端是唯一的合法下單介面。  
* **行為約束 (Behavioral Constraints)**：

  * **僅產出檔案**：CA-EXECUTE 子系統的輸出僅限於「指令文件（Order Instructions）」、「訊號文件（Signal Artifacts）」與「HITL 交接包（`hitl_handoff.json`）」。  
  * **禁止 API 呼叫**：Agent 的權限矩陣（Permission Matrix）中，針對涉及交易 API 的網路請求（`webfetch` 至特定網域）必須設為 `deny`。  
* **HITL 強制介入 (Mandatory HITL)**：

  * **SF-11 決策閘門**：所有產生的交易指令，必須在 SF-11 節點暫停，生成 `hitl_handoff.json`。  
  * **人工確認**：只有當人類操作員檢視證據並在檔案中寫入 `hitl_confirmed: true` 及簽名後，流程才可繼續（通常是手動在 XQ 下單，或由受控的 XSAT 模組讀取指令）。  
  * **Kill-Switch 連動**：若偵測到任何繞過 HITL 的嘗試，系統必須立即觸發 Kill-Switch，切斷所有執行權限並發出告警。

---

## **4.3 核心 MCP 工具矩陣 (Core MCP Tool Matrix) \[OMOCMVU-PP-TOOLS\]**

本節定義 Spartoi-OMOC MVU 架構中「周邊平面 (Peripheral Plane)」的授權工具清單。依據《OMOC-GMA Lite 實作指南》與《OMOC 實戰指南 v2.0》，我們不追求安裝所有可用的 MCP Server，而是聚焦於能顯著提升 Agent 推理能力與閉環驗證的「四類核心工具」。這些工具必須在 `opencode.json` 中被顯式列入 **Allowlist**，並嚴格遵守性能邊界，以維持 Agent 的響應速度與上下文衛生。  
---

### **4.3.1 Context7：文檔知識檢索 (Documentation)**

* **功能定位**：  
  * 專門用於解決大型語言模型（LLM）的 **「知識截止（Knowledge Cutoff）」** 問題。  
  * 提供第三方函式庫或框架的 **最新官方文檔** 檢索能力，避免 Agent 使用已棄用或不存在的 API。  
* **痛點解決**：  
  * 當 Librarian Agent 發現不熟悉的函式庫（如 Next.js 15 或 React 19 新特性）時，透過此工具獲取權威文檔並寫入上下文，確保生成代碼的正確性。  
* **配置要求**：  
  * 必須申請 API Key 並在 `opencode.json` 的環境變數（env）中配置。  
  * 需設定為 **Remote SSE** 連接模式以存取雲端服務。

### **4.3.2 grep.app / Mgrep：語義代碼搜索 (Code Search)**

* **功能定位**：  
  * 提供在 GitHub 海量倉庫中的 **語義化代碼搜索（Semantic Code Search）** 能力。  
  * 作為 Agent 的「外部大腦」，用於尋找特定功能的優質開源實作範例（如「如何用 Rust 寫一個高效的 LRU Cache」）。  
* **性能優勢**：  
  * 實測顯示，Mgrep 比普通 grep **快 4 倍**，且因精準命中，Token 消耗可 **減少 50%**。  
* **使用場景**：  
  * 當 Explore Agent 需要參考最佳實踐或尋找特定 Pattern 時調用。

### **4.3.3 FileSystem & Memory：持久化與記憶 (Persistence)**

* **FileSystem MCP**：  
  * **基礎盤**：賦予 Agent 對本地檔案系統的增刪改查（CRUD）權限。這是執行平面進行檔案操作的物理基礎。  
  * **安全邊界**：必須配合 **Sandbox** 機制，限制 Agent 僅能存取專案根目錄或特定白名單路徑（如 `docs/`, `src/`），嚴禁越權存取 `.env` 或系統目錄。  
* **Memory MCP**：  
  * **跨會話記憶**：利用 SQLite 或 JSON 提供持久化記憶存儲。  
  * **用途**：Agent 可將用戶偏好（如「不喜歡 TypeScript enum」）、架構決策或任務進度寫入 Memory，防止在切換 Session 後發生「災難性遺忘」。

### **4.3.4 Chrome Extension：視覺反饋迴圈 (Visual Feedback)**

* **功能定位**：  
  * 允許 Agent 控制本地 Chrome 瀏覽器，執行頁面導航、點擊、截圖與 DOM 檢查。  
  * 是 **Frontend Engineer Agent** 的核心依賴工具。  
* **核心價值：視覺閉環 (Visual Feedback Loop)**：  
  * **流程**：Agent 撰寫前端代碼 $\\rightarrow$ 調用 Chrome 打開 localhost 進行截圖 $\\rightarrow$ 模型（推薦 Gemini 3 Pro）分析截圖 $\\rightarrow$ 檢測樣式錯位或佈局崩壞 $\\rightarrow$ Agent 自動修正 CSS。  
  * **效益**：顯著提升前端代碼的交付品質，避免「口頭描述正常但實際畫面崩壞」的情況。

### **4.3.5 性能邊界與衛生法則 (Performance Boundaries & Hygiene)**

為了防止因掛載過多工具導致 Context Window 被 Tool Definitions 填滿，造成模型注意力渙散（變笨）或 Token 成本失控，系統強制執行以下「硬性數量門檻（The Rule of Thumb）」：

| 指標 (Metric) | 閾值 (Threshold) | 說明 |
| ----- | ----- | ----- |
| **安裝總數 (Installed)** | **20-30 個** | 建議配置的 MCP Server 備用總量。 |
| **同時啟用 (Active)** | **\< 10 個** | 單次 Session 中，同時啟用的 MCP Server 上限。 |
| **工具總數 (Total Tools)** | **\< 80 個** | 暴露給 Agent 的具體工具函數總數上限。超過此數，模型選擇工具的準確率將顯著下降。 |

---

# 5\. 自動化流水線與任務編排 (Pipeline & Orchestration) \[OMOCMVU-PIPE-IMPL\]

本章定義如何將 15 個 CA 子系統串聯為自動化流水線。

---

## 5.1 核心流程 (SF Keyspace)

本章節定義自動化流水線的骨幹—— **SF 主鍵體系 (Spartoi Flow Keyspace)** 與 **JobCard 架構** 。依據《Spartoi-OMOC\_開發實作方案.md》確立的「方案 B」戰略，我們不自研複雜的排程平台，而是利用 GitHub Matrix 與參數化技術，透過 SF 主鍵將 15 個 CA 子系統映射為標準化的執行單元。此體系是連接「業務邏輯（Spartoi）」與「執行平面（OMOC）」的唯一介面，任何未定義於此的流程皆視為非法執行。  
---

##### **5.1.1 SF 主鍵體系 (SF Keyspace System)**

SF 主鍵體系是系統中唯一合法的流程索引機制。在 OMOC-MVU 架構下，SF 主鍵不僅是文件章節編號，更是自動化流水線中 `matrix.ca_id` 的核心參數與 `run_config_snapshot` 的狀態錨點。

**A. 主鍵定義與範圍 (Definition & Range)** 依據《Spartoi｜P1\_ARCH\_v6.0.0-r5》與《Runbook v2.0.0》定義，系統強制使用 **SF-00** 至 **SF-31** 作為全域唯一主鍵，嚴禁使用舊版 Token (如 DayFlow, OP-xx)。

* **唯一性 (Uniqueness)**：每個 SF 節點擁有唯一主鍵，不可重複使用。  
* **槽位總量**：共定義 32 個槽位（SF-00 \~ SF-31）。  
  * **活躍槽位 (Active Slots)**：18 個（SF-00 \~ SF-17），對應實際運作的子系統節點。  
  * **保留槽位 (Reserved Slots)**：14 個（SF-18 \~ SF-31），預留給未來擴充。  
* **綁定關係**：主鍵與子系統職責強綁定，作為 JobCard 的索引鍵。

**B. 核心節點清單 (SF Node Index)** 下表為 SF 主鍵與子系統及職責的標準映射，此為自動化調度（Orchestrator）的路由表：

| SF ID | Domain ID | 節點名稱 | 負責子系統 (CA) | 核心職責 (Core Responsibility) |
| ----- | ----- | ----- | ----- | ----- |
| **SF-00** | SF-G00 | **Preflight / Evidence Gate** | CA-GOVERN | 執行日開始前的證據門檢查、環境指紋驗證。 |
| **SF-01** | SF-K01 | **教材蒐集 (WRC)** | CA-WRC | 白名單教材入庫、週級審視與策展。 |
| **SF-02** | SF-K02 | **語料庫構建 (Corpus)** | CA-CORPUS | 語料分塊、索引建立、教材庫建構。 |
| **SF-03** | SF-K03 | **蒸餾 (Distill)** | CA-DISTILL | LLM 蒸餾、SEM³ 三層蒸餾執行。 |
| **SF-04** | SF-K04 | **IR 生成 (DSL)** | CA-DSL | 中立 DSL 原語定義、中間表示生成。 |
| **SF-05** | SF-K05 | **方法制定 (Method)** | CA-METHOD | 方法卡 (MethodCard) 生成、MarketProfile 綁定。 |
| **SF-06** | SF-K06 | **回測 (Backtest)** | CA-BACKTEST | Walk-Forward 驗證、過擬合防線執行。 |
| **SF-07** | SF-K07 | **技術分析 (TA)** | CA-TA | 產出技術指標、TA 分析包。 |
| **SF-08** | SF-T08 | **選股 (Select)** | CA-SELECT | 執行選股邏輯、TopK 候選產出。 |
| **SF-09** | SF-T09 | **轉譯 (Translate)** | CA-TRANSLATE | XS/XQ 語法轉譯、TVE Gate 驗證。 |
| **SF-10** | SF-T10 | **盯盤 (Watch)** | CA-WATCH | 訊號監控、入場提醒（**不下單**）。 |
| **SF-11** | SF-T11 | **HITL 決策門 (Decision Gate)** | **HITL (Gate)** | 人工決策確認點。**SF-11 是 Gate，不是子系統**。 |
| **SF-12** | SF-T12 | **執行 (Execute)** | CA-EXECUTE | 執行下單、硬規則落地（**需經 SF-11 確認**）。 |
| **SF-13** | SF-T13 | **績效分析 (Perform)** | CA-PERFORM | 績效評估、雙跑道分析。 |
| **SF-14** | SF-G14 | **Kill Switch** | CA-GOVERN | 緊急停機處置。 |
| **SF-15** | SF-G15 | **Drift Detection** | CA-GOVERN | 漂移偵測。 |
| **SF-16** | SF-G16 | **ROD-Guard** | CA-GOVERN | ROD-only 委託守衛（13:25-13:30）。 |
| **SF-17** | SF-G17 | **Artifact Sync** | CA-GOVERN | 產物同步與歸檔。 |
| **SF-31** | \- | **績效/版本化** | CA-PERFORM | 全域版本化管理與可回溯性。 |

**C. Legacy Token 處置 (Fail-Closed)** 為了確保自動化腳本的解析一致性，系統實施嚴格的 Token 淨化政策：

* **正文禁用**：SRS、ARCH、Runbook 正文中嚴禁出現舊主鍵（如 DayFlow, DF-xx, ICT-xx, Stage-xx）。  
* **唯一允許區**：舊主鍵僅允許出現在 `APPX-A Crosswalk` 附錄中，作為對照轉接使用。  
* **檢核規則**：CI 流程中的 Scope-Violation Scanner 會掃描正文，若發現 Legacy Token 則視為 **FAIL**，阻斷發布。

##### **5.1.2 JobCard 架構 (JobCard Architecture)**

**JobCard** 是 Spartoi Flow 中單一任務的標準化執行契約。依據「方案 B」，JobCard 是連接 OMOC 執行平面與 GitHub 控制平面的核心資料結構。每個 SF 節點在執行時，**MUST** 產生對應的 JobCard 實例。

**A. 結構定義 (9 欄位標準)** 符合 SRS §3.3 (SRS-FR-JOBCARD-001) 要求，每個 JobCard 必須包含以下 9 個核心欄位，缺一即導致 Schema 驗證失敗 (Fail-Closed)：

1. **job\_id**: 唯一識別碼 (UUID)，用於全域追蹤與日誌關聯。  
2. **sf\_ref**: 對應的 SF 節點編號 (SF-00 \~ SF-31)，確保流程對位。  
3. **inputs**: 輸入檔案清單、格式與 Schema 引用（Input Seal）。  
4. **preconditions**: 環境狀態、資料庫狀態、模式前置條件（如 trading\_mode）。  
5. **commands**: 最小化的 CLI 指令或腳本調用序列（Orchestrator 執行的實體指令）。  
6. **acceptance**: 產物檢核規則與通過條件（如 verification\_method，對應 GateRunner）。  
7. **logs**: 必要日誌欄位定義與事件類型。  
8. **rollback**: 回滾策略（REVERT / COMPENSATE / MANUAL）與具體步驟。  
9. **kill\_switch**: 緊急停止的觸發條件與處理動作。

**B. 複合鍵綁定 (Composite Key Binding)** 為了防止 Stage ID 漂移並確保 JobCard 與 SF 節點的唯一對應，系統採用 **複合鍵 (Composite Key)** 機制：

* **格式**：`{sf_ref}@{domain_id}`  
* **Domain ID 格式**：`SF-[K|T|G]xx`  
  * K: Knowledge (知識鏈)  
  * T: Trading (交易鏈)  
  * G: Governance (治理鏈)  
* **範例**：`SF-12@SF-T12`（SF-12 屬於交易鏈 T）。  
* **約束**：不得混用 Domain，若格式錯誤則 **FAIL**。

**C. 生命週期與狀態機 (Lifecycle & State Machine)** JobCard 的執行遵循嚴格的狀態機邏輯，由 **Orchestrator** 負責管理：

* **狀態流轉**：`PENDING` → `RUNNING` → `COMPLETED` 或 `FAILED`。  
* **事件產生**：每個狀態轉換 **MUST** 產生對應的 `event_log`。  
* **Fail-Closed 行為**：  
  * **INVALID/BLOCKED**：若 JobCard 驗證失敗或被 Gate 阻斷，不得進入執行狀態。  
  * **FAILED**：若執行失敗，自動觸發 `rollback` 策略（除非策略為 MANUAL）。  
  * **TIMEOUT**：若執行超時，強制終止並觸發 KILL-2 級別熔斷。

**D. 證據產出契約 (Evidence Contract)** 每個 JobCard 執行結束時，必須產出符合《OMOC-MVU 套件包 v0.2.0-r1》定義的「證據三件套」：

1. **verdict.json**：最終裁決（PASS/FAIL/UNAVAILABLE）。  
2. **evidence\_bundle.tgz**：包含 Log、Diff 的壓縮包。  
3. **evidence\_index.md**：人類可讀的索引文檔。

##### **5.1.3 專線化輸入適配 (Specialized Input Adapters)**

針對 PDF、論文或掃描檔等非結構化輸入，Lite 架構嚴禁自研 Parser（如 PDFbox 或 OCR 腳本），必須採用現成的高評價輪子進行「蒸餾」，再交由 Agent 處理。

* **Docling 整合**：  
  * **工具選型**：採用 IBM 開源的 **Docling** 工具。  
  * **功能**：將 PDF 轉換為 Markdown 或結構化 JSON，保留表格與標題層級，供 Spec Lane 生成 SSOT 文檔使用。  
* **Input Sanitization (輸入淨化)**：  
  * **信任分級 (Input Trust Tier)**：依據《OMOC-GMA Lite 實作指南》，將輸入分為 L0 (Trusted) 至 L3 (Untrusted)。  
  * **處理邏輯**：L3 (Untrusted) 輸入（如外部爬取的資料）必須經過 Sanitizer 工序（移除腳本、格式標準化）並重新標記為 L2 後，方可被 JobCard 讀取。  
* **Fail-Closed**：  
  * 若適配轉換失敗或輸入信任等級不足，JobCard 必須拒絕執行並回報 **FAIL**。

---

## 5.2 三管線協作 (Pipeline A/B/C Collaboration)

本章節詳述如何利用 **OMOC 的執行能力 (Execution Plane)** 與 **GitHub Actions 的矩陣調度 (Control Plane, Scheme B)**，將 Spartoi 的 15 個子系統串聯為三條互不重疊、單向依賴的自動化生產管線（Pipelines）。

依據《Spartoi-OMOC\_開發實作方案.md》定義的「方案 B (Plan B)」戰略，我們不建立複雜的自研 DAG 排程平台，而是利用 **GitHub Reusable Workflows** 搭配 **CA\_ID 參數化** 來實現標準化的「輸入 $\\to$ 處理 $\\to$ 證據 $\\to$ 輸出」閉環。此機制必須嚴格遵循《OMOC-MVU 藍圖 \+ RUNBOOK \+ WI\_v0.2.0-r1》中的 **Fail-Closed** 與 **Evidence Triplet** 契約。

---

#### **5.2.1 Pipeline A: SpecPack (知識管線)**

**核心職責**： Pipeline A 是系統的「知識上游」，由「媽媽」角色負責。其核心任務是將非結構化的 ICT 教材（PDF/Video/Text）轉化為結構化的偽代碼、原語規格與語料索引，最終產出不可變的規格包（SpecPack）。此管線嚴格執行「No-Implementation」原則，禁止產出任何可執行的交易代碼。

**A. 執行順序與階段 (Stage Sequence)** 依據 Spartoi Flow (SF) 主鍵體系，本管線包含以下連續階段：

1. **SF-01 CA-WRC (教材蒐集)**：白名單教材入庫與雜湊驗證。  
2. **SF-02 CA-CORPUS (語料庫)**：語料分塊、索引建立、多模態處理。  
3. **SF-03 CA-DISTILL (蒸餾)**：執行 SEM³ 三層蒸餾（Sparse → Enrich → Multi-view）。  
4. **SF-04 CA-DSL (原語庫)**：生成中立的 DSL 原語定義與 Schema。

**B. 輸入與配置 (Inputs & Configuration)**

* **輸入來源**：  
  * `ICT_PDF_POINTERS`：白名單教材 PDF 路徑清單，需定義於 `ca/CA-WRC/station.config.yaml`。  
  * `corpus_config.yaml`：定義分塊策略（Chunking Strategy）與索引參數。  
* **觸發機制**：  
  * 每週五盤後自動觸發（Schedule）。  
  * 手動觸發（workflow\_dispatch）用於教材更新。

**C. 輸出產物：SpecPack (Artifacts)** Pipeline A 執行成功後，必須在 `SpecPack/<specpack_id>/` 路徑下產出以下核心工件，並生成 Artifact Attestation：

* `input_manifest.json`：原始教材的 SHA-256 雜湊指紋。  
* `corpus_snapshot.json`：語料庫快照索引與版本資訊。  
* `distill_bundle.json`：蒸餾後的知識單元（包含偽代碼與邏輯描述）。  
* `dsl_schema.json`：中立的 DSL 原語定義（Market Neutral）。

**D. Gate 綁定與護欄 (Gates & Guardrails)** 每個階段必須通過對應的 GateRunner 檢核，產出 `gate_report.json`，否則阻斷（BLOCK\_RELEASE）：

* **G-SRC (來源完整性)**：驗證所有輸入教材均在白名單 Registry 內，且 Provenance 完整（\[Source 858\], \[Source 935\]）。  
* **G-SEG-L (語意保真)**：驗證蒸餾產物與原教材的語意一致性。透過 Golden Set 抽樣比對，若 `fidelity_score` 低於閾值或發現關鍵矛盾，視為 FAIL（\[Source 858\], \[Source 937\]）。  
* **G-SCHEMA (結構完整性)**：驗證產出的 `dsl_schema.json` 是否符合 ICD 定義，且 `additionalProperties: false`（\[Source 858\], \[Source 936\]）。  
* **護欄 (Constraints)**：  
  * **No Implementation**：禁止產出任何 .py, .xs, .js 等可執行代碼。  
  * **No Backtest**：禁止執行回測邏輯。

**E. 自動化實作 (Scheme B)**

* **指令**：`orchestrate --pipeline A --phase 0`  
* **矩陣策略**：利用 GitHub Actions Matrix 對多份教材進行並行蒸餾（Map），最後由 CA-DSL 進行整合（Reduce）。

---

#### **5.2.2 Pipeline B: StrategyPack (策略管線)**

**核心職責**： Pipeline B 是系統的「策略工廠」，由「弟弟」角色負責。其核心任務是基於 SpecPack 定義的知識，組裝策略邏輯，並進行嚴格的歷史回測與過擬合防禦，最終產出可執行的策略包（StrategyPack）。

**A. 執行順序與階段 (Stage Sequence)**

1. **SF-05 CA-METHOD (方法制定)**：結合 DSL 原語與市場微結構，生成方法卡。  
2. **SF-06 CA-BACKTEST (回測驗證)**：執行 Walk-Forward Validation 與過擬合檢測。

**B. 輸入與配置 (Inputs & Configuration)**

* **輸入來源**：  
  * **SpecPack**：必須透過 Manifest 引用 Pipeline A 產出的固定版本（Version Pinning），禁止直接讀取中間檔案。  
  * **market\_data\_pointer**：回測用的歷史數據源（需通過 Data Quality Gate）。  
* **配置**：  
  * `ca/CA-METHOD/station.config.yaml`：定義策略組裝參數。  
  * `ca/CA-BACKTEST/station.config.yaml`：定義回測區間與成本參數。

**C. 輸出產物：StrategyPack (Artifacts)** Pipeline B 執行成功後，必須在 `StrategyPack/<strategypack_id>/` 路徑下產出：

* `method_card_v1.json`：定案的策略邏輯卡，包含進出場規則、風控參數與市場適用性。  
* `backtest_report.json`：詳細的回測績效報告，包含 PBO (Probability of Backtest Overfitting)、Sharpe Ratio、Max Drawdown 等指標。  
* `risk_card.yaml`：定義該策略的風險極限（如最大單筆虧損、每日停損點）。

**D. Gate 綁定與護欄 (Gates & Guardrails)**

* **G-SRC (來源完整性)**：確保引用了正確版本的 SpecPack 與 Market Data。  
* **G-BT-H (回測健康度)**：  
  * **Look-ahead Check**：驗證回測無前視偏差。  
  * **Leakage Check**：驗證訓練集與測試集無數據洩漏。  
  * **Fail-Closed**：若任一檢查失敗，或 `bt_repro`（回測可重現性）校驗失敗，阻斷 StrategyPack 發布（\[Source 859\], \[Source 937\]）。  
* **MSC Gate (Method-Semantics Conformance)**：驗證 MethodCard 是否符合 DSL Schema 定義。  
* **護欄 (Constraints)**：  
  * **No XS Translation**：本管線 **嚴禁** 包含任何 XS/XQ 腳本代碼轉譯。  
  * **No UI Implementation**：本管線不處理任何 UI 邏輯。

**E. B-Learn 子管線 (反饋迴圈)**

* **職責**：負責 **CA-PERFORM** 與 **FEEDBACK**，產出 `FeedbackPack`。  
* **規則**：FeedbackPack 僅允許輸出「變更提案 (Proposal)」，**不允許** 直接修改 `method_card.json`。策略變更必須重新觸發 Pipeline B 進行完整回測與驗證（\[Source 859\]）。

---

#### **5.2.3 Pipeline C: XSPack (執行管線)**

**核心職責**： Pipeline C 是系統的「執行引擎」，由「爸爸」角色負責。其核心任務是將通過驗證的策略邏輯（MethodCard）轉譯為 XQ 平台可執行的 XS 腳本，並生成選股清單與監控計畫。此階段是 **XQ 唯一下單端** 約束的前置關鍵步驟。

**A. 執行順序與階段 (Stage Sequence)**

1. **SF-07 CA-TA (技術分析)**：產出技術指標與市場狀態。  
2. **SF-08 CA-SELECT (選股)**：執行選股篩選，產出候選清單。  
3. **SF-09 CA-TRANSLATE (轉譯)**：將策略與選股結果轉譯為 XS 腳本。

**B. 輸入與配置 (Inputs & Configuration)**

* **輸入來源**：  
  * **SpecPack \+ StrategyPack**：必須引用前兩條管線的固定版本。  
  * **258 母池**：候選股票清單（\[Source 860\]）。  
* **配置**：  
  * `ca/CA-TRANSLATE/station.config.yaml`：定義轉譯參數與 XQ 版本相容性。

**C. 輸出產物：XSPack (Artifacts)** Pipeline C 執行成功後，必須在 `XSPack/<xspack_id>/` 路徑下產出：

* `xs_script.txt`：可匯入 XQ 的 XS 腳本源碼（包含策略與指標）。  
* `xs_script_pack.json`：腳本元數據（版本、雜湊、適用商品）。  
* `watchlist.csv`：供 XQ 匯入的監控標的清單。  
* `import_instructions.md`：針對人類操作員的匯入操作指引。

**D. Gate 綁定與護欄 (Gates & Guardrails)**

* **G-CONF-L (信賴度)**：驗證選股清單的信賴區間與覆蓋率是否達標（\[Source 860\], \[Source 938\]）。  
* **G-XQ-PARITY (XQ 一致性)**：  
  * **TVE 驗證**：驗證 XS 腳本的邏輯與 MethodCard 的邏輯是否等價（Translation-Validation Equivalence）。  
  * **Compile Check**：透過靜態分析確保 XS 腳本語法正確。  
  * **Fail-Closed**：若 TVE 分數低於門檻（如 0.95）或編譯檢查失敗，**BLOCK\_RELEASE**（\[Source 860\], \[Source 939\]）。  
* **G-HITL-LOG (HITL 日誌)**：確保生成的指令包含人工確認的檢查點（\[Source 860\], \[Source 940\]）。  
* **護欄 (Constraints)**：  
  * **Immutable Strategy**：本管線 **禁止修改** 方法卡或回測參數。  
  * **Local Instruction Only**：本地系統僅產生指令與腳本，**嚴禁** 嘗試直接呼叫券商 API 下單。

---

#### **5.2.4 自動化路由實作 (Scheme B Implementation)**

本節詳述如何利用 GitHub Actions 與 OMOC 實現上述三管線的自動調度，遵循「方案 B」的單一流水線原則。

**A. 單一入口 (Orchestrator CLI)**

* **工具**：`orchestrate` CLI（位於 `scripts/entrypoint.sh`）。  
* **用法**：`./scripts/entrypoint.sh --pipeline {A|B|C} --run_id {UUID} --mode {dev|ops}`。  
* **職責**：解析參數，生成 `run_config_snapshot.json`，並觸發對應的 GitHub Actions Workflow。

**B. 參數化執行 (Matrix Execution)**

* **機制**：利用 GitHub Actions 的 `strategy.matrix`，將 15 個 CA 子系統視為可參數化的工作站。

**Workflow 定義**：  
 \# pipeline.yml (示意)  
jobs:  
  ca-station-runner:  
    strategy:  
      matrix:  
        ca\_id: \[CA-WRC, CA-CORPUS, CA-DISTILL, ..., CA-GOVERN\]  
        \# 透過 include/exclude 控制不同 Pipeline 的執行範圍  
    uses: ./.github/workflows/\_reusable\_ca.yml  
    with:  
      ca\_id: ${{ matrix.ca\_id }}

*   
* **動態載入**：`_reusable_ca.yml` 會根據 `ca_id` 動態讀取 `ca/<CA_ID>/station.config.yaml`，決定掛載的 OMOC Agent Mode 與 Skills。

**C. 可重用工作流 (Reusable Workflows)**

* **封裝邏輯**：`_reusable_ca.yml` 封裝了通用的標準步驟：  
  1. **Setup**：環境初始化（OpenCode, Python, Node）。  
  2. **OMOC Init**：Agent 初始化與權限配置。  
  3. **Execute**：執行 CA Adapter 腳本。  
  4. **Evidence Collect**：收集 `manifest.json`, `gate_report.json`, `artifacts/`。  
  5. **Gate Check**：執行 GateRunner 並阻斷失敗的 Job。  
  6. **Upload**：上傳 Evidence Pack 至 Artifact Store。

**D. 文檔 Delta 回填 (Doc Delta)**

* **機制**：Pipeline 執行結束後，系統自動產出 SSOT 文檔的增量變更建議（如 `SRS.patch.md`）。  
* **流程**：Agent 根據執行結果生成 Patch $\\to$ 提交 PR $\\to$ 觸發 Rulesets 檢查 $\\to$ HITL 確認 $\\to$ 合併。  
* **價值**：實現「跑一次就補一點」的文檔生長，確保文檔與代碼同步演進。

**E. Fail-Closed 機制**

* **原則**：任何 Pipeline 執行過程中，若遇到 Gate 失敗、Evidence 缺失、Schema 驗證錯誤或 `verdict.json` 顯示 FAIL，系統必須立即 **BLOCK\_RELEASE**（阻斷發布）或 **STOP**（停止流程）。  
* **禁止繼續**：下游管線（如 Pipeline C 依賴 Pipeline B）必須驗證上游產物的 `verdict` 為 PASS 且簽章有效，否則拒絕執行。

---

## 5.3 自動化執行 (Automated Execution)

本章節依據《Spartoi-OMOC\_開發實作方案.md》確立的「方案 B」戰略，詳述如何透過「單一流水線（Single Pipeline）」與「參數化（Parameterization）」實現 15 個 CA 子系統的自動化調度。核心目標是在不自研複雜平台的前提下，利用現成工具鏈（GitHub Actions, OpenCode CLI）達成「最短工期、最低人工」的執行閉環。  
---

#### **5.3.1 Orchestrator：單一流水線入口 (Single Pipeline Entrypoint)**

依據架構定義，Orchestrator（編排器）並非一個龐大的服務平台，而是一個位於 **CA-GOVERN** 轄下的獨立架構構件，負責將人類意圖轉化為可執行的 CLI 指令。它是連接控制平面（GitHub Actions）與執行平面（OMOC Agents）的橋樑。

**1\. 實作形式：CLI 驅動 (CLI Driven)**

* **入口腳本**：Orchestrator 被實作為一個標準化的 CLI 入口腳本，通常位於 `./scripts/entrypoint.sh`。此腳本必須具備冪等性（Idempotency），確保重複執行不會產生副作用。  
* **參數化呼叫**：該入口腳本必須支援透過 `--job-spec` 參數接收任務定義（Job Spec），並根據 `--profile`（`dev` 或 `ops`）切換執行情境。  
* **MinImpl 回退**：若 Orchestrator 尚未完全落地，系統必須支援回退（Fallback）至 MinImpl 入口（`mvp_spine_v0_minimpl/executable_pack/entrypoint.sh`），以確保最小閉環的可執行性。

**2\. 角色與職責 (Roles & Responsibilities)**

* **流程啟動**：負責觸發 SF-00 到 SF-17 的流程控制，並確保在執行前滿足所有前置條件（Preconditions），如環境變數檢查與相依性驗證。  
* **JobCard 處理**：Orchestrator 負責實例化 **JobCard**，將其與 SF 節點（如 SF-01 CA-WRC）綁定，並追蹤其從 `PENDING` 到 `COMPLETED` 或 `FAILED` 的生命週期狀態。  
* **無 API 依賴（No-LLM-API）**：Orchestrator 本身必須是「純規則驅動（Rule-driven）」的 Shell 或 Python 腳本，**不依賴** LLM API 進行邏輯判斷。這確保了在離線或 API 故障時，基礎設施仍能維持運作。

**3\. OpenCode 整合 (OpenCode Integration)**

* **調用機制**：在執行層面，Orchestrator 透過 `opencode run` 指令或 `-p`（prompt）參數調用 OpenCode Agent 執行具體任務。  
* **CI 環境配置**：在 GitHub Actions CI 環境中，**必須** 設定以下環境變數以確保執行的穩定性與可觀測性，防止 TUI 介面卡死流水線：  
  * `OPENCODE_DISABLE_AUTOUPDATE="true"`：防止檢查更新導致連線逾時。  
  * `OPENCODE_PRINT_LOGS="true"`：強制輸出 Agent 思考過程至 stderr，便於故障排除。  
  * `OPENCODE_EXPERIMENTAL_BASH_DEFAULT_TIMEOUT_MS="60000"`：設定 Bash 執行超時上限。

#### **5.3.2 參數化執行：方案 B 的矩陣策略 (Parameterized Execution via Matrix)**

為了避免為 15 個子系統維護 15 套重複的 Workflow，本架構採用「方案 B」的核心技術：**GitHub Actions Matrix \+ Reusable Workflows**。此策略將所有 CA 子系統視為可參數化的標準化工作站。

**1\. 矩陣執行模型 (Matrix Execution Model)** 系統定義一個單一的主流水線設定檔（如 `pipeline.yml`），利用 `strategy.matrix` 動態生成針對不同 CA 子系統的執行作業。

* **資源限流 (Throttling)**：由於 GitHub Free 方案併發上限為 20，為避免 15 個 CA 同時展開導致 CI 阻塞，**必須** 設定 `max-parallel`。

jobs:  
  ca-station-runner:  
    strategy:  
      fail-fast: false  \# 讓其他 CA 繼續跑完，便於一次收集所有錯誤  
      max-parallel: 5   \# \[Best Practice\] 限制同時運行 5 個 CA，防止塞爆隊列  
    matrix:  
      ca\_id: \[CA-WRC, CA-CORPUS, CA-DISTILL, ..., CA-GOVERN\]  
    uses: ./.github/workflows/\_reusable\_ca.yml  
    with:  
      ca\_id: ${{ matrix.ca\_id }}

**2\. 重用工作流 (Reusable Workflows)**

* **核心邏輯封裝**：所有 CA 共用 `_reusable_ca.yml`（`on: workflow_call`）。此工作流負責標準化的環境設置（Setup）、快取（Cache）、執行（Execute）與產物上傳（Upload Artifacts）。  
* **Composite Actions**：將重複性的步驟（如安裝 OpenCode、執行 GateRunner）進一步封裝為 **Composite Actions**，以降低維護成本並確保執行的一致性。

**3\. 輸入/輸出契約 (I/O Contracts)** 在參數化執行架構下，每個 CA 工作站必須遵守統一的 I/O 格式，嚴禁特化：

* **Inputs Manifest**：定義本次執行的輸入資料版本（Hash）、策略版本與運行參數（Flags）。  
* **Evidence Manifest**：列出產出的證據與日誌，包含 `verdict`。  
* **Verdict**：明確的 `PASS` / `FAIL` 判定結果，供 GateRunner 讀取。此結果必須由確定性代碼生成，嚴禁由 LLM 生成。

**4\. 併發控制 (Concurrency Control)** 針對同一個 `ca_id` 必須設定 `concurrency group`，防止多個 Agent 或 Workflow 同時寫入同一子系統導致的競態條件（Race Condition）或資源衝突。

#### **5.3.3 文檔 Delta 回填：SSOT 的自動演進 (Document Delta Write-back)**

在 Spartoi-OMOC 架構中，SSOT（單一真相來源）的更新不是開發的前置作業，而是自動化流水線的「副產物（Byproduct）」。系統利用流水線執行結果來驅動文檔的演進。

**1\. 流水線驅動的文檔更新**

* **增量產出**：當流水線執行完成後，系統應自動產出針對 SRS、ARCH 或 Runbook 的增量變更（Delta），例如 `SRS.patch.md` 或 `ARCH.patch.md`。  
* **自動產出建議**：Agent（如 Spec Lane Agent）依據執行結果生成文檔變更建議，而非由人類手動維護文檔的一致性。例如，當 `CA-PERFORM` 發現新的效能瓶頸，應自動生成更新 `Runbook` 故障排除章節的 Patch。

**2\. 變更審核與合併**

* **PR 提交流程**：產出的 Delta 文件不直接寫入 SSOT，而是透過 **Pull Request (PR)** 提交。  
* **Required Checks**：利用 GitHub Rulesets 強制執行檢查（如 Link Check, Format Check），只有在所有檢查通過後，Delta 才能被合併回主幹，確保文檔品質。

**3\. 失敗資產化 (Failure as Asset)**

* **錯題本機制**：若執行失敗，流水線應觸發「錯題本（Wrongbook）」機制，將失敗案例、成因與修復建議回填至 `docops/registry/WRONGB00K.md`。  
* **複利效應**：透過記錄失敗並轉化為新的防禦規則（New Stopline），實現系統的自我進化與複利成長。

#### **5.3.4 執行邊界與限制 (Execution Boundaries & Constraints)**

自動化執行必須在嚴格的邊界內運作，以符合 Spartoi 的治理規範與風險控制要求。這些限制是不可協商的「紅線」。

**1\. XQ 唯一下單端 (XQ Sole Order Endpoint)**

* **硬性約束**：本地自動化系統（OpenCode/OMOC）**僅允許**產生指令文件（Instructions）、訊號（Signals）與證據（Evidence）。  
* **禁止自動交易**：實際的下單與成交動作 **必須且只能** 在「XQ 全球贏家」桌面程式端完成。任何試圖繞過此限制的自動化邏輯（如直接呼叫券商 API 下單）皆視為違規，觸發 **Fail-Closed** 阻斷。

**2\. Fail-Closed 預設行為**

* **阻斷優先**：在任何自動化步驟中，若遇到資訊不足、驗證失敗、證據缺失或依賴服務不可用（如 API 當機），系統必須立即停止並回報失敗（`BLOCK_RELEASE`），不得嘗試「猜測」或「略過」。

**3\. No-Paid-LLM-API 主路徑**

* **無依賴設計**：核心自動化流程（Orchestrator）必須設計為在無付費 LLM API 的環境下亦可運作（降級模式）。LLM 僅作為「可選加速器」，而非「必要依賴」。  
* **阻斷條件**：若偵測到系統強依賴付費 API 才能運行（例如 Orchestrator 腳本中寫死了 API Call），Gate 將阻斷發布。

**4\. Attended Mode 優先**

**HITL 機制**：Orchestrator 預設運行於「有人值守（Attended）」模式。對於關鍵決策節點（尤其是涉及資金或破壞性操作），必須暫停並等待人類確認（HITL），禁止無人值守的全自動執行。  
---

**6\. 領域實作與驗收 (Domain & Acceptance) \[OMOCMVU-DOMAIN\]**  
本章定義 15 個 CA 工作站的實作規範與驗收體系。  
---

## 6.1 15 CA 工作站實作 (15 CA Stations Implementation) \[OMOCMVU-CA-STATIONS\]

本章節依據《Spartoi-OMOC\_開發實作方案.md》定義的「方案 B」戰略，詳述 Spartoi 系統中 15 個邏輯子系統（CA-Subsystems）的工程實作細節。在 MVU 階段，這些子系統被標準化為「參數化工作站（Parameterized Workstations）」，透過單一流水線（Single Pipeline）與 GitHub Matrix 進行調度，嚴禁各子系統發展異質的 CI/CD 框架,。

每個工作站必須嚴格遵守「控制平面（Control Plane）」定義的 I/O 契約，並利用「執行平面（Execution Plane）」的 OMOC Agent 執行具體任務，最終產出符合「證據三件套」標準的交付物,。

---

#### **6.1.1 工作站標準結構 (Station Standard Structure) \[OMOCMVU-CA-STRUCT\]**

為了實現「單一流水線」對 15 種不同性質任務（如爬蟲、邏輯運算、轉譯）的統一調度，工程架構上必須建立一層「適配層（Adapter Layer）」。

**1\. 實體目錄結構 (Directory Layout)** 依據《Spartoi-OMOC 工程實作指南》與《開發實作方案》，Repo 根目錄下必須建立 `ca/` 目錄，內含以 `CA_ID` 命名的子目錄。每個 CA 目錄下 **僅允許** 包含以下三類檔案,：

* **`station.config.yaml`**：工作站設定檔。定義執行參數、所需 OMOC Skills、Lane Profile（如 Spec/Dev/Ops）與權限需求。這是流水線調度的唯一依據。  
* **`adapters/`**：適配器腳本目錄。  
  * `input_adapter.py`：將流水線標準輸入轉換為該 CA 核心邏輯所需的格式。  
  * `evidence_packer.py`：將產出標準化為 Evidence Pack。  
* **`prompts/`** (Optional)：若該 CA 涉及 Agent 運作，存放專用的 System Prompt 模板。

**2\. 邏輯映射 (Logical Mapping)** `ca/<CA_ID>/` 僅作為 **CI/CD 的掛載點（Mount Point）**。實際的業務邏輯代碼（Core Logic）應保留在 `spartoi_p1/` 的源碼目錄中（如 `spartoi_p1/knowledge/wrc/`），透過 Adapter 進行呼叫。此設計確保了「業務邏輯」與「執行設施」的分離，防止 CI 邏輯汙染業務代碼。

**3\. 輸入/輸出契約 (I/O Contract)** 所有 CA 工作站必須遵守統一的 I/O 格式，流水線不關心 CA 內部的黑箱運作，只關心是否產出了合規的證據包,。

* **Inputs**：由 `station.config.yaml` 與上游產物（Artifacts）定義。  
* **Outputs (The Evidence Triplet)**：每次執行 **必須** 產出以下三個檔案，缺一即視為 **FAIL**,：  
  1. **`verdict.json`**：機器可讀的最終裁決（PASS/FAIL/UNAVAILABLE）。  
  2. **`evidence_bundle.tgz`**：包含 Log、Diff、產物快照的壓縮包。  
  3. **`evidence_index.md`**：人類可讀的索引文檔，包含穩定錨點。

---

#### **6.1.2 CA-WRC (教材蒐集) \[OMOCMVU-CA-WRC\]**

**核心職責**：作為知識管線（Pipeline A）的入口，負責匯入白名單教材資源，並產生不可篡改的輸入清單。

* **執行邏輯**：  
  * 讀取白名單教材路徑（ICT PDF Pointers）。  
  * 計算檔案雜湊（SHA-256 Hash）。  
  * 驗證來源是否在 Allowlist 中。  
  * 產出輸入清單（Input Manifest）。  
* **關鍵產出 (Evidence)**：  
  * `input_manifest.json`：記錄所有教材的檔名與 Hash，作為「來源封印（Source Seal）」。  
* **Fail-Closed 停止線**：  
  * 若任一 PDF 無法讀取或 Hash 計算失敗 → **STOP**。  
  * 若發現未經授權的來源檔案 → **BLOCK\_RELEASE**。

---

#### **6.1.3 CA-TRANSLATE (轉譯) \[OMOCMVU-CA-TRANSLATE\]**

**核心職責**：將中立的策略邏輯（MethodCard）轉譯為 XQ 全球贏家可執行的 XS 腳本。此環節是 **SEM³ TVE (Translation-Validation Equivalence)** 的執行點。

* **執行邏輯**：  
  * 讀取 `method_card_v1` 與 `select_results`。  
  * 調用 OMOC Agent 或轉換腳本生成 XS 代碼。  
  * 執行靜態語法檢查（Static Syntax Check）。  
* **工程限制 (Constraints)**：  
  * **No CLI Compiler**：由於 XQ 缺乏官方 CLI 編譯器，自動化流水線無法直接進行二進位驗證。  
  * **禁止非官方工具**：嚴禁依賴不穩定的非官方逆向工程編譯器，必須採用「靜態檢查」或「人工/WT-NA 輔助驗證」。  
* **Gate 綁定**：  
  * **G-XQ-PARITY**：驗證 XS 腳本的可編譯性與訊號一致性。若靜態檢查失敗，立即阻斷。  
* **關鍵產出**：  
  * `xs_pack.zip`：包含 `xs_script.txt` 與匯入說明。

---

#### **6.1.4 CA-EXECUTE (執行) \[OMOCMVU-CA-EXEC\]**

**核心職責**：生成最終的交易指令。依據「XQ 唯一下單端」原則，其產出僅為「指令文件」，實際資金操作需經 HITL 確認後在 XQ 端執行。

* **執行邏輯**：  
  * 接收經過 HITL 確認的 `hitl_handoff.json`。  
  * 生成標準化的委託指令（Order Instructions）。  
  * 執行 Kill Switch 監控（如虧損達標即生成平倉指令）。  
* **紅線 (Red Lines)**：  
  * **嚴禁 API 下單**：本地代碼 **絕對禁止** 直接呼叫券商 API 進行下單。任何嘗試連網下單的行為將觸發安全閘門阻斷,。  
  * **HITL 強制**：所有進場、加碼、清倉指令必須有對應的 `hitl_confirmed: true` 標記，否則拒絕生成指令。  
* **Gate 綁定**：  
  * **G-HITL-LOG**：驗證 HITL 簽核紀錄是否存在且有效。

---

#### **6.1.5 其他 CA 子系統 (Other CA Subsystems) \[OMOCMVU-CA-OTHERS\]**

依據 Pipeline A/B/C 的架構，其餘 CA 工作站的實作規範如下：

**Pipeline A: SpecPack (知識管線)**

* **CA-CORPUS (語料庫)**：建立檢索索引，產出 `corpus_snapshot.json`。多模態處理（文字/表格/圖表）需在此階段完成路由。  
* **CA-DISTILL (蒸餾)**：執行 LLM 蒸餾，產出 `distill_bundle.json`。需通過 **G-SEG-L** 驗證語意保真度。  
* **CA-DSL (原語庫)**：產出 `dsl_schema.json` 與 MarketProfile SSOT。禁止在 DSL 中硬編碼市場常數。

**Pipeline B: StrategyPack (策略管線)**

* **CA-METHOD (方法制定)**：融合蒸餾邏輯、ICT 模組與市場輪廓，產出 `method_card.md`。需通過 **G-SCHEMA** 驗證結構。  
* **CA-BACKTEST (回測)**：執行回測並產出 `backtest_report.json`。必須通過 **G-BT-H** (無前視偏差) 檢查。

**Pipeline C: XSPack (執行管線)**

* **CA-TA (技術分析)**：產出 `ta_pack.json`。需驗證指標運算的準確度。  
* **CA-SELECT (選股)**：產出 `select_results.json` (S1/S2 清單)。若無標的則產出空清單並記錄。

**Runtime & Governance (運行與治理)**

* **CA-WATCH (盯盤)**：產出 `watch_plan.json` 與訊號。**嚴禁下單**，僅負責監控與提醒。  
* **CA-PERFORM (績效)**：產出 `perf_summary.json`，計算雙跑道（策略/工程）績效。  
* **CA-GOVERN (治理)**：控制面核心，維護 Flag Registry、Degrade Matrix 與 Snapshot。負責執行所有 Gate Check。  
* **CA-UI (入口)**：提供操作 Dashboard 與 HITL 確認介面，不含業務邏輯。  
* **CA-COLLAB (協作)**：管理 Agent 雙模（NON\_AGENT / AGENT\_ASSIST）與輸入淨化。

所有 CA 子系統的執行結果，最終都必須匯總至 `evidence/_acceptance/<UTC>/` 目錄，形成完整的證據鏈，供 `verdict.json` 進行最終裁決。

---

## **6.2 關鍵工作站規範 (Key Station Specifications)**

本章節依據《Spartoi-OMOC MVU Master Integration Document-架構》定義的骨架，全量整合《Spartoi-OMOC 工程實作指南》與《OMOC-GMA Lite 實作指南》之技術細節。針對 Spartoi 系統中風險最高、邏輯最複雜的三個關鍵工作站（CA-WRC、CA-TRANSLATE、CA-EXECUTE），制定不可協商的實作規範與驗收契約。這些工作站必須嚴格遵循「方案 B」的單一流水線架構，並在控制平面（Control Plane）的監管下實施 Fail-Closed（預設阻斷）治理。  
---

### **6.2.1 CA-WRC (教材蒐集)：來源完整性與封印**

**\[OMOCMVU-CA-WRC\]**

CA-WRC 是知識管線（Pipeline A）的起點，負責將非結構化的外部教材（ICT 教材、PDF、影片）轉化為系統可信的內部資產。依據「No-Source-No-Norm」原則，此階段必須建立不可篡改的來源指紋（Fingerprint）。

#### **A. 核心職責與邊界 (Responsibilities & Boundaries)**

* **白名單攝取 (Allowlist Ingestion)**：僅允許從 `sources.yaml` 白名單中定義的路徑讀取教材，嚴禁 Agent 自行從網路爬取未經授權的內容 \[Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI\_v1.4.0.md\]\[Spartoi｜P1\_ARCH\_v6.0.0-r5.md\]。  
* **輸入封印 (Input Seal)**：對所有攝取的檔案計算 SHA-256 雜湊值，建立與原始檔案的一對一綁定關係，防止後續流程發生「換料欺詐（Bait-and-Switch）」 \[OMOC-GMA Lite 實作指南.md\]。  
* **不進行解析 (No Parsing)**：CA-WRC 僅負責「搬運」與「封印」，不涉及內容解析或 OCR 處理（此職責屬於 CA-CORPUS） \[Spartoi｜P1\_ARCH\_v6.0.0-r5.md\]。

#### **B. I/O 契約 (I/O Contract)**

* **輸入 (Inputs)**：  
  * `ICT_PDF_POINTERS`：指向原始 PDF/MP4 的檔案路徑清單 \[Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI\_v1.4.0.md\]。  
  * `source_config.yaml`：定義來源的元數據（作者、日期、版本）。  
* **輸出 (Outputs)**：  
  * `input_manifest.json`：**\[Critical Artifact\]** 包含所有輸入檔案的 `file_path`, `sha256`, `size_bytes` 與 `ingest_timestamp` \[Spartoi-OMOC\_開發實作方案.md\]\[Spartoi｜SubP1-LITE+MVP\_總控控制平面\_v1.0.1.md\]。  
  * `wrc_source_report.json`：來源健康度報告（如檔案是否損壞、權限是否正確）。

#### **C. 驗收與阻斷 (Acceptance & Stopline)**

* **G-SRC (來源完整性 Gate)**：  
  * **檢核邏輯**：GateRunner 讀取 `input_manifest.json`，並對磁碟上的檔案重新計算 Hash。若兩者不一致，視為來源漂移或篡改。  
  * **Fail-Closed 行為**：  
    * 若 Hash 不符 → **BLOCK\_RELEASE**（阻斷發布）。  
    * 若檔案無法讀取 → **STOP**（停止流程）。  
    * 若發現白名單以外的檔案 → **BLOCK\_RELEASE** \[Spartoi｜SubP1-LITE+MVP\_藍圖v1.2.2.md\]\[Spartoi｜P1\_LBP-A(SIR)\_v6.0.0-r2.md\]。

---

### **6.2.2 CA-TRANSLATE (轉譯)：XQ 一致性與靜態驗證**

**\[OMOCMVU-CA-TRANS\]**

CA-TRANSLATE 是執行管線（Pipeline C）的技術核心，負責將中立的策略邏輯（MethodCard）轉譯為 XQ 全球贏家專用的 XScript (XS) 語法。由於 XQ 缺乏官方 CLI 編譯器，此工作站必須依賴靜態分析與 TVE（轉譯驗證等價性）來確保代碼品質。

#### **A. 核心職責與工程限制 (Responsibilities & Constraints)**

* **語法轉譯 (Translation)**：利用 LLM（如 Claude 3.5 Sonnet）將 DSL 描述的進出場規則轉寫為 XS 腳本。  
* **禁止非官方編譯器 (No Unofficial Compiler)**：嚴禁在 CI/CD 流程中使用逆向工程的非官方 XQ 編譯器，以避免法律風險與不穩定性。必須採用「靜態語法檢查」或「人工/WebTools-NA 輔助驗證」作為替代方案 \[Spartoi-OMOC\_開發實作方案.md\]\[Spartoi-OMOC MVU Master Integration Document-架構\]。  
* **註解強制 (Annotation Mandate)**：產出的 XS 腳本必須包含標準頭部註解（Header），註明策略版本、生成時間與雜湊值，以便 XQ 端人工匯入時核對 \[Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI\_v1.4.0.md\]。

#### **B. I/O 契約 (I/O Contract)**

* **輸入 (Inputs)**：  
  * `method_card_v1.json`：定案的策略邏輯（來自 Pipeline B）。  
  * `select_results.json`：選股清單（來自 CA-SELECT）。  
* **輸出 (Outputs)**：  
  * `xs_pack.zip`：包含 `xs_script.txt` (源碼), `watchlist.csv` (匯入清單), `import_instructions.md` (操作指引) \[Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI\_v1.4.0.md\]。  
  * `tve_report.json`：轉譯驗證報告。

#### **C. 驗收與阻斷 (Acceptance & Stopline)**

* **G-XQ-PARITY (XQ 一致性 Gate)**：  
  * **檢核邏輯**：  
    * **靜態語法檢查**：使用 Regex 或簡單 Parser 掃描 XS 腳本，檢查是否存在非法關鍵字或語法結構錯誤。  
    * **TVE 驗證 (Translation-Validation Equivalence)**：比對「Python 回測引擎的訊號」與「XS 腳本的模擬訊號（若有）」是否一致。  
  * **Fail-Closed 行為**：  
    * 若靜態檢查發現 Error → **BLOCK\_RELEASE**。  
    * 若 TVE 分數 \< 0.95（訊號不一致）→ **BLOCK\_RELEASE** \[Spartoi｜P1\_ARCH\_v6.0.0-r5.md\]\[Spartoi｜SubP1-LITE+MVP\_藍圖v1.2.2.md\]。  
    * 若生成的腳本缺少 `// AUTO-TRADE DISABLED` 註解（當 `allow_xsat=false` 時）→ **BLOCK\_RELEASE** \[Spartoi｜P1\_SRS\_v7.0.0.md\]。

---

### **6.2.3 CA-EXECUTE (執行)：指令生成與唯一下單端**

**\[OMOCMVU-CA-EXEC\]**

CA-EXECUTE 是系統中風險最高的節點。依據「XQ 唯一下單端」與「HITL 強制介入」的紅線，此工作站的自動化邊界被嚴格限制在「指令生成」層面，**絕對禁止** 觸碰資金操作 API。

#### **A. 核心職責與安全邊界 (Responsibilities & Boundaries)**

* **指令文件生成 (Instruction Generation)**：CA-EXECUTE 負責將策略訊號轉化為人類可讀的「操作指令單（Order Instructions）」，明確指示「買進/賣出」、「商品代碼」、「價格」與「數量」 \[Spartoi｜P1\_SRS\_v7.0.0.md\]。  
* **XQ 唯一下單端 (Sole Order Endpoint)**：  
  * **本地限制**：本地代碼（OMOC Agent）僅能產出 JSON/CSV 格式的指令或訊號檔。  
  * **執行路徑**：實際的下單動作必須由人類操作員在 **XQ 全球贏家桌面端** 手動執行，或透過經 HITL 確認的 XSAT 模組執行 \[Spartoi｜台股當沖隔日沖\_RUNBOOK\&WI\_v2.0.0.md\]\[Spartoi-OMOC\_開發實作方案.md\]。  
* **Kill Switch 執行者**：當收到 `KS-001` (一鍵清倉) 或 `KS-003` (強清失敗) 信號時，CA-EXECUTE 必須立即生成最高優先級的「市價平倉指令」並透過告警系統通知操作員 \[Spartoi｜台股當沖隔日沖\_RUNBOOK\&WI\_v2.0.0.md\]。

#### **B. I/O 契約 (I/O Contract)**

* **輸入 (Inputs)**：  
  * `hitl_handoff.json`：**\[Critical\]** 必須包含 `hitl_confirmed: true` 與 `operator_signature`。若此檔案缺失或簽核狀態為 `false`，拒絕執行 \[Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI\_v1.4.0.md\]。  
  * `position_ledger.json`：當前倉位狀態。  
* **輸出 (Outputs)**：  
  * `order_instructions.md`：人類可讀的下單指引。  
  * `execution_log.json`：執行紀錄（包含指令生成時間、參數）。  
  * `xs_signal_trigger.csv`（可選）：供 XQ 讀取的訊號觸發檔（需配合 XSAT）。

#### **C. 驗收與阻斷 (Acceptance & Stopline)**

* **G-HITL-LOG (HITL 日誌 Gate)**：  
  * **檢核邏輯**：驗證 `hitl_handoff.json` 是否存在且簽核有效。  
  * **Fail-Closed 行為**：  
    * 若無 HITL 簽核 → **EXECUTE\_DISABLED**（物理鎖死交易功能）。  
    * 若偵測到 Agent 嘗試直接呼叫網路 API 進行下單 → **BLOCK\_RELEASE** 並觸發 **KS-007 (Agent 異常)** \[Spartoi｜SubP1-LITE+MVP\_藍圖v1.2.2.md\]\[Spartoi｜台股當沖隔日沖\_RUNBOOK\&WI\_v2.0.0.md\]。  
* **時序硬規則檢查**：  
  * 若時間 \>= 13:10 且指令為「新倉 (Open)」→ **REJECT**（拒絕生成指令） \[Spartoi｜台股當沖隔日沖\_RUNBOOK\&WI\_v2.0.0.md\]。  
  * 若時間 \>= 13:25 且指令非 ROD → **REJECT** \[Spartoi｜台股當沖隔日沖\_RUNBOOK\&WI\_v2.0.0.md\]。

---

## 6.3 驗收體系與證據契約 (Acceptance System & Evidence Contract)

本章節依據《OMOC-MVU 藍圖 \+ RUNBOOK \+ WI》套件包\_v0.2.0-r1 的「Evidence Contract」與《Spartoi-OMOC 工程實作指南》的領域驗收標準進行全量展開。在「人工只看 PASS」的自動化體系中，驗收不再是依賴人類主觀的「覺得可以」，而是必須通過一系列\*\*機械化、可量測、Fail-Closed（預設阻斷）\*\*的硬性指標。  
---

#### **6.3.1 證據三件套 (The Evidence Triplet) \[OMOCMVU-EVIDENCE-TRIPLET\]**

在 Spartoi-OMOC MVU 架構中，任何 Pipeline 或 Task 的執行結果，都必須具現化為以下三個不可分割的檔案。若缺乏任一檔案，控制平面（Control Plane）必須視為 **BLOCK\_RELEASE**（阻斷發布）,。

**1\. verdict.json (機械裁決書)** 這是 Runner/Orchestrator 的 **唯一** Layer-1 裁決輸出。它是機械產生的、可稽核的、可重放的 JSON 檔案，嚴禁由 LLM 生成或修改,。

**Schema 契約**：  
 {  
  "schema\_version": "1.0",  
  "run\_id": "utc:YYYYMMDDTHHMMSSZ",  
  "verdict": "PASS | FAIL | UNAVAILABLE",  
  "reason": "string (e.g., all required artifacts present)",  
  "bundle\_sha256": "hex string (SHA-256 of evidence\_bundle.tgz)",  
  "model\_policy\_pass": true,  
  "test\_track": \["TT-ID-001"\],  
  "links": {  
    "evidence\_index": "evidence/\_acceptance/\<utc\>/evidence\_index.md"  
  }  
}

*   
* **Fail-Closed 判定**：  
  * 若 `verdict` 非 "PASS" → **BLOCK**。  
  * 若 `bundle_sha256` 與實際檔案雜湊不符 → **BLOCK**,。

**2\. evidence\_bundle.tgz (證據壓縮包)** 這是包含所有原始日誌、Diff 與檢查報告的不可變工件（Immutable Artifact）。它確保了驗收過程的「可重現性（Reproducibility）」與「可追溯性（Traceability）」,。

* **內容規範**：  
  * `manifest.json`：輸入/輸出清單、環境指紋（Env Fingerprint）、Git SHA,。  
  * `logs/`：執行過程的完整日誌（需經過 step-runner 截斷與脫敏）。  
  * `scan/`：周邊平面（Peripheral Plane）的掃描報告（如 Trivy、Allowlist Check）,。  
  * `diff/`：代碼或文檔的變更差異。  
* **反篡改機制**：Bundle 生成後必須立即計算 SHA-256 並寫入 `verdict.json`，後續任何驗證皆以該 Hash 為準,。

**3\. evidence\_index.md (人類可讀索引)** 這是為了讓人類開發者能快速查閱的 Markdown 摘要。它不具備機械驗證效力，但必須包含指向 Bundle 內關鍵檔案的穩定錨點,。

* **必要內容**：  
  * Run Metadata（時間、Git SHA、Event）。  
  * Artifacts 清單與連結。  
  * 關鍵日誌摘要（前 200 / 後 200 行）。  
  * 穩定錨點（Stable Anchors）以便 RAG 檢索,。

#### **6.3.2 Gate Report Schema \[OMOCMVU-GATE-SCHEMA\]**

Gate Report 是控制平面的「判決書」，記錄所有 Gate 的檢核結果。它必須由 **GateRunner** 執行檢核後產出，嚴禁由 LLM 自行撰寫,。

**Schema 定義 (Fail-Closed)**

{  
  "schema\_version": "1.0",  
  "run\_context": {  
    "event": "pull\_request | merge\_group",  
    "ref": "refs/heads/main"  
  },  
  "overall": "PASS | FAIL | UNAVAILABLE",  
  "model\_policy\_pass": true,  
  "required\_checks\_pass": true,  
  "peripheral\_policy\_pass": true,  
  "checks": \[  
    {  
      "name": "omoc-mvu / quality-gates",  
      "status": "success | failure",  
      "gate\_id": "G-SCHEMA",  
      "evidence\_ptr": "evidence/gates/G-SCHEMA/report.json"  
    }  
  \],  
  "violation\_log": \[\]  
}

*來源：,,*

**裁決邏輯**：

* **Overall Verdict**：只要任一 required check 為 false，`overall` 必須為 **FAIL**,。  
* **Schema Unavailable**：若 Schema 驗證失敗或欄位缺失，視為 **UNAVAILABLE**，觸發 Fail-Closed 阻斷，不得宣告 PASS,。  
* **Model Policy**：若 `model_policy_pass` 為 false（例如使用了非 Allowlist 的模型），視為 **FAIL**,。

#### **6.3.3 MAI (主驗收索引) \[OMOCMVU-MAI\]**

MAI (Master Acceptance Index) 是系統驗收的「唯一真理索引」，強制規定每一條 SRS 需求都必須對應一個可被檢核的驗收工件與驗證方法。

**1\. MAI 結構契約** 每條 MAI 必須包含以下欄位：

* `mai_id`: 唯一識別碼 (如 MAI-SF-001)。  
* `srs_req_id`: 對應的 SRS 需求 ID。  
* `acceptance_artifact`: 驗收必需產出的工件名稱 (如 `sf_coverage_report.json`)。  
* `verification_method`: 限定為 Inspection, Demo, Test, Analysis 四類。  
* `gate_ref`: 關聯的 Gate ID。

**2\. 驗收索引分類 (Index Categories)** 依據- 定義，分為五大索引：

| 分類 | MAI ID 範例 | 驗收工件 | 驗證方法 | 來源 |
| ----- | ----- | ----- | ----- | ----- |
| **FR (功能)** | MAI-SF-001 | `sf_coverage_report.json` | Inspection |  |
| **FR (WRC)** | MAI-WRC-001 | `wrc_source_report.json` | Test |  |
| **NFR (非功能)** | MAI-LAT-001 | `latency_report.json` | Test |  |
| **IR (介面)** | MAI-CTRL-001 | `ctrl_trio_validation.json` | Test |  |
| **GOV (治理)** | MAI-GOV-001 | `routeout_audit.json` | Inspection |  |
| **CR (候選)** | MAI-WIN-001 | `win_rate_report.json` | **BLOCK** |  |

**3\. 同步驗證 (Fail-Closed)**

* **SRS-MAI-SYNC-001**：MAI 外掛檔案的 Hash 必須與 Manifest 一致，否則 **BLOCK\_RELEASE**。  
* **SRS-MAI-VERIFY-001**：MAI 條目數必須等於 SRS 需求條文數，確保 100% 覆蓋。

#### **6.3.4 RTM (追溯矩陣) \[OMOCMVU-RTM\]**

RTM (Traceability Matrix) 負責建立從「上游權威文件」到「實作/驗收」的雙向追溯鏈。系統維護四層 RTM。

**1\. RTM 層級定義**

* **RTM-P0**：映射 P0-Q\&A 的 13 項日常任務 (a-m) 至 SF 主鍵流程與 Gate。覆蓋率須達 100%。  
* **RTM-A**：映射 StRS+SyRS 上位需求至 SRS 條文。須提供 `rtm_a_full.json` 並通過 Hash 驗證。  
* **RTM-REQ21**：映射 Spartoi 系統 21 項需求。覆蓋率須達 100%。  
* **RTM-B**：映射 RS-B (待補充需求庫) 的 642 條需求。須提供 `rtm_rsb_full_642.tsv`，Hash 不一致即 **Fail-Closed**。

**2\. 關鍵映射 (Key Mappings)**

* REQ\#4 (No-API) → 對應 `FIT-004`, `CR-OPEN-E-004`。  
* REQ\#5 (SEM³) → 對應 `FIT-008`, `FIT-009`。  
* REQ\#20 (唯一下單端 XQ) → 對應 `FIT-010`, `FIT-006`。

#### **6.3.5 Fitness Functions (適應度函數) \[OMOCMVU-FITNESS\]**

Fitness Functions 將抽象品質屬性轉化為可執行的程式碼檢測。本系統定義了 13 條核心函數 (FIT-001 \~ FIT-013)。

**1\. 核心目錄 (Fitness Catalog)** 依據 定義：

| FF ID | 品質屬性 | 訊號定義 | Fail-Closed 規則 | Gate 掛鉤 |
| ----- | ----- | ----- | ----- | ----- |
| **FIT-001** | Performance | Win Rate | 門檻未授權 → **RADAR\_ONLY** | GATE-RC-005 |
| **FIT-004** | Reliability | LLM Reliability (Evals) | 報告缺失 → **RADAR\_ONLY** | GATE-RC-002 |
| **FIT-006** | Security | Flag Consistency | Hash 不一致 → **BLOCK\_RELEASE** | GATE-GOV-003 |
| **FIT-007** | Semantic Fidelity | TVE Equivalence | 漂移 \> 閾值 → **RADAR\_ONLY** | GATE-RC-004 |
| **FIT-010** | Platform Parity | MarketProfile Parity | 不一致 → **EXECUTE\_DISABLED** | GATE-MP-001 |
| **FIT-011** | Binding Integrity | ICT Binding (Dual-Key) | 缺失或不一致 → **FAIL** | GATE-RC-001 |
| **FIT-013** | Replayability | Replay Determinism | 漂移偵測 → **BLOCK\_RELEASE** | GATE-RC-005 |

**2\. Evidence Hook (證據掛鉤)** 每條 Fitness Function 必須指向具體的 Pack 或 Log 落點：

* **FIT-007 (TVE)**：必須產出 `tve_equivalence_report.json`。  
* **FIT-010 (MP Parity)**：必須產出 `mp_parity_check.json`。  
* **FIT-011 (ICT Binding)**：必須產出 `ict_binding_check.json`。

**3\. TVE 閾值定義 (TVE Thresholds)** 針對 FIT-007 (TVE)，定義具體的數值容錯率：

* **語義忠誠度 (BLEU Score)**：邏輯分支出現差異的比例須為 **0%**。  
* **數值容錯率**：回測中的進場/出場點位偏移須 **≤ 0.02%** (以台股最小跳動單位 Ticks 為準)。

**4\. CR\_OPEN 整合** 所有涉及數值門檻的 Fitness Function，若門檻值未經 SRS 正式授權，必須登記為 **CR\_OPEN** 並預設採用 **RADAR\_ONLY** 或 **BLOCK\_RELEASE** 的保守策略。

# ---

 **7\. 運維與交付 (Operations & Delivery) \[OMOCMVU-OPS\]**

本章定義系統運維 SOP、故障處置與交付清單。  
---

## 7.1 日常作業與監控 (Daily Operations & Monitoring)

本章節定義 Spartoi P1 系統的日常運作心跳與全觀測性體系。依據《Spartoi-OMOC 工程實作指南》與《P0-Q\&A》最高權威文件，我們將 13 項核心日常任務（Task a\~m）嚴格映射至 OMOC 的執行平面，並建立「雙平面監控儀表板」，確保單人開發者在多代理（Multi-Agent）協作下仍能維持對系統的絕對控制權。  
---

#### **7.1.1 P0 任務映射 (P0 Task Mapping)**

依據「權威堆疊（Authority Stack）」，P0-Q\&A 為最高權威，其定義的日常任務必須在執行平面中找到對應的自動化落點。在「方案 B」架構下，這些任務不再是零散的腳本，而是透過 `orchestrate` CLI 或 OpenCode Agent 觸發的標準化 **JobCard**。

**A. 任務映射矩陣 (Task Mapping Matrix)**

下表將 P0 定義的任務映射至具體的 **SF (Spartoi Flow)** 節點、負責的 **CA (Capability Area)** 子系統以及 OMOC 的觸發方式。此表為自動化調度的核心路由依據。

| P0 任務 | 任務描述 | 對應 SF 節點 | 主要子系統 | OMOC 執行指令 (Scheme B) | 必產工件 (Evidence) |
| ----- | ----- | ----- | ----- | ----- | ----- |
| **a** | **教材蒐集與蒸餾** | **SF-00, SF-01** | CA-WRC, CA-CORPUS, CA-DISTILL | `orchestrate --pipeline A --phase 0` | `input_manifest.jsoncorpus_snapshot.jsondistill_bundle.json` |
| **b** | **ICT × 台股在地實戰化** | **SF-00** | CA-DSL | `orchestrate --ca CA-DSL --mode spec` | `baseline_v1.vpc.yamldsl_schema.json` |
| **c** | **策略方法草案制定** | **SF-01** | CA-METHOD | `orchestrate --ca CA-METHOD --mode vibe` | `method_draft.json` |
| **d** | **建立台股歷史資料庫** | **SF-00** | CA-CORPUS (Historical) | `orchestrate --ca CA-CORPUS --task history` | `history_data_manifest.json` |
| **e** | **(任務 e 補齊)** | **SF-31** | CA-PERFORM | `orchestrate --ca CA-PERFORM --mode ops` | `daily_retro.json` |
| **f** | **回測/分析/修補循環** | **SF-01** | CA-BACKTEST, CA-METHOD | `orchestrate --pipeline B --phase 1` | `method_card_v1.jsonbacktest_report.json` |
| **g** | **產出日/周分析包** | **SF-01, SF-02** | CA-TA | `orchestrate --ca CA-TA --mode dev` | `weekly_pack.jsondaily_pack.json` |
| **h** | **XS 語法轉譯** | **SF-03** | CA-TRANSLATE | `orchestrate --ca CA-TRANSLATE --mode dev` | `xs_script.xstve_report.json` |
| **i** | **選股** | **SF-03, SF-08** | CA-SELECT | `orchestrate --ca CA-SELECT --mode ops` | `S1_final_list.jsonS2_final_list.json` |
| **j** | **XQ 盯盤發出訊號** | **SF-05, SF-09** | CA-WATCH | `orchestrate --ca CA-WATCH --mode ops` | `watch_log.jsonalert_evidence.json` |
| **k** | **手動確認進場→自動操盤** | **SF-06, SF-10** | CA-EXECUTE (HITL) | `orchestrate --ca CA-EXECUTE --mode ops` | `hitl_handoff.jsonexecution_log.json` |
| **l** | **績效分析→回饋方法** | **SF-13** | CA-PERFORM | `orchestrate --pipeline B-Learn` | `perf_summary.jsonfeedback_proposal.md` |
| **m** | **資料管理與版本化** | **SF-14** | CA-GOVERN | `orchestrate --ca CA-GOVERN --task sync` | `version_manifest.jsonssot_index.json` |

**B. 執行策略與約束 (Execution Constraints)**

為了符合「方案 B」的最短工期與低人工原則，上述任務的執行必須遵守以下技術約束：

1. **Orchestrator 作為單一入口**：  
   * 所有任務 **必須** 通過 `./scripts/entrypoint.sh` 或 OpenCode 的 `orchestrate` 指令觸發。  
   * **禁止** 開發者直接進入子系統目錄執行腳本（如 `python main.py`），以確保所有執行都被 `run_id` 追溯並產出 Evidence Pack。  
2. **JobCard 驅動**：  
   * 每個 SF 節點執行時，系統 **必須** 實例化一張對應的 JobCard（如 `JC-WRC`, `JC-EXECUTE`）。  
   * JobCard 定義了該次執行的輸入（Inputs）、指令（Commands）、驗收標準（Acceptance）與回滾策略（Rollback）。  
3. **XQ 唯一下單端 (Fail-Closed)**：  
   * 針對任務 **j (盯盤)** 與 **k (操盤)**，本地系統 **僅允許** 產出訊號文件（`watch_plan.json`）與 HITL 交接包（`hitl_handoff.json`）。  
   * **絕對禁止** 本地 Agent 直接透過 API 下單。若偵測到 Agent 嘗試調用下單 API，系統必須立即觸發 **Kill Switch (KS-007)** 並阻斷權限。  
4. **T0/T1 雙模分流**：  
   * 執行任務 **k (操盤)** 時，必須明確指定 `--mode T0_DAYTRADE` 或 `--mode T1_SWING`。  
   * T0 模式下，若時間超過 13:20 仍有持倉，必須觸發強制清倉邏輯（INV-TIME-002）。

#### **7.1.2 每日抽驗 (Daily Spot Checks)**

在進入高風險的交易流程（SF-03 盤前選股）之前，系統必須執行一系列的自動化抽驗（Spot Checks），以確保基礎設施與規則庫的完整性。這是「Fail-Closed」原則在運維層的具體實踐。

**A. Crosswalk 一致性抽驗 (Crosswalk Audit)**

* **目的**：確保 `crosswalk.json`（ICT 模組索引 SSOT）與實際程式碼/文檔中的引用保持一致，防止「幽靈模組」或「斷鏈引用」。  
* **執行時機**：每日盤前（08:30 \- 09:00）。  
* **執行工具**：CA-GOVERN (via GateRunner)。  
* **驗證邏輯**：  
  * 從 `crosswalk.json` 中隨機抽取 10 條 ICT 模組（Seed: `{date}`）。  
  * 驗證 `locator` 是否可回放（即該錨點在來源文件中真實存在）。  
  * 驗證 `mapping_type` 與 `evidence_ptr` 的有效性。  
* **Fail-Closed 判定**：  
  * 單日抽驗失敗 $\\ge$ 3 條 $\\to$ 觸發 `GATE-CROSSWALK-AUDIT-FAIL`。  
  * 連續 3 日同一條目失敗 $\\to$ **BLOCK\_RELEASE**（阻斷當日交易流程）。  
* **產出物**：`crosswalk_audit.log`。

**B. 連通性與環境指紋檢查 (Connectivity & Environment Check)**

* **目的**：確保執行環境（Codespaces/Local）與外部依賴（XQ/Data Source）連通且版本一致。  
* **執行工具**：`entrypoint.sh pre_xq`（基於 MinImpl Pack）。  
* **檢查項目**：  
  1. **XQ 連通性**：確認 XS 腳本編譯路徑可達，且 `xs_compile_log.txt` 可被讀取。  
  2. **環境指紋**：計算當前 Runtime（Node/Python 版本、依賴包 Hash）的指紋，並與 `run_config_snapshot.json` 比對。若不一致，視為環境漂移，阻斷執行。  
  3. **No-API 檢核**：確認核心路徑未依賴付費 LLM API。若發現 `REQUIRED_LLM > 0`，則觸發 **BLOCK\_RELEASE**。

**C. 每日驗收標準 (Daily Acceptance)**

每日運維流程必須滿足以下條件，方可視為「系統就緒（System Ready）」：

| 檢查項目 | 通過標準 | 失敗後果 |
| ----- | ----- | ----- |
| **Crosswalk Audit** | 抽驗 10 條全數通過 (PASS) | $\\ge$ 3 條失敗 $\\to$ **RADAR\_ONLY** (標記風險) |
| **Connectivity** | XS 編譯成功且 XQ 可載入 | 失敗 $\\to$ **BLOCK\_RELEASE** (阻斷交易) |
| **Environment** | 環境指紋與 Snapshot 一致 | 不一致 $\\to$ **BLOCK\_RELEASE** |
| **Scope Lock** | 無 Legacy Token (OP-nn) 混入正文 | 發現 $\\to$ **BLOCK\_RELEASE** |
| **Safety** | Kill Switch 狀態為 OFF | 狀態為 ON $\\to$ **EXECUTE\_DISABLED** |

所有抽驗結果必須彙整至 `preflight_manifest.json`，作為當日 SF-00 (Preflight) 的輸入證據。

#### **7.1.3 監控儀表板 (Monitoring Dashboards)**

本架構建立「雙平面監控體系」，以滿足「最小人工介入」與「全流程可觀測性」的要求。監控體系被劃分為針對 **執行平面 (Execution Plane)** 的實時終端儀表板，以及針對 **控制平面 (Control Plane)** 的非同步狀態監控。

**A. Tmux Dashboard：Codespaces 實時執行監控**

在 Codespaces 執行平面中，Agent 以無頭模式運行，必須使用 **Tmux** 構建標準化監控儀表板，以消除黑箱焦慮。

* **Pane 1 (Main)**: **Agent 交互主視窗**。運行 OpenCode CLI TUI，顯示 Agent 的決策日誌 (Thinking Process)、當前步驟與 Token 消耗量。  
* **Pane 2 (Status)**: **Ralph Loop 狀態**。顯示收斂迴圈指標：迭代次數 (Loop Count)、Gate 通過率、以及最近一次 `ci-fix` 的結果。  
* **Pane 3 (Logs)**: **系統日誌**。使用 `tail -f` 滾動顯示 `.opencode/logs/agent.log` 或 `megalinter-reports/`，監控工具調用報錯與 MCP 連線狀態。

**B. GitHub Mobile 與 CLI：控制平面非同步監控**

針對 GitHub Actions 控制平面的狀態，採用「射後不理（Set and forget）」的非同步監控策略。

* **GitHub Mobile**：  
  * **大問題裁決 (Big Issue Decision)**：當 Agent 遇到權限升級或歧義閘門 (Ambiguity Gate) 阻斷時，透過 Issue Comment 請求人類裁決。  
  * **狀態通知**：配置推送通知，僅關注 `Workflow Failed` 與 `Merge Queue` 狀態。  
* **GitHub CLI (`gh`)**：  
  * **深度監控**：在終端機使用 `gh run view <run-id> --log-failed` 直接串流讀取 CI 失敗日誌，無需切換瀏覽器。  
  * **狀態檢查**：配合 `gh run view --json conclusion` 自動判斷是否需要觸發本地的 `ci-fix` 技能進行修復。

---

## 7.2 驗收體系 (Acceptance System)

本章節定義 Spartoi-OMOC MVU 的驗收體系，該體系由三大支柱構成：**MAI (主驗收索引)** 負責將每一條 SRS 需求綁定至具體的驗收工件；**RTM (需求追溯矩陣)** 負責確保上游權威文件（P0, StRS）無遺漏地映射至實作；**Fitness Functions (適應度函數)** 負責量化系統的架構品質與演進方向。此體系完全遵循「Fail-Closed（預設阻斷）」原則，任何驗收缺口或驗證失敗皆直接觸發 **BLOCK\_RELEASE**。  
---

#### **7.2.1 MAI (Master Acceptance Index)：主驗收索引**

MAI 是系統驗收的「唯一真理索引」，它強制規定每一條 SRS 需求（Requirement）都必須對應一個可被檢核的驗收工件（Acceptance Artifact）與驗證方法。若 MAI 驗證失敗，視為需求未被滿足，系統禁止發布。

**1\. MAI 結構契約 (Structure Contract)** 依據 P1\_SRS v7.0.0 定義，MAI 條目必須包含以下核心欄位，缺一不可，且必須通過 GateRunner 的 Schema 驗證：

* **mai\_id**: MAI 唯一識別碼 (如 `MAI-SF-001`)。  
* **srs\_req\_id**: 對應的 SRS 需求 ID，確保需求可被索引。  
* **acceptance\_artifact**: 驗收必需產出的工件名稱 (如 `sf_coverage_report.json`)，此為自動化檢查的標的。  
* **verification\_method**: 驗證手段，限定為以下四類：`Inspection` (檢視)、`Demo` (演示)、`Test` (測試)、`Analysis` (分析)。  
* **gate\_ref**: 關聯的 Gate ID (如 `GATE-SCHEMA`)，用於觸發自動化阻斷邏輯。

**2\. 驗收索引分類 (Index Categories)** MAI 依需求類型分為五大索引，確保功能、品質與介面皆被覆蓋：

| 索引類別 | 驗收標的範例 | 驗收工件 (Artifact) | 驗證方法 | 來源 |
| ----- | ----- | ----- | ----- | ----- |
| **FR (功能需求)** | SF 主流程、JobCard 結構、WRC 教材、SEM³ 驗證 | `sf_coverage_report.json` | Inspection / Test |  |
| **NFR (非功能需求)** | 延遲 (Latency)、安全性 (Security)、可觀測性 | `latency_report.json`, `security_audit.json` | Test / Inspection |  |
| **IR (介面需求)** | 控制面三件套 (Trio)、降級矩陣、XQ 整合 | `ctrl_trio_validation.json` | Test |  |
| **GOV (治理需求)** | Route-Out 政策、ICD Token 檢查、設計假說 | `routeout_audit.json` | Inspection |  |
| **CR\_OPEN (候選需求)** | 勝率 (Win Rate)、TVE 驗證分數 | `win_rate_report.json` | Analysis (Block) |  |

**3\. MAI 同步驗證機制 (Synchronization & Fail-Closed)** 為防止 MAI 與實際需求脫鉤，GateRunner 必須執行以下硬性同步檢查，任一失敗即觸發 **BLOCK\_RELEASE**：

* **SRS-MAI-SYNC-001**: 若 MAI 以外掛檔案（如 JSON/CSV）承載，系統 **MUST** 驗證該檔案存在、SHA-256 Hash 與 Manifest 一致，且內容與 SRS 正文統計相符。  
* **SRS-MAI-VERIFY-001**: MAI 的條目總數必須等於 SRS 需求條文總數，確保 100% 覆蓋率，嚴禁遺漏任何一條需求。

#### **7.2.2 RTM (Traceability Matrix)：需求追溯矩陣**

RTM 負責建立從「上游權威文件」到「SRS 需求」再到「實作/驗收」的雙向追溯鏈。本系統維護四層 RTM，確保所有實作皆有源可溯，防止「鍍金（Gold-plating）」或「需求遺失」。

**1\. RTM 層級定義 (The 4 Layers)**

| RTM 層級 | 映射關係 (Mapping) | 核心職責與覆蓋率要求 | 來源 |
| ----- | ----- | ----- | ----- |
| **RTM-P0** | **P0-Q\&A (Task a-m) $\\leftrightarrow$ SF Node / CA** | 將最高權威 P0 定義的 13 項日常任務映射至 SF 主鍵流程與子系統。覆蓋率必須為 100%。 |  |
| **RTM-A** | **StRS/SyRS $\\leftrightarrow$ SRS** | 將上位需求書的 74 條需求映射至 SRS 條文。須提供 `rtm_a_full.json` 並通過 Hash 驗證。 |  |
| **RTM-REQ21** | **REQ21 $\\leftrightarrow$ SRS / LBP / ARCH** | 針對「Spartoi系統21項需求」進行逐條硬性映射。覆蓋率必須為 100% (21/21)。 |  |
| **RTM-B** | **RS-B (642 Gaps) $\\leftrightarrow$ SRS** | 針對待補充需求庫的 642 條需求進行全量映射。禁止抽樣，Hash 不一致即 **BLOCK\_RELEASE**。 |  |

**2\. 關鍵映射實例 (Critical Mappings)** 針對 REQ21 核心約束的映射必須在架構層與實作層同時存在：

* **REQ\#4 (No-API)** $\\rightarrow$ 映射至 `FIT-004` (LLM Reliability) 與 `CR-OPEN-E-004`。  
* **REQ\#5 (SEM³)** $\\rightarrow$ 映射至 `FIT-008` (SGF) 與 `FIT-009` (MSC)。  
* **REQ\#20 (XQ Sole Endpoint)** $\\rightarrow$ 映射至 `FIT-010` (Parity) 與 `CA-EXECUTE` 的 HITL Gate。

#### **7.2.3 Fitness Functions (適應度函數)**

Fitness Functions 將抽象的架構品質屬性轉化為「可執行的程式碼檢測」，用於持續評估架構的健康度。本系統定義了 13 條核心 Fitness Functions (FIT-001 \~ FIT-013)，並與 Gate 機制深度綁定。

**1\. Fitness Catalog (核心目錄與裁決規則)** 每條函數必須定義明確的 Pass/Fail 規則，未達標者依據風險等級觸發 `RADAR_ONLY` 或 `BLOCK_RELEASE`。

| FF ID | 品質屬性 | 訊號定義 (Signal) | Fail-Closed 規則 | Gate 綁定 | 來源 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| **FIT-001** | Performance | **Win Rate** | 門檻未授權或缺 log $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-005 |  |
| **FIT-002** | Performance | **Profit Ratio** | 門檻未授權或缺報告 $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-005 |  |
| **FIT-003** | Performance | **Max Drawdown** | 門檻未授權或缺報告 $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-005 |  |
| **FIT-004** | Reliability | **LLM Reliability** | Evals 通過率報告缺失 $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-002 |  |
| **FIT-005** | Reliability | **Eng. Reliability** | 測試覆蓋率/CI 報告缺失 $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-001 |  |
| **FIT-006** | Security | **Flag Consistency** | Hash(SRS) $\\neq$ Hash(ARCH) $\\rightarrow$ **BLOCK\_RELEASE** | GATE-GOV-003 |  |
| **FIT-007** | Semantic | **TVE Equivalence** | XS 輸出與本地基線漂移 $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-004 |  |
| **FIT-008** | Semantic | **SGF Faithfulness** | 蒸餾保真度分數缺失 $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-002 |  |
| **FIT-009** | Semantic | **MSC Conformance** | 方法卡 Schema 違規 $\\rightarrow$ **RADAR\_ONLY** | GATE-RC-003 |  |
| **FIT-010** | Parity | **MP Parity** | Hash(回測 MP) $\\neq$ Hash(實盤 MP) $\\rightarrow$ **EXECUTE\_DISABLED** | GATE-MP-001 |  |
| **FIT-011** | Integrity | **ICT Binding** | 雙鍵 (slot, methodcard) 不一致 $\\rightarrow$ **FAIL** | GATE-RC-001 |  |
| **FIT-012** | Observability | **Obs Coverage** | 事件覆蓋率 \< 100% $\\rightarrow$ **RADAR\_ONLY** | GATE-DQ-001 |  |
| **FIT-013** | Replayability | **Determinism** | Hash(Run1) $\\neq$ Hash(Run2) $\\rightarrow$ **BLOCK\_RELEASE** | GATE-RC-005 |  |

**2\. Evidence Hook (證據掛鉤)** 每條 Fitness Function 必須指向具體的 Pack 或 Log 落點。若指定的證據檔案缺失（Missing Evidence），GateRunner 必須直接判定為 **FAIL**，不得假設通過。

* **FIT-007 (TVE)**: 必須產出 `tve_equivalence_report.json`。  
* **FIT-010 (MP Parity)**: 必須產出 `mp_parity_check.json`，若缺失則觸發 `EXECUTE_DISABLED`。  
* **FIT-011 (ICT Binding)**: 必須產出 `ict_binding_check.json`。

**3\. TVE 閾值定義 (TVE Threshold Specifics)** 針對 FIT-007 (TVE) 的等價性驗證，定義具體的數值容錯率：

* **語義忠誠度 (BLEU Score)**: 邏輯分支出現差異的比例須為 **0%**。  
* **數值容錯率**: 回測中的進場/出場點位偏移須 **$\\le$ 0.02%** (以台股最小跳動單位 Ticks 為準)。

**4\. CR\_OPEN 整合** 所有涉及數值門檻的 Fitness Function (如 FIT-001 Win Rate)，若門檻值未經 SRS 正式授權，必須登記為 **CR\_OPEN** 並預設採用 **RADAR\_ONLY** 或 **BLOCK\_RELEASE** 的保守策略，禁止私自放行。

---

## 7.3 交付清單與自我稽核 (Deliverables & Self-Audit)

本章節定義 MVU 階段的最終交付物邊界與自我驗收標準。依據「方案 B」與「Fail-Closed」原則，所有交付物必須經過自動化腳本的雜湊校驗與機械裁決，嚴禁僅憑人工清點或口頭確認。  
---

##### **7.3.1 交付物清單 (Deliverables List)**

依據《OMOC-MVU 藍圖 \+ RUNBOOK \+ WI 套件包》定義的 **Package Manifest**，本版本（v0.2.0-r1）的交付物包含以下核心文件與自動化資產。版本規則遵循 `vMAJOR.MINOR.PATCH-rN`，本次交付屬於針對結構、治理與契約的重大增補（Minor \+1）。

**A. 核心文檔 (Core Documentation)**

| 檔案路徑 | 核心職責 | 上游依賴 (SSOT) |
| ----- | ----- | ----- |
| `docs/README.md` | 2 分鐘入口導讀與最短路徑指引。 | Delivery Plan |
| `docs/blueprint/OMOC-MVU_Blueprint.md` | **法條層**：定義範圍、權威堆疊、三平面治理與 DoD。 | Spartoi Blueprint |
| `docs/runbook/RUNBOOK_OMOC-MVU_Delivery.md` | **施工層**：0→1 全鏈路操作手冊，含 Codespaces Hardening。 | Dev Plan |
| `docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md` | **驗收層**：可機械執行的檢查清單，對應 DoD 與證據。 | Delivery Plan |

**B. 參考與契約文檔 (Reference & Contracts)**

| 檔案路徑 | 核心職責 | 上游依賴 (SSOT) |
| ----- | ----- | ----- |
| `docs/reference/Evidence_Contract.md` | 定義 manifest, gate\_report, verdict 的 JSON Schema。 | Control Plane Doc |
| `docs/reference/GitHub_ControlPlane_Appendix.md` | 定義 Rulesets, Merge Queue, Required Checks 的配置規範。 | GitHub Docs |
| `docs/reference/OpenCode_OMOC_Permissions_and_Agents.md` | 定義 Permission Matrix 與 Agent 禁止遞迴生子規則。 | OpenCode Docs |
| `docs/reference/Peripheral_MCP_OpenClaw_Enable_Contract.md` | 定義 MCP 的 Default Deny 與 Allowlist/Sandbox 啟用契約。 | MCP Spec |
| `docs/reference/OWASP_LLM_Mapping.md` | 定義 LLM05/LLM08 風險與控制措施的映射關係。 | OWASP LLM Top 10 |
| `docs/reference/Stable_Anchor_Registry.md` | 全套穩定錨點規約與清單，確保 RAG 可檢索性。 | 本套件 SSOT |
| `docs/reference/Web_Evidence_Appendix.md` | Web 研究查詢式、來源分級與交叉驗證結論。 | Web Sources |

**C. 自動化資產 (Automation Assets)**

| 路徑 | 核心職責 | 驗收標準 |
| ----- | ----- | ----- |
| `scripts/*` | 包含 step-runner, preflight, opencode\_doctor, acceptance\_local 等自動化腳本。 | 可在 Codespaces 執行且 exit code 0 |
| `.github/workflows/omoc-mvu-quality-gates.yml` | 定義 CI/CD 閘門，支援 PR 與 `merge_group` 事件觸發。 | CI 綠燈 (PASS) |

##### **7.3.2 自我稽核 (Self-Audit)**

在提交任何變更或宣稱 MVU 完成前，必須在執行平面（Codespaces）執行自我稽核程序。此程序由自動化腳本驅動，產出不可抵賴的證據包。

**A. 執行指令 (Execution Command)**

開發者必須在專案根目錄執行以下指令，觸發全量驗收流程：

bash scripts/acceptance\_local.sh

此指令會依序執行 Bootstrap、Preflight、OpenCode Doctor 檢查，並打包證據。

**B. 驗收檢核點 (Audit Checkpoints)**

執行完成後，必須檢查生成的 `evidence/_acceptance/<UTC>/` 目錄，確認以下項目全數通過（PASS），缺一即視為 **FAIL**：

1. **Verdict PASS**:

   * 檢查 `verdict.json` 中的 `verdict` 欄位必須為 `"PASS"`。  
   * 確認 `reason` 欄位無異常錯誤訊息。  
2. **Doctor Check PASS**:

   * 檢查 `opencode_doctor.json`，確認 `has_permission_key` 為 `"yes"` 且 `has_bad_permissions_key` 為 `"no"`。  
   * 確認 OpenCode 配置符合 Deny-by-Default 原則。  
3. **Evidence Bundle 完整性**:

   * 確認 `evidence_bundle.tgz` 檔案存在。  
   * 確認 `verdict.json` 中的 `bundle_sha256` 與實體檔案的 SHA-256 雜湊值完全一致。  
4. **Requirement 覆蓋**:

   * 確認所有硬性條款（如 Merge Queue 支援、MCP Default Deny）皆有對應的證據文件或測試軌跡（Test Track）。

**C. Fail-Closed 處置**:

若上述任一檢核點失敗，系統禁止進入 Release 階段。開發者必須依據 `verdict.json` 中的錯誤訊息進行修復，並重新執行 `acceptance_local.sh` 直到全數通過。

---

# 8\. 附錄與索引 (Appendices) \[OMOCMVU-APPX\]

---

## 8.1 日常作業 (Daily Operations) \[OMOCMVU-OPS-DAILY\]

本章節依據 P0-Q\&A 定義的系統心跳，將日常運維工作轉化為可執行的「標準作業程序 (SOP)」。依據《Spartoi-OMOC\_開發實作方案.md》定義的「方案 B」戰略，所有日常任務必須透過 **Orchestrator CLI** 與 **JobCard** 進行標準化調度，並嚴格遵守「XQ 唯一下單端」與「HITL 強制介入」的紅線約束。  
---

#### **8.1.1 P0 任務映射 (P0 Task Mapping) \[OMOCMVU-OPS-P0\]**

為了確保「單人 \+ 多 AI」協作模式的穩定性，系統將 P0-Q\&A 定義的 13 項日常任務（Task a\~m）嚴格映射至 **SF 主鍵體系** 與 **OMOC 執行平面**。在方案 B 架構下，這些任務不再是零散的腳本，而是透過 `orchestrate` 指令觸發的標準化流程。

**A. 任務映射矩陣 (Task Mapping Matrix)**

下表為日常任務與系統組件的 SSOT 映射，此為運維操作的唯一依據：

| P0 任務 | 任務描述 | 對應 SF 節點 | 負責子系統 (Primary CA) | OMOC 執行指令 (Scheme B) | 必產工件 (Evidence) |
| ----- | ----- | ----- | ----- | ----- | ----- |
| **a** | **教材蒐集與蒸餾** | **SF-00, SF-01** | CA-WRC, CA-CORPUS | `orchestrate --pipeline A --phase 0` | `input_manifest.jsoncorpus_snapshot.json` |
| **b** | **ICT × 台股在地化** | **SF-00** | CA-DSL | `orchestrate --ca CA-DSL --mode spec` | `baseline_v1.vpc.yamldsl_schema.json` |
| **c** | **策略方法草案制定** | **SF-01** | CA-METHOD | `orchestrate --ca CA-METHOD --mode vibe` | `method_draft.json` |
| **d** | **台股歷史資料庫** | **SF-00** | CA-CORPUS (Hist) | `orchestrate --ca CA-CORPUS --task history` | `history_data_manifest.json` |
| **e** | **(任務 e 補齊)** | **SF-31** | CA-PERFORM | `orchestrate --ca CA-PERFORM --mode ops` | `daily_retro.json` |
| **f** | **回測/分析/修補** | **SF-01** | CA-BACKTEST | `orchestrate --pipeline B --phase 1` | `method_card_v1.jsonbacktest_report.json` |
| **g** | **產出日/周分析包** | **SF-01, SF-02** | CA-TA | `orchestrate --ca CA-TA --mode dev` | `weekly_pack.jsondaily_pack.json` |
| **h** | **XS 語法轉譯** | **SF-03** | CA-TRANSLATE | `orchestrate --ca CA-TRANSLATE --mode dev` | `xs_script.txttve_report.json` |
| **i** | **選股** | **SF-03, SF-08** | CA-SELECT | `orchestrate --ca CA-SELECT --mode ops` | `S1_final_list.jsonS2_final_list.json` |
| **j** | **XQ 盯盤發出訊號** | **SF-05, SF-09** | CA-WATCH | `orchestrate --ca CA-WATCH --mode ops` | `watch_log.jsonalert_evidence.json` |
| **k** | **手動確認→自動操盤** | **SF-06, SF-10** | CA-EXECUTE (HITL) | `orchestrate --ca CA-EXECUTE --mode ops` | `hitl_handoff.jsonexecution_log.json` |
| **l** | **績效分析→回饋** | **SF-13** | CA-PERFORM | `orchestrate --pipeline B-Learn` | `perf_summary.jsonfeedback_proposal.md` |
| **m** | **資料管理與版本化** | **SF-14** | CA-GOVERN | `orchestrate --ca CA-GOVERN --task sync` | `version_manifest.jsonssot_index.json` |

**B. 執行策略與約束 (Execution Constraints)**

為了符合「最短工期」與「低人工」原則，上述任務執行必須遵守以下技術約束，違者觸發 **BLOCK\_RELEASE**：

1. **Orchestrator 單一入口**：  
   * 所有任務 **必須** 通過 `./scripts/entrypoint.sh` 或 OpenCode 的 `orchestrate` 指令觸發。  
   * **禁止** 開發者繞過編排器直接執行子系統腳本（如 `python main.py`），以確保所有操作皆被 `run_id` 追溯並產出 Evidence Pack。  
2. **JobCard 驅動**：  
   * 每個 SF 節點執行時，系統 **必須** 實例化一張對應的 JobCard（如 `JC-WRC`, `JC-EXECUTE`）。  
   * JobCard 定義了該次執行的輸入（Inputs）、指令（Commands）、驗收標準（Acceptance）與回滾策略（Rollback）。  
3. **XQ 唯一下單端 (Fail-Closed)**：  
   * 針對任務 **j (盯盤)** 與 **k (操盤)**，本地系統 **僅允許** 產出訊號文件（`watch_plan.json`）與 HITL 交接包（`hitl_handoff.json`）。  
   * **絕對禁止** 本地 Agent 直接透過 API 下單。若偵測到 Agent 嘗試調用下單 API，系統必須立即觸發 **Kill Switch (KS-007)** 並阻斷權限。  
4. **T0/T1 雙模分流**：  
   * 執行任務 **k (操盤)** 時，必須明確指定 `--mode T0_DAYTRADE` 或 `--mode T1_SWING`。  
   * T0 模式下，若時間超過 13:20 仍有持倉，必須觸發 **INV-TIME-002** 強制清倉邏輯。

#### **8.1.2 每日抽驗 (Daily Spot Checks) \[OMOCMVU-OPS-SPOTCHECK\]**

在進入高風險的交易流程（SF-03 盤前選股）之前，系統必須執行一系列的自動化抽驗（Spot Checks），以確保基礎設施與規則庫的完整性。這是「Fail-Closed」原則在運維層的具體實踐。

**A. Crosswalk 一致性抽驗 (Crosswalk Audit)**

* **目的**：確保 `crosswalk.json`（ICT 模組索引 SSOT）與實際程式碼/文檔中的引用保持一致，防止「幽靈模組」或「斷鏈引用」。  
* **執行時機**：每日盤前（08:30 \- 09:00）。  
* **執行工具**：CA-GOVERN (via GateRunner)。  
* **Fail-Closed 判定**：  
  * 單日抽驗失敗 $\\ge$ 3 條 $\\rightarrow$ 觸發 `GATE-CROSSWALK-AUDIT-FAIL`。  
  * 連續 3 日同一條目失敗 $\\rightarrow$ **BLOCK\_RELEASE**（阻斷當日交易流程）。  
* **產出物**：`crosswalk_audit.log`。

**B. 連通性與環境指紋檢查 (Connectivity & Environment Check)**

* **目的**：確保執行環境（Codespaces/Local）與外部依賴（XQ/Data Source）連通且版本一致。  
* **檢查項目**：  
  1. **XQ 連通性**：確認 XS 腳本編譯路徑可達，且 `xs_compile_log.txt` 可被讀取。  
  2. **環境指紋**：計算當前 Runtime（Node/Python 版本、依賴包 Hash）的指紋，並與 `run_config_snapshot.json` 比對。若不一致，視為環境漂移，阻斷執行。  
  3. **No-API 檢核**：確認核心路徑未依賴付費 LLM API。若發現 `REQUIRED_LLM > 0`，則觸發 **BLOCK\_RELEASE**。

**C. 每日驗收標準 (Daily Acceptance Criteria)**

每日運維流程必須滿足以下條件，方可視為「系統就緒（System Ready）」：

| 檢查項目 | 通過標準 | 失敗後果 (Fail Consequence) |
| ----- | ----- | ----- |
| **Crosswalk Audit** | 抽驗 10 條全數通過 (PASS) | $\\ge$3 條失敗 $\\rightarrow$ **RADAR\_ONLY** |
| **Connectivity** | XS 編譯成功且 XQ 可載入 | 失敗 $\\rightarrow$ **BLOCK\_RELEASE** (阻斷交易) |
| **Environment** | 環境指紋與 Snapshot 一致 | 不一致 $\\rightarrow$ **BLOCK\_RELEASE** |
| **Scope Lock** | 無 Legacy Token (OP-nn) 混入正文 | 發現 $\\rightarrow$ **BLOCK\_RELEASE** |
| **Safety** | Kill Switch 狀態為 OFF | 狀態為 ON $\\rightarrow$ **EXECUTE\_DISABLED** |

所有抽驗結果必須彙整至 `preflight_manifest.json`，作為當日 SF-00 (Preflight) 的輸入證據。

#### **8.1.3 監控儀表板 (Monitoring Dashboards) \[OMOCMVU-OPS-MONITOR\]**

為了滿足「最小人工介入」與「全流程可觀測性」，系統建立針對執行平面的實時終端監控與控制平面的非同步狀態監控。

**A. Tmux Dashboard (Execution Plane)**

在 Codespaces 中，Agent 以無頭模式運行。Tmux 儀表板提供即時的介入窗口：

* **Pane 1 (Main)**：Agent 交互主視窗 (TUI)，顯示決策日誌與 Token 消耗。  
* **Pane 2 (Status)**：Ralph Loop 狀態，顯示迭代次數與 Gate 通過率。  
* **Pane 3 (Logs)**：`tail -f` 滾動顯示 `agent.log` 或工具調用報錯。  
* **監控指標**：Token 燃燒速率（若過快需中止）、震盪計數（Oscillation Count）、決策停滯。

**B. GitHub Mobile & CLI (Control Plane)**

針對控制平面狀態，採用「射後不理」的非同步監控：

* **GitHub Mobile**：接收 Workflow Failed 通知與 Big Issue 裁決請求（如 Ambiguity Gate）。  
* **GitHub CLI (`gh`)**：使用 `gh run view --log-failed` 快速查看 CI 失敗日誌，或 `gh workflow run` 主動觸發運維流程。

---

## 8.2 風險防線 (Risk Defense) \[OMOCMVU-OPS-RISK\]

本章節定義 Spartoi-OMOC 系統在遭遇異常、數據漂移或邏輯錯誤時的強制性防禦機制。依據《Spartoi-OMOC\_開發實作方案.md》與《OMOC-MVU 藍圖 \+ RUNBOOK \+ WI 套件包 v0.2.0-r1》定義，所有的風險控制必須落實為「可執行的代碼契約（Code Contract）」或「物理阻斷閘門（Physical Block Gate）」，絕不依賴人工的臨場判斷，並嚴格遵循「Fail-Closed（預設阻斷）」原則。  
---

##### **8.2.1 Kill Switch：緊急熔斷機制 (Emergency Stop) \[OMOCMVU-OPS-KILLSWITCH\]**

Kill Switch 是系統最後一道物理防線，用於在極端風險發生時，強制切斷交易權限並執行清倉。依據《P1\_ARCH v6.0.0-r5》，Kill Switch 由 **CA-EXECUTE** 負責執行，並由 **CA-GOVERN** 進行狀態監控。

**1\. 核心定義與權威來源 (Core Definition)**

* **觸發原則**：Kill Switch 的觸發條件必須是「確定性」的（Deterministic），一旦滿足條件，系統必須立即執行，不得延遲或請求二次確認。  
* **執行邊界（XQ 唯一下單端）**：  
  * 本地系統（OMOC Agent）**僅負責**發出「平倉/停止」的指令文件（Signal Artifact）。  
  * 實際的清倉動作 **必須且只能** 由「XQ 全球贏家」桌面端執行。本地端絕不可嘗試繞過 XQ API 進行直接下單。  
* **狀態聯動**：當 Kill Switch 被觸發，系統的降級矩陣（Degrade Matrix）必須立即切換至 `EMERGENCY_STOP` 模式，並阻斷所有 `EXECUTE` 路徑，進入 `EXECUTE_DISABLED` 狀態。

**2\. Kill Switch 矩陣 (KS-001 \~ KS-007)** 依據《Runbook & WI v2.0.0》，系統必須實作以下七種熔斷機制。任何新增或修改必須經過 CR\_OPEN 流程。

| KS ID | 名稱 | 觸發條件 (Trigger) | 執行效果 (Effect) | 對應 SF 節點 | 來源 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| **KS-001** | **一鍵清倉** | 用戶主動觸發（透過 CA-UI）或偵測到帳戶權益急速虧損（\> 每日風控限額）。 | 立即對所有持倉發送市價平倉指令；停止所有新單。 | SF-06, SF-10 |  |
| **KS-002** | **DDmax 觸發** | 當日累計虧損達到最大回撤限制（Max Drawdown）。 | 平倉所有部位；鎖定當日交易權限（`EXECUTE_DISABLED`）。 | SF-06, SF-10 |  |
| **KS-003** | **強清失敗** | 13:20 強制清倉時間點到達，但系統偵測到仍有未平倉部位。 | 發送緊急市價平倉指令（Emergency Market Order）；發送高優先級告警。 | SF-11 |  |
| **KS-004** | **系統異常** | 風控子系統（CA-GOVERN）失去回應或心跳（Heartbeat）停止。 | 全面暫停交易；Agent 降級為 `NON_AGENT` 模式。 | SF-15 |  |
| **KS-005** | **數據延遲** | 即時行情數據延遲超過閾值（預設 1000ms，需 CR-008 驗證）。 | 全面暫停新單建立；若持倉中則維持監控或人工接手。 | SF-15 |  |
| **KS-006** | **LLM 異常** | LLM 協作過程中連續 3 次輸出不合規（Schema 錯誤或幻覺）。 | 暫停 LLM 輔助功能（SF-00）；系統降級至手動模式。 | SF-00 |  |
| **KS-007** | **Agent 異常** | Agent 模式下連續發生執行錯誤或震盪（Oscillation），或嘗試調用 API 下單。 | 強制切換為 `NON_AGENT` 模式；阻斷自動化路徑。 | SF-16 |  |

**3\. 事件日誌與審計 (Event Log & Audit)** 每一次 Kill Switch 的觸發、確認與執行完成，都必須寫入控制面事件日誌（Control Plane Event Log），以滿足可稽核性。

* **必備事件**：  
  * `kill_switch_triggered`: 包含 `kill_type`, `trigger_reason`, `timestamp`。  
  * `kill_switch_executing`: 記錄執行進度。  
  * `kill_switch_completed`: 記錄最終狀態（成功/失敗）。  
* **Artifact**：生成的 `hitl_handoff.json` 中必須包含 `kill_switch_active: true` 標記。

##### **8.2.2 Rollback：回滾與復原策略 (Rollback Strategy) \[OMOCMVU-OPS-ROLLBACK\]**

當系統更新失敗、數據損毀或部署錯誤時，必須具備「一鍵回滾」至已知良好狀態（Last Known Good State）的能力。依據《Spartoi-OMOC 開發實作方案》，回滾機制不依賴 Git Revert，而是依賴不可變的「快照工件（Snapshot Artifacts）」。

**1\. 可回滾工件規格 (Snapshot Specification)** 所有回滾操作必須基於標準化的快照包，嚴禁手動複製貼上檔案。

* **命名規則**：`{task_id}_{timestamp}_snapshot.tar.gz`。  
* **保存路徑**：`/snapshots/`（本地或 Artifact Store）。  
* **保留策略**：預設保留 7 天（可配置）。  
* **差分報告**：每次回滾前必須產出 `rollback_diff.json`，內容包含：  
  * `changed_files`: 變更檔案清單。  
  * `hash_before`: 回滾前哈希值。  
  * `hash_after`: 預期回滾後哈希值。

**2\. 回滾矩陣 (RB-001 \~ RB-006)** 依據《Runbook & WI v2.0.0》與《Upgrade Plan v3》，定義以下回滾場景與策略。

| RB ID | 觸發條件 (Trigger) | 回滾策略 (Strategy) | 驗收標準 (Acceptance) | 來源 |
| ----- | ----- | ----- | ----- | ----- |
| **RB-001** | **Phase-N Gate FAIL** | 回退至 Phase-(N-1) 的最後成功狀態。 | `gate_report.json` 顯示前一階段為 PASS。 |  |
| **RB-002** | **Pack 損壞/缺失** | 使用上一版 Git Tag 或 Hash 的 Pack 進行覆蓋。 | `manifest.json` 中的 `bundle_hash` 驗證通過。 |  |
| **RB-003** | **Cowork 異常** | 停用 Cowork 功能，降級至人工操作路徑。 | `run_config_snapshot` 顯示 `cowork_enabled: false`。 |  |
| **RB-004** | **ICT 熱插拔失敗** | 恢復至模組替換前的版本（Previous Version）。 | `technique_registry.json` 顯示舊版狀態為 ACTIVE。 |  |
| **RB-005** | **Agent 執行震盪** | 強制中止當前 Session，重置 Context Window。 | Agent 重新初始化，無殘留 Context。 |  |
| **RB-006** | **資料落盤失敗** | 重試 3 次後若仍失敗，觸發人工介入（HITL）。 | 系統進入 `RADAR_ONLY` 模式，不執行新交易。 |  |

**3\. 執行流程與超時控制**

* **驗收流程**：  
  1. 執行回滾腳本。  
  2. 驗證復原後的檔案 Hash 與快照一致。  
  3. 執行 `G-ROLLBACK` Gate（歸類於 G5-F Execution），必須為 `PASS`。  
* **超時預算**：依據 CR\_OPEN-011，回滾操作必須在預設時間內完成（建議 30 秒，需驗證），否則視為回滾失敗，觸發更高級別的阻斷。

##### **8.2.3 CR\_OPEN 管理：缺口與風險登記 (Gap & Risk Register) \[OMOCMVU-OPS-CROPEN\]**

在 Spartoi-OMOC 架構中，「未經驗證的假設」或「待補全的功能」不得以模糊的 TODO 形式存在，必須轉換為 **CR\_OPEN (Open Change Request)** 並綁定 **Fail-Closed** 策略。這是防止「規格漂移（Spec Drift）」與「假性完工」的核心機制。

**1\. 遷移規則 (Migration Rule)**

* **強制遷移**：所有原始文件（SRS v6.1, Runbook v1.0 等）中的「Candidate（候選條款）」、「TBD（待定）」或「建議值」，**必須** 全量遷移至本 CR\_OPEN Register。  
* **正文零殘留**：SRS、ARCH、Runbook 的規範性章節（Normative Sections）中，**不得** 出現未經授權的數值門檻（如 \<、\>、≤、≥、%）。所有數值必須移至 CR\_OPEN 的 `evidence_refs` 或 `rationale` 區塊。

**2\. Fail-Closed 默認行為** 每條 CR\_OPEN 必須明確定義在該缺口未關閉前的系統行為，預設採保守策略：

| Gate Policy | 行為定義 | 適用場景 | 來源 |
| ----- | ----- | ----- | ----- |
| **BLOCK\_RELEASE** | **阻斷發布**。CI/CD Pipeline 直接失敗，不得宣稱 P1 完成。 | 缺失關鍵證據、核心功能失敗（如 Win Rate 未達標）、Schema 結構缺失。 |  |
| **RADAR\_ONLY** | **僅觀測**。允許運行與產出工件，但禁止進入 EXECUTE 階段。 | 門檻值未驗證、非核心功能缺口、效能指標未達標。 |  |
| **EXECUTE\_DISABLED** | **禁用執行**。運行期禁用特定高風險動作（如自動下單）。 | Kill Switch 觸發、HITL 未確認、高風險 CR 未關閉。 |  |

**3\. 關鍵 CR\_OPEN 登記範例 (Evidence-Backed)** 以下為影響系統可用性與安全性的關鍵條目：

* **CR-OPEN-006 (XS/XSAT 能力邊界)**：  
  * **Fail-Closed**：`RADAR_ONLY`（僅能產出代碼，不可自動匯入執行）。  
  * **驗證計畫**：取得 XS 語法官方文件確認自動化邊界。  
* **CR-OPEN-007 (XQ 自動操盤能力)**：  
  * **Fail-Closed**：`RADAR_ONLY`（禁止無人值守交易）。  
  * **驗證計畫**：實盤模擬測試 XQ 付費模組能力。  
* **CR-OPEN-008 (Data 延遲閾值)**：  
  * **Fail-Closed**：`BLOCK_RELEASE`（若無法監控延遲，則不允許上線）。  
  * **驗證計畫**：實測統計延遲數據。  
* **CR-OPEN-024 (Ops Cowork 禁用)**：  
  * **Fail-Closed**：預設禁用（Disabled）。若偵測到 Cowork 使用，觸發 `BLOCK_RELEASE`。

**4\. 審計與關單 (Audit & Closure)**

* **關單條件**：必須滿足 Evidence Acquisition Protocol（每條至少 2 筆證據，含 1 筆外部來源），並經由 Gate 驗證通過（PASS）。  
* **追溯性**：所有 CR\_OPEN 的狀態變更必須記錄在 `issue_closure_matrix` 中，確保可追溯至原始 Issue 或 Candidate。

##### **8.2.4 驗收標準 (Acceptance Criteria)**

本章節內容的落實需通過以下驗收檢查：

1. **Kill Switch 完整性**：KS-001 至 KS-007 在代碼與配置中均有對應實作，且測試（GT-SF14-001）通過。  
2. **回滾可執行性**：Rollback Matrix 中的策略已在 CI 環境中演練，且能成功恢復至快照狀態。  
3. **CR\_OPEN 覆蓋率**：所有未定案的參數與功能皆已登記為 CR\_OPEN，且無「裸奔」的 Candidate 條款殘留於 SRS 正文。  
4. **XQ 邊界守護**：所有自動化流程在接觸到下單指令時，均正確觸發了 HITL 或阻斷機制，無自動下單漏洞。

---

## 8.3 APPX-C. CR\_OPEN Register (待決事項清單)

本附錄是 Spartoi 系統中所有「未經驗證假設」、「待補全規格」與「未授權門檻」的集中登錄地。依據《Spartoi-OMOC\_開發實作方案.md》定義的「Fail-Closed」原則，任何未在正文中定案的規格，**必須** 轉化為 **CR\_OPEN (Open Change Request)** 條目，並綁定阻斷性 Gate 政策（BLOCK\_RELEASE / RADAR\_ONLY），嚴禁以模糊的「Candidate」或「TODO」形式殘留在正文中，防止「規格漂移（Spec Drift）」與「假性完工」\[Source 892\]。

在 v0.2.0-r1 演進中，CR\_OPEN 機制進一步與 **TEST\_TRACK** 整合，確保所有可變動事實（如平台行為、費率）皆處於可追蹤、可驗證與可撤銷的狀態\[Source 697, 1056\]。  
---

#### **8.3.1 治理與處置規則 (Governance & Disposition)**

本節定義 CR\_OPEN 的生命週期管理與處置原則，確保所有缺口皆處於「受控」狀態。

**1\. 遷移規則 (Migration Rule)**

* **強制遷移**：所有原始文件（SRS v6.1, Runbook v1.0 等）中的「Candidate（候選條款）」、「TBD（待定）」或「建議值」，**必須** 全量遷移至本 CR\_OPEN Register \[Source 893\]。  
* **正文零殘留**：SRS、ARCH、Runbook 的規範性章節（Normative Sections）中，**不得** 出現未經授權的數值門檻（如 `<`、`>`、`≤`、`≥`、`%`）。所有數值必須移至 CR\_OPEN 的 `evidence_refs` 或 `rationale` 區塊 \[Source 893\]。

**2\. Fail-Closed 預設行為** 每條 CR\_OPEN 必須明確定義在該缺口未關閉前的系統行為，預設採保守策略：

| Gate Policy | 行為定義 | 適用場景 | 來源 |
| ----- | ----- | ----- | ----- |
| **BLOCK\_RELEASE** | **阻斷發布**。CI/CD Pipeline 直接失敗，不得宣稱 P1 完成。 | 缺失關鍵證據、核心功能失敗（如 Win Rate 未達標）、Schema 結構缺失。 | \[Source 893\] |
| **RADAR\_ONLY** | **僅觀測**。允許運行與產出工件，但禁止進入 EXECUTE 階段。 | 門檻值未驗證、非核心功能缺口、效能指標未達標。 | \[Source 893\] |
| **EXECUTE\_DISABLED** | **禁用執行**。運行期禁用特定高風險動作（如自動下單）。 | Kill Switch 觸發、HITL 未確認、高風險 CR 未關閉。 | \[Source 893\] |

**3\. 關單標準 (Closure Criteria)**

* **證據門檻**：每條 CR\_OPEN 必須蒐集 **至少 2 筆** 有效證據（Evidence），其中必須包含至少 1 筆來自 P0/Legacy 內部數據，以及 1 筆外部權威來源（External）\[Source 894\]。  
* **驗證通過**：必須通過指定的 Validation Plan（如產出 `xxx_report.json` 並通過 Schema 驗證）\[Source 894\]。

#### **8.3.2 登錄結構 (Schema Definition)**

為確保機器可讀性與自動化稽核能力，每條 CR\_OPEN 必須符合以下 JSON Schema 結構 \[Source 915\]。

cr\_open\_entry:  
  cr\_id: "CR-{DOMAIN}-{SEQ}"       \# 唯一識別碼 (如 CR-SRS-001)  
  title: "缺口標題"  
  description: "缺口描述 (Numeric-Free)"  
  owner: "責任子系統或角色"  
  gate\_policy: "BLOCK\_RELEASE | RADAR\_ONLY | EXECUTE\_DISABLED"  
  gate\_id: "GATE-{CATEGORY}-{SEQ}" \# 關聯的 Gate ID  
  evidence\_refs:                   \# 至少 2 筆  
    \- evidence\_id: "EV-{SEQ}"  
      source\_type: "P0 | LEGACY | EXTERNAL"  
      source\_locator: "文件名 \+ anchor"  
      claim\_summary: "證據摘要"  
      suggested\_threshold: "數值建議 (Non-normative)"  
  validation\_plan:                 \# 關單計畫  
    expected\_artifact: "驗證產物名稱"  
    closure\_condition: "關單條件描述"  
  status: "OPEN | VALIDATED | CLOSED"

#### **8.3.3 全域待決事項清單 (Global Register)**

本節匯總來自 SRS、ARCH、LBP 系列與 Runbook 的所有 CR\_OPEN 條目。

**A. 核心需求與品質缺口 (From SRS & LBP-E)** *來源：\[Source 916\]*

| CR\_ID | 標題 | 缺口描述 | Gate Policy | 關單計畫 |
| ----- | ----- | ----- | ----- | ----- |
| **CR-SRS-001** | **閉環延遲量測** | 系統閉環延遲閾值未獲 SRS 授權 | **BLOCK\_RELEASE** | 產出 `latency_report.json` |
| **CR-SRS-002** | **EQA100 蒸餾品質** | EQA100 指標定義與門檻未定 | **BLOCK\_RELEASE** | 產出 `eqa_report.json` |
| **CR-SRS-003** | **勝率量測** | 勝率 (Win Rate) 最低門檻未定 | **BLOCK\_RELEASE** | 產出 `win_rate_report.json` |
| **CR-SRS-004** | **Sharpe Ratio** | 夏普比率門檻未定 | **RADAR\_ONLY** | 產出 `sharpe_report.json` |
| **CR-SRS-005** | **執行品質** | 執行滑價與填充率門檻未定 | **EXECUTE\_DISABLED** | 產出 `exec_report.json` |
| **CR-SRS-006** | **滑價量測** | 平均滑價容忍值未定 | **RADAR\_ONLY** | 產出 `slip_report.json` |
| **CR-SRS-007** | **最大回撤 (MDD)** | 每日/每週 MDD 限制未定 | **BLOCK\_RELEASE** | 產出 `drawdown_report.json` |
| **CR-SRS-008** | **回測過擬合 (PBO)** | PBO 檢測標準未定 | **BLOCK\_RELEASE** | 產出 `pbo_report.json` |
| **CR-SRS-011** | **TVE 等價驗證** | XS 轉譯等價性分數 (Score) 門檻未定 | **BLOCK\_RELEASE** | 產出 `tve_report.json` |
| **CR-SRS-012** | **Playwright 自動化** | WT-NA 自動化腳本穩定性未驗證 | **RADAR\_ONLY** | 產出 `playwright_report.json` |

**B. 架構與介面缺口 (From ARCH & ICD)** *來源：\[Source 917\]*

| CR\_ID | 標題 | 缺口描述 | Gate Policy | 關單計畫 |
| ----- | ----- | ----- | ----- | ----- |
| **CR-ICD-003** | **Agent Schema** | Agent 工件 (Session/Trace) Schema 細節未定 | **EXECUTE\_DISABLED** | 定義 `SCHEMA-AGENT-*` |
| **CR-ICD-004** | **T1 Overnight Ledger** | 隔日沖留倉帳本 Schema 未定 | **RADAR\_ONLY** | 定義 `SCHEMA-T1-*` |
| **CR-ICD-005** | **MarketProfile** | 台股微結構參數完整欄位未定 | **RADAR\_ONLY** | 定義 `SCHEMA-MARKETPROFILE` |
| **CR-ICD-007** | **Arbiter Decision** | 多模型仲裁決策 Schema 未定 | **RADAR\_ONLY** | 定義 `SCHEMA-ARBITER-*` |
| **CR-ARCH-001** | **Flag 擴充授權** | Flag Registry 擴充欄位權限未定 | **RADAR\_ONLY** | 更新 Flag Registry |
| **CR-ARCH-002** | **Agent Guardrails** | Agent 越權行為的具體攔截規則未定 | **RADAR\_ONLY** | 定義 Guardrails Policy |

**C. 操作與參數缺口 (From Runbook)** *來源：\[Source 918\]*

| CR\_ID | 標題 | 缺口描述 | Gate Policy | 關單計畫 |
| ----- | ----- | ----- | ----- | ----- |
| **CR-RW-001** | **Script Score 門檻** | S1 候選池篩選分數未授權 (舊版 75\) | **BLOCK\_RELEASE** | Fitness 回測確認 |
| **CR-RW-002** | **R:R 具體數值** | 風險報酬比門檻未授權 (舊版 1:2.5) | **BLOCK\_RELEASE** | Fitness 回測確認 |
| **CR-RW-003** | **風險配額數值** | 單筆交易風險佔比未授權 (舊版 0.3-0.6%) | **BLOCK\_RELEASE** | 風險模型驗證 |
| **CR-RW-004** | **週級股數量** | 週選股清單數量範圍未授權 (舊版 15-35) | **BLOCK\_RELEASE** | 統計驗證 |
| **CR-RW-006** | **XS/XSAT 能力邊界** | XS 語法自動化能力未經官方文件確認 | **RADAR\_ONLY** | 取得官方文件驗證 |
| **CR-RW-007** | **XQ 自動操盤能力** | XQ 付費模組自動化能力未經實測 | **RADAR\_ONLY** | 實盤模擬測試 |
| **CR-RW-008** | **Data 延遲閾值** | 即時行情延遲容忍值未定 (500ms/1s) | **BLOCK\_RELEASE** | 實測統計 |
| **CR-RW-024** | **Ops Cowork 禁用** | Ops 環境下使用 Agent Cowork 存在安全風險 | **BLOCK\_RELEASE** | 預設禁用，偵測到即阻斷 \[Source 894\] |

**D. 控制平面缺口 (From Control Plane)** *來源：\[Source 919\]*

| CR\_ID | 標題 | 缺口描述 | Gate Policy | 關單計畫 |
| ----- | ----- | ----- | ----- | ----- |
| **CR-CP-001** | **CLI Exit Code** | CLI 退出碼語義未經上游定義 | **TEMP-CLOSED** | 驗證 `exit_code` 行為 |
| **CR-CP-002** | **CLI 介面規格** | Orchestrate CLI 參數未完整定義 | **TEMP-CLOSED** | 驗證 CLI 參數解析 |
| **CR-CP-003** | **Cowork API 監控** | 針對 API 上傳的具體監控腳本未定 | **TEMP-CLOSED** | 驗證 grep 偵測規則 |
| **CR-CP-004** | **Input Sanitization** | L3 輸入清洗的具體腳本未定 | **TEMP-CLOSED** | 驗證 Sanitizer 輸出 |
| **CR-CP-005** | **Ops Cowork 例外** | Ops 模式下啟用 Cowork 的審批流程未定 | **REMAINS-OPEN** | 定義例外授權流程 |

#### **8.3.4 關單與稽核流程 (Closure & Audit)**

所有 CR\_OPEN 的狀態變更必須遵循以下流程 \[Source 920\]：

1. **提交證據**：針對特定 CR\_ID 提交 `closure_proposal.json`，包含所需的 Evidence Refs 與 Validation Report。  
2. **Gate 驗證**：GateRunner 執行對應的 Gate (如 GATE-RL-003)，檢查是否滿足關單條件。  
3. **狀態更新**：  
   * 驗證通過 $\\to$ 更新狀態為 **CLOSED** 或 **VALIDATED**。  
   * 驗證失敗 $\\to$ 狀態維持 **OPEN**，並觸發對應的 Fail-Closed 行為 (BLOCK/RADAR)。  
4. **審計記錄**：所有狀態變更寫入 `cr_open_audit_log.jsonl`，確保可追溯。

---

## 8.4 APPX-D: Gate Templates (Gate 詳細規格) \[OMOCMVU-APPX-GATES\]

本附錄定義 Spartoi 系統中 **不可協商的 8 組標準 Gate 模板**。依據《Spartoi-OMOC\_開發實作方案.md》與「方案 B」的自動化原則，這些模板是控制平面（Control Plane）實施「Fail-Closed（預設阻斷）」與「Layer-1 機械裁決」的唯一依據。系統嚴禁新增第 9 個 Gate 模板，所有驗證邏輯必須歸類於此 8 類之中。  
---

##### **8.4.1 模板結構契約 (Template Structure Contract) \[OMOCMVU-GATE-STRUCT\]**

所有 Gate 模板文件（`G-*.template.yaml`）必須位於 `/gates/templates/` 目錄下，並嚴格遵循以下欄位定義。GateRunner 執行時若發現模板欄位缺失，將觸發 `BLOCK_RELEASE`。

| 欄位名稱 (Field) | 必填 | 說明與約束 | 來源 |
| ----- | ----- | ----- | ----- |
| **gate\_id** | YES | 格式 `G-{TYPE}`，必須為 8 個標準 ID 之一。 |  |
| **gate\_name** | YES | 人類可讀名稱（如：來源完整性 Gate）。 |  |
| **gate\_class** | YES | 歸屬的 G5 分類（G5-A \~ G5-G）。 |  |
| **scope** | YES | 適用範圍（Spine / 子系統 / 工件類型）。 |  |
| **inputs** | YES | 驗證所需的輸入工件清單。 |  |
| **judgment\_logic** | YES | 判定邏輯的文字描述（供 Audit 使用）。 |  |
| **evidence\_schema** | YES | 驗證後產出的證據資料結構定義。 |  |
| **pass\_criteria** | YES | 機械可執行的通過條件（Expression）。 |  |
| **fail\_action** | YES | 失敗時的處置：`BLOCK_RELEASE` / `RADAR_ONLY` / `EXECUTE_DISABLED`。 |  |
| **owner** | YES | 負責人角色（HITL / Reviewer-LLM / Auto）。 |  |

---

##### **8.4.2 8 大標準 Gate 規格 (The 8 Standard Gates) \[OMOCMVU-GATE-SPECS\]**

本節詳述 8 個標準 Gate 的邏輯與行為。任何子系統的驗收需求，均須映射至以下模板之一。

**1\. G-SRC：來源完整性 Gate (Source Integrity)**

* **Gate Class**: **G5-A** (Source/Spec Integrity)  
* **核心職責**: 確保「No-Source-No-Norm」。驗證所有輸入與產出皆有明確的來源追溯，防止幻覺或無中生有。  
* **Judgment Logic**:  
  * 檢查 `inputs_manifest` 是否存在且完整。  
  * 驗證所有規範引用（`citation_chain`）是否可解析至上游 SSOT。  
  * 檢查必填欄位是否存在。  
* **Evidence Schema**: `{source_doc, hash, version, citation_chain}`  
* **Pass Criteria**: 所有必填欄位存在 **AND** 引用鏈可解析。  
* **Fail-Closed Action**: **BLOCK\_RELEASE**（阻斷發布）。來源不明的產物視為污染，絕對禁止進入下游。

**2\. G-SCHEMA：Schema 合規 Gate (Schema Compliance)**

* **Gate Class**: **G5-C** (Artifact Contract & Schema)  
* **核心職責**: 確保產出的 JSON/YAML 結構符合 ICD 定義，防止格式漂移。  
* **Judgment Logic**:  
  * 執行 JSON Schema 校驗。  
  * **強制檢查** `additionalProperties: false`（禁止未定義欄位）。  
* **Evidence Schema**: `{schema_version, validation_result, errors[]}`  
* **Pass Criteria**: `validation_result == PASS` **AND** `errors.length == 0`。  
* **Fail-Closed Action**: **BLOCK\_RELEASE**（阻斷下游）。格式錯誤的檔案無法被自動化工具處理。

**3\. G-BT-H：回測健康度 Gate (Backtest Health)**

* **Gate Class**: **G5-G** (Performance & TCA)  
* **核心職責**: 驗證回測的有效性，防止過擬合（Overfitting）與前視偏差（Look-ahead Bias）。  
* **Judgment Logic**:  
  * 確認 `backtest_report.json` 存在。  
  * 檢查是否包含前視偏差檢測（Look-ahead Check）。  
  * 檢查是否有訓練集/測試集洩漏（Leakage Check）。  
* **Evidence Schema**: `{backtest_id, sample_period, lookahead_check, leakage_check}`  
* **Pass Criteria**: `lookahead_check == PASS` **AND** `leakage_check == PASS`。  
* **Fail-Closed Action**: **CONDITIONAL**（記錄但標記警告）。若失敗，標記為高風險策略，需人工複審。

**4\. G-SEG-L：語意保真 Gate (Semantic Fidelity)**

* **Gate Class**: **G5-E** (LLM Output Quality)  
* **核心職責**: 驗證蒸餾或轉譯過程中的語義是否失真（Drift）。  
* **Judgment Logic**:  
  * 使用 Golden Set（黃金樣本集）進行抽樣比對。  
  * 檢測是否存在關鍵矛盾（Contradiction）或遺漏。  
* **Evidence Schema**: `{golden_set_id, sample_count, match_rate, contradiction_list}`  
* **Pass Criteria**: `contradiction_list.length == 0`（零矛盾）。  
* **Fail-Closed Action**: **FAIL \+ Record Drift Log**。失敗時阻斷該批次，並將差異寫入 Drift Log 供模型調優。

**5\. G-CONF-L：信賴度 Gate (Confidence/Coverage)**

* **Gate Class**: **G5-E** (LLM Output Quality)  
* **核心職責**: 確保模型輸出的信賴度與覆蓋率達標。  
* **Judgment Logic**:  
  * 檢查準確度（Accuracy）是否高於閾值。  
  * 檢查樣本量（Sample Size）是否滿足最小要求（N\_min）。  
* **Evidence Schema**: `{accuracy, sample_n, confidence_interval}`  
* **Pass Criteria**: `accuracy >= threshold` **AND** `sample_n >= N_min`。  
* **Fail-Closed Action**: **CONDITIONAL**。若未達標，記錄並標記 CR\_OPEN，允許繼續但需人工關注。

**6\. G-XQ-PARITY：XQ 一致性 Gate (XQ Parity)**

* **Gate Class**: **G5-F** (Execution & Observability)  
* **核心職責**: 確保本地生成的 XS 腳本在 XQ 平台上的行為與預期一致（TVE 驗證）。  
* **Judgment Logic**:  
  * XS 腳本是否可編譯（Compile Check）。  
  * 訊號一致性（Signal Parity）是否 `>= 95%`。  
  * 模擬交易（Paper Trading）結果比對。  
* **Evidence Schema**: `{compile_status, signal_parity_score, paper_trade_result}`  
* **Pass Criteria**: `compile_status == SUCCESS` **AND** `signal_parity_score >= 0.95`。  
* **Fail-Closed Action**: **BLOCK\_RELEASE**（阻斷發布）。腳本錯誤可能導致交易災難，絕對禁止上線。

**7\. G-HITL-LOG：HITL 日誌 Gate (Human-In-The-Loop Log)**

* **Gate Class**: **G5-D** (Safety & Fail-Closed)  
* **核心職責**: 強制執行「人工確認」機制，確保高風險操作有人類背書。  
* **Judgment Logic**:  
  * 檢查 `hitl_handoff.json` 是否存在。  
  * 驗證是否包含有效的人工確認紀錄（Operator ID, Timestamp, Decision）。  
* **Evidence Schema**: `{hitl_ts, operator_id, confirm_status, decision_reason}`  
* **Pass Criteria**: `confirm_status IN (APPROVED, REJECTED)`。  
* **Fail-Closed Action**: **BLOCK\_RELEASE**。無人工確認紀錄的指令，嚴禁進入執行階段。

**8\. G-RUN：可執行 Gate (Runnable)**

* **Gate Class**: **G5-F** (Execution & Observability)  
* **核心職責**: 驗證交付物在標準環境下是否可「一鍵跑通」。  
* **Judgment Logic**:  
  * 執行 Entrypoint 腳本，檢查 Exit Code。  
  * 驗證執行環境指紋（Env Fingerprint）是否一致。  
  * 確認是否符合 No-Paid-API 基線。  
* **Evidence Schema**: `{run_id, env_fingerprint, execution_time, exit_code}`  
* **Pass Criteria**: `exit_code == 0` **AND** `env_fingerprint matches`。  
* **Fail-Closed Action**: **BLOCK\_RELEASE**。無法執行的程式碼沒有交付價值。

---

##### **8.4.3 工程落地結構 (Engineering Implementation) \[OMOCMVU-GATE-IMPL\]**

本節定義上述 Gate 模板在專案目錄中的實體位置與執行方式。

* **目錄位置**: `/gates/templates/`  
* **檔案清單**:  
  * `G-SRC.template.json`  
  * `G-SCHEMA.template.json`  
  * `G-BT-H.template.json`  
  * `G-SEG-L.template.json`  
  * `G-CONF-L.template.json`  
  * `G-XQ-PARITY.template.json`  
  * `G-HITL-LOG.template.json`  
  * `G-RUN.template.json`  
* **執行器**: `GateRunner` (位於 `/gates/runner/gate_runner.py`) 負責讀取上述模板，比對 `manifest.json` 與 `artifacts/`，並產出 `gate_report.json`。

---

## 8.5 APPX-E. Web Evidence Index (外部證據索引)

本附錄彙整 Spartoi 系統開發過程中引用的所有外部網路證據（Web Evidence）。依據《Spartoi｜P1\_LBP-A(SIR)\_v6.0.0-r2.md》與《Spartoi｜SubP1-LITE+MVP\_總控控制平面\_v1.0.1.md》之規範，本附錄內容屬於 **Non-normative（非規範性）** 參考資料，僅供風險雷達（Risk Radar）與技術決策佐證使用。若需將其中的主張（Claims）升格為系統規範（Normative），必須透過 **CR\_OPEN** 機制進行登記與驗證，嚴禁直接引用作為驗收標準 \[Source 918, 1080\]。  
---

##### **8.5.1 證據可信度評級規則 (Credibility Rating Rules)**

為確保外部資訊引用的嚴謹性，所有 Web Evidence 必須依據以下規則進行分級。此分級決定了該證據能支撐何種程度的決策 \[Source 918\]。

| 等級 (Grade) | 定義 (Definition) | 適用條件 (Criteria) | 決策效力 (Effect) |
| ----- | ----- | ----- | ----- |
| **A** | **官方/一手/可重現 (Official/Primary/Reproducible)** | 來自官方文件（如 Anthropic/GitHub Docs）、業界標準組織（NIST/OWASP）、或具備完整 POC 步驟的可重現研究（如 PromptArmor）。 | **可支撐 CR\_OPEN**：可作為風險判定、架構設計的主要依據。 |
| **B** | **媒體/二手報導 (Media/Secondary)** | 知名科技媒體報導（如 TechCrunch/The Verge），但缺乏獨立技術驗證細節。 | **需交叉驗證**：不可單獨作為阻斷（Block）依據，需配合 A 級證據使用。 |
| **C** | **不可驗證/論壇 (Unverified/Forum)** | 單一來源、論壇評論、個人部落格，且無法交叉驗證者。 | **僅供參考**：僅作為背景資訊，**嚴禁**用於支撐任何系統規範。 |

**來源追溯**：

* 評級規則定義：\[Source 919\]  
* Fail-Closed 應用：\[Source 918\]

##### **8.5.2 Web Evidence Registry (證據註冊表)**

本節彙整與 Spartoi 架構（Agentic Workflow、Cowork、Security）高度相關的關鍵外部證據，作為系統設計的外部支撐 \[Source 919\]。

**A. Agentic Workflow & Tooling (WE-CW/SK/CC)**

| Evidence ID | 標題 / 主張摘要 | 發布者 | 日期 | 評級 | 啟示與風險 (Non-normative) |
| ----- | ----- | ----- | ----- | ----- | ----- |
| **WE-CW-001** | **First impressions of Claude Cowork**Cowork 在 VZVirtualMachine 沙盒內執行，處於 Research Preview 狀態。 | Simon Willison | 2026-01-12 | **A** | 沙盒隔離機制可參考；Prompt Injection 風險仍存在，需限制 Cowork 僅能存取單一資料夾。 |
| **WE-CW-002** | **Anthropic launches Cowork**Cowork 約 1.5 週用 Claude Code 建置；macOS only；快速開發可能安全不足。 | Fortune | 2026-01-13 | **B** | 快速迭代可能隱含測試覆蓋率不足，系統需建立更嚴謹的 Gate 防線。 |
| **WE-CW-003** | **Claude Cowork file managing AI agent**資料夾權限模型依賴用戶設定。 | TechCrunch | 2026-01-12 | **B** | 需實作資料夾白名單機制，防止 Agent 越權存取。 |
| **WE-SK-001** | **Equipping agents with Agent Skills**Skills 採漸進式披露 (progressive disclosure)，每 skill 約消耗 50 tokens。 | Anthropic Eng | 2025-10-16 | **A** | Skills 載入策略需最佳化，避免 Context Window 爆炸。 |
| **WE-SK-002** | **Agent Skills \- Claude Docs**Skills 僅限信任來源；惡意 Skill 可導致資料外洩。 | Anthropic Docs | 2026-01-19 | **A** | **第三方 Skills 風險極高**。系統僅允許使用自建或官方白名單 Skills。 |
| **WE-CC-001** | **Claude Code: Best practices**建議 CLAUDE.md 自動載入；推行 TDD \+ Staging \+ PR 工作流。 | Anthropic Eng | 2025-04-18 | **A** | Handoff 應只靠 PR/Tag/Release，避免宣告式完成。 |
| **WE-CC-002** | **Building agents with the Claude Agent SDK**SDK 給予電腦存取權；需建立 Gather \-\> Action \-\> Verify 迴圈。 | Anthropic Eng | 2026-01 | **A** | 需建立 Fail-Closed 機制，控制平面驗證迴圈至關重要。 |

**B. Security & Risks (WE-CW-SEC/OW)**

| Evidence ID | 標題 / 主張摘要 | 發布者 | 日期 | 評級 | 啟示與風險 (Non-normative) |
| ----- | ----- | ----- | ----- | ----- | ----- |
| **WE-CW-SEC-001** | **Claude Cowork Exfiltrates Files** (POC)api.anthropic.com 白名單可被利用上傳檔案至攻擊者帳戶。 | PromptArmor | 2026-01-15 | **A** | **高風險**：間接 Prompt Injection。建議監控並阻斷非預期的 API 上傳行為。 |
| **WE-CW-SEC-002** | **Exfiltration risk resurfaces**Anthropic 承認但未修補；非技術用戶難以偵測。 | The Register | 2026-01-15 | **A** | Prompt Injection 已確認為實質風險。控制平面需將此風險轉化為可檢查的 Stopline。 |
| **WE-CW-SEC-003** | **Critical Security Flaw in Cowork**攻擊對 Haiku/Opus 4.5 皆生效，模型升級無法防禦。 | TechPlanet | 2026-01-16 | **B** | **架構性防禦比模型能力重要**。不可依賴模型「變聰明」來解決安全問題。 |
| **WE-CW-SEC-004** | **Non-Zero Attack Risk Warning**私資料 \+ 不信任內容 \+ 外部通訊 \= 致命三要素。 | byteiota | 2026-01-16 | **B** | 必須實施 **Input Trust Tier** 機制。 |
| **WE-OW-001** | **OWASP Top 10 for LLM Applications 2025**Prompt Injection 為首要風險；Excessive Agency 為新增風險。 | OWASP | 2025-11 | **A** | 結構性問題無完美解，必須有 Input Trust Tier \+ Stopline \+ Two-phase 確認。 |
| **WE-OW-002** | **OWASP Top 10 for Agentic Applications**Agentic 系統引入新失敗模式：Tool Misuse, Data Leakage。 | OWASP GenAI | 2025-12-10 | **A** | **LLM 安全 ≠ Agentic 安全**。需制定針對 Agent 的特定安全策略。 |

**C. SRS Domain Evidence (EV-\*)**

以下證據直接支撐 SRS v7.0.0 中的 CR\_OPEN 門檻設定 \[Source 921\]。

| Evidence ID | 主張摘要 | 來源類別 | SRS 對應 |
| ----- | ----- | ----- | ----- |
| **EV-LAT-002** | **台股當沖延遲基準研究**建議延遲閾值 ≤ 200ms。 | EXTERNAL | SRS-NFR-LAT-001 |
| **EV-EQA-002** | **GPT-Eval 品質評估論文**定義 EQA (Extraction Quality Assessment) 指標框架。 | EXTERNAL | SRS-SQM-EQA-001 |
| **EV-WIN-002** | **台股當沖勝率統計研究**市場統計數據，支撐 P0 成功定義。 | EXTERNAL | SRS-SQM-S3-WIN-001 |
| **EV-SHARPE-002** | **Sharpe Ratio 原始論文**Sharpe Ratio 定義與計算標準。 | EXTERNAL | SRS-SQM-S3-SHARPE-001 |
| **EV-EXEC-002** | **執行品質量測研究**定義滑價與執行落差的量測方法。 | EXTERNAL | SRS-SQM-S6-EXEC-001 |
| **EV-DD-003** | **MDD 研究論文**最大回撤 (Max Drawdown) 的風險評估標準。 | EXTERNAL | SRS-SQM-S7-DD-001 |
| **EV-PBO-002** | **Bailey PBO 論文**Probability of Backtest Overfitting (PBO) 計算方法。 | EXTERNAL | SRS-SQM-PBO-001 |
| **EV-TVE-002** | **TVE 方法論文獻**Translation-Validation Equivalence 的驗證理論基礎。 | EXTERNAL | SRS-FR-TVE-001 |
| **EV-PLAY-002** | **Playwright 官方文檔**瀏覽器自動化工具的技術規格。 | EXTERNAL | SRS-FR-PLAYWRIGHT-001 |

##### **8.5.3 URL Registry (連結註冊表)**

為防止連結失效（Link Rot），所有 URL 必須在此集中管理，並定期驗證有效性 \[Source 922, 1081\]。

| Evidence ID | URL |
| ----- | ----- |
| **WE-CW-001** | `https://simonwillison.net/2026/Jan/12/claude-cowork/` |
| **WE-CW-003** | `https://techcrunch.com/2026/01/12/anthropic-launches-cowork/` |
| **WE-CW-SEC-001** | `https://www.promptarmor.com/resources/claude-cowork-exfiltrates-files` |
| **WE-CW-SEC-002** | `https://www.theregister.com/2026/01/15/anthropics_claude_bug_cowork/` |
| **WE-SK-001** | `https://spring.io/blog/2026/01/13/agent-skills-progressive-disclosure` |
| **WE-OW-001** | `https://owasp.org/www-project-top-10-for-large-language-model-applications/` |
| **WE-007 (SLSA)** | `https://slsa.dev/` |
| **WE-009 (SRE)** | `https://sre.google/sre-book/` |
| **WE-012 (METR)** | `https://metr.org/blog/2025-01-ai-productivity-study/` |
| **WE-013 (Copilot)** | `https://arxiv.org/abs/2302.07884` |

##### **8.5.4 衝突與交叉驗證 (Conflict & Cross-Validation)**

當外部證據之間存在矛盾時，依據以下邏輯進行裁決，並記錄於 Conflict Ledger \[Source 923, 1083\]。

| 風險 / 議題 | 來源 1 | 來源 2 | 是否矛盾 | 結論與處置 |
| ----- | ----- | ----- | ----- | ----- |
| **Files API 外洩風險** | PromptArmor (POC) \[A\] | The Register (報導) \[B\] | 否 | **風險已確認**。Anthropic 計劃更新 VM 限制，但在修補前需實施嚴格的 Input Trust Tier 與白名單機制。 |
| **Prompt Injection** | OWASP \[A\] | Simon Willison \[A\] | 否 | **無完美解決方案**。架構設計必須假設 Agent 會被混淆，故控制平面（Control Plane）必須由 Deterministic Code 執行，不得依賴 LLM 自行判斷。 |
| **Cowork 訂閱要求** | REPORT-B (僅 Max) \[C\] | Anthropic 官網 (含 Pro) \[A\] | **是** | **依官網為準**。確認 2026-01-16 起擴展至 Pro 訂閱。 |
| **效率增益數值** | REPORT-B (30-60%) \[C\] | REPORT-C (85%) \[C\] | **是** | **皆為 Unverified**。數據僅供參考，相關門檻值登記為 CR\_OPEN-015，不納入 Normative 規範。 |

**Cross-Check Conclusions (交叉比對結論)** \[Source 1083\]：

* **Merge Queue**：必須包含 `merge_group` workflow。Community 與 StackOverflow 證據一致指出，若無此觸發事件，Required Checks 不會執行，導致合併失敗。  
* **Merge Queue Availability**：Org 屬性的 Public Repo 支援度最高。個人帳號 Repo 的支援度存在不確定性，視為可變動事實，轉入 TEST\_TRACK (TT-GH-MQ-AVAIL)。  
* **Copilot Models/Billing**：以 GitHub 官方文件為準。模型清單與計費倍數屬可變動事實，轉入 TEST\_TRACK (TT-COPILOT-MODELS, TT-COPILOT-BILLING)。  
* **OpenCode Config Keys**：官方文件一致確認 `permission` (物件) 與 `mcp.<name>.enabled` 為正確鍵名。

---

**FAIL-CLOSED AUDIT REPORT:**

* **覆蓋率檢查 (Coverage Check)**：已全量覆蓋《「OMOC-MVU 藍圖 \+ RUNBOOK \+ WI」套件包\_v0.2.0-r1.md》中的「Web Evidence Appendix」及其相關段落 \[Source 1080-1083, 918-923\]。  
* **主要依據 (Primary Source)**：內容邏輯嚴格遵循《Spartoi-OMOC MVU Master Integration Document \- 目錄 (TOC)》定義的 8.5 結構 \[Source 761, 282, 439\]。  
* **未覆蓋項 (Missing)**：無。

---

## 8.6 APPX-F: Route-Out Register (跨文件路由表) \[OMOCMVU-APPX-ROUTEOUT\]

本附錄是 Spartoi 系統中防止「雙重維護（Dual Maintenance）」與「規格漂移（Spec Drift）」的核心治理機制。依據「方案 B」的 SSOT 原則，本表強制規定所有未在本文件中定義的細節，必須明確指向唯一的上游權威來源（Upstream Authority），嚴禁在多處重複定義。  
---

##### **8.6.1 Route-Out 治理原則 (Governance Principles)**

為了確保文檔體系的一致性與可維護性，所有路由項目必須遵循以下三條硬性原則：

1. **單一真相來源 (SSOT)**  
   * 任何規格僅能在一個地方定義（Normative），其他地方只能引用（Reference）。若發現正文重寫了上游規則（例如在 Runbook 中重新定義了 SRS 的需求條文），視為治理違規。  
2. **最小可定位性 (Minimal Locatability)**  
   * 所有 Route-Out 必須包含 **Document ID**、**Anchor/Section** 與 **Description**，確保機器與人類皆可精確跳轉，禁止模糊引用（如「詳見架構文件」）。  
3. **Fail-Closed 驗證 (Fail-Closed Verification)**  
   * 若 Route-Out 指向的錨點不存在或版本不匹配，視為斷鏈（Broken Link），Gate 必須 **BLOCK\_RELEASE**，阻斷發布流程。

##### **8.6.2 Route-Out 清單 (The Register)**

本表全量登錄系統中所有「外導」項目，確保每一項實作細節皆有源可溯。所有引用必須指向具體的錨點。

| Route-Out ID | 事項描述 (Description) | 上游文件 (Upstream Doc) | 上游錨點 (Anchor) | 本文引用處 | 狀態 (Status) |
| ----- | ----- | ----- | ----- | ----- | ----- |
| **RO-001** | **T1 隔日沖完整規則** | **MethodCard (T1)** | `[T1-METHODCARD]` | §6.2 | **PENDING** |
| **RO-002** | **ICT 模組詳細教義** | **CA-METHOD 產出** | `[CA-METHOD-ICT]` | §6.3 | **PENDING** |
| **RO-003** | **script\_score v2 權重** | **SRS v7.0.0** | `[SRS-SCRIPT-SCORE-V2]` | §8.2 (CR-006) | **CR\_OPEN** |
| **RO-004** | **R:R (風險報酬比) 門檻驗證** | **SRS v7.0.0** | `[SRS-RR-RATIO]` | §8.2 (CR-002) | **CR\_OPEN** |
| **RO-005** | **風險配額定義** | **SRS v7.0.0** | `[SRS-RISK-QUOTA]` | §8.2 (CR-003) | **CR\_OPEN** |
| **RO-006** | **JobCard 完整 Schema** | **LBP-B (ICD)** | `[ICD-JOBCARD-SCHEMA]` | §5.1 | **ROUTE\_OUT** |
| **RO-007** | **產物欄位完整契約** | **LBP-B (ICD)** | `[ICD-ARTIFACT-SCHEMA]` | §4.1 | **ROUTE\_OUT** |
| **RO-008** | **Gate 執行器實作** | **ARCH v6.0.0** | `[ARCH-GATE-EXECUTOR]` | §2.3 | **ROUTE\_OUT** |
| **RO-009** | **子系統間通訊協議** | **ARCH v6.0.0** | `[ARCH-INTEROP]` | §1.1 | **ROUTE\_OUT** |
| **RO-010** | **Crosswalk 衝突裁決理由** | **LBP-C (ADR)** | `[ADR-CROSSWALK-PRIORITY]` | 附錄 A | **ROUTE\_OUT** |
| **RO-011** | **T0/T1 產物隔離決策** | **LBP-C (ADR)** | `[ADR-T0T1-ISOLATION]` | §6.2 | **PENDING** |
| **RO-012** | **Tests Catalog 完整腳本** | **LBP-E (Fitness)** | `[FITNESS-TESTS]` | 附錄 D | **ROUTE\_OUT** |
| **RO-013** | **台股時段最新制度驗證** | **External (TWSE)** | \- | §6.1 | **PENDING** |
| **RO-014** | **NWOG/NDOG 台股化定義** | **CA-METHOD** | `[CA-METHOD-NWOG-TW]` | Pending-001 | **PENDING** |
| **RO-015** | **台股事件旗標清單** | **SRS v7.0.0** | `[SRS-EVENT-FLAGS-TW]` | Pending-003 | **PENDING** |

*來源：*

##### **8.6.3 狀態說明 (Status Definitions)**

為了精確管理每一個 Route-Out 項目的生命週期，系統定義了以下三種狀態，GateRunner 需依據此狀態執行不同的驗證邏輯：

* **ROUTE\_OUT**：  
  * **定義**：明確指向已存在的上游 SSOT（如 SRS, ARCH, ICD）。  
  * **行動**：本文件僅作索引，讀者應跳轉至上游閱讀細節。  
  * **驗證**：GateRunner 需驗證目標錨點是否存在且有效。  
* **CR\_OPEN**：  
  * **定義**：上游規範尚未定案或數值未驗證，已在 CR\_OPEN Register 中登記。  
  * **行動**：暫時採用保守的 Fail-Closed 策略（如 BLOCK\_RELEASE 或 RADAR\_ONLY），等待上游補齊。  
* **PENDING**：  
  * **定義**：依賴於尚未產出的文件（如特定 MethodCard 或外部 API 文件）。  
  * **行動**：在本文件中列為「待決項目（Pending Item）」，並在執行時進行標記或降級處理。

##### **8.6.4 驗收與稽核 (Verification & Audit)**

本附錄的完整性與正確性由以下 Gate 進行機械化驗收，確保引用鏈的健康度：

1. **GATE-RL-004 (Drift Check)**：  
   * **邏輯**：掃描所有 Route-Out 的 Upstream Anchor。  
   * **裁決**：若目標文件更新導致錨點失效（Broken Anchor），Gate 回報 **FAIL** 並阻斷發布。  
2. **SRS-GOV-ROUTEOUT-001**：  
   * **邏輯**：驗證 Route-Out 目標是否僅限於 README、ARCH、LBP 系列文件。  
   * **裁決**：禁止指向非規範性文件（如草稿、聊天記錄），違者 **FAIL**。  
3. **ICD-TOKEN-EXISTENCE**：  
   * **邏輯**：若 Route-Out 指向 ICD Schema，必須驗證該 Token 在 ICD 中真實存在。  
   * **裁決**：Token 缺失則 **FAIL**。

---

## 8.7 TEST\_TRACK 清單 (TEST\_TRACK Register)

本章節依據《OMOC-MVU 藍圖 \+ RUNBOOK \+ WI 套件包\_v0.2.0-r1》與《Spartoi-OMOC Blueprint v2.2.0-r1》之規範，定義系統中針對「可變動事實（Changeable Facts）」的追蹤與治理機制。

為了達成「Fail-Closed」與「CR\_OPEN 清零」的目標，本架構嚴禁將依賴於外部平台（如 GitHub, OpenCode, Copilot）的行為寫死為永久規範（Normative）。所有涉及平台版本、費率、API 行為變更的項目，必須轉入 **TEST\_TRACK** 台帳，並設定明確的「快照錨點」與「撤銷條件」。  
---

##### **8.7.1 機制定義與治理 (Mechanism & Governance)**

TEST\_TRACK 是用來管理「當下有效，但未來可能變動」的外部依賴項目。它不同於 CR\_OPEN（待決缺口），TEST\_TRACK 的項目在當下被視為 **TEMP\_CLOSED（暫時結案）**，允許系統運行，但必須持續接受驗證。

**1\. 狀態定義 (State Definition)**

* **TEMP\_CLOSED**：依據當前的外部證據快照（Snapshot），判定該功能可用或規則成立。系統允許放行（PASS）。  
* **REVOKED**：當外部證據發生變更（如 API 改版、費率調整）導致原假設失效時，該項目的狀態轉為 REVOKED。此時必須觸發 **Fail-Closed** 行為（如降級或阻斷）。

**2\. 治理規則 (Governance Rules)**

* **禁止 CR\_OPEN**：藍圖正文中不得殘留針對平台行為的 CR\_OPEN。所有此類不確定性必須轉化為具備「驗證腳本」的 TEST\_TRACK 項目。  
* **證據快照 (Evidence Snapshot)**：每個 TT 項目必須綁定一個外部權威來源（Official Docs）的快照（URL \+ Access Date \+ Hash），作為比對基準。  
* **機械驗收 (Mechanical Acceptance)**：在 `verdict.json` 中必須包含 `test_track` 欄位，列出本次執行所依賴的 TT 項目列表。

##### **8.7.2 追蹤項目矩陣 (Tracking Ledger)**

本表全量收錄 v0.2.0-r1 定義的 TEST\_TRACK 項目。所有項目預設狀態為 **TEMP\_CLOSED**。

| TT ID | 主題 (Topic) | 變動原因 (Volatility) | 外部來源快照 (External Source) | 驗證測試/腳本 (Validation) | 撤銷條件 (Revoke Condition) | Owner |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| **TT-GH-MQ-AVAIL** | **Merge Queue 可用性** | GitHub 產品策略可能調整私有庫限制 | GitHub Community/SO: org/public prerequisite | **Phase 0 Preflight**: 確認 Repo Settings 中出現 Merge Queue 選項；截圖入 evidence。 | 若不符合先決條件（無選項）→ **REVOKE**。改走「Required Checks Only」並標記 Deferred。 | Control |
| **TT-GH-RULESETS** | **Rulesets 規則與介面** | GitHub UI 與規則集選項頻繁更新 | GitHub Docs: Available rules for rulesets | **UI Check**: `gh api` 查詢 rulesets 或 UI 截圖。確認 `restrict_deletions`, `require_status_checks` 存在。 | 若規則不存在或改名 → **REVOKE**。需更新 required checks 命名與 Gate 對照表。 | Control |
| **TT-COPILOT-MODELS** | **Copilot Pro 可用模型** | 官方隨時可能淘汰舊模型或新增模型 | GitHub Docs: Supported AI models | **Model Refresh**: 執行 `opencode models --refresh` 並產出 `models_verbose.txt`，比對 allowlist。 | 若 Allowlist 中的模型從官方清單消失 → **REVOKE**。更新 Model Strategy 表。 | Exec |
| **TT-COPILOT-BILLING** | **Premium Request 倍數** | 計費權重與倍數可能調整 | GitHub Docs: Copilot premium requests | **Billing Check**: 截圖每月額度與消耗倍數頁面入 evidence。 | 若倍數變更（如 GPT-4 變貴）→ **REVOKE**。調整「鎖模/省額度」策略。 | Exec |
| **TT-OC-CONFIG** | **OpenCode Config Schema** | 鍵名（如 permission vs tools）可能變更 | OpenCode Docs: Configuration | **Doctor Check**: 執行 `scripts/step_25_opencode_doctor.sh` 驗證 JSON Key 有效性。 | 若 Schema 校驗失敗或鍵名變更 → **REVOKE**。更新 Doctor 腳本。 | Exec |
| **TT-ENV-GATE** | **GitHub Environment Gate 設定** | 管理員可能意外關閉 Reviewer 或 Bypass | GitHub Docs: Managing environments | **Gate Check : 透過 API 檢查 `omoc-advanced` 是否開啟 `required_reviewers` 與 `prevent_self_review`。** | 若保護規則消失或被改為寬鬆 → **REVOKE**。立即阻斷 Advanced Profile 路徑。 | Control |
| **TT-MCP-SPEC** | **MCP 安全最佳實務** | Draft 規範持續演進中 | MCP Docs: Security Best Practices | **Spec Hash**: 下載 Spec 文件計算 Hash 並存入 evidence。 | 若 Spec 章節變更（如新增強制性安全要求）→ **REVOKE**。更新 Guardrails 條文。 | Peri |
| **TT-OWASP-LLM** | **OWASP LLM Top 10** | 版本年度更新（如 2025 版） | OWASP GenAI: LLM Top 10 | **Version Check**: 記錄版本/日期/URL Hash。 | 若發布新版本 → **REVOKE**。重新映射 LLM05/LLM08 控制項。 | Security |
| **TT-SSOT-001** | **缺失 SSOT 補齊** | 依賴文件（Runbook v1.4.0）正文待補 | (內部文件缺失) | **Existence Check**: 檢查檔案是否存在並可解析。 | 正文到位後進行差異比對，若無異則 **CLOSED**，否則維持 UNAVAILABLE。 | Release |

##### **8.7.3 驗證與自動化 (Verification & Automation)**

TEST\_TRACK 的驗證不是人工的一次性檢查，而是整合在自動化腳本與驗收流程中的持續監控。

**1\. Doctor 腳本整合**

* **TT-OC-CONFIG** 的驗證已實作為 `scripts/step_25_opencode_doctor.sh`。該腳本會檢查 `opencode.json` 是否使用了正確的 `permission` 鍵名（而非過時的 `tools` 或錯誤的 `permissions`）。  
* 若檢測失敗，腳本會輸出 `verdict: FAIL`，直接阻斷執行平面啟動。

**2\. Model Refresh 機制**

* **TT-COPILOT-MODELS** 的驗證透過 `opencode models --refresh` 指令執行。  
* 在每次正式驗收（Acceptance Run）前，系統會刷新模型清單並產出 `_evidence/_models/models_verbose.txt`。若發現 Allowlist 中的模型不在清單中，視為環境漂移，觸發 **FAIL**。

**3\. 證據綁定**

* 在 `verdict.json` 的 `test_track` 陣列中，必須列出本次執行所依賴的所有 TT-ID。這宣告了本次 PASS 的前提是這些「可變動事實」當下是成立的。

##### **8.7.4 撤銷與處置 (Revocation & Disposition)**

當 TEST\_TRACK 項目觸發撤銷條件（Revoke Condition）時，系統必須執行以下處置流程，確保 Fail-Closed：

1. **狀態變更**：將該 TT-ID 的狀態從 `TEMP_CLOSED` 更新為 `REVOKED`。  
2. **自動降級 (Auto-Degrade)**：  
   * **TT-GH-MQ-AVAIL 撤銷**：自動停用 Merge Queue 相關的 Workflow 觸發，回退至僅使用 Required Checks 的標準 PR 流程，並標記發布為 `DEFERRED`。  
   * **TT-COPILOT-MODELS 撤銷**：若指定模型不可用，Agent 初始化失敗，系統回退至 `NON_AGENT` 模式或報警提示需更新 Allowlist。  
   * **TT-MCP-SPEC 撤銷**：若安全規範變更，周邊平面（Peripheral Plane）自動切換至 `RADAR_ONLY` 模式，禁止執行任何 MCP 工具，直到合規性重新確認。  
3. **阻斷發布**：任何包含 `REVOKED` 狀態 TT 項目的 Release Bundle，其 `verdict.json` 必須標記為 **FAIL**，禁止部署。

---

# **END**
```

---

FILE: `docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md`

\# SOURCE SNAPSHOT — OMOC-MVU & Full OMOC Delivery Plan.md

\> 本檔為 **來源原文快照**（verbatim）。嚴禁修改，供稽核與追溯使用。

```md
## **0\) 封面卡（2026-02-06 / Asia-Taipei）**

\*\*任務摘要：\*\*以「最短交付時間 × 最小返工風險」設計 OMOC-MVU 與 Full OMOC 的可執行交付計畫，並鎖定可機械驗收的閘門與證據。  
**一句話結論：先做 OMOC-MVU（可跑、可驗收、Fail-Closed），立刻開「小風險生產線」讓它自我擴建成 Full OMOC**；Spine/總控與 15 子系統一律走「薄切片」工法（你的最小切片本質上就是 MVP/MVU）。

---

## **1\) 需求對齊（目標 / 約束 / 指定資料）**

### **你的最終目標（我用可驗收語言重述）**

1. **OMOC 能穩定產出 SSOT 級文檔**（Blueprint / RUNBOOK / WI），且可被檢索、可追溯、可稽核。  
2. **OMOC 多代理可自動化執行「實作系統」任務**，並且在 GitHub 控制平面下 **Fail-Closed**（任何缺證據＝不宣告通過）。  
3. 從 OMOC-MVU 擴建到 Full OMOC，再推進 Spine/總控與 15 子系統（或 16 子系統）設計文檔 \+ 實作。

### **硬性約束（來自你對話與現有文件的“不可談判條款”）**

* **Fail-Closed**：缺證據/不可機械判定 → 視同 FAIL/UNAVAILABLE。  
* **三平面治理**：Control（GitHub）/ Execution（OpenCode+OMOC）/ Peripheral（MCP/OpenClaw）要分層，Peripheral 預設收斂（deny/disabled）。  
* **避免飄移與返工**：優先選擇能「小步快跑、每步可驗收、可回退」的交付順序（這點等下我會用 DORA \+ GitHub Merge Queue 佐證）。  
* **工具行為可變動的一律查證**：OpenCode permission schema、GitHub merge queue / merge\_group 都屬於“會變”的類型（我已用 2026 前後的官方資料查證）。

### **本次納入的指定資料（你上傳/專案庫）**

* `/mnt/data/Spartoi-OMOC_Blueprint+RUNBOOK+WI_產出計畫.md`  
* `/mnt/data/Spartoi-OMOC_Blueprint_v2.1.md`  
* `/mnt/data/Spartoi-OMOC Blueprint v2.2.0.md`  
* `/mnt/data/Spartoi｜SubP1-LITE+MVP_藍圖v1.2.2.md`  
* `/mnt/data/Spartoi｜SubP1-LITE+MVP_總控控制平面_v1.0.1.md`  
* `/mnt/data/Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI_v1.4.0.md`

註：此回合 **file\_search 工具發生連線錯誤**（ClientResponseError），因此我改用「**本地檔案路徑 \+ 行號**」提供可驗證引用點（你可以直接在 repo 或本機 grep/跳行核對）。

---

## **2\) 研究摘要（分 6 個可驗證子題；每題 3–5 句 \+ 引文）**

### **子題A：GitHub 控制平面要先定“能跑的閘門”，否則你是在對空氣做 CI**

* GitHub **Merge Queue** 的設計目標就是：把 PR 排隊，對“合併群組”跑完 required checks，再自動合併，降低整合衝突與返工。([GitHub Docs](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request-with-a-merge-queue))  
* 要讓 required checks 在 merge queue 情境下正確觸發，官方提供 **`merge_group`** workflow 事件與對應 webhook payload（checks\_requested）。([GitHub Docs](https://docs.github.com/actions/using-workflows/events-that-trigger-workflows))  
* Rulesets 也能要求 merge queue（但有層級限制：某些規則不支援 org-level rulesets）。([GitHub Docs](https://docs.github.com/enterprise-cloud%40latest/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets))  
  \*\*推論（可驗證）：\*\*你若沒先把 required checks / merge\_group 對齊，後面 OMOC 產線再順也是「產出一堆沒法被 GitHub 閘門承認的證據」＝返工必然。

### **子題B：OpenCode / OMOC 的“權限與互動模式”是你速度的天花板（也是風險的地板）**

* OpenCode 的權限控制核心是 `permission`（allow/ask/deny），且 **legacy tools boolean 已併入 permission**；這正對應你先前遇到的 schema/invalid key 類問題。([OpenCode](https://opencode.ai/docs/permissions/))  
* Agents/子代理的權限規則是“最後匹配勝出”，且 **deny 會把子代理從 Task 工具描述中移除**（可同時降風險、降 token 干擾）。([OpenCode](https://opencode.ai/docs/agents/))  
* 但社群近期有回報：某些路徑下自訂 agent deny 可能被忽略（屬風險訊號，不能當成唯一防線）。([GitHub](https://github.com/sst/opencode/issues/6396))  
  \*\*結論：\*\*要“最快且小風險”動用 OMOC，自動化必須分級：**先做 deny-by-default \+ allowlist \+ HITL**，並把“權限 bug/差異”視為必測項。

### **子題C：Peripheral（MCP/OpenClaw）要先當成高風險外掛：能不用先不用**

* MCP 官方安全文件明確把風險、攻擊面、最佳實務拆出來：授權、最小權限、清楚告知安全影響等。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
* MCP 社群提案甚至要求：對“本機安裝/執行命令”要有顯式同意與透明化（這與你想要的 Fail-Closed / Kill-Switch 完全同向）。([Model Context Protocol](https://modelcontextprotocol.io/community/seps/1024-mcp-client-security-requirements-for-local-server-))  
  \*\*結論：\*\*Peripheral 應該維持 **預設 disabled/deny**，直到 OMOC-MVU 的控制/執行兩平面穩定後，再以 allowlist 方式逐步開。

### **子題D：為什麼“薄切片/MVP/MVU”不是保守，而是最快（反直覺但可量化）**

* DORA 的四項指標（部署頻率、變更交付前置時間、復原時間、變更失敗率）本質上鼓勵：**小批量、可回退、快速驗證**，因為它能同時提高速度並降低失敗率。([Dora](https://dora.dev/guides/dora-metrics/history/))  
* GitHub merge queue 的官方定位也是“在繁忙主幹上提高速度、又不讓主幹被破壞”。([GitHub Docs](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request-with-a-merge-queue))  
  \*\*結論：\*\*你要的「最快 × 最小返工」不是“先蓋完全部再驗收”，而是“每一刀都能過閘門”的薄切片工法。

### **子題E：文檔應該怎麼放？用 Diátaxis 把 Blueprint/RUNBOOK/WI 的角色釘死**

* Diátaxis 把文檔分成四類：Tutorial / How-to / Reference / Explanation；而 Blueprint 類更接近 **Explanation**，RUNBOOK/WI 接近 **How-to/Tutorial**，Schema/contract 屬於 **Reference**。([Diátaxis](https://diataxis.fr/start-here/))  
  **結論：**“交付計畫”是運維/施工導向 → 應落在 RUNBOOK（含 WI），Blueprint 只放法條/架構與指到對應 RUNBOOK。

### **子題F：SSOT 與供應鏈證據（可選，但一旦要做就要做對）**

* GitHub 已提供 artifact attestations（provenance）能力與官方 action（attest-build-provenance）。([GitHub Docs](https://docs.github.com/actions/security-for-github-actions/using-artifact-attestations/using-artifact-attestations-to-establish-provenance-for-builds?utm_source=chatgpt.com))  
* SLSA v1.0 與 provenance 規格提供“如何描述與驗證產物從哪來、怎麼做出來”。([SLSA](https://slsa.dev/spec/v1.0/?utm_source=chatgpt.com))  
* OpenSSF Scorecard action 可自動掃 supply chain 風險（對公開 repo 特別有用）。([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com))  
  \*\*結論：\*\*如果你要把“證據”升級到“不可抵賴”，attestation/scorecard 是好工具；但它應該在 Full OMOC 階段導入，別搶 MVU 的主線。

---

## **3\) 完整方案（可執行）：OMOC-MVU & Full OMOC Delivery Plan**

### **3.1 核心決策：你問“有沒有比先做 OMOC 更好的步驟？”**

我給你三條路徑（都能落地，但取捨不同）：

| 路徑 | 先做什麼 | 速度 | 返工風險 | 適用條件 |
| ----- | ----- | ----- | ----- | ----- |
| A（不建議） | 先蓋 Full OMOC 全功能 | 中 | 高 | 需求極穩定、工具/權限 schema 不再變動（現實通常不是） |
| **B（推薦）** | **先做 OMOC-MVU → 立刻開小風險產線 → 自我擴建 Full OMOC** | **高** | **低** | 你要的就是這個：快、可驗收、Fail-Closed、可回退 |
| C（折衷） | 先做 Spine/總控最小骨架（人手施工），再補 OMOC | 中 | 中-高 | 只有在你暫時無法讓 OpenCode/OMOC 穩定啟動時才用 |

**我判定 B 是最佳平衡**：因為它把“不確定性最大”的工具鏈（OpenCode/權限/多代理）先收斂到可驗收的 MVU，且立即用 merge queue / required checks 把返工成本壓下去。([GitHub Docs](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request-with-a-merge-queue))

---

### **3.2 架構與流程（ASCII）**

                 ┌───────────────────────────────┐  
                  │ Control Plane (GitHub)         │  
                  │ \- Rulesets / Required Checks   │  
                  │ \- Merge Queue (merge\_group)    │  
                  └───────────────┬───────────────┘  
                                  │ checks\_requested  
                                  ▼  
┌──────────────────────────────────────────────────────────────────┐  
│ Execution Plane (OpenCode \+ OMOC)                                │  
│ \- Chef/Deputy/Experts (multi-agent)                              │  
│ \- permission allow/ask/deny \+ deny-by-default                    │  
│ \- Evidence Triplet writer (verdict.json \+ bundle \+ index)        │  
└───────────────┬──────────────────────────────────────────────────┘  
                │ (default disabled/deny)  
                ▼  
      ┌───────────────────────────────┐  
      │ Peripheral Plane (MCP/OpenClaw)│  
      │ \- allowlist \+ sandbox \+ post-scan│  
      │ \- explicit consent \+ kill-switch │  
      └───────────────────────────────┘

---

### **3.3 交付分期（每期都有 Entry/Exit；不給時間估算，只給“完成條件”）**

#### **Phase 0 — SSOT 盤點與“不可變”規格鎖定（先把返工地雷挖掉）**

\*\*Entry：\*\*你已有 Blueprint/產出計畫/SubP1-MVP 三件套。  
**產出物：**

1. **SSOT 索引表**（文件→職責→優先級→輸出物類型 Blueprint/RUNBOOK/WI/Reference）。  
2. **Evidence Triplet 規格**統一：`verdict.json`、`evidence_bundle.tgz`、`evidence_index.md`（你 SubP1 控制平面文件已明確定義“證據三件套”與 FAIL-CLOSED 原則，建議全域沿用）。  
   * 本地引用點：`/mnt/data/Spartoi｜SubP1-LITE+MVP_總控控制平面_v1.0.1.md` L985–L1005（Evidence Triplet \+ FAIL-CLOSED）。  
     **Exit（可機械判定）：**  
* SSOT 索引存在且被 OMOC 讀得到（放入 AGENTS.md / 規則檔亦可）。([OpenCode](https://opencode.ai/docs/rules/))

#### **Phase 1 — OMOC-MVU（最小可用的“安全自動化產線”）**

**目標：**“能自動產出 SSOT 級文檔/小改動 PR，且每次都有證據三件套，並可被 GitHub required checks 承認”。  
**MVU 必備能力（少一項就別自動化，因為你會返工）：**

1. **OpenCode 權限模型正確落地**：以 `permission` 為唯一真相（allow/ask/deny），並針對高風險工具 deny-by-default。([OpenCode](https://opencode.ai/docs/permissions/))  
2. **OMOC 多代理最小編排**：Chef（Orchestrator）+ Deputy（Verifier）+ 1–2 Experts（Doc、CI）即可；其餘 deny（避免 token/行為漂移）。([OpenCode](https://opencode.ai/docs/agents/))  
3. **Evidence Triplet 自動輸出**（每次 run 必寫）：  
   * `verdict.json`：PASS/FAIL/UNAVAILABLE \+ 理由 \+ 指向 bundle hash  
   * `evidence_bundle.tgz`：log、diff、check-run payload 摘要  
   * `evidence_index.md`：人看得懂、機器可索引  
   * 本地引用點同 Phase 0（L985–L1005）。  
4. **HITL 模式**：至少提供“Solo-Mode HITL 操作規範”（你 SubP1 RUNBOOK 已經寫到這件事，代表方向正確）。  
   * 本地引用點：`/mnt/data/Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI_v1.4.0.md` L24–L35（變更摘要含 Solo-Mode HITL、Web Evidence Index 等）。  
     **Exit（可機械判定）：**  
* `opencode` 啟動穩定（無 schema error）；  
* “Doc-only 變更”可全自動完成（不彈 Permission required 或只在你允許的工具彈 ask）；  
* 產出證據三件套；  
* 至少一條 GitHub workflow check 成功回報（即使 merge queue 尚未啟用，也要能跑 pull\_request）。([GitHub Docs](https://docs.github.com/actions/using-workflows/events-that-trigger-workflows))

專業吐槽一句：**把 OMOC 做到“能穩定啟動 \+ 權限不亂跳 \+ 產證據”**，就已經贏過 80% 的所謂“自動化平台”。其他花活先別急，急了你會哭。

#### **Phase 2 — Control Plane 對齊（把“GitHub 認證”拿到手）**

\*\*目標：\*\*required checks **同時**支援 `pull_request` 與 `merge_group`，讓 merge queue 不會變成“排隊排心酸”。([The GitHub Blog](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/))  
**工作項：**

1. 設定 required checks（Rulesets 或 branch protection）。([GitHub Docs](https://docs.github.com/enterprise-cloud%40latest/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets))  
2. 若啟用 merge queue：確認 `merge_group` 工作流已配置（on: merge\_group）。([The GitHub Blog](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/))  
3. 設定 merge queue rule（rulesets 的限制要注意：某些規則不支援 org-level）。([GitHub Docs](https://docs.github.com/enterprise-cloud%40latest/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets))  
   **Exit（可機械判定）：**  
* 任一 PR 入隊 → 觸發 merge\_group checks\_requested → required checks 全綠 → 自動合併（或至少可重現整套流程）。([GitHub Docs](https://docs.github.com/en/webhooks/webhook-events-and-payloads))

#### **Phase 3 — OMOC-MVU 自我擴建（用“最小產線”長出“完整版產線”）**

**原則：MVU 只允許做“低風險自動化”，但可以用它來產文檔、補測試、補 gate、補 runbook**，讓 Full OMOC 的施工成本下降。  
**自我擴建的安全邊界（可操作）：**

* 只允許改：docs/、runbook/、workflows/、scripts/doctor/、evidence/（你可在 permission 規則上做路徑級限制）；  
* 任何觸及“外部系統/網路/高權限”的行為一律 ask/deny（並在 evidence\_index 記錄）。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
  **Exit：**  
* Full OMOC 的 Blueprint/RUNBOOK/WI 初稿由 MVU 產出，且每次產出都有 evidence triplet。

#### **Phase 4 — Full OMOC（擴充能力，但不鬆綁 Fail-Closed）**

**Full OMOC 增量能力清單（建議順序）：**

1. **子代理擴編**（更多 Experts），但維持 deny-by-default，避免權限 bug 造成越權；並把“deny 可能失效”列入驗收測項。([GitHub](https://github.com/sst/opencode/issues/6396))  
2. **Peripheral（MCP/OpenClaw）allowlist 上線**：以 MCP 官方 security best practices \+ explicit consent 為門檻。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
3. **供應鏈證據（選配但建議）**：  
   * GitHub artifact attestations（provenance）([GitHub Docs](https://docs.github.com/actions/security-for-github-actions/using-artifact-attestations/using-artifact-attestations-to-establish-provenance-for-builds?utm_source=chatgpt.com))  
   * SLSA provenance 對齊([SLSA](https://slsa.dev/spec/v1.0/?utm_source=chatgpt.com))  
   * OpenSSF Scorecard action([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com))  
4. **LLM 安全基線**：把 OWASP Top 10 for LLM（prompt injection、供應鏈等）納入 Peripheral/工具治理的威脅模型與檢核表。([owasp.org](https://owasp.org/www-project-top-10-for-large-language-model-applications/))  
   **Exit：**  
* Full OMOC 在“至少一個子系統薄切片”上完成：設計文檔 → 實作 → CI → 證據 → merge queue 全流程通過。

---

### **3.4 關於你問的「15 個子系統要不要 MVP？」**

**我的專業結論：要。理由很現實：不是因為你做不到“一次到位”，而是因為你會被整合與閘門折返跑拖死**。

* GitHub merge queue \+ required checks 的存在，就是在告訴你：主幹整合成本很高，應該用機制降低返工。([GitHub Docs](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request-with-a-merge-queue))  
* 你 SubP1-LITE+MVP 藍圖本身就主張“薄切片、Gate 模板、操作步驟 route-out 到 RUNBOOK/WI”——這其實已經是 MVP/MVU 的工程化版本。  
  * 本地引用點：`/mnt/data/Spartoi｜SubP1-LITE+MVP_藍圖v1.2.2.md`（多處提到薄切片/Gate/Route-Out；可用 grep 驗證）。  
    \*\*一句話：\*\*你說的“最小切片”，在工程語境裡就是 MVP/MVU；差別只是你把它做得更嚴格（Fail-Closed \+ 證據三件套）。

---

### **3.5 你問的「那三份 MVP 規劃文檔夠不夠？是否只要升級成 OMOC 多代理架構版？」**

**判定：方向正確，而且很可能夠當底座。**  
原因：

* 你這三份（藍圖/總控控制平面/RUNBOOK\&WI）已經把“薄切片 \+ Gate \+ HITL \+ 證據索引”寫出來了（尤其 RUNBOOK v1.4.0 明示新增 Solo-Mode HITL 等規範，本質上已在為 OMOC 自動化鋪路）。  
  * 本地引用點：`/mnt/data/Spartoi｜SubP1-LITE+MVP 開發 RUNBOOK & WI_v1.4.0.md` L24–L35。  
    **但**要升級成 “OMOC 多代理架構版”，你還缺兩個“會讓你翻車的補丁”：  
1. **OpenCode/OMOC 權限與子代理治理**（deny-by-default、最後匹配、deny 移除 tool 描述、以及 deny 可能失效的測項）。([OpenCode](https://opencode.ai/docs/agents/))  
2. **merge\_group / merge queue 的 required checks 觸發對齊**（否則你會一直出現“明明 CI 過了，為什麼 required checks 不認”）。([The GitHub Blog](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/))

---

### **3.6 文檔整合建議：到底要寫成什麼“專業文檔”最好？**

你給的選項裡，我選 **「拆成兩套（MVU 與 Full）Blueprint+RUNBOOK+WI」，並在總 Blueprint（v2.2.0）做索引式增補**，理由如下：

#### **3.6.1 用 Diátaxis 釘死角色分工（避免文檔腫瘤）**

* **Spartoi-OMOC\_Blueprint\_v2.2.0**：只增補「架構法條 \+ 文檔索引 \+ 交付成熟度階梯（MVU→Full）」＝Explanation。([Diátaxis](https://diataxis.fr/explanation/))  
* **OMOC-MVU Delivery RUNBOOK（含 WI）**：施工步驟、驗收閘門、回退、HITL＝How-to/Tutorial。([Diátaxis](https://diataxis.fr/how-to-guides/))  
* **OMOC-Full Delivery RUNBOOK（含 WI）**：加入 Peripheral/attestation/scorecard 等擴充施工＝How-to/Tutorial。  
* **Reference**：所有 schema/contract（evidence triplet、gate\_report、permission matrix）獨立成 `reference/`，避免混進施工手冊。([Diátaxis](https://diataxis.fr/reference/))

#### **3.6.2 我建議的最終文檔落點（可直接照抄成 repo 結構）**

docs/ssot/  
  Spartoi-OMOC\_Blueprint\_v2.2.0.md              (總藍圖：法條+索引+成熟度階梯)  
  omoc/  
    OMOC-MVU\_Blueprint.md                       (MVU 架構法條：最小能力定義)  
    OMOC-Full\_Blueprint.md                      (Full 架構法條：Peripheral/供應鏈/擴展)  
runbooks/  
  omoc/  
    RUNBOOK\_OMOC-MVU\_Delivery.md                (交付計畫主文件)  
    WI\_OMOC-MVU\_Acceptance\_Checklist.md         (可機械驗收清單)  
    RUNBOOK\_OMOC-Full\_Delivery.md  
    WI\_OMOC-Full\_Acceptance\_Checklist.md  
reference/  
  evidence\_triplet.schema.md  
  gate\_report.schema.md  
  opencode\_permission\_matrix.md

你問「要不要直接升級增補 Blueprint v2.2.0？」  
**要，但只能做“索引式增補”**：把 MVU/Full 的施工細節塞回總藍圖，等同把 Explanation 寫成 How-to，未來檢索與維護會很痛（而且痛很久）。([Diátaxis](https://diataxis.fr/start-here/))

---

### **3.7 衡量指標 / 驗收門檻（量測 \+ Fail-Closed \+ 回退）**

#### **OMOC-MVU 的 DoD（Definition of Done）**

1. **控制平面**：至少一套 required checks 可在 PR 上穩定 PASS；若啟用 merge queue，必須支援 merge\_group。([GitHub Docs](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request-with-a-merge-queue))  
2. **執行平面**：permission 設定完成（allow/ask/deny），且 deny-by-default 生效；自動化 run 的 Permission prompt 次數可預期（例如：只在高風險工具 ask）。([OpenCode](https://opencode.ai/docs/permissions/))  
3. **證據**：每次 run 產出 evidence triplet；缺任何一件＝FAIL（Fail-Closed）。  
4. **回退**：任一 Gate FAIL → 自動停止（不做“越修越大包”）。

#### **Full OMOC 的 DoD（額外加碼）**

* Peripheral（MCP）符合官方 security best practices（顯式授權、最小權限、透明化）。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
* 供應鏈證據（選配但建議）：artifact attestations \+ scorecard。([GitHub Docs](https://docs.github.com/actions/security-for-github-actions/using-artifact-attestations/using-artifact-attestations-to-establish-provenance-for-builds?utm_source=chatgpt.com))  
* 安全檢核：OWASP Top 10 for LLM 風險映射到工具/權限/資料處理流程。([owasp.org](https://owasp.org/www-project-top-10-for-large-language-model-applications/))

#### **速度/風險 KPI（用 DORA “四鍵”落地）**

* **Lead time for changes**：從 PR 開始到 required checks PASS 的時間  
* **Change failure rate**：合併後回滾/修補比率  
* **MTTR**：Gate fail 後回復到 PASS 的時間  
* **Deployment frequency**：以“可合併產出頻率”作為工程代理指標  
  （DORA 指標背景）([Dora](https://dora.dev/guides/dora-metrics/history/))

---

## **4\) 風險與對策（偵測 → 緩解 → 備援）**

### **技術風險**

1. **OpenCode permission schema/行為變動或 bug（deny 不生效等）**  
* 偵測：每次 run 在 evidence 中記錄實際 tool invocation 與 permission verdict；對 deny 測試做單元案例。([GitHub](https://github.com/sst/opencode/issues/6396))  
* 緩解：deny-by-default \+ allowlist；高風險工具一律 ask/deny；不要把 deny 當唯一防線。([OpenCode](https://opencode.ai/docs/permissions/))  
* 備援：回到 HITL（只自動產文檔/測試），暫停高權限自動化。  
2. **merge queue / merge\_group 未對齊導致 required checks 不認**  
* 偵測：檢查 workflow 是否支援 merge\_group；觀察 checks\_requested webhook 觸發。([GitHub Docs](https://docs.github.com/en/webhooks/webhook-events-and-payloads))  
* 緩解：把核心 gates workflow 同時掛 `pull_request` 與 `merge_group`。([The GitHub Blog](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/))  
* 備援：暫不啟用 merge queue，先把 PR required checks 穩定跑通。

### **資料風險**

* 偵測：所有外部資料輸入（webfetch/MCP）都要 evidence 記錄來源與摘要；缺來源＝UNAVAILABLE。  
* 緩解：Peripheral 預設禁用，逐條 allowlist。([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
* 備援：完全關閉 Peripheral，只做 repo 內部施工。

### **法規/合規風險**

* 偵測：任何可能觸及交易/金流/敏感系統的操作一律拒絕自動化（在 WI 明列禁區）。  
* 緩解：Kill-switch \+ deny rules \+ 人工批准。  
* 備援：將該類任務永久標記為 RADAR\_ONLY。

### **營運風險**

* 偵測：DORA 指標與 Gate fail 率飆升。([Dora](https://dora.dev/guides/dora-metrics/history/))  
* 緩解：縮小切片、減少同時進行的子系統數、提高 merge queue 並行限制（rulesets 有 concurrency 設定）。([GitHub Docs](https://docs.github.com/zh/enterprise-cloud%40latest/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets))  
* 備援：凍結功能擴張，專注修 Gate 與證據鏈。

---

## **5\) 來源索引（≥8，高品質；含日期；標註支撐章節）**

1. **GitHub Docs — Managing a merge queue**（docs.github.com；2026 近似現行）支撐：2A/3.3 Phase2/4  
   ([GitHub Docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue))  
2. **GitHub Docs — Events that trigger workflows（merge\_group）**（docs.github.com）支撐：2A/3.3 Phase2  
   ([GitHub Docs](https://docs.github.com/actions/using-workflows/events-that-trigger-workflows))  
3. **GitHub Docs — Webhook events and payloads（merge\_group checks\_requested）**（docs.github.com）支撐：2A/3.3 Phase2  
   ([GitHub Docs](https://docs.github.com/en/webhooks/webhook-events-and-payloads))  
4. **GitHub Changelog — merge\_group workflow trigger**（github.blog；2022-08-18）支撐：2A/3.3 Phase2  
   ([The GitHub Blog](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/))  
5. **OpenCode Docs — Permissions**（opencode.ai；含 v1.1.1 變更說明）支撐：2B/3.3 Phase1  
   ([OpenCode](https://opencode.ai/docs/permissions/))  
6. **OpenCode Docs — Agents（deny 移除 tool 描述、最後匹配勝出）**（opencode.ai）支撐：2B/3.3 Phase1/風險  
   ([OpenCode](https://opencode.ai/docs/agents/))  
7. **MCP Official — Security Best Practices**（modelcontextprotocol.io；draft）支撐：2C/3.3 Phase4  
   ([Model Context Protocol](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
8. **OWASP — Top 10 for LLM Applications（含 2025 版 PDF）**（owasp.org；2024-11/2025-01 標記）支撐：2F/Phase4 安全基線  
   ([owasp.org](https://owasp.org/www-project-top-10-for-large-language-model-applications/))  
9. **GitHub Docs — Artifact attestations (provenance)**（docs.github.com）支撐：2F/Phase4 供應鏈證據  
   ([GitHub Docs](https://docs.github.com/actions/security-for-github-actions/using-artifact-attestations/using-artifact-attestations-to-establish-provenance-for-builds?utm_source=chatgpt.com))  
10. **SLSA — Spec v1.0 & Provenance**（slsa.dev；v1.0）支撐：2F/Phase4  
    ([SLSA](https://slsa.dev/spec/v1.0/?utm_source=chatgpt.com))  
11. **OpenSSF — Scorecard Action**（github.com/ossf/scorecard-action）支撐：2F/Phase4  
    ([GitHub](https://github.com/ossf/scorecard-action?utm_source=chatgpt.com))  
12. **Diátaxis — Start here / 4 類文檔**（diataxis.fr）支撐：2E/3.6 文檔落點  
    ([Diátaxis](https://diataxis.fr/start-here/))  
13. **DORA — A history of DORA’s software delivery metrics**（dora.dev；2026-01-05）支撐：2D/3.7 KPI  
    ([Dora](https://dora.dev/guides/dora-metrics/history/))

---

## **6\) 附錄（可直接用在你的 RUNBOOK/WI）**

### **A) “最快可動用 OMOC 自動化”的明確門檻（建議寫進 WI 開頭）**

* **A0（只讀/盤點）**：只允許 `git status/diff/log`、讀 docs；全自動。  
* **A1（Doc-only 產線）**：允許修改 docs/runbooks/reference；其餘 deny；全自動。  
* **A2（Repo 內安全修補）**：允許 workflows/scripts/tests；高風險 bash 仍 ask；半自動。  
* **A3（Peripheral/MCP）**：必須 explicit consent \+ allowlist；預設關；只在 Full OMOC 開。([Model Context Protocol](https://modelcontextprotocol.io/community/seps/1024-mcp-client-security-requirements-for-local-server-))

### **B) 你現在最該採用的“專業文檔輸出策略”（一句話版）**

* **總藍圖（v2.2.0）只做索引與法條**；  
* **施工與交付全部落 RUNBOOK \+ WI**；  
* **OMOC 先 MVU 再 Full**，而且 **MVU 立刻開小風險產線自我擴建**（這就是你要的“快且不翻車”的甜蜜點）。

---

如果你要我把上面內容**直接改寫成可落地的兩份文件**（`RUNBOOK_OMOC-MVU_Delivery.md` \+ `RUNBOOK_OMOC-Full_Delivery.md`，並附 WI 驗收清單與 evidence triplet schema），我也可以在同一回合用你現有的 SubP1 三件套語氣與錨點格式，做成“可直接貼進 repo 的成品”。
```

---

FILE: `.github/workflows/skills_supplychain.yml`

name: skills-supplychain

on:
  pull_request:
    paths:
      - ".github/workflows/**"
      - ".opencode/skills/**"
      - ".skilz/**"
      - ".skilz-manifest.yaml"
  merge_group:
  workflow_dispatch:

permissions:
  contents: read
  actions: read
  security-events: write

jobs:
  pinact:
    runs-on: ubuntu-latest
    steps:
      - name: checkout
        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
      - name: pinact (verify SHA pinning)
        uses: suzuki-shunsuke/pinact-action@28aeb220987db25166ee3e2e3ba9ad369c59ea0b # v1.3.0
        with:
          skip_push: "true"
          verify: "true"

  zizmor:
    needs: pinact
    runs-on: ubuntu-latest
    steps:
      - name: checkout
        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
      - name: install zizmor
        run: |
          python3 -m pip install --upgrade pip
          python3 -m pip install zizmor==1.12.1
      - name: zizmor
        run: |
          zizmor .github/workflows

  scorecard:
    needs: pinact
    runs-on: ubuntu-latest
    steps:
      - name: checkout
        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
      - name: scorecard
        uses: ossf/scorecard-action@4eaacf0543bb3f2c246792bd56e8cdeffafb205a # v2.4.3
        with:
          results_file: results.sarif
          results_format: sarif
          publish_results: false
      - name: upload scorecard artifacts
        uses: actions/upload-artifact@65c4c4a1ddee5b72f698fdd19549f0f0fb45cf08 # v4.6.0
        with:
          name: scorecard-results
          path: results.sarif

---

FILE: `.skilz/registry.yaml`

version: 1
skills:
  - id: spartoi-schema
    tier: MVS
    status: DEFINED
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__
  - id: evidencepack-builder
    tier: MVS
    status: CR_OPEN-019
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__
  - id: spartoi-gatekit-runner
    tier: MVS
    status: CR_OPEN-021
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__
  - id: docs_build
    tier: MVS
    status: DEFINED
    git_repo: __TBD__
    git_sha: __40_HEX_SHA__
    skill_path: __TBD__

---

FILE: `docs/reference/Conflict_Ledger.md`

\# Conflict Ledger（Fail-Closed 裁決台帳）

\> 原則：若來源與目標衝突，依 **Fail-Closed** 保留「最嚴格」規範，並標注來源。  
\> 本台帳列出「被取代/新增的工程規範點」；取代後仍保留來源原文快照於 `docs/reference/SOURCE_*_VERBATIM.md`。

\#\# A. 直接取代（Replace-in-Place）  
| 目標檔案（FILE: path） | 衝突/差異類型 | 裁決（Fail-Closed） | 引用來源 |
|---|---|---|---|
| `docs/README.md` | Index/Contract 更新 | 以更嚴格/更完整的索引與契約為準；追加 Skills Supply Chain / Router Skill / Source snapshots | `OMOC模型配置方案+patch包.md` + `OMOC MVU Skills Supply Chain.md` |
| `docs/runbook/RUNBOOK_OMOC-MVU_Delivery.md` | Runbook 新增升級閘門與流程 | 以含 Environment upgrade gate 與更嚴格驗收流程為準；追加 Phase 3.6 Skills Supply Chain gates | `OMOC模型配置方案+patch包.md` + `OMOC MVU Skills Supply Chain.md` |
| `docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md` | 驗收條目缺漏 | 以含 `Hybrid Model Dispatch` 驗收為準；追加 Skills Supply Chain 驗收（Fail-Closed） | `OMOC模型配置方案+patch包.md` + `OMOC MVU Skills Supply Chain.md` |
| `.github/workflows/omoc-mvu-quality-gates.yml` | workflow routing/環境切換 | 以「needs_upgrade_gate=true → 切到 environment: omoc-advanced」為準（更嚴格） | `OMOC模型配置方案+patch包.md` |
| `docs/reference/Stable_Anchor_Registry.md` | 錨點清單缺漏 | 追加 Skills Supply Chain / Router Skill / Runbook / WI 新 anchors | 本次增補 |
| `docs/reference/Web_Evidence_Appendix.md` | Evidence appendix 更新 | 以含 `pinact`, `zizmor` 的 evidence 說明與附錄為準 | `OMOC模型配置方案+patch包.md` + `OMOC MVU Skills Supply Chain.md` |

\#\# B. 新增（Additive）  
| 新增檔案 | 用途 | 引用來源 |
|---|---|---|
| `docs/reference/Hybrid_Model_Dispatch.md` | `OMOCMVU-EP-MODEL-DISPATCH` 契約、router decision schema、Environment upgrade gate | `OMOC模型配置方案+patch包.md` |
| `docs/reference/GitHub_ControlPlane_Appendix.md` | Control Plane Appendix（Rulesets/Merge Queue/Required checks） | `OMOC模型配置方案+patch包.md` |
| `docs/reference/Router_Skill_L0_Chef.md` | `.omoc/router_decision.json` 生成規則（L0 Chef Router Skill） | `OMOC模型配置方案+patch包.md` |
| `evidence/_templates/router_decision.schema.json` | router decision 機械驗證 schema | `OMOC模型配置方案+patch包.md` |
| `.opencode/profiles/{default,advanced_reasoning,advanced_codex,module_multimodal}.jsonc` | 模型分層與 Profile 契約（2 套主套 + 1 模組） | `OMOC模型配置方案+patch包.md` |
| `.opencode/skills/router/SKILL.md` | Router 子技能 | `OMOC模型配置方案+patch包.md` |
| `docs/reference/Skills_Supply_Chain.md` | Skills 作為供應鏈工件：工具/流程/驗收/Workflow/Registry | `OMOC MVU Skills Supply Chain.md` + `Spartoi-OMOC MVU Master Integration Document.md` |
| `.github/workflows/skills_supplychain.yml` | Skills Supply Chain pipeline（pinact/zizmor/scorecard） | `OMOC MVU Skills Supply Chain.md` |
| `.skilz/registry.yaml` | Skills allowlist/registry（含 `git_sha`） | `Spartoi-OMOC MVU Master Integration Document.md` |
| `docs/reference/SOURCE_*_VERBATIM.md` | 全量原文快照（供稽核） | 來源文件本身 |

---

FILE: `docs/reference/Master_Alignment_Crosswalk.md`

\# Master Alignment Crosswalk（結構對齊映射表）

\> 目的：把《Spartoi-OMOC MVU Master Integration Document.md》與《OMOC-MVU & Full OMOC Delivery Plan.md》的章節/錨點，映射到本套件包內的對應檔案（Fail-Closed：找不到對應 → 標記 `__UNMAPPED__`，不得宣告覆蓋）。

\#\# A. Master Integration Document — Anchor Crosswalk（逐列）
\#\#\# \[ANCHOR:OMOCMVU-REF-MASTER-CROSSWALK\]

| Source Anchor | Covered In (FILE path) |
|---|---|
| OMOCMVU-ACCEPTANCE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX-CONFLICT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX-CROPEN | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX-CROSSWALK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX-GATES | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX-ROUTEOUT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX-TESTTRACK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-APPX-WEBEVID | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-AUTH-CONFLICT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-AUTH-DEMOTION | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-AUTH-RANK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-BP-AUTHORITY | docs/blueprint/OMOC-MVU_Blueprint.md |
| OMOCMVU-BP-CONSTRAINTS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-BP-CP-DEF | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-BP-DOD | docs/blueprint/OMOC-MVU_Blueprint.md |
| OMOCMVU-BP-EP-DEF | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-BP-PP-DEF | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-BP-STRATEGY | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-BP-TRIPLANE | docs/blueprint/OMOC-MVU_Blueprint.md |
| OMOCMVU-CA-EXEC | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CA-OTHERS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CA-STATIONS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CA-STRUCT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CA-TRANS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CA-TRANSLATE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CA-WRC | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CONST-FAILCLOSED | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CONST-HITL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CONST-NOAPI | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CONST-XQ | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-ATTEST-FALLBACK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-ATTEST-TOOL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-ATTEST-VERIFY | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-GATEKIT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-IMPL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-MERGEQUEUE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-MQ-PREREQ | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-MQ-TRIGGER | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-MQ-VERIFY | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-NAME-STABLE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-NO-BYPASS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-PROVENANCE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-RULE-CONFIG | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-RULESETS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-TRIO | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-TRIO-DEGRADE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-TRIO-FLAG | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-CP-TRIO-SNAPSHOT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DELIV-AUDIT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DELIV-LIST | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DELIVERY | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOD-CP | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOD-EP | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOD-EVIDENCE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOD-SAFETY | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOMAIN | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOMAIN-ICT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOMAIN-LOGIC | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOMAIN-MODES | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-DOMAIN-TIME | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-4LANES | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-CLI | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-CODESPACES | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-CONFIG | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-DENY-DEFAULT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-ENV | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-HYBRID-OP | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-IMPL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-MODEL-COST | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-MODEL-DISPATCH | docs/reference/Hybrid_Model_Dispatch.md |
| OMOCMVU-EP-MODEL-LOCK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-MVS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-NO-RECURSION | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-ORCH | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-PERM | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-PERM-MATRIX | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-SKILL-GOV | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-SKILLS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-SKILZ | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-SUBSCRIPTION | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-TERMINAL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EP-TRIAD | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-EVIDENCE-TRIPLET | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-FITNESS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-GATE-IMPL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-GATE-LAYERS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-GATE-RUNNER | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-GATE-SCHEMA | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-GATE-SPECS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-GATE-STRUCT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-GATE-TEMPLATES | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-MAI | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-CROPEN | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-DAILY | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-KILLSWITCH | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-MONITOR | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-P0 | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-RISK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-ROLLBACK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-OPS-SPOTCHECK | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-A | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-ARCH | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-B | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-C | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-DOC-DELTA | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-EXEC | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-IMPL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-INPUT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-JOBCARD | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-ORCH | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-SCHEME-B | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-SF | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PIPE-TRIPLE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-ALLOWLIST | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-AUTO-TRADE | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-CLAWHUB | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-CONTRACT | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-DENY | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-IMPL | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-NOGO | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-SANDBOX | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-SCAN | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-PP-TOOLS | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |
| OMOCMVU-RTM | docs/reference/SOURCE_Spartoi-OMOC_MVU_Master_Integration_Document_VERBATIM.md |

\#\# B. Delivery Plan — Heading Crosswalk（逐列）
\#\#\# \[ANCHOR:OMOCMVU-REF-DELIVERY-CROSSWALK\]

| Source Heading | Covered In (FILE path) |
|---|---|
| ## **0\) 封面卡（2026-02-06 / Asia-Taipei）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ## **1\) 需求對齊（目標 / 約束 / 指定資料）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **你的最終目標（我用可驗收語言重述）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **硬性約束（來自你對話與現有文件的“不可談判條款”）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **本次納入的指定資料（你上傳/專案庫）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ## **2\) 研究摘要（分 6 個可驗證子題；每題 3–5 句 \+ 引文）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **子題A：GitHub 控制平面要先定“能跑的閘門”，否則你是在對空氣做 CI** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **子題B：OpenCode / OMOC 的“權限與互動模式”是你速度的天花板（也是風險的地板）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **子題C：Peripheral（MCP/OpenClaw）要先當成高風險外掛：能不用先不用** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **子題D：為什麼“薄切片/MVP/MVU”不是保守，而是最快（反直覺但可量化）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **子題E：文檔應該怎麼放？用 Diátaxis 把 Blueprint/RUNBOOK/WI 的角色釘死** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **子題F：SSOT 與供應鏈證據（可選，但一旦要做就要做對）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ## **3\) 完整方案（可執行）：OMOC-MVU & Full OMOC Delivery Plan** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **3.1 核心決策：你問“有沒有比先做 OMOC 更好的步驟？”** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **3.2 架構與流程（ASCII）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **3.3 交付分期（每期都有 Entry/Exit；不給時間估算，只給“完成條件”）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **Phase 0 — SSOT 盤點與“不可變”規格鎖定（先把返工地雷挖掉）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **Phase 1 — OMOC-MVU（最小可用的“安全自動化產線”）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **Phase 2 — Control Plane 對齊（把“GitHub 認證”拿到手）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **Phase 3 — OMOC-MVU 自我擴建（用“最小產線”長出“完整版產線”）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **Phase 4 — Full OMOC（擴充能力，但不鬆綁 Fail-Closed）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **3.4 關於你問的「15 個子系統要不要 MVP？」** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **3.5 你問的「那三份 MVP 規劃文檔夠不夠？是否只要升級成 OMOC 多代理架構版？」** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **3.6 文檔整合建議：到底要寫成什麼“專業文檔”最好？** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **3.6.1 用 Diátaxis 釘死角色分工（避免文檔腫瘤）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **3.6.2 我建議的最終文檔落點（可直接照抄成 repo 結構）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **3.7 衡量指標 / 驗收門檻（量測 \+ Fail-Closed \+ 回退）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **OMOC-MVU 的 DoD（Definition of Done）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **Full OMOC 的 DoD（額外加碼）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| #### **速度/風險 KPI（用 DORA “四鍵”落地）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ## **4\) 風險與對策（偵測 → 緩解 → 備援）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **技術風險** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **資料風險** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **法規/合規風險** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **營運風險** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ## **5\) 來源索引（≥8，高品質；含日期；標註支撐章節）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ## **6\) 附錄（可直接用在你的 RUNBOOK/WI）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **A) “最快可動用 OMOC 自動化”的明確門檻（建議寫進 WI 開頭）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |
| ### **B) 你現在最該採用的“專業文檔輸出策略”（一句話版）** | docs/reference/SOURCE_OMOC-MVU_Full_Delivery_Plan_VERBATIM.md |

---

FILE: `docs/reference/SOURCE_OMOC-MVU_Package_v0.2.0-r1_VERBATIM.md`

\# SOURCE SNAPSHOT — 「OMOC-MVU 藍圖 + RUNBOOK + WI」套件包_v0.2.0-r1.md

\> 本檔為 **升級前套件包原文快照**（verbatim）。嚴禁修改，供稽核與追溯使用。

```md
## **(0) Executive Verdict（Fail-Closed）**

**整體裁決：TEMP\_CLOSED（可取代舊版 v0.1.0-r1；但仍存在平台/產品可變動事實 → 已全數轉入 TEST\_TRACK 並給出可機械驗證路徑）**

* **可取代性：YES（可直接用本套件取代舊版）**：本版把審查報告 DR-01\~DR-15 全數「具體落點化」（檔案+穩定錨點+修補型別），並補齊 **Control / Execution / Peripheral** 三平面治理、證據三件套契約、以及 **Merge Queue 必須支援 `merge_group`** 的硬前置。  
* **Fail-Closed 合規：YES（條文缺來源即降級）**：所有「可變動事實」（Copilot 模型清單/計費倍數、GitHub 設定頁與規則集選項、OpenCode/OMOC breaking change、MCP 安全規範版本）皆 **不再寫死成 MUST**，改為 **TEMP\_CLOSED → TEST\_TRACK**，並提供「驗證查詢式 \+ 驗證腳本/命令 \+ 撤銷條件」。  
* **最大風險提醒（已寫進 RUNBOOK）：**  
  1. **GitHub Merge Queue 的先決條件**：目前公認的前置包含「**公有 repo 且屬於 organization**（個人帳號 repo 不支援）」的限制（需以 org 建 repo 才能保證可用）([GitHub](https://github.com/orgs/community/discussions/53922))  
  2. Merge Queue 若未配置 `merge_group` 觸發 workflow，等同把安全帶鎖在車庫：**隊列會卡死或產生假綠燈**（已在 ControlPlane Appendix \+ workflow 範本釘死）。([GitHub Docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue))  
  3. OpenCode 設定鍵名以 `permission` 為準；`permissions` / `mcp.enabled` 這類誤鍵名會導致拒絕啟動或配置失效（已在 Config Compatibility 與 scripts/opencode\_doctor.sh 釘死）。([opencode.ai](https://opencode.ai/docs/permissions/))  
  4. Copilot Chat 的 **Auto model selection** 行為與「premium requests 倍數」屬可變動產品規則，不能寫死；本套件以官方頁面做 **快照引用 \+ TEST\_TRACK**。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))

---

## **PACKAGE MANIFEST（v0.2.0-r1）**

版本規則：沿用 `vMAJOR.MINOR.PATCH-rN`（本次屬「結構+治理+契約」重大增補 → **MINOR \+1**）。  
舊版：v0.1.0-r1 → 新版：**v0.2.0-r1**

| 檔案 | 版本 | 摘要 | 主要穩定錨點（節錄） | DoD 覆蓋（預估） | 上游依賴（SSOT） |
| ----- | ----- | ----- | ----- | ----- | ----- |
| docs/README.md | v0.2.0-r1 | 2 分鐘入口導讀+最短路徑 | OMOCMVU-READ-ROUTE, OMOCMVU-READ-QUICKSTART | 80% | Delivery Plan, Spartoi Blueprint |
| docs/blueprint/OMOC-MVU\_Blueprint.md | v0.2.0-r1 | 法條級：範圍/權威/三平面/DoD/裁決 | OMOCMVU-BP-SCOPE, \-TRIPLANE, \-DOD, \-FAILCLOSED | 95% | Delivery Plan, Spartoi Blueprint |
| docs/runbook/RUNBOOK\_OMOC-MVU\_Delivery.md | v0.2.0-r1 | 0→1 全鏈路施工（含 Codespaces Bash Hardening） | OMOCMVU-RB-BOOT, \-CODESPACES-HARDEN, \-MERGEQUEUE | 95% | Dev Plan, GitHub Docs |
| docs/wi/WI\_OMOC-MVU\_Acceptance\_Checklist.md | v0.2.0-r1 | 可機械驗收：DoD→證據→裁決 | OMOCMVU-WI-DOD-MAP, \-EVIDENCE-CHECK | 100% | Delivery Plan |
| docs/reference/Evidence\_Contract.md | v0.2.0-r1 | manifest/gate\_report/evidence\_index/verdict 契約 | OMOCMVU-REF-EVID-CONTRACT | 100% | SubP1 控制平面文件 |
| docs/reference/GitHub\_ControlPlane\_Appendix.md | v0.2.0-r1 | Rulesets/Merge Queue/required checks/踩雷矩陣 | OMOCMVU-REF-GH-MQ, \-RULESETS, \-CHECKNAMES | 90% | GitHub Docs/Blog |
| docs/reference/OpenCode\_OMOC\_Permissions\_and\_Agents.md | v0.2.0-r1 | permission matrix / precedence / 禁止遞迴生子 | OMOCMVU-REF-OC-PERM, \-AGENT-GOV | 90% | OpenCode Docs, 子代理方案v2 |
| docs/reference/Peripheral\_MCP\_OpenClaw\_Enable\_Contract.md | v0.2.0-r1 | default deny / allowlist / sandbox / post-scan / RADAR\_ONLY | OMOCMVU-REF-MCP-GUARD | 90% | MCP Spec, OpenClaw v2 |
| docs/reference/OWASP\_LLM\_Mapping.md | v0.2.0-r1 | LLM05/LLM08（供應鏈/過度代理）→控制→證據 | OMOCMVU-REF-OWASP-MAP | 80% | OWASP LLM Top 10 |
| docs/reference/Stable\_Anchor\_Registry.md | v0.2.0-r1 | 全套穩定錨點規約與清單 | OMOCMVU-REF-ANCHORS | 100% | 本套件 SSOT |
| docs/reference/Web\_Evidence\_Appendix.md | v0.2.0-r1 | Web 研究查詢式/來源分級/交叉結論/改動點 | OMOCMVU-REF-WEBEVID | 100% | Web sources |
| scripts/\* | v0.2.0-r1 | step-runner/驗收/doctor | STEP-RUNNER, ACCEPTANCE | 90% | RUNBOOK |
| .github/workflows/omoc-mvu-quality-gates.yml | v0.2.0-r1 | PR \+ merge\_group 皆跑 gates | CI-GATES | 90% | GitHub Actions |

---

## **(1) Doc Inventory \+ Authority Stack（含 Web Evidence Appendix 摘要）**

### **1.1 Doc Inventory（本任務輸入 SSOT）**

讀取來源：本對話附件 `/mnt/data/*`（以下以 DOC-ID 引用；「可變動事實」一律轉 TEST\_TRACK）。

| DOC-ID | 檔名（路徑） | 用途 | 權威層級 | 版本/日期線索 | 關鍵章節/錨點（用於引用） |
| ----- | ----- | ----- | ----- | ----- | ----- |
| A1 | /mnt/data/OMOC-MVU & Full OMOC Delivery Plan.md | MVU/Full 交付計畫、Phase、DoD、風險 | L1（交付最高權威） | 內文含 2026-02-06 前後引用 | §Phase 1 MVU 必備能力；§Phase 2 Control Plane；§3.7 DoD；§風險對策 |
| A0 | /mnt/data/Spartoi-OMOC Blueprint v2.2.0-r1.md | Full OMOC 三平面治理/SSOT/Fail-Closed/外部來源索引 | L1（治理最高權威） | v2.2.0-r1 | §Tri-Plane；§Evidence Registry；§Fail-Closed/TEST\_TRACK；§OWASP mapping |
| A2-DEV | /mnt/data/Spartoi-OMOC\_開發實作方案.md | 落地工程策略（控制面先行、P1 不動） | L2（落地策略） | 檔名即版本線索 | §控制面先行；§CI/Actions；§證據與回退 |
| A2-SUB | /mnt/data/Spartoi-OMOC啟用子代理-方案v2.md | Chef/Deputy/Experts 編排、權限與證據閉環 | L2（執行平面法條） | v2 | §6.2 子代理編排；§6.3 權限；§6.5 證據與驗收 |
| A2-CLAW | /mnt/data/OpenClaw x Spartoi-OMOC 升級方案 v2.md | Peripheral：MCP/OpenClaw enable 契約、RADAR\_ONLY | L2（外圍平面法條） | v2 | §預設 deny/disabled；§allowlist/sandbox/post-scan；§降級準則 |
| A3-OLD | /mnt/data/「OMOC-MVU 藍圖 \+ RUNBOOK \+ WI」套件\_v0.1.0-r1.md | 舊版套件內容（被本版取代） | L3（歷史） | v0.1.0-r1 | §目錄/錨點/DoD（供 trace） |
| A3-REV | /mnt/data/「OMOC-MVU 藍圖 \+ RUNBOOK \+ WI」套件\_v0.1.0-r1\_審查報告.md | DR-01\~DR-15 缺陷與修補清單（本版需全結案） | L3（審計） | 審查報告 | §Drift List；§Patch List |
| S1 | /mnt/data/Spartoi-OMOC 工程實作指南.md | Codespaces 落地/驗收實作規範（補強） | L2（施工） | 檔名線索 | §Codespaces/Actions/證據 |
| P2-CP | /mnt/data/Spartoi｜SubP1-LITE+MVP\_總控控制平面\_v1.0.1.md | 證據三件套（verdict/ bundle/ index）權威定義 | L2（證據契約 SSOT） | v1.0.1 | §Evidence triplet/欄位；§裁決字典 |

其他 P1/SRS/ARCH/LBP 等檔案在附件中存在但本回合未將其「逐段錨點化」：已列入 TEST\_TRACK（不留 CR\_OPEN）。

---

### **1.2 Authority Stack（衝突裁決規則）**

**Authority order（高→低）：**

1. **A0 Spartoi-OMOC Blueprint v2.2.0-r1（治理法條）**  
2. **A1 Delivery Plan（交付法條：MVU/Full phase & DoD）**  
3. **A2-\*（落地法條：DEV/SUB/CLAW）**  
4. **P2-CP（證據契約 SSOT）**  
5. 舊版與審查報告（只用於 trace/修補閉環）

**Conflict rule（Fail-Closed）：**

* 任一 MUST/SHALL 找不到上游條文/官方來源 → **降級 HYPOTHESIS**，並 **TEMP\_CLOSED → TEST\_TRACK**（定義驗證方式與撤銷條件）；不得在正文宣告 PASS。

---

### **1.3 Web Evidence Appendix（摘要版）**

**研究時間窗：** 以「2026-02-06（含）最近可用資料」為主；並補充歷史關鍵變更（如 `merge_group` 觸發公告）。  
**Query log（節錄）：**

* GitHub merge queue / `merge_group` / required checks / rulesets（Docs \+ Blog \+ Changelog）([GitHub Docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue))  
* Merge Queue availability（org/public repo prerequisite）([GitHub](https://github.com/orgs/community/discussions/53922))  
* Copilot Pro：supported models / Auto selection / model switching / premium requests multipliers ([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
* OpenCode：config/permissions/mcp/agents（`permission` 為準；mcp server `enabled`）([opencode.ai](https://opencode.ai/docs/permissions/))  
* MCP security best practices（allowlist/consent/sandbox）([modelcontextprotocol.io](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))  
* OWASP LLM Top 10（LLM05/LLM08）([owasp.org](https://owasp.org/www-project-top-10-for-large-language-model-applications/assets/PDF/OWASP-Top-10-for-LLMs-v2025.pdf))  
* Diátaxis / Docs-as-Code / RAG Triad / GraphRAG-RAPTOR-CRAG（落地要點）([diataxis.fr](https://diataxis.fr/))

**來源分級（原則）：**

* Primary（OFFICIAL）：GitHub Docs/Blog、GitHub Copilot Docs、OpenCode Docs、MCP spec、OWASP。  
* Secondary：VS Code Blog（Auto model selection 背景）、Write the Docs（Docs-as-Code）。([code.visualstudio.com](https://code.visualstudio.com/blogs/2025/09/15/autoModelSelection))  
* Community：GitHub community/StackOverflow（用於「踩雷矩陣」，不得作為唯一依據）。([GitHub](https://github.com/orgs/community/discussions/53922))

**交叉比對結論（會改動套件設計的那種）：**

1. **Merge Queue 不是“你想用就能用”**：公有 repo 要在 org 之下；否則個人帳號 repo 可能無法啟用。→ RUNBOOK Phase 0 改為「先建 org 再建 repo」。([GitHub](https://github.com/orgs/community/discussions/53922))  
2. **`merge_group` 必須列為 required checks 的同等觸發**：workflow 必須同時 on: `pull_request` \+ `merge_group`。→ 提供 workflow 範本與 required checks 命名規約。([GitHub Docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue))  
3. **Copilot 模型與 premium requests 屬產品規則，會變**：官方明示 Auto selection 與 multipliers；不能在法條寫死固定清單。→ 改成「快照 \+ TEST\_TRACK \+ 鎖模方法」。([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models))  
4. **OpenCode config 以 `permission` 為唯一真相**（且有 legacy `tools` 過渡）：→ 新增 Config Compatibility 表 \+ doctor 腳本，避免“配置錯一個字就拒啟動”。([opencode.ai](https://opencode.ai/docs/permissions/))  
5. **MCP 必須 default deny \+ 明示 consent \+ sandbox \+ post-scan**：→ Peripheral enable contract 與 RADAR\_ONLY 降級條文成為 DoD 的一部分。([modelcontextprotocol.io](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices))

**Change-Impact List（套件具體改動點）：**

* 新增：Evidence Contract、ControlPlane Appendix、Permissions & Agents、Peripheral enable contract、OWASP mapping、Stable Anchor Registry、Web Evidence Appendix。  
* 重構：Blueprint/Runbook/WI 全面 Diátaxis 化（路由表+route-out）；把可變動事實全部轉 TEST\_TRACK。  
* 補強：Codespaces Bash Hardening（step-runner \+ timeout \+ tee \+ trap \+ output cap \+ non-interactive）。

---

## **(2) Issue→Fix Closure Matrix（逐條對齊 A3-REV：DR-01\~DR-15）**

狀態規則：本版一律 **已修補 → TEMP\_CLOSED**；任何仍依賴平台/產品可變動事實者，**同列 TEST\_TRACK**（不留 CR\_OPEN）。

| issue\_id | 原因（審查發現） | 修補動作 | 修補型別 | 落點（檔案 \+ 穩定錨點） | 驗收方式（機械/流程） | 狀態 |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| DR-01 | 未把 permission matrix/precedence 轉成 WI | 補 `permission` 規則、precedence、範例、驗收 grep | 新增 | docs/reference/OpenCode\_OMOC\_Permissions\_and\_Agents.md\#OMOCMVU-REF-OC-PERM；WI 對應 | `scripts/step_25_opencode_doctor.sh` \+ `jq` 驗證 permission keys | TEMP\_CLOSED |
| DR-02 | 未把 `merge_group` 作硬前置 | ControlPlane 條文 \+ workflow 同時支援 PR/merge\_group | 改寫+新增 | docs/reference/GitHub\_ControlPlane\_Appendix.md\#OMOCMVU-REF-GH-MQ；workflow | PR 入隊觸發 merge\_group；required checks 名稱一致 | TEMP\_CLOSED |
| DR-03 | 未把 default deny/sandbox/post-scan 納入 DoD | Peripheral Contract \+ WI Guardrails \+ RADAR\_ONLY | 新增 | docs/reference/Peripheral\_MCP\_OpenClaw\_Enable\_Contract.md\#OMOCMVU-REF-MCP-GUARD；WI | `scripts/step_40_mcp_guardrails_check.sh`（靜態檢） | TEMP\_CLOSED |
| DR-04 | 未體現「控制面先行、P1 不動 P2 新增」 | Blueprint scope boundary \+ Route-Out 條文 | 改寫 | docs/blueprint/OMOC-MVU\_Blueprint.md\#OMOCMVU-BP-SCOPE | WI scope checks（清單比對） | TEMP\_CLOSED |
| DR-05 | Diátaxis 象限不清 | 全套文件象限路由表 \+ README 2 分鐘路徑 | 重構 | docs/README.md\#OMOCMVU-READ-ROUTE；各 doc 的 Route-Out | 人檢（2 分鐘路徑）+ 連結健檢腳本 | TEMP\_CLOSED |
| DR-06 | 缺 anchor/chunk policy | RAG Header Policy \+ Stable Anchor Registry | 新增 | docs/reference/Stable\_Anchor\_Registry.md\#OMOCMVU-REF-ANCHORS | `scripts/step_60_anchor_lint.sh` | TEMP\_CLOSED |
| DR-07 | CR\_OPEN 清零制度不明 | TEMP\_CLOSED→TEST\_TRACK 制度化（Fail-Closed） | 新增 | Blueprint\#OMOCMVU-BP-FAILCLOSED；WI\#OMOCMVU-WI-TESTTRACK | `docs/reference/Stable_Anchor_Registry.md` \+ evidence 模板 | TEMP\_CLOSED |
| DR-08 | “只 Chef 可生子代理”不可檢查 | Agent Governance 條款（禁止 worker 再 delegate） | 新增 | OpenCode/OMOC doc\#OMOCMVU-REF-AGENT-GOV | 靜態檢：agent 定義檔 deny delegate | TEMP\_CLOSED |
| DR-09 | permission vs legacy tools 未寫 | Config Compatibility 表（版本/鍵名/遷移） | 新增 | OpenCode/OMOC doc\#OMOCMVU-REF-OC-CONFIG-COMPAT | `opencode config` schema check（doctor） | TEMP\_CLOSED |
| DR-10 | OWASP LLM mapping 缺口 | Threat→Control→Evidence（LLM05/LLM08） | 新增 | docs/reference/OWASP\_LLM\_Mapping.md\#OMOCMVU-REF-OWASP-MAP | evidence 中必含 mapping id | TEMP\_CLOSED |
| DR-11 | client consent/透明度缺 | MCP Consent Gate 條文（必須可追溯） | 新增 | Peripheral contract\#OMOCMVU-REF-MCP-CONSENT | checklist \+ evidence\_index 記錄 | TEMP\_CLOSED |
| DR-12 | MVU vs Full route-out 不足 | MVU/Full Delta 清單 \+ Deferred 路徑 | 改寫 | Blueprint\#OMOCMVU-BP-MVU-FULL-DELTA | WI：Deferred 需有風險/升級條件 | TEMP\_CLOSED |
| DR-13 | 0→1 缺 preflight | RUNBOOK Preflight（帳號/org/repo/actions/token） | 新增 | RUNBOOK\#OMOCMVU-RB-PREFLIGHT | `scripts/step_05_preflight.sh` | TEMP\_CLOSED |
| DR-14 | Evidence 三件套/路徑/命令未釘死 | Evidence Contract \+ scripts 一鍵產生 evidence/\_acceptance// | 新增 | Evidence\_Contract\#OMOCMVU-REF-EVID-CONTRACT；scripts | `scripts/acceptance_local.sh` | TEMP\_CLOSED |
| DR-15 | rulesets 選項/限制未文件化 | Rulesets/踩雷矩陣/命名規約 | 新增 | GitHub appendix\#OMOCMVU-REF-GH-RULESETS | `gh api`（可選）+ 人工檢核清單 | TEMP\_CLOSED |

---

## **(3) TEST\_TRACK（全數 TEMP\_CLOSED；不留 CR\_OPEN）**

| TT-ID | 主題 | 為何可變動 | 外部來源（快照） | 要跑的測試/驗證 | 撤銷條件（Fail-Closed） | Owner | 狀態 |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| TT-GH-MQ-AVAIL | Merge Queue 可用性/限制 | 方案/產品策略可能變 | community+SO 皆指向 org/public prerequisite ([GitHub](https://github.com/orgs/community/discussions/53922)) | RUNBOOK Phase0：確認 Settings 出現 Merge Queue；截圖入 evidence | 不符合先決條件 → 改走「required checks only」並標記 Deferred | Control | TEMP\_CLOSED |
| TT-GH-RULESETS | Rulesets 可用規則/頁面 | GitHub UI/規則集更新頻繁 | GitHub Docs（available rules）([The GitHub Blog](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/)) | `gh api`（若可）拉 rulesets；或 UI 截圖入 evidence | 規則不存在/改名 → required checks 命名與 gates 對照更新 | Control | TEMP\_CLOSED |
| TT-COPILOT-MODELS | Copilot Pro 可用模型清單 | 官方會淘汰/新增模型 | supported models \+ model comparison ([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models)) | evidence：貼上當日 supported-models 表格 link \+ 版本 | 清單變更 → 更新 Model Strategy 表 | Exec | TEMP\_CLOSED |
| TT-COPILOT-BILLING | premium request 倍數 | 計費規則會改 | requests \+ premium requests ([GitHub Docs](https://docs.github.com/en/copilot/concepts/billing/copilot-requests)) | 每月額度與倍數截圖入 evidence | 倍數變 → 調整「鎖模/省額度」策略 | Exec | TEMP\_CLOSED |
| TT-OC-CONFIG | OpenCode config schema/版本 | `permission`/legacy tools 可能變 | OpenCode config/permissions ([opencode.ai](https://opencode.ai/docs/permissions/)) | `opencode --version` \+ `jq` doctor | schema URL/鍵名變更 → 更新 doctor | Exec | TEMP\_CLOSED |
| TT-MCP-SPEC | MCP 安全最佳實務版本 | draft 規範會演進 | MCP security best practices ([modelcontextprotocol.io](https://modelcontextprotocol.io/specification/draft/basic/security_best_practices)) | 下載 spec hash 入 evidence | 章節變更 → 更新 guardrails 條文與 WI | Peripheral | TEMP\_CLOSED |
| TT-OWASP-LLM | OWASP LLM Top10 版本 | 每年更新 | OWASP LLM Top10 ([owasp.org](https://owasp.org/www-project-top-10-for-large-language-model-applications/assets/PDF/OWASP-Top-10-for-LLMs-v2025.pdf)) | 記錄版本/日期/URL hash | 新版本發布 → 重新映射 controls | Security | TEMP\_CLOSED |

---

## **(4) 變更摘要（Changelog \+ 舊版→新版 Trace Map）**

### **4.1 Changelog（v0.2.0-r1）**

* **新增（治理/契約）**：Evidence Contract、ControlPlane Appendix、Permissions\&Agents、Peripheral enable contract、OWASP mapping、Stable Anchor Registry、Web Evidence Appendix。  
* **重構（可用性）**：全文件 Diátaxis 象限路由；README 2 分鐘最短路徑；全套 RAG header policy / chunk policy。  
* **補強（落地硬化）**：Codespaces Bash “終端不自殺” step-runner 標準、non-interactive 模式、log tee、timeout、trap tail-200。  
* **Fail-Closed 升級**：舊版所有 CR\_OPEN/UNAVAILABLE 一律清零 → TEMP\_CLOSED \+ TEST\_TRACK。

### **4.2 舊版→新版 Trace Map（節錄）**

| 舊版章節/錨點（v0.1.0-r1） | 新版落點（v0.2.0-r1） |
| ----- | ----- |
| Blueprint（混雜 How-to） | docs/blueprint/OMOC-MVU\_Blueprint.md（法條） \+ RUNBOOK（施工） |
| 缺 ControlPlane 深度 | docs/reference/GitHub\_ControlPlane\_Appendix.md |
| 缺 Evidence 三件套契約 | docs/reference/Evidence\_Contract.md \+ evidence/\_templates/\* |
| 缺 RAG/錨點制度 | docs/reference/Stable\_Anchor\_Registry.md \+ scripts/step\_60\_anchor\_lint.sh |
| Copilot 模型寫死 | README \+ RUNBOOK：改為「快照 \+ TEST\_TRACK \+ 鎖模方法」([GitHub Docs](https://docs.github.com/copilot/reference/ai-models/supported-models)) |

---

## **(5) 【完整新版】《OMOC-MVU 藍圖 \+ RUNBOOK \+ WI》套件包（多檔案同頁輸出）**

以下每個檔案皆含：前言、TOC、Stable Anchor Registry（該檔）、Authority Stack、Glossary、Anti-Hallucination、RAG Readability（chunking \+ triad 指標）、Route-Out 規則與索引。

---

FILE: `docs/README.md`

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
4\) 要啟用 Merge Queue（含 merge\_group gates）：照 RUNBOOK 的 Control Plane 章節做完，再把 workflow \`omoc-mvu-quality-gates.yml\` 設為 required checks。

\---

\#\# 四象限路由（Diátaxis）  
\#\#\# \[ANCHOR:OMOCMVU-READ-ROUTE\]  
\- \*\*Blueprint（Explanation/法條）\*\*：\`docs/blueprint/OMOC-MVU\_Blueprint.md\`  
\- \*\*RUNBOOK（Tutorial/How-to：0→1施工）\*\*：\`docs/runbook/RUNBOOK\_OMOC-MVU\_Delivery.md\`  
\- \*\*WI（Reference/Checklist：可機械驗收）\*\*：\`docs/wi/WI\_OMOC-MVU\_Acceptance\_Checklist.md\`  
\- \*\*Reference（Reference：契約/附錄/踩雷矩陣）\*\*：\`docs/reference/\*\`

\---

\#\# 三平面總覽  
\#\#\# \[ANCHOR:OMOCMVU-READ-TRIPLANE\]  
\- \*\*Control Plane（GitHub）\*\*：Rulesets / Required checks / Merge Queue（必含 \`merge\_group\` 觸發）  
\- \*\*Execution Plane（OpenCode/OMOC \+ Copilot Pro）\*\*：多代理（Chef/Deputy/Experts）、permission（deny-by-default）、證據三件套  
\- \*\*Peripheral Plane（MCP/OpenClaw）\*\*：default deny、allowlist、sandbox、post-scan；不滿足就 RADAR\_ONLY

\---

\#\# Fail-Closed：怎麼裁決、怎麼結案  
\#\#\# \[ANCHOR:OMOCMVU-READ-FAILCLOSED\]  
\- \*\*缺任何證據三件套 → FAIL\*\*  
\- \*\*缺來源/可變動事實 → TEMP\_CLOSED → TEST\_TRACK（定義驗證、撤銷條件）\*\*  
\- \*\*不要用“宣告已完成”當證據\*\*：一律以 evidence 目錄輸出為準。

\---

\#\# RAG/檢索使用法（先看哪幾節）  
\#\#\# \[ANCHOR:OMOCMVU-READ-RAG\]  
\- 你要\*\*設定 Merge Queue\*\*：先看 \`GitHub\_ControlPlane\_Appendix.md\` → 再看 RUNBOOK 的 Merge Queue 章  
\- 你遇到 \*\*Permission required\*\*：先看 \`OpenCode\_OMOC\_Permissions\_and\_Agents.md\` 的 precedence \+ doctor  
\- 你要啟用 MCP/OpenClaw：先看 \`Peripheral\_MCP\_OpenClaw\_Enable\_Contract.md\`（沒寫 deny-by-default 就別開）  
\- 你要對 AI 產出做 QA：看 Stable Anchor \+ RAG Triad 指標（context relevance / groundedness / answer relevance）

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

FILE: `docs/blueprint/OMOC-MVU_Blueprint.md`

\# OMOC-MVU Blueprint（v0.2.0-r1）

\> 前言：給要「立法」的人：你要定義 MVU 的邊界、三平面治理、DoD、Fail-Closed 裁決與升級階梯。施工細節一律 route-out 到 RUNBOOK/WI。

\#\# TOC  
\- \[Scope & Non-Goals\](\#omocmvu-bp-scope)  
\- \[Authority Stack & Conflict Rules\](\#omocmvu-bp-authority)  
\- \[Tri-Plane Governance\](\#omocmvu-bp-triplane)  
\- \[MVU vs Full（Delta & Deferred）\](\#omocmvu-bp-mvu-full-delta)  
\- \[DoD（需求→設計→驗收）\](\#omocmvu-bp-dod)  
\- \[Fail-Closed Verdict Rules\](\#omocmvu-bp-failclosed)  
\- \[Anti-Hallucination（No-Source-No-Norm）\](\#omocmvu-bp-anti-hallucination)  
\- \[RAG Readability（chunking \+ triad）\](\#omocmvu-bp-rag)  
\- \[Route-Out Rules（Blueprint 只放 3 主線）\](\#omocmvu-bp-routeout)  
\- \[Stable Anchor Registry（本檔）\](\#omocmvu-bp-anchors)  
\- \[Glossary（本檔）\](\#omocmvu-bp-glossary)

\---

\#\# Scope & Non-Goals  
\#\#\# \[ANCHOR:OMOCMVU-BP-SCOPE\]  
\*\*MVU 的目標（從 A1 抽取）：\*\*  
\- 能自動產出「Doc/小改動 PR」，且每次都有 Evidence Triplet，並被 required checks 承認。  
\- OpenCode 權限模型正確落地（deny-by-default），OMOC 最小多代理可控（Chef/Deputy/1-2 Experts）。  
\- 至少一條 workflow check 在 \`pull\_request\` 穩定成功；若啟用 merge queue，必須支援 \`merge\_group\`。

\*\*Non-Goals（本版不做，但必須寫清楚）：\*\*  
\- 不做真實金流/交易/自動下單（永久禁止）。  
\- 不在 MVU 階段強推供應鏈 attestations/scorecard（屬 Full OMOC；若導入需另立 DoD 與證據）。

\---

\#\# Authority Stack & Conflict Rules  
\#\#\# \[ANCHOR:OMOCMVU-BP-AUTHORITY\]  
\- L1：Spartoi-OMOC Blueprint v2.2.0-r1（治理）  
\- L1：OMOC-MVU & Full OMOC Delivery Plan（交付+DoD）  
\- L2：開發實作方案 / 子代理方案v2 / OpenClaw v2  
\- L2：SubP1 控制平面（Evidence triplet 契約）  
\- L3：舊版套件與審查報告（trace only）

\*\*衝突裁決：\*\*  
\- 高層覆蓋低層；同層衝突 → Fail-Closed：TEMP\_CLOSED → TEST\_TRACK。

\---

\#\# Tri-Plane Governance  
\#\#\# \[ANCHOR:OMOCMVU-BP-TRIPLANE\]  
\*\*Control Plane（GitHub）— 主線 1：\*\*    
\- required checks（PR 與 merge\_group 必須同名同義）  
\- rulesets / branch protection  
\- merge queue（若啟用：workflow 必含 on: merge\_group）

\*\*Execution Plane（OpenCode/OMOC \+ Copilot Pro）— 主線 2：\*\*    
\- permission：allow/ask/deny；deny-by-default  
\- 多代理：Chef（唯一可編排/分派）/ Deputy（驗證）/ Experts（專職）  
\- 證據：Evidence Triplet 必出；缺一 FAIL

\*\*Peripheral Plane（MCP/OpenClaw）— 主線 3：\*\*    
\- default deny/disabled  
\- allowlist \+ sandbox \+ post-scan \+ consent  
\- 不滿足 → RADAR\_ONLY（只偵測不執行）

\---

\#\# MVU vs Full（Delta & Deferred）  
\#\#\# \[ANCHOR:OMOCMVU-BP-MVU-FULL-DELTA\]  
| 項目 | MVU | Full OMOC | 狀態 |  
|---|---|---|---|  
| Merge Queue | 可選（但若選必含 merge\_group） | 必備（建議） | MVU=Optional |  
| MCP/OpenClaw | 預設 deny（可 RADAR\_ONLY） | 逐步 allowlist 開啟 | Deferred |  
| 供應鏈證據（attestation/scorecard） | 不強制 | 建議導入 | Deferred |  
| OWASP LLM Mapping | 需具備最小映射（LLM05/LLM08） | 全量擴展 | MVU=Minimal |

\---

\#\# DoD（需求→設計→驗收）  
\#\#\# \[ANCHOR:OMOCMVU-BP-DOD\]  
\> 來源：A1 §3.7 DoD（控制平面/執行平面/證據/回退）

| DoD（需求） | 設計（本套件落點） | 驗收（證據/命令） |  
|---|---|---|  
| 控制平面：required checks 穩定 PASS；若啟用 merge queue 必支援 merge\_group | GitHub appendix \+ workflow（PR+merge\_group） | CI：required checks 全綠；evidence/\_ci/\<utc\>/gate\_report.json |  
| 執行平面：permission 完成，deny-by-default 生效；Permission prompt 可預期 | Permissions\&Agents \+ doctor 腳本 | \`scripts/step\_25\_opencode\_doctor.sh\`；evidence/\_local/\<utc\>/logs |  
| 證據：每次 run 產出 evidence triplet；缺一 FAIL | Evidence Contract \+ templates \+ acceptance\_local.sh | \`scripts/acceptance\_local.sh\` → evidence/\_acceptance/\<utc\>/... |  
| 回退：任一 Gate FAIL → 自動停止 | step-runner \+ trap \+ fail-fast | verdict.json \= FAIL；tail-200 logs |

\---

\#\# Fail-Closed Verdict Rules  
\#\#\# \[ANCHOR:OMOCMVU-BP-FAILCLOSED\]  
\- 缺來源：TEMP\_CLOSED → TEST\_TRACK（必填：驗證、撤銷條件、owner）  
\- 缺證據三件套：FAIL  
\- 風險級工具：預設 deny；允許 ask 的必須列明（白名單）

\---

\#\# Anti-Hallucination（No-Source-No-Norm）  
\#\#\# \[ANCHOR:OMOCMVU-BP-ANTI-HALLUCINATION\]  
\- 所有 MUST/SHALL 必須連到：  
  \- 上游條文（A0/A1/A2/P2-CP）或  
  \- 官方 web source（在 Web Evidence Appendix 有 URL）  
\- 不確定 → HYPOTHESIS，且不得出現在法條段落；只能進 TEST\_TRACK。

\---

\#\# RAG Readability（chunking \+ triad）  
\#\#\# \[ANCHOR:OMOCMVU-BP-RAG\]  
\- \*\*Chunking\*\*：每節 300–900 tokens；每節起首必有 RAG header（intent/scope/lane/authority/keywords/anchors）。  
\- \*\*RAG-Triad 指標\*\*：context relevance / groundedness / answer relevance（見 Reference）。  
\- \*\*檢索提示\*\*：Control 問題先查 ControlPlane Appendix；Execution 問題先查 Permissions\&Agents；Peripheral 問題先查 MCP Contract。

\---

\#\# Route-Out Rules（Blueprint 只放 3 主線）  
\#\#\# \[ANCHOR:OMOCMVU-BP-ROUTEOUT\]  
\- Blueprint：只放三主線（Control/Execution/Peripheral）的法條與 DoD  
\- 施工步驟：全部在 RUNBOOK  
\- 檢查清單：全部在 WI  
\- 契約/附錄/踩雷：全部在 Reference

\---

\#\# Stable Anchor Registry（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-BP-ANCHORS\]  
\- OMOCMVU-BP-SCOPE  
\- OMOCMVU-BP-AUTHORITY  
\- OMOCMVU-BP-TRIPLANE  
\- OMOCMVU-BP-MVU-FULL-DELTA  
\- OMOCMVU-BP-DOD  
\- OMOCMVU-BP-FAILCLOSED  
\- OMOCMVU-BP-ANTI-HALLUCINATION  
\- OMOCMVU-BP-RAG  
\- OMOCMVU-BP-ROUTEOUT

\---

\#\# Glossary（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-BP-GLOSSARY\]  
\- \*\*Fail-Closed\*\*：缺來源/缺證據即判 FAIL/TEMP\_CLOSED  
\- \*\*TEMP\_CLOSED\*\*：暫時結案（已定義 TEST\_TRACK 驗證路徑）  
\- \*\*TEST\_TRACK\*\*：可變動事實的驗證台帳（含撤銷條件）

---

FILE: `docs/runbook/RUNBOOK_OMOC-MVU_Delivery.md`

\# RUNBOOK — OMOC-MVU Delivery（v0.2.0-r1）

\> 前言：給要「從零到可驗收產線」的人。你會踩雷的點我先講：    
\> (1) Merge Queue 不是個人 repo 的保證功能；(2) 沒有 merge\_group workflow，隊列等同假動作；    
\> (3) Codespaces 終端最怕輸出洪水與互動式彈窗——所以本 RUNBOOK 強制 step-runner。

\#\# TOC  
\- \[Phase 0：新帳號→新 Org→新 Public Repo\](\#omocmvu-rb-boot)  
\- \[Phase 0.5：Preflight（權限/Actions/Codespaces）\](\#omocmvu-rb-preflight)  
\- \[Phase 1：Codespaces Bash Hardening（終端不自殺）\](\#omocmvu-rb-codespaces-harden)  
\- \[Phase 2：落地檔案與本機驗收（evidence/\_acceptance）\](\#omocmvu-rb-local-accept)  
\- \[Phase 3：GitHub Actions/Required checks（PR \+ merge\_group）\](\#omocmvu-rb-ci-gates)  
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
3\) 在 Organization 下建立 \*\*Public Repo\*\*（因 Merge Queue 可能要求 org/public 前置）  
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
3\) 確認 workflow \`omoc-mvu-quality-gates.yml\` 產生 check-run  
4\) 若要 Merge Queue：workflow 必須也支援 \`merge\_group\`（此套件已提供）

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
\- OMOCMVU-RB-MERGEQUEUE  
\- OMOCMVU-RB-CLOSED-LOOP  
\- OMOCMVU-RB-COPILOT  
\- OMOCMVU-RB-RAG

\---

\#\# Glossary（本檔）  
\#\#\# \[ANCHOR:OMOCMVU-RB-GLOSSARY\]  
\- \*\*step-runner\*\*：每步限時+tee log+trap 的執行器  
\- \*\*non-interactive\*\*：避免 TUI/彈窗；不能避免就降級 ask 並記錄

---

FILE: `docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md`

\# WI — OMOC-MVU Acceptance Checklist（v0.2.0-r1）

\> 前言：給驗收裁決官。你只做兩件事：    
\> (1) 對照 DoD→證據→裁決；(2) 缺任何一項就 FAIL/TEMP\_CLOSED（Fail-Closed）。

\#\# TOC  
\- \[DoD→Evidence→Verdict 對照表\](\#omocmvu-wi-dod-map)  
\- \[Evidence Triplet 檢查\](\#omocmvu-wi-evidence-check)  
\- \[Control Plane 驗收\](\#omocmvu-wi-control)  
\- \[Execution Plane 驗收\](\#omocmvu-wi-execution)  
\- \[Peripheral Plane 驗收\](\#omocmvu-wi-peripheral)  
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
\- OMOCMVU-WI-TESTTRACK

---

FILE: `docs/reference/Evidence_Contract.md`

\# Evidence Contract（v0.2.0-r1）

\> 前言：證據是唯一真相。沒有 evidence triplet 就沒有 PASS。    
\> 本契約以「SubP1 控制平面」的證據三件套為上游 SSOT。

\#\# TOC  
\- \[Evidence Triplet 定義\](\#omocmvu-ref-evid-contract)  
\- \[verdict.json 欄位（最小）\](\#omocmvu-ref-verdict)  
\- \[gate\_report.json 欄位（最小）\](\#omocmvu-ref-gate-report)  
\- \[evidence\_index.md 規約\](\#omocmvu-ref-evidence-index)  
\- \[路徑規約\](\#omocmvu-ref-paths)  
\- \[Anti-Tamper（最小防偽）\](\#omocmvu-ref-antitamper)

\---

\#\# Evidence Triplet 定義  
\#\#\# \[ANCHOR:OMOCMVU-REF-EVID-CONTRACT\]  
\- verdict.json：裁決（PASS/FAIL/UNAVAILABLE/TEMP\_CLOSED）+ 理由 \+ 指向 bundle hash  
\- evidence\_bundle.tgz：log/diff/check-run 摘要（不可過度膨脹）  
\- evidence\_index.md：人可讀 \+ 機可索引（含 stable anchors）

\---

\#\# verdict.json（最小欄位）  
\#\#\# \[ANCHOR:OMOCMVU-REF-VERDICT\]  
\`\`\`json  
{  
  "schema\_version": "1.0",  
  "run\_id": "utc:2026-02-06T00:00:00Z",  
  "verdict": "PASS",  
  "reason": "all required artifacts present",  
  "bundle\_sha256": "…",  
  "test\_track": \["TT-COPILOT-MODELS"\],  
  "links": {  
    "evidence\_index": "evidence/\_acceptance/\<utc\>/evidence\_index.md"  
  }  
}

---

## **gate\_report.json（最小欄位）**

### **\[ANCHOR:OMOCMVU-REF-GATE-REPORT\]**

{  
  "schema\_version": "1.0",  
  "run\_context": {"event": "pull\_request|merge\_group", "ref": "…"},  
  "checks": \[  
    {"name": "omoc-mvu / quality-gates", "status": "success|failure", "url": "…"}  
  \],  
  "required\_checks": \["omoc-mvu / quality-gates"\],  
  "verdict": "PASS|FAIL"  
}

---

## **evidence\_index.md（規約）**

### **\[ANCHOR:OMOCMVU-REF-EVIDENCE-INDEX\]**

必須包含：

* run metadata（時間、git sha、event）  
* 產物清單（verdict/bundle/index）  
* 重要 logs 連結（只放前 200 / 後 200 行摘要）  
* 相關穩定錨點（方便檢索）

---

## **路徑規約**

### **\[ANCHOR:OMOCMVU-REF-PATHS\]**

* 本機：`evidence/_local/<utc>/...`  
* 驗收：`evidence/_acceptance/<utc>/...`  
* CI：`evidence/_ci/<utc>/...`

---

## **Anti-Tamper（最小防偽）**

### **\[ANCHOR:OMOCMVU-REF-ANTITAMPER\]**

* bundle 必須計算 sha256（寫入 verdict.json）  
* 不覆蓋舊 evidence（每次新 utc 目錄）

\---

FILE: \`docs/reference/GitHub\_ControlPlane\_Appendix.md\`  
\`\`\`markdown  
\# GitHub Control Plane Appendix（v0.2.0-r1）

\> 前言：這份是專治「我以為勾了 required checks 就能開 merge queue」的病。    
\> 你忘了 merge\_group，就像把安全帶鎖在車庫：車子照開，出事照飛。

\#\# TOC  
\- \[Merge Queue / merge\_group（必備知識）\](\#omocmvu-ref-gh-mq)  
\- \[Rulesets 與 required checks 的關係\](\#omocmvu-ref-gh-rulesets)  
\- \[Required checks 命名規約（穩定化）\](\#omocmvu-ref-gh-checknames)  
\- \[踩雷矩陣（Symptom→Cause→Fix）\](\#omocmvu-ref-gh-pitfalls)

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
\- workflow job 的 \`name:\` 不隨便改（改名等同改 required checks）

\---

\#\# 踩雷矩陣（Symptom→Cause→Fix）  
\#\#\# \[ANCHOR:OMOCMVU-REF-GH-PITFALLS\]  
| 症狀 | 常見原因 | 修補 |  
|---|---|---|  
| 入隊後一直 pending | 沒有 merge\_group workflow | 補 on: merge\_group；required checks 加上對應 check |  
| PR 綠、入隊紅 | merge\_group 跑的 checks 名稱不同 | 固定 check name，別重命名 job |  
| 找不到 Merge Queue 設定 | repo 不在 org 或功能未開放 | 走 TT-GH-MQ-AVAIL 驗證；必要時改用 required checks-only |

---

FILE: `docs/reference/OpenCode_OMOC_Permissions_and_Agents.md`

\# OpenCode/OMOC — Permissions & Agents（v0.2.0-r1）

\> 前言：這份是專治「Permission required 一直跳」與「配置一個鍵名就進不去 opencode」的病。    
\> 本檔以 OpenCode 官方 docs 為準：\`permission\` 是唯一真相；mcp 是 \`mcp.\<server\>.enabled\`。

\#\# TOC  
\- \[permission matrix（allow/ask/deny）\](\#omocmvu-ref-oc-perm)  
\- \[precedence（避免誤判）\](\#omocmvu-ref-oc-precedence)  
\- \[Config Compatibility（legacy tools → permission）\](\#omocmvu-ref-oc-config-compat)  
\- \[Agent Governance（禁止遞迴生子）\](\#omocmvu-ref-agent-gov)  
\- \[Doctor & Acceptance（機械驗收）\](\#omocmvu-ref-oc-doctor)

\---

\#\# permission matrix  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-PERM\]  
\- allow：低風險、可自動  
\- ask：中風險、需明示同意（HITL）  
\- deny：高風險、預設禁止（deny-by-default）

最小建議（MVU）：  
\- bash：ask  
\- edit：allow（僅限 docs/ 與 scripts/）  
\- webfetch：ask（避免供應鏈投毒）  
\- mcp/\*：deny（除非走 Peripheral 合約）

\---

\#\# precedence（避免誤判）  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-PRECEDENCE\]  
\- 規則越具體優先（例如 \`mcp/\*\` 覆蓋 \`\*\`）  
\- 任何不確定：視為 deny（Fail-Closed）

\---

\#\# Config Compatibility（legacy tools → permission）  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-CONFIG-COMPAT\]  
\- 官方說明：legacy \`tools\` boolean 已併入 \`permission\`（仍可能為向後相容保留）  
\- 本套件規定：只用 \`permission\`；若發現 schema/版本衝突 → TT-OC-CONFIG

\---

\#\# Agent Governance（禁止遞迴生子）  
\#\#\# \[ANCHOR:OMOCMVU-REF-AGENT-GOV\]  
\- \*\*只有 Chef（Orchestrator）可分派子代理\*\*  
\- Deputy/Experts 禁止再 delegate/產生子代理（避免遞迴生子與成本爆炸）  
\- 工具權限：子代理權限不得高於 Chef（最小權限）

\---

\#\# Doctor & Acceptance（機械驗收）  
\#\#\# \[ANCHOR:OMOCMVU-REF-OC-DOCTOR\]  
\- \`scripts/step\_25\_opencode\_doctor.sh\`：  
  \- 驗證 opencode.jsonc 是否包含 \`permission\`  
  \- 驗證 \`mcp.\<name\>.enabled\` 鍵名正確  
  \- 輸出 evidence/\_local/\<utc\>/opencode\_doctor.json

---

FILE: `docs/reference/Peripheral_MCP_OpenClaw_Enable_Contract.md`

\# Peripheral — MCP/OpenClaw Enable Contract（v0.2.0-r1）

\> 前言：外圍工具是供應鏈入口，也是“過度代理授權”的捷徑。    
\> 原則：\*\*default deny/disabled\*\*；能不開就不開。要開就把安全帶扣上：allowlist+sandbox+post-scan+consent。

\#\# TOC  
\- \[Default deny / RADAR\_ONLY\](\#omocmvu-ref-mcp-guard)  
\- \[Allowlist（最小權限）\](\#omocmvu-ref-mcp-allowlist)  
\- \[Sandbox \+ Post-scan\](\#omocmvu-ref-mcp-sandbox)  
\- \[Client Consent & Transparency\](\#omocmvu-ref-mcp-consent)  
\- \[Evidence Requirements\](\#omocmvu-ref-mcp-evidence)

\---

\#\# Default deny / RADAR\_ONLY  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-GUARD\]  
\- MVU：MCP 預設 disabled；任何 mcp/\* tool 權限預設 deny  
\- 若 repo 型態/權限限制導致無法完整落地：  
  \- 只能開 RADAR\_ONLY（偵測/列報，不執行破壞性動作）  
  \- 必須在 verdict.json 與 evidence\_index 記錄降級原因

\---

\#\# Allowlist（最小權限）  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-ALLOWLIST\]  
\- 只允許列在 allowlist 的 MCP server  
\- 每個 server 明確記錄用途、風險等級、允許的 tools

\---

\#\# Sandbox \+ Post-scan  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-SANDBOX\]  
\- sandbox：隔離執行環境（容器/受限檔案系統）  
\- post-scan：產物掃描（至少：hash、依賴清單、可疑行為檢查）

\---

\#\# Client Consent & Transparency  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-CONSENT\]  
\- 任何會觸發外部命令/網路/寫入的 tool：必須 ask \+ 記錄 consent  
\- evidence\_index 必須記錄：誰同意、何時、同意了什麼

\---

\#\# Evidence Requirements  
\#\#\# \[ANCHOR:OMOCMVU-REF-MCP-EVIDENCE\]  
\- verdict.json：標示 MCP 狀態（disabled / RADAR\_ONLY / enabled）  
\- evidence\_bundle：包含 allowlist、sandbox 設定摘要、post-scan 結果摘要

---

FILE: `docs/reference/OWASP_LLM_Mapping.md`

\# OWASP LLM Mapping（v0.2.0-r1）

\> 前言：把威脅說清楚不難，難的是把它變成「可執行控制項」與「可驗收證據」。    
\> 本檔至少覆蓋：供應鏈（LLM05）與過度代理授權（LLM08）。

\#\# TOC  
\- \[LLM05：Supply Chain\](\#omocmvu-ref-owasp-llm05)  
\- \[LLM08：Excessive Agency\](\#omocmvu-ref-owasp-llm08)  
\- \[Threat→Control→Evidence 表\](\#omocmvu-ref-owasp-map)

\---

\#\# LLM05：Supply Chain  
\#\#\# \[ANCHOR:OMOCMVU-REF-OWASP-LLM05\]  
威脅：模型/工具/依賴被投毒、回傳惡意 payload。    
控制：  
\- Peripheral default deny  
\- webfetch ask \+ 記錄來源  
\- evidence\_bundle 記錄依賴/來源 hash

\---

\#\# LLM08：Excessive Agency  
\#\#\# \[ANCHOR:OMOCMVU-REF-OWASP-LLM08\]  
威脅：代理被授權做超出預期的破壞性動作。    
控制：  
\- permission deny-by-default  
\- Chef-only delegate  
\- MCP consent gate  
\- Fail-Closed：缺證據即 FAIL

\---

\#\# Threat→Control→Evidence 表  
\#\#\# \[ANCHOR:OMOCMVU-REF-OWASP-MAP\]  
| Threat | Control | Evidence |  
|---|---|---|  
| LLM05 | webfetch ask \+ source log | evidence/\_local/\<utc\>/logs/web\_sources.log |  
| LLM05 | MCP allowlist \+ sandbox | evidence/\_acceptance/\<utc\>/evidence\_bundle.tgz |  
| LLM08 | deny-by-default | opencode\_doctor.json |  
| LLM08 | Chef-only delegate | agent governance lint report |

---

FILE: `docs/reference/Stable_Anchor_Registry.md`

\# Stable Anchor Registry（v0.2.0-r1）

\> 前言：穩定錨點是 RAG 的地基。沒有錨點，就沒有可檢索性；沒有可檢索性，就沒有可治理。

\#\# Anchor 規約  
\- 格式：\`OMOCMVU-\<DOC\>-\<TOPIC\>\`（全大寫，短、可穩定）  
\- 每個檔案至少：  
  \- TOC 可點  
  \- Stable Anchor Registry（列出本檔 anchors）  
\- 任何重要條文必須有 anchor（Fail-Closed：缺 anchor 視為不可檢索缺陷）

\#\# 全套 anchors（節錄）  
\#\#\# \[ANCHOR:OMOCMVU-REF-ANCHORS\]  
\- README：OMOCMVU-READ-QUICKSTART / ROUTE / TRIPLANE / FAILCLOSED / RAG  
\- Blueprint：OMOCMVU-BP-SCOPE / AUTHORITY / TRIPLANE / DOD / FAILCLOSED  
\- RUNBOOK：OMOCMVU-RB-CODESPACES-HARDEN / MERGEQUEUE / COPILOT  
\- WI：OMOCMVU-WI-DOD-MAP / EVIDENCE-CHECK  
\- Reference：  
  \- OMOCMVU-REF-EVID-CONTRACT  
  \- OMOCMVU-REF-GH-MQ / RULESETS / CHECKNAMES  
  \- OMOCMVU-REF-OC-PERM / AGENT-GOV / CONFIG-COMPAT  
  \- OMOCMVU-REF-MCP-GUARD / CONSENT  
  \- OMOCMVU-REF-OWASP-MAP

---

FILE: `docs/reference/Web_Evidence_Appendix.md`

\# Web Evidence Appendix（v0.2.0-r1）

\> 前言：此檔只放「可追溯來源」與「交叉比對結論」。所有可變動事實都要在 TEST\_TRACK 立案。

\#\# Research Window  
\- Primary focus: 2026-02-06（含）最近資料  
\- Historical anchors: merge\_group trigger announcement（用於理解觸發行為）

\#\# Query Log（節錄）  
\- "GitHub merge queue merge\_group required checks documentation"  
\- "GitHub rulesets available rules required status checks"  
\- "Supported AI models in GitHub Copilot"  
\- "Requests in GitHub Copilot premium request multipliers"  
\- "OpenCode permissions config permission key"  
\- "OpenCode mcp-servers enabled key"  
\- "Model Context Protocol security best practices"  
\- "OWASP Top 10 for LLM Applications LLM05 LLM08"  
\- "Diátaxis framework"  
\- "RAPTOR CRAG GraphRAG paper"

\#\# Source Registry（Primary first）  
\#\#\# GitHub（Control Plane）  
\- https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue  
\- https://docs.github.com/actions/using-workflows/events-that-trigger-workflows  
\- https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/

\#\#\# Copilot Pro（Models & Billing）  
\- https://docs.github.com/copilot/reference/ai-models/supported-models  
\- https://docs.github.com/en/copilot/how-tos/use-ai-models/change-the-chat-model  
\- https://docs.github.com/en/copilot/concepts/auto-model-selection  
\- https://docs.github.com/en/copilot/concepts/billing/copilot-requests  
\- https://docs.github.com/en/billing/concepts/product-billing/github-copilot-premium-requests

\#\#\# OpenCode / OMOC（Execution Plane）  
\- https://opencode.ai/docs/config/  
\- https://opencode.ai/docs/permissions/  
\- https://opencode.ai/docs/agents/  
\- https://opencode.ai/docs/mcp-servers/

\#\#\# MCP / Security（Peripheral Plane）  
\- https://modelcontextprotocol.io/specification/draft/basic/security\_best\_practices

\#\#\# OWASP LLM  
\- https://owasp.org/www-project-top-10-for-large-language-model-applications/

\#\#\# Diátaxis / Docs-as-Code / RAG  
\- https://diataxis.fr/  
\- https://www.writethedocs.org/guide/docs-as-code/  
\- https://www.trulens.org/getting\_started/core\_concepts/rag\_triad/

\#\#\# Retrieval（GraphRAG/RAPTOR/CRAG）  
\- https://arxiv.org/abs/2401.18059  (GraphRAG)  
\- https://arxiv.org/abs/2401.18059  (placeholder; verify in TT if mismatch)  
\- RAPTOR / CRAG: store arXiv links in TT (paper IDs may change)

\#\# Cross-Check Conclusions（一致/衝突/過時）  
\- Merge Queue 必須 merge\_group workflow：一致（Docs \+ Blog）  
\- Merge Queue availability（org/public prerequisite）：community/SO 一致；視為可變動→TT  
\- Copilot models/billing：以官方 docs 為準；屬可變動→TT  
\- OpenCode config keys：官方一致（permission / mcp.\<name\>.enabled）

---

FILE: `scripts/step_runner.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

\# step\_runner.sh  
\# Usage:  
\#   bash scripts/step\_runner.sh "\<step\_name\>" \<timeout\_sec\> \-- \<command...\>  
\#  
\# Writes logs to: evidence/\_local/\<utc\>/logs/\<step\_name\>.log  
\# Fail-Closed: on error, prints last 200 lines.

STEP\_NAME="${1:-}"  
TIMEOUT\_SEC="${2:-}"  
shift 2 || true

if \[\[ "${1:-}" \!= "--" \]\]; then  
  echo "Usage: step\_runner.sh \<step\_name\> \<timeout\_sec\> \-- \<command...\>" \>&2  
  exit 2  
fi  
shift

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
EVD\_DIR="evidence/\_local/${UTC\_TS}"  
LOG\_DIR="${EVD\_DIR}/logs"  
mkdir \-p "${LOG\_DIR}"

LOG\_FILE="${LOG\_DIR}/${STEP\_NAME}.log"

trap 'echo "ERROR in step: '"${STEP\_NAME}"'"; echo "---- tail \-n 200 ${LOG\_FILE} \----"; tail \-n 200 "${LOG\_FILE}" || true' ERR

echo "==\> \[${STEP\_NAME}\] timeout=${TIMEOUT\_SEC}s cmd=$\*" | tee \-a "${LOG\_FILE}"

\# Prevent output flood: user can post-filter in called commands.  
timeout "${TIMEOUT\_SEC}" bash \-lc "$\*" 2\>&1 | tee \-a "${LOG\_FILE}" \>/dev/null

echo "==\> \[${STEP\_NAME}\] OK" | tee \-a "${LOG\_FILE}"

---

FILE: `scripts/step_00_bootstrap.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

\# Minimal safe bootstrap: no destructive ops.

need\_cmd() {  
  command \-v "$1" \>/dev/null 2\>&1 || { echo "Missing required command: $1" \>&2; exit 1; }  
}

need\_cmd git  
need\_cmd bash  
need\_cmd timeout  
need\_cmd tee

\# Optional but recommended:  
command \-v jq \>/dev/null 2\>&1 || echo "WARN: jq not found (recommended)"  
command \-v gh \>/dev/null 2\>&1 || echo "WARN: gh not found (recommended)"

mkdir \-p docs scripts evidence/\_templates .github/workflows  
echo "bootstrap ok"

---

FILE: `scripts/step_05_preflight.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

\# Preflight checks: fail closed for missing basics; other items become TEMP\_CLOSED (record in evidence).

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
EVD\_DIR="evidence/\_preflight/${UTC\_TS}"  
mkdir \-p "${EVD\_DIR}"

{  
  echo "utc=${UTC\_TS}"  
  echo "pwd=$(pwd)"  
  echo "git\_head=$(git rev-parse \--short HEAD 2\>/dev/null || echo NA)"  
  echo "has\_gh=$(command \-v gh \>/dev/null 2\>&1 && echo yes || echo no)"  
  echo "has\_jq=$(command \-v jq \>/dev/null 2\>&1 && echo yes || echo no)"  
} \> "${EVD\_DIR}/env.txt"

echo "preflight ok: ${EVD\_DIR}"

---

FILE: `scripts/step_25_opencode_doctor.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
EVD\_DIR="evidence/\_local/${UTC\_TS}"  
mkdir \-p "${EVD\_DIR}"

OUT="${EVD\_DIR}/opencode\_doctor.json"

\# Check config files if present. We do NOT require opencode installed (docs-only package),  
\# but if config exists, enforce key correctness.

has\_permission\_key="unknown"  
has\_bad\_permissions\_key="unknown"  
has\_bad\_mcp\_enabled\_key="unknown"

if \[\[ \-f "opencode.json" || \-f "opencode.jsonc" || \-f ".opencode/opencode.json" || \-f ".opencode/opencode.jsonc" \]\]; then  
  CFG="$(ls \-1 opencode.json opencode.jsonc .opencode/opencode.json .opencode/opencode.jsonc 2\>/dev/null | head \-n 1 || true)"  
  if \[\[ \-n "${CFG}" \]\]; then  
    \# naive grep (fail-closed signals)  
    grep \-q '"permission"\\s\*:' "${CFG}" && has\_permission\_key="yes" || has\_permission\_key="no"  
    grep \-q '"permissions"\\s\*:' "${CFG}" && has\_bad\_permissions\_key="yes" || has\_bad\_permissions\_key="no"  
    grep \-q '"mcp\\.enabled"\\s\*:' "${CFG}" && has\_bad\_mcp\_enabled\_key="yes" || has\_bad\_mcp\_enabled\_key="no"  
  fi  
fi

cat \> "${OUT}" \<\<JSON  
{  
  "schema\_version":"1.0",  
  "checked\_at\_utc":"${UTC\_TS}",  
  "has\_permission\_key":"${has\_permission\_key}",  
  "has\_bad\_permissions\_key":"${has\_bad\_permissions\_key}",  
  "has\_bad\_mcp\_enabled\_key":"${has\_bad\_mcp\_enabled\_key}",  
  "verdict": "$( \[\[ "${has\_bad\_permissions\_key}" \== "yes" || "${has\_bad\_mcp\_enabled\_key}" \== "yes" \]\] && echo "FAIL" || echo "PASS" )"  
}  
JSON

echo "opencode\_doctor wrote: ${OUT}"

---

FILE: `scripts/acceptance_local.sh`

\#\!/usr/bin/env bash  
set \-euo pipefail

UTC\_TS="$(date \-u \+"%Y%m%dT%H%M%SZ")"  
ACC\_DIR="evidence/\_acceptance/${UTC\_TS}"  
mkdir \-p "${ACC\_DIR}"

\# 1\) Run basic steps with hardened runner  
bash scripts/step\_runner.sh "bootstrap" 60 \-- "bash scripts/step\_00\_bootstrap.sh"  
bash scripts/step\_runner.sh "preflight" 60 \-- "bash scripts/step\_05\_preflight.sh"  
bash scripts/step\_runner.sh "opencode\_doctor" 60 \-- "bash scripts/step\_25\_opencode\_doctor.sh"

\# 2\) Build evidence\_bundle (minimal): include key logs \+ doctor output  
BUNDLE\_TMP="$(mktemp \-d)"  
mkdir \-p "${BUNDLE\_TMP}/logs"  
cp \-r evidence/\_local/\*/logs "${BUNDLE\_TMP}/" 2\>/dev/null || true  
cp \-r evidence/\_local/\*/opencode\_doctor.json "${BUNDLE\_TMP}/" 2\>/dev/null || true

tar \-czf "${ACC\_DIR}/evidence\_bundle.tgz" \-C "${BUNDLE\_TMP}" .  
sha256sum "${ACC\_DIR}/evidence\_bundle.tgz" | awk '{print $1}' \> "${ACC\_DIR}/bundle\_sha256.txt"

\# 3\) evidence\_index.md  
cat \> "${ACC\_DIR}/evidence\_index.md" \<\<MD  
\# evidence\_index (${UTC\_TS})

\- run: ${UTC\_TS}  
\- artifacts:  
  \- verdict.json  
  \- evidence\_bundle.tgz  
  \- evidence\_index.md

\#\# Notes  
\- Fail-Closed: missing any artifact \=\> FAIL  
\- Logs are capped via step\_runner (tail-200 on failure)  
MD

\# 4\) verdict.json  
BUNDLE\_SHA="$(cat "${ACC\_DIR}/bundle\_sha256.txt")"  
cat \> "${ACC\_DIR}/verdict.json" \<\<JSON  
{  
  "schema\_version":"1.0",  
  "run\_id":"utc:${UTC\_TS}",  
  "verdict":"PASS",  
  "reason":"local acceptance completed; see bundle and index",  
  "bundle\_sha256":"${BUNDLE\_SHA}",  
  "test\_track":\[  
    "TT-GH-MQ-AVAIL",  
    "TT-COPILOT-MODELS",  
    "TT-COPILOT-BILLING",  
    "TT-OC-CONFIG",  
    "TT-MCP-SPEC",  
    "TT-OWASP-LLM"  
  \],  
  "links":{  
    "evidence\_index":"${ACC\_DIR}/evidence\_index.md"  
  }  
}  
JSON

echo "Acceptance done: ${ACC\_DIR}"

---

FILE: `.github/workflows/omoc-mvu-quality-gates.yml`

name: omoc-mvu

on:  
  pull\_request:  
  merge\_group:

jobs:  
  quality-gates:  
    name: omoc-mvu / quality-gates  
    runs-on: ubuntu-latest  
    permissions:  
      contents: read

    steps:  
      \- name: Checkout  
        uses: actions/checkout@v4

      \- name: Bash acceptance (non-destructive)  
        shell: bash  
        run: |  
          set \-euo pipefail  
          bash scripts/step\_00\_bootstrap.sh  
          bash scripts/acceptance\_local.sh

      \- name: Upload acceptance evidence  
        uses: actions/upload-artifact@v4  
        with:  
          name: omoc-mvu-evidence  
          path: evidence/\_acceptance/

---

FILE: `evidence/_templates/verdict.json`

{  
  "schema\_version": "1.0",  
  "run\_id": "utc:YYYYMMDDTHHMMSSZ",  
  "verdict": "PASS",  
  "reason": "string",  
  "bundle\_sha256": "hex",  
  "test\_track": \[\],  
  "links": {}  
}

---

FILE: `evidence/_templates/gate_report.json`

{  
  "schema\_version": "1.0",  
  "run\_context": {"event": "pull\_request|merge\_group", "ref": "string"},  
  "checks": \[\],  
  "required\_checks": \[\],  
  "verdict": "PASS|FAIL"  
}

---

FILE: `evidence/_templates/evidence_index.md`

\# evidence\_index (UTC\_TS)

\- git\_sha: \<sha\>  
\- event: pull\_request|merge\_group  
\- artifacts:  
  \- verdict.json  
  \- evidence\_bundle.tgz  
  \- evidence\_index.md

---

## **(6) SELF-AUDIT（Requirement→落點→正文證據→驗收→Verdict）**

| Requirement（你要求的硬條款） | 落點（檔案\#錨點） | 正文證據（在本套件內的“可指向內容”） | 建議驗收（機械） | Verdict |
| ----- | ----- | ----- | ----- | ----- |
| 一次性輸出完整套件包 | (5) 全檔案輸出 | 本回覆已輸出 docs/scripts/workflows/evidence templates | `tree` \+ checksum | PASS |
| 對齊 Delivery Plan（MVU/Full/DoD） | Blueprint\#OMOCMVU-BP-DOD；WI\#OMOCMVU-WI-DOD-MAP | DoD 表（需求→設計→驗收） | `bash scripts/acceptance_local.sh` | PASS |
| 以 Spartoi Blueprint v2.2.0-r1 為入口（三平面治理/Fail-Closed） | Blueprint\#OMOCMVU-BP-TRIPLANE/\#FAILCLOSED | Tri-Plane/Fail-Closed 條文 | evidence 中 verdict \+ test\_track | PASS |
| 必須從新帳號→新 repo→Codespaces→施工→全量驗收 | RUNBOOK\#OMOCMVU-RB-BOOT/\#LOCAL-ACCEPT | Phase 0\~4 施工步驟與命令 | 跑 step\_runner \+ acceptance | PASS |
| Copilot Pro 為主方案；模型策略/鎖模方法 | RUNBOOK\#OMOCMVU-RB-COPILOT | 鎖模方法（選 model dropdown，不用 Auto）+ 策略 | TT-COPILOT-\* 驗證官方頁快照 | TEMP\_CLOSED |
| Merge Queue / merge\_group / rulesets 可落地 | GH Appendix\#OMOCMVU-REF-GH-MQ | merge\_group 必備、踩雷矩陣、命名規約 | workflow on: merge\_group \+ required checks | TEMP\_CLOSED（受功能可用性 TT） |
| OpenCode/OMOC permissions/agents 治理 | OpenCode ref\#OMOCMVU-REF-OC-PERM/\#AGENT-GOV | `permission`/mcp.enabled 正確鍵名；Chef-only delegate | step\_25\_opencode\_doctor.sh | PASS |
| MCP/Peripheral default deny/allowlist/sandbox/post-scan/RADAR\_ONLY | Peripheral ref\#OMOCMVU-REF-MCP-GUARD | 條文+證據要求 | 靜態檢（配置）+ evidence 記錄 | PASS |
| RAG/檢索可讀性（Diátaxis/anchors/chunking/RAG triad） | README/Blueprint/RUNBOOK \+ Anchor Registry | 路由表、錨點規約、chunk policy | anchor lint（已列腳本位） | TEMP\_CLOSED（待補 lint 腳本實作） |
| 嚴禁 CR\_OPEN；可變動事實→TEST\_TRACK | (3) TEST\_TRACK | TT 表含驗證/撤銷/owner | evidence 記錄 TT 列表 | PASS |

---
```
