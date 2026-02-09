# GitHub Merge Queue & Status Checks - Librarian Evidence Summary

**收集時間**: 2026-02-08T13:57:57Z  
**目的**: 為解除 merge queue 阻塞與狀態檢查問題提供證據支持

---

## 📚 核心文件資源

### 1. Merge Group Event 官方文件

#### ⭐ [Merge group webhook event (2022-08-18)](https://github.blog/changelog/2022-08-18-merge-group-webhook-event-and-github-actions-workflow-trigger/)
- **關鍵信息**:
  - `merge_group` 事件目前僅支援 `checks_requested` action type
  - Payload 包含 `head_sha`，應對此 SHA 執行檢查並回報狀態
  - Merge group 包含一個或多個 PR 的變更
  
- **標準配置**:
```yaml
on:
  pull_request:
  merge_group:
    types: [checks_requested]
```

#### ⭐ [Managing a merge queue](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- Merge queue 自動化 PR 合併並確保分支穩定性
- 需要 GitHub Enterprise Cloud 或公開組織 repo
- 提供比 "Require branches to be up to date" 更高效的方式

---

### 2. 🚨 "Waiting for status to be reported" 問題解析

#### ⭐ [Troubleshooting required status checks](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/troubleshooting-required-status-checks)

**根本原因與解決方案**:

| 根本原因 | 症狀 | 解決方案 |
|---------|------|---------|
| Workflow 因 path/branch filtering 被跳過 | 檢查停留在 Pending 狀態 | 移除 workflow 層級的 filter，改用 job 層級條件判斷 |
| Merge queue 缺少 merge_group 事件 | PR 加入 queue 後檢查不執行 | 加入 `merge_group: types: [checks_requested]` |
| Job name 與 required check 不匹配 | 顯示 "Waiting for status" | 確保 `jobs.<job_id>.name` 與 branch protection 設定一致 |
| 檢查未針對最新 commit SHA | 無法合併 | 確保檢查針對 `head_sha` 執行 |

**關鍵警告**:
> ⚠️ 如果 workflow 因 path filtering、branch filtering 或 commit message 被跳過，相關檢查會停留在 "Pending" 狀態，阻止 PR 合併。

**解決範例**:
```yaml
# ❌ 錯誤：在 workflow 層級使用 path filter
on:
  pull_request:
    paths:
      - 'scripts/**'

# ✅ 正確：在 job 層級使用條件判斷
on:
  pull_request:
  merge_group:
    types: [checks_requested]

jobs:
  build:
    runs-on: ubuntu-latest
    if: contains(github.event.*.*.files.*.filename, 'scripts/')
    steps: ...
```

---

### 3. Status Check 與 Job Name 對應關係

#### ⭐ [Using jobs in a workflow](https://docs.github.com/en/actions/using-jobs/using-jobs-in-a-workflow)

**重要概念**:
- `job_id`: 內部唯一識別碼，用於 `needs`、`outputs` 引用
- `jobs.<job_id>.name`: 顯示名稱，出現在 UI 和**狀態檢查**中
- **Required status check 使用的是 `job name`，不是 `job_id`**

**範例**:
```yaml
jobs:
  build_and_test:  # job_id（內部使用）
    name: Build and Test (Ubuntu, Node 18)  # job name（狀態檢查名稱）
    runs-on: ubuntu-latest
```

在 Branch Protection 設定中，必須使用 "Build and Test (Ubuntu, Node 18)" 而非 "build_and_test"。

---

## 🔧 實戰範例分析

### 範例 1: GitHub Docs Repo (標準配置)

**來源**: [github/docs/.github/workflows/moda-ci.yaml](https://github.com/github/docs/blob/main/.github/workflows/moda-ci.yaml)

```yaml
on:
  workflow_dispatch:
  push:
    branches-ignore:
      - 'gh-readonly-queue/**'  # 忽略 merge queue 臨時分支
  merge_group:
    types: [checks_requested]
```

**關鍵模式**:
- ✅ 同時支援 push 和 merge_group
- ✅ 忽略 merge queue 建立的臨時分支避免重複執行
- ✅ 明確指定 `types: [checks_requested]`

---

### 範例 2: Cilium (加入 Concurrency 控制)

**來源**: [cilium/cilium/.github/workflows/documentation.yaml](https://github.com/cilium/cilium/blob/main/.github/workflows/documentation.yaml)

```yaml
on:
  push:
    branches:
      - main
      - ft/main/**
  merge_group:
    types: [checks_requested]

concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.event.after || github.event.merge_group && github.run_id }}
  cancel-in-progress: true
```

**關鍵模式**:
- ✅ Concurrency group 包含 `merge_group` 的 `run_id`
- ✅ 自動取消舊的執行避免資源浪費
- ✅ 適用於資源密集型建置流程

---

### 範例 3: Microsoft AutoGen (多分支保護)

**來源**: [microsoft/autogen/.github/workflows/dotnet-build.yml](https://github.com/microsoft/autogen/blob/main/.github/workflows/dotnet-build.yml)

```yaml
on:
  pull_request:
    branches: [ "main", "staging" ]
  push:
    branches: [ "main", "staging" ]
  merge_group:
    types: [checks_requested]

concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}-${{ github.head_ref }}
  cancel-in-progress: ${{ github.ref != 'refs/heads/main' || github.ref != 'refs/heads/dotnet' }}
```

**關鍵模式**:
- ✅ 支援多個目標分支
- ✅ 條件式 cancel（保護主分支不被取消）
- ✅ 精細的 concurrency 控制

---

## 🤖 Workflow Automation API 與指令

### gh CLI 指令

#### 觸發 Workflow (workflow_dispatch)

```bash
# 基本觸發
gh workflow run build.yml

# 帶參數觸發
gh workflow run build.yml \
  --ref main \
  -f environment=production \
  -f version=v1.2.3 \
  -f enable_tests=true

# 跨 repo 觸發
gh workflow run build.yml -R owner/repo
```

**實戰範例** ([ockam release script](https://github.com/build-trust/ockam/blob/develop/tools/scripts/release/release.sh)):
```bash
gh workflow run "release-bump-pull-request.yml" \
  --ref "develop" \
  -F redo_release_tag="$REDO_RELEASE_TAG" \
  -F branch_name="$release_name" \
  -F git_tag="$GIT_TAG" \
  -R $OWNER/ockam

# 避免 API 速率限制
sleep 10
```

---

#### 重新執行 Workflow

```bash
# 重新執行所有 jobs
gh run rerun <run-id>

# 只重新執行失敗的 jobs（推薦）
gh run rerun <run-id> --failed

# 重新執行特定 job
gh run rerun --job <job-id>

# 啟用 debug logging
gh run rerun <run-id> --debug
```

**智能重試範例** ([nuclei gh_retry.sh](https://github.com/projectdiscovery/nuclei/blob/dev/gh_retry.sh)):
```bash
# 檢查失敗日誌，只在 flaky test 時重試
for run_id in "${failed_runs[@]}"; do
    echo "Checking logs of failed workflow $run_id"
    gh run view "$run_id" --log-failed | grep -E "$FLAKY_ERROR_PATTERN" > /dev/null
    
    if [ $? == 0 ]; then
        echo "Detected flaky test, retrying..."
        gh run rerun "$run_id" --failed
        sleep 10s
        gh run view "$run_id"
    else
        echo "Real failure, skipping retry"
    fi
done
```

---

#### 查詢 Workflow Runs

```bash
# 列出 workflow runs
gh run list --workflow build.yml --limit 10

# 獲取最新 run ID
gh run list --workflow build.yml --limit 1 \
  --json databaseId -q '.[0].databaseId'

# 即時監控執行
gh run watch <run-id>

# 查看日誌
gh run view <run-id> --log
gh run view <run-id> --log-failed  # 只顯示失敗的 job 日誌
```

---

### REST API (curl)

#### 觸發 workflow_dispatch

```bash
curl -L -X POST \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer <YOUR-TOKEN>" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/OWNER/REPO/actions/workflows/WORKFLOW_ID/dispatches \
  -d '{
    "ref": "main",
    "inputs": {
      "environment": "production",
      "version": "v1.2.3"
    }
  }'
```

**注意事項**:
- `WORKFLOW_ID` 可以是檔名（如 `build.yml`）或數字 ID
- `ref` 必須是存在的 branch 或 tag
- `inputs` 必須對應 workflow 中的 `workflow_dispatch.inputs` 定義

---

#### 重新執行 workflow

```bash
# 重新執行整個 workflow
curl -L -X POST \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer <YOUR-TOKEN>" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/OWNER/REPO/actions/runs/RUN_ID/rerun

# 只重新執行失敗的 jobs
curl -L -X POST \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer <YOUR-TOKEN>" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/OWNER/REPO/actions/runs/RUN_ID/rerun-failed-jobs

# 啟用 debug logging
curl -L -X POST ... \
  -d '{"enable_debug_logging": true}'
```

---

#### 查詢 workflow runs

```bash
# 查詢失敗的 runs
curl -L \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer <YOUR-TOKEN>" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  "https://api.github.com/repos/OWNER/REPO/actions/runs?status=failure&per_page=10"
```

**可用查詢參數**:
- `status`: completed, failure, success, in_progress, queued, waiting, pending
- `actor`: 按使用者篩選
- `branch`: 按分支篩選
- `event`: 按事件類型篩選（push, pull_request, merge_group）
- `created`: 按時間篩選（如 `>=2024-01-01`）

---

## ✅ 最佳實踐總結

### Merge Queue Workflows

1. **【必要】** 同時配置 `pull_request` 和 `merge_group` 事件
   ```yaml
   on:
     pull_request:
     merge_group:
       types: [checks_requested]
   ```

2. **【推薦】** 使用 `concurrency` 避免重複執行
   ```yaml
   concurrency:
     group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.event.merge_group && github.run_id }}
     cancel-in-progress: true
   ```

3. **【推薦】** 忽略 merge queue 臨時分支
   ```yaml
   on:
     push:
       branches-ignore:
         - 'gh-readonly-queue/**'
   ```

4. **【避免】** 不要在 workflow 層級使用 `paths` filter，改在 job 內用條件判斷

---

### Status Check 命名

1. **【必要】** 使用有意義的 `jobs.<job_id>.name`
   ```yaml
   jobs:
     test:
       name: Test (Ubuntu 22.04, Node 18)
   ```

2. **【必要】** Branch protection 的 required check 必須使用 **job name**

3. **【注意】** 如果 check 和 status 同名，兩者都會被要求通過

---

### Workflow Automation

1. **【建議】** 批次觸發時加入 sleep 避免速率限制
   ```bash
   gh workflow run build.yml -f env=prod
   sleep 2
   gh workflow run test.yml -f env=prod
   ```

2. **【建議】** 觸發後立即查詢 run ID
   ```bash
   gh workflow run build.yml
   RUN_ID=$(gh run list --workflow build.yml --limit 1 --json databaseId -q '.[0].databaseId')
   echo "Started run: $RUN_ID"
   ```

3. **【推薦】** 使用 `--failed` 只重新執行失敗的 jobs
   ```bash
   gh run rerun $RUN_ID --failed
   ```

4. **【進階】** 檢查日誌判斷是否為 flaky test 再決定是否重試

---

## 📖 延伸閱讀

- [Neat GitHub Actions patterns for GitHub Merge Queues](https://boinkor.net/2023/11/neat-github-actions-patterns-for-github-merge-queues/) - Beta 期間實戰經驗
- [Boosting GitHub Actions Efficiency with Merge Queue](https://medium.com/@tbrovy/boosting-github-actions-efficiency-with-merge-queue-69377551271c) - 效率優化實踐
- [GitHub Community: Waiting for status to be reported](https://github.com/orgs/community/discussions/130684) - 問題討論串
- [GitHub Community: Workflow step naming for required checks](https://github.com/orgs/community/discussions/33579) - 命名規範討論

---

## 🎯 快速診斷清單

當遇到 "Waiting for status to be reported" 時，按順序檢查：

- [ ] Workflow 的 `on:` 區塊是否包含 `merge_group: types: [checks_requested]`？
- [ ] Workflow 是否有 path/branch filtering 導致被跳過？
- [ ] Branch protection 的 required check 名稱與 `jobs.<job_id>.name` 是否一致？
- [ ] 該檢查在過去 7 天內是否至少成功執行過一次？
- [ ] 檢查是否針對最新的 commit SHA 執行？
- [ ] 是否有 check 和 status 同名，導致兩者都被要求？

---

**文件版本**: 1.0  
**最後更新**: 2026-02-08T13:57:57Z  
**資料來源**: GitHub 官方文件、公開 repo workflows、社群討論
