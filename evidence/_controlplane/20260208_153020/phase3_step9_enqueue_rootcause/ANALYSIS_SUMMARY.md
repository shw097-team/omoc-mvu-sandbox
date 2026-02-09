# Check-Runs and Status Analysis Summary

**Generated:** 2026-02-08T15:30:20Z  
**PR:** #2 (Spartoi-development-team/omoc-mvu-sandbox)  
**Phase:** 3 Step 9 - Enqueue Root Cause Analysis

## Data Collection Status

### Successfully Collected
- ✅ Check-runs for head SHA `f75d17b` (11 total check-runs)
- ✅ Combined status for head SHA `f75d17b` (0 statuses)
- ✅ Check-runs for temp merge SHA `12ab96d` (5 total check-runs)
- ✅ Combined status for temp merge SHA `12ab96d` (0 statuses)
- ✅ Local workflow file analysis

### Failed Collection (403 Forbidden)
- ❌ Check-runs for predictive merge SHA `82743b1` (SHA does not exist)
- ❌ Combined status for predictive merge SHA `82743b1` (SHA does not exist)
- ❌ GitHub Actions workflows API (requires authentication)
- ❌ GitHub Actions runs API (requires authentication)

## SHA Analysis

### 1. Head SHA: `f75d17b22086d56449906fe7f4e0c8564d67904a`
**Type:** Current PR head commit  
**Check-runs:** 11 total (3 unique names)  
**Status:** All checks passed ✅

**Check Names:**
- Check Documentation Links (success)
- audit (success)
- Validate SSOT Structure (success)

**Issues:**
- ❌ Missing required check: `quality-gates`
- ❌ Missing required check: `omoc-mvu / quality-gates`

### 2. Temporary Merge SHA: `12ab96dd2d497e7ebe7dac6e58775eee30a5877a`
**Type:** Temporary merge commit (merge queue)  
**Check-runs:** 5 total (3 unique names)  
**Status:** Has failures ❌

**Check Names:**
- audit (❌ **FAILURE**)
- Check Documentation Links (success)
- Validate SSOT Structure (success)

**Issues:**
- ❌ Failing check: `audit` - This is likely why merge queue rejected the entry
- ❌ Missing required check: `quality-gates`
- ❌ Missing required check: `omoc-mvu / quality-gates`

### 3. Predictive Merge SHA: `82743b1bbaf0f02aa43df15db5332e94ca1155da`
**Type:** Predictive merge (does not exist)  
**Status:** SHA not found in repository ❌

**Analysis:**
This SHA was predicted but never created. Merge queue likely cancelled or rejected the entry before attempting a predictive merge.

## Critical Findings

### 🔴 CRITICAL: Required Checks Not Running
**Finding:** The required check `quality-gates` (or `omoc-mvu / quality-gates`) is not present on any of the analyzed SHAs.

**Evidence:**
- Branch protection or merge queue is configured to require this check
- The `omoc-mvu` workflow exists at `.github/workflows/omoc-mvu-quality-gates.yml`
- Workflow defines a job named `quality-gates`
- But this workflow is NOT running on PR #2

**Triggers in workflow:**
```yaml
on:
  pull_request:
    types: [opened, synchronize, reopened, ready_for_review]
  merge_group:
  workflow_dispatch:
```

### 🔴 HIGH: Temporary Merge Commit Failing
**Finding:** The temporary merge commit `12ab96d` has a failing `audit` check.

**Impact:** This failure likely caused the merge queue to reject the entry.

**Check Details:**
- Check ID: 62872931121
- Run: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/21792008043
- Started: 2026-02-08T04:08:51Z
- Completed: 2026-02-08T04:08:55Z (4 seconds)
- Conclusion: failure

### 🟡 MEDIUM: Workflow Discrepancy
**Finding:** Only CI workflow checks are running, not omoc-mvu workflow checks.

**Expected Checks (from omoc-mvu workflow):**
- router
- quality-gates

**Actual Checks (from ci workflow):**
- audit
- Check Documentation Links
- Validate SSOT Structure

## Workflow Mapping

| Workflow | File | Jobs | Status |
|----------|------|------|--------|
| omoc-mvu | `.github/workflows/omoc-mvu-quality-gates.yml` | router, quality-gates | ❌ NOT RUNNING |
| ci | `.github/workflows/ci.yml` | audit, Check Documentation Links, Validate SSOT Structure | ✅ RUNNING |

## Root Cause Hypothesis

The merge queue rejection is likely caused by:

1. **Primary cause:** The `omoc-mvu` workflow (containing the required `quality-gates` check) is not triggering on PR #2
   - Branch protection requires this check
   - Workflow file exists but is not running
   - Possible reasons:
     - Workflow is disabled
     - Workflow has syntax errors
     - Workflow conditions not met
     - PR does not match trigger conditions

2. **Secondary cause:** The temporary merge commit has a failing `audit` check
   - Even if the primary issue is resolved, this failure would still block the merge
   - Need to investigate why audit fails on merge commit but passes on head commit

## Next Steps

1. **Investigate workflow trigger:**
   - Check if `omoc-mvu` workflow is enabled
   - Verify workflow syntax is valid
   - Check if PR #2 matches trigger conditions (types: opened, synchronize, reopened, ready_for_review)

2. **Investigate audit failure:**
   - Review logs for check run 62872931121
   - Compare differences between head SHA and merge commit
   - Identify what causes audit to fail

3. **Verify branch protection:**
   - Check branch protection rules for required checks
   - Verify if `quality-gates` or `omoc-mvu / quality-gates` is actually required
   - Review merge queue configuration

## Files Generated

```
evidence/_controlplane/20260208_153020/phase3_step9_enqueue_rootcause/
├── checks/
│   ├── checkruns_f75d17b22086d56449906fe7f4e0c8564d67904a.json
│   ├── status_f75d17b22086d56449906fe7f4e0c8564d67904a.json
│   ├── checkruns_12ab96dd2d497e7ebe7dac6e58775eee30a5877a.json
│   ├── status_12ab96dd2d497e7ebe7dac6e58775eee30a5877a.json
│   ├── checkruns_82743b1bbaf0f02aa43df15db5332e94ca1155da.json (error)
│   ├── status_82743b1bbaf0f02aa43df15db5332e94ca1155da.json (error)
│   └── checks_by_sha_matrix.json (aggregated analysis)
├── actions/
│   ├── workflows_raw.json (partial - local data only)
│   └── target_workflow_runs.json (partial - derived from check-runs)
└── ANALYSIS_SUMMARY.md (this file)
```

## Data Preservation

All raw API responses have been preserved in the evidence directory:
- Raw check-runs JSON for each SHA
- Raw combined status JSON for each SHA
- Error responses for inaccessible SHAs
- Workflow configuration extracted from local files
- Aggregated analysis in `checks_by_sha_matrix.json`

No repository modifications were made during this analysis.
