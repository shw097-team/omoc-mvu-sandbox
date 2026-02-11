# **OMOC-MVU｜落地 & 驗收｜任務交接報告（Phase 3.5 ✅ / Phase 3.6 🔒TEMP\_CLOSED）**

時區：Asia/Taipei（+0800）  
Repo：`Spartoi-development-team/omoc-mvu-sandbox`  
Phase 3.6 主線 PR：`https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/28`  
Phase 3.6 分支（已在對話中出現）：`fix/phase36-skills-supplychain-pass`  
**硬鎖前提**：不得把問題歸因於 `omoc-advanced Environment` 設定（已裁定 OK）；只查 workflow / ruleset / check-run / evidence / branch / merge\_group。

---

## **0\) Authority Stack（本次接續的規範依據）**

**Normative（最高）**

* `/mnt/data/「OMOC-MVU 藍圖 + RUNBOOK + WI」套件包_v0.2.0-r1+SC-HMD.md`

**Phase 3.6 必須對齊之條文/錨點（SSOT）**

* RUNBOOK：`Phase 3.6` → `[ANCHOR:OMOCMVU-RB-SKILLS-SUPPLYCHAIN]`  
* Reference：`docs/reference/Skills_Supply_Chain.md`  
  * `[ANCHOR:OMOCMVU-REF-SKILLS-SC-TOOLING]`  
  * `[ANCHOR:OMOCMVU-REF-SKILLS-SC-FLOW]`  
  * `[ANCHOR:OMOCMVU-REF-SKILLS-SC-ACCEPTANCE]`  
  * `[ANCHOR:OMOCMVU-REF-SKILLS-SC-LAYOUT]`  
* WI：`docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md` → `[ANCHOR:OMOCMVU-WI-SKILLS-SUPPLYCHAIN]`  
* required checks（同時涵蓋 `pull_request` 與 `merge_group`）：  
  * `skills-supplychain / pinact`  
  * `skills-supplychain / zizmor`  
  * `skills-supplychain / scorecard`

---

## **1\) 狀態盤點（Fail-Closed）**

### **Phase 3.5**

* **狀態：宣告 PASS（但交接報告檔案在本環境未檢出，故記為 UNVERIFIED）**  
  * 你在對話中明確表示 Phase 3.5 已 PASS。  
  * `/mnt/data/OMOC-MVU_Phase 3.5_任務交接報告_02101259.md`：**本回合環境未找到 → MISSING/UNVERIFIED**（新對話 GPT 需在 repo 或你提供的附件中重新驗證）。

### **Phase 3.6（Skills Supply Chain gates）**

* **狀態：TEMP\_CLOSED（原因：證據互相矛盾 \+ merge\_group 尚未完成）**  
  * **矛盾點 A**：你提供的 PR Checks 截圖顯示  
    * `Code scanning results / Scorecard` 失敗（1 high severity new alert）  
    * `skills-supplychain / … / pinact (pull_request)` 失敗  
  * **矛盾點 B**：`/mnt/data/opencode任務反饋_7.txt` 又宣稱三個 required checks 已 `success`，並已落盤 artifacts（含 logs.zip、workflow\_used.\*、pinact.stdout、zizmor.sarif、scorecard/results.sarif），且 run\_id=`21896725068`。  
  * **矛盾點 C**：`/mnt/data/opencode任務反饋_8.txt` 又回報 `pinact: FAIL`，並顯示 push 時 `invalid credentials`、`logs.zip MISSING`。

結論：在未重新機械驗證「PR\#28 最新 check-runs \+ code scanning 結果 \+ merge\_group」前，一律 **TEMP\_CLOSED**。

---

## **2\) 目前已知的關鍵技術事實（從本對話證據抽取）**

### **(A) PR 與證據落盤（曾被 opencode 宣稱完成）**

* opencode 回報（`opencode任務反饋_7.txt`）：  
  * PR：`#28`  
  * run\_id：`21896725068`  
  * evidence（宣稱已存在）：  
    * `evidence/_acceptance/20260211T074851Z/skills/pinact.stdout`  
    * `evidence/_acceptance/20260211T074851Z/skills/zizmor.sarif`  
    * `evidence/_acceptance/20260211T074851Z/skills/scorecard/results.sarif`  
    * `evidence/_acceptance/20260211T074851Z/skills/pr_checkruns.json`  
    * `evidence/_acceptance/20260211T074851Z/skills/run_21896725068/logs.zip`（含 sha256）  
    * `evidence/_acceptance/20260211T074851Z/skills/workflow_used.21896725068.yml`（含 sha256）  
  * merge\_group：當下「尚未觸發」，僅建立 `evidence/_acceptance/20260211T074851Z/skills/merge_group_PENDING.md`

### **(B) 兩個已確認會讓你「抓不到 RUN\_ID / 下載不到 logs」的系統性根因**

1. **check-run 名稱組裝規則導致你抽錯**  
   * GitHub UI 顯示的 job/check 名稱常是：`<workflow name> / <job name>`（有時還附 `(pull_request)` 之類 suffix）  
   * 你截圖中出現：`skills-supplychain / skills-supplychain / pinact`  
     這幾乎等於宣告：**job name 被寫成 `skills-supplychain / pinact`**（多了一段，害你 match 失準）  
   * **SSOT 要求的 required check 名稱是精準的 `skills-supplychain / pinact`**  
     → 正確做法通常是：workflow `name: skills-supplychain`，job `name: pinact`（不要再把前綴塞進 job name）。  
2. **權限/Token 路徑錯 → 403 / invalid credentials → logs 抓不到**  
   * 你曾經跑出：  
     * `GH_READ_TOKEN=MISSING`、`GIT_PUSH_TOKEN=MISSING`  
     * `remote: invalid credentials`  
     * `gh CLI 返回 403（Resource not accessible）`  
   * 這會直接造成：  
     * **gh API 查 check-runs / code-scanning 會 403**  
     * **git push 失敗 → 無法推 plan/修補**  
     * **即使 run 已存在，你也下載不到 logs（需要 API 存取權）**  
   * 你最後已回報：`GH_READ_TOKEN=OK`、`GIT_PUSH_TOKEN=OK`（但仍需要「把 GH\_READ\_TOKEN 接到 gh 使用路徑」；見下方 Next Steps）。

### **(C) pinact 失敗的「最可能」根因集合（需機械驗證）**

* 你對話中出現過的錯誤型態：  
  1. `pinact-action` 用了 **partial SHA** → runner 下載 tarball 404（曾被 opencode 指認並修補）  
  2. `pinact: command not found`（`GitHub問題反饋.txt`）  
     → 代表「setup pinact 的 action 沒把 binary 放進後續 step 的 PATH」，或你在不同 shell/不同 step 使用而 PATH 沒延續。  
     → 典型補法：在執行 pinact 的 step 明確 `export PATH=...` 並落盤 `pinact.env` 讓證據可稽核。

---

## **3\) 現在卡住的是什麼（用一句話講清楚）**

**不是「缺工具」，是「缺可信的一致性證據」**：同一條 PR\#28 在不同回報中同時被宣稱「pinact/scorecard FAIL」與「三 gate 全 success 並有 logs.zip」，再加上 token/403/invalid credentials 歷史，使得目前任何 PASS 宣告都必須作廢，先回到機械驗證重新釘死事實。

---

## **4\) 新對話 GPT 接手後的「最短閉環」作戰計畫（先驗證、再修、再封包）**

目標：把 Phase 3.6 做到 **PR（pull\_request）+ Merge Queue（merge\_group）** 都 PASS，並輸出 Evidence Triplet。

### **Step A｜先機械驗證「PR\#28 最新狀態」（不修先查）**

在 Codespaces（你已設好 token 變數）：

1. **讓 gh 真的用到讀取 token（關鍵！）**

export GH\_TOKEN="$GH\_READ\_TOKEN"  
gh auth status

2. **抓 PR\#28 最新 checks（釘死：name / conclusion / run\_id / html\_url）**

OWNER="Spartoi-development-team"  
REPO="omoc-mvu-sandbox"  
PR="28"

gh pr view "$PR" \--repo "$OWNER/$REPO" \--json url,headRefName,headRefOid \> /tmp/pr28.json  
gh pr checks "$PR" \--repo "$OWNER/$REPO" \--json name,conclusion,detailsUrl \> /tmp/pr28.checks.json

cat /tmp/pr28.json  
jq \-r '.\[\]? // empty' /tmp/pr28.checks.json 2\>/dev/null || cat /tmp/pr28.checks.json

3. **如果 Code scanning / Scorecard 仍 FAIL：直接抓對應 SARIF 或 alerts**

若 403：不是 repo 問題，是 token scope/授權路徑還沒打通（回頭修 Token scopes）。

gh api \-H "Accept: application/vnd.github+json" \\  
  "/repos/$OWNER/$REPO/code-scanning/alerts?state=open\&tool\_name=Scorecard" \\  
  \> /tmp/scorecard\_alerts.json  
jq '.\[0\] | {number, rule:{id:.rule.id, severity:.rule.severity}, most\_recent\_instance:.most\_recent\_instance.location}' /tmp/scorecard\_alerts.json

### **Step B｜再交給 opencode「一次修到好」（含 Momus 要求的 plan 檔 \+ 修 workflow 命名 \+ 修 scorecard high）**

見下一節「交付給 opencode 的完整任務指令」。

### **Step C｜merge\_group（Merge Queue）驗證必做**

* 進 PR\#28 點 **Merge when ready / Add to merge queue**  
* 取 merge\_group 對應的 check-runs 落盤（`merge_group_checkruns.json`）  
* 沒做到這步：Phase 3.6 只能算 **半套**。

### **Step D｜Evidence Triplet 收斂**

* `verdict.json` / `evidence_bundle.tgz` / `evidence_index.md` **全部以真實 CI 產物生成**（嚴禁 placeholder）

---

## **5\) 交付給 opencode 的「一次修到好」任務指令（MD 可貼）**

你現在已具備：`GH_READ_TOKEN=OK`、`GIT_PUSH_TOKEN=OK`。  
你回覆 opencode 時請提供 PR：**`Spartoi-development-team/omoc-mvu-sandbox#28`**（或完整 URL）。

opencode 任務：OMOC-MVU Phase 3.6 Skills Supply Chain — 一次修到 PASS（含 merge\_group \+ Evidence Triplet）  
\- 模式：多代理（Chef/Deputy/2×Experts）  
\- 語言：繁中  
\- 原則：Fail-Closed；嚴禁 placeholder；嚴禁把問題歸因到 omoc-advanced Environment；不得做任何真實交易/券商連線  
\- 目標（必須全滿足才算 PASS）：  
  1\) PR\#28 在 pull\_request 下三個 required checks 全部 success，且 check 名稱精準為：  
     \- skills-supplychain / pinact  
     \- skills-supplychain / zizmor  
     \- skills-supplychain / scorecard  
  2\) merge queue 觸發 merge\_group 後，上述三個 checks 仍全部 success（不得卡 Expected）  
  3\) 產出 Phase 3.6 Evidence Triplet（verdict.json / evidence\_bundle.tgz / evidence\_index.md append），所有證據路徑與 SSOT 1:1 對齊

\- 輸入（你自行用 gh api 取，禁止要我手抄）：  
  \- PR：Spartoi-development-team/omoc-mvu-sandbox\#28  
  \- 以 GH\_TOKEN=$GH\_READ\_TOKEN 讀取 check-runs、workflow runs、code scanning（scorecard）  
  \- 以一次性 push header 使用 $GIT\_PUSH\_TOKEN 推送（只推 PR head branch，不碰 main）

\- 必做 Step 0（Momus gate）：  
  \- 新增並提交：.sisyphus/plans/phase36\_skills\_supplychain.md  
  \- 內容需引用 SSOT anchors：  
    \- \[ANCHOR:OMOCMVU-RB-SKILLS-SUPPLYCHAIN\]  
    \- \[ANCHOR:OMOCMVU-REF-SKILLS-SC-TOOLING\]  
    \- \[ANCHOR:OMOCMVU-REF-SKILLS-SC-FLOW\]  
    \- \[ANCHOR:OMOCMVU-REF-SKILLS-SC-ACCEPTANCE\]  
    \- \[ANCHOR:OMOCMVU-REF-SKILLS-SC-LAYOUT\]  
    \- \[ANCHOR:OMOCMVU-WI-SKILLS-SUPPLYCHAIN\]  
  \- 若你發現現有 workflow/job naming 造成 check 名稱變成「skills-supplychain / skills-supplychain / pinact」，你必須修到精準名稱（worklow name=skills-supplychain；job name=pinact|zizmor|scorecard）

\- 修補範圍（最小爆炸半徑）：  
  A) pinact gate：  
     \- 若出現 pinact tarball 404：檢查 uses pin 是否 40-hex；必要時改為可驗證存在的 40-hex  
     \- 若出現 pinact: command not found：在執行 pinact 的 step 顯式修 PATH（並把 PATH 與 which pinact 輸出落到 evidence）  
  B) scorecard gate：  
     \- 抓 code-scanning alerts（tool=Scorecard），定位造成 high severity 的 ruleId/location  
     \- 以最小改動修正（優先：權限最小化、避免危險觸發器/過寬 write 權限、避免不必要 secrets 流入）  
     \- 不得把 workflow 頂層 permissions 放大成 write-all  
  C) ruleset / required checks：  
     \- 只做機械驗證（gh api/GraphQL snapshot）證明 required checks 對齊三 gate  
     \- 若需 UI 改 ruleset：提出最短 UI 路徑與截圖式指引，但不要擅自改 UI

\- 取證與落盤（強制）：  
  \- 建立 evidence 目錄：evidence/\_acceptance/\<UTC\>/phase36\_skills\_supplychain/  
  \- 必落盤：  
    \- diagnostics/pr\_checkruns.json \+ jq.txt（含 run\_id、html\_url、結論）  
    \- diagnostics/scorecard\_alerts.json（若有）  
    \- skills/pinact.stdout  
    \- skills/zizmor.(stdout 或 sarif，依實際工具輸出)  
    \- skills/scorecard/results.sarif  
    \- logs/run\<run\_id\>.zip \+ sha256  
    \- workflow\_used.\<run\_id\>.yml \+ sha256（證明跑到的 workflow 版本）  
    \- merge\_group\_checkruns.json \+ jq.txt（若 repo 啟用 merge queue）  
    \- verdict.json（列出每個 gate PASS/FAIL \+ 對應證據路徑）  
    \- evidence\_bundle.tgz（包含上述真實檔案）  
    \- evidence\_index.md（append Phase 3.6 PASS，不覆蓋舊紀錄）

\- 自動驗收迴圈（必須做到 PASS 才停）：  
  \- 修補 → push → 等 checks → 抓 logs → 產生 triplet → 若任一缺證據或結論非 success → 自動修補再跑  
  \- 最後輸出：PR URL、三個 checks 的 name/conclusion/run\_id/html\_url、merge\_group 證據（如適用）、evidence 目錄路徑清單、最終裁決（PASS/FAIL/TEMP\_CLOSED）

---

## **6\) 記憶碼 / 快速索引（給新對話 GPT 用）**

* `PR28`：`Spartoi-development-team/omoc-mvu-sandbox#28`  
* `BR_PHASE36`：`fix/phase36-skills-supplychain-pass`  
* `RUN_SEEN_OK`（曾被回報成功的一次）：`21896725068`  
* `EVID_UTC_REPORTED_OK`（曾被回報存在真實 artefacts 的一包）：`20260211T074851Z`  
* `EVID_UTC_CONFLICT`（曾被回報 pinact fail / logs missing 的一包）：見 `opencode任務反饋_8.txt`  
* `SYMPTOM_PINACT_PATH`：`pinact: command not found`（/mnt/data/GitHub問題反饋.txt）  
* `SYMPTOM_AUTH`：`gh 403 Resource not accessible`、`git push invalid credentials`  
* `SSOT_ANCHORS_PHASE36`：見第 0 節列出的 anchors

---

## **7\) 最終裁決（本交接回合）**

* **Phase 3.5：UNVERIFIED（你宣告 PASS，但交接報告檔未隨本環境出現）**  
* **Phase 3.6：TEMP\_CLOSED**  
  * 原因：同一 PR 的「FAIL 截圖」與「opencode 宣稱全 PASS \+ artifacts 落盤」互相矛盾，且 merge\_group 尚未被一致性證據釘死。  
  * 解封條件：完成第 4 節 Step A 的機械驗證，並由 opencode 任務把「pull\_request \+ merge\_group \+ Evidence Triplet」三件事一次收斂到 PASS。

---

如果你要我幫你把「回覆 opencode 的那一句話」也寫好（讓它立刻開工、不要再問東問西），你就直接貼：你目前要它鎖定的 PR 表示法（建議 `Spartoi-development-team/omoc-mvu-sandbox#28`）以及你希望它「先跑驗證（不改檔）」或「直接進入一次修到好」。我會給你可直接貼上的最短版本。

