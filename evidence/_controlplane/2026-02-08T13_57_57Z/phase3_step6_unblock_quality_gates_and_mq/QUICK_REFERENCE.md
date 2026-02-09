# GitHub Merge Queue & Status Checks - Quick Reference Card

## 🚨 緊急修復："Waiting for status to be reported"

### 最常見原因與一行修復

```yaml
# 在你的 workflow 檔案加入這個（最常見的遺漏）：
on:
  pull_request:      # 原本就有
  merge_group:       # 👈 加入這個！
    types: [checks_requested]
```

---

## ⚡ 標準 Merge Queue Workflow 模板

```yaml
name: CI

on:
  pull_request:
  push:
    branches:
      - main
    branches-ignore:
      - 'gh-readonly-queue/**'
  merge_group:
    types: [checks_requested]

concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.event.after || github.event.merge_group && github.run_id }}
  cancel-in-progress: true

jobs:
  test:
    name: Test (Ubuntu, Node 18)  # 👈 這個名稱要和 branch protection 設定一致
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Run tests
        run: npm test
```

---

## 🔍 診斷步驟（按順序檢查）

1. **檢查 workflow 觸發事件**
   ```bash
   # 確認 .github/workflows/*.yml 包含 merge_group
   grep -r "merge_group:" .github/workflows/
   ```

2. **檢查 branch protection 設定**
   ```bash
   # 透過 API 查看 required status checks
   gh api repos/:owner/:repo/branches/main/protection/required_status_checks
   ```

3. **確認 job name 對應**
   ```bash
   # 查看 workflow 中的 job names
   yq '.jobs.*.name' .github/workflows/*.yml
   ```

4. **檢查最近 7 天內是否有成功執行**
   ```bash
   # 查詢最近的成功執行
   gh run list --workflow ci.yml --status success --limit 5
   ```

---

## 🤖 常用指令速查

### Workflow Dispatch（觸發）

```bash
# 基本觸發
gh workflow run ci.yml

# 帶參數
gh workflow run ci.yml -f env=prod -f version=v1.2.3

# 指定分支
gh workflow run ci.yml --ref staging

# 其他 repo
gh workflow run ci.yml -R owner/repo
```

### Workflow Rerun（重新執行）

```bash
# 只重新執行失敗的 jobs（推薦！）
gh run rerun <run-id> --failed

# 重新執行全部
gh run rerun <run-id>

# 啟用 debug
gh run rerun <run-id> --debug
```

### 查詢 & 監控

```bash
# 列出最近的 runs
gh run list --workflow ci.yml --limit 10

# 獲取最新 run ID
gh run list --limit 1 --json databaseId -q '.[0].databaseId'

# 即時監控
gh run watch <run-id>

# 查看失敗日誌
gh run view <run-id> --log-failed
```

---

## 📋 Branch Protection 設定檢查清單

在 GitHub UI 設定 Branch Protection Rules 時：

- [ ] **Require status checks to pass before merging** 已啟用
- [ ] Required check 名稱與 workflow 的 `jobs.<job_id>.name` **完全一致**
- [ ] **Require branches to be up to date before merging** 已啟用（或使用 merge queue）
- [ ] 如果使用 merge queue，workflow 必須包含 `merge_group` 事件

檢查方式：
```bash
# API 查詢
gh api repos/:owner/:repo/branches/:branch/protection | jq '.required_status_checks'
```

---

## 🎯 常見錯誤對照表

| 症狀 | 原因 | 修復 |
|-----|------|-----|
| PR 上顯示 "Waiting for status to be reported" | workflow 缺少 `merge_group` | 加入 `merge_group: types: [checks_requested]` |
| 某些 PR 檢查不執行 | workflow 使用 `paths:` filter | 移除 paths filter，改用 job-level 條件 |
| 檢查顯示但不是必要的 | Job name 不匹配 | 修改 `jobs.<id>.name` 或 branch protection 設定 |
| 已通過但無法合併 | 檢查針對舊的 commit | 重新觸發檢查或 push 新 commit |
| Merge queue 不觸發檢查 | 未配置 `merge_group` event | 確保 workflow 包含 `merge_group` |

---

## 🔗 官方文件快速連結

- **Troubleshooting required status checks**  
  https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/troubleshooting-required-status-checks

- **Events that trigger workflows - merge_group**  
  https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows#merge_group

- **REST API - Workflow runs**  
  https://docs.github.com/en/rest/actions/workflow-runs

- **Managing a merge queue**  
  https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue

---

## 💡 Pro Tips

1. **批次操作加延遲**
   ```bash
   for workflow in ci.yml build.yml test.yml; do
     gh workflow run $workflow
     sleep 2  # 避免 API 速率限制
   done
   ```

2. **智能重試腳本**
   ```bash
   # 檢查日誌後決定是否重試
   gh run view $RUN_ID --log-failed | grep "flaky" && gh run rerun $RUN_ID --failed
   ```

3. **監控 + 通知**
   ```bash
   # 背景監控並在完成時通知
   gh run watch $RUN_ID && notify-send "Workflow completed"
   ```

4. **JSON 輸出便於自動化**
   ```bash
   gh run list --json databaseId,status,conclusion,name -q '.[] | select(.status=="completed")'
   ```

---

**快速參考版本**: 1.0  
**對應完整文件**: `LIBRARIAN_SUMMARY.md`, `librarian_sources.json`  
**資料來源**: GitHub 官方文件 + 實戰範例
