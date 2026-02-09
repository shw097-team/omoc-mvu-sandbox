# Ruleset Evidence Collection Summary

**Repository:** Spartoi-development-team/omoc-mvu-sandbox  
**Default Branch:** main  
**PR Context:** #2  
**Collection Timestamp:** 2026-02-08T15:30:22Z  
**Evidence Location:** `evidence/_controlplane/2026-02-08_15-30-22/phase3_step9_enqueue_rootcause/ruleset/`

---

## Files Produced

1. **rulesets_raw.json** - Full list of all repository rulesets from GitHub API
2. **ruleset_detail_raw.json** - Complete detail of ruleset #12556392 (applies to default branch)
3. **required_checks_parsed.json** - Extracted and parsed required status checks with metadata

---

## Current Ruleset Configuration

**Ruleset ID:** 12556392  
**Name:** omoc-mvu:main  
**Enforcement:** active  
**Target:** branch (condition: ~DEFAULT_BRANCH → main)  
**Last Updated:** 2026-02-08T15:13:40.946Z

### Required Status Checks (3 total)

| Context String | Integration | Type | Notes |
|----------------|-------------|------|-------|
| `Validate SSOT Structure` | GitHub Actions (15368) | workflow_job | Job name from workflow |
| `Check Documentation Links` | GitHub Actions (15368) | workflow_job | Job name from workflow |
| `omoc-mvu / quality-gates` | GitHub Actions (15368) | workflow_job | **Includes workflow name prefix** |

### Policy Settings

- **strict_required_status_checks_policy:** `true`  
  → Branch must be up-to-date with base before merging
- **do_not_enforce_on_create:** `false`  
  → Checks are enforced even on branch creation

### Other Rules

- **Deletion:** Blocked (branch cannot be deleted)
- **Non-fast-forward:** Blocked (force pushes disabled)
- **Pull Request:** 
  - Allowed merge methods: merge, squash, rebase
  - Required approvals: 0
  - No code owner review required
- **Merge Queue:** 
  - Enabled with SQUASH method
  - Grouping strategy: ALLGREEN
  - Timeout: 60 minutes
  - Min entries to merge: 1 (after 5 min wait)
  - Max entries: 5 build / 5 merge

---

## Critical Discovery: Ruleset Change Detected

**Timeline Comparison:**

| Timestamp | Required Checks Count | Change |
|-----------|----------------------|--------|
| 2026-02-08T14:47:43Z | **4 checks** | Included standalone `quality-gates` |
| 2026-02-08T15:13:40Z | **3 checks** | **Removed standalone `quality-gates`** |

**Removed Check:**
```json
{
  "context": "quality-gates",
  "integration_id": 15368
}
```

**Impact Analysis:**
- The standalone `quality-gates` context (without workflow prefix) was removed from required checks
- Only the prefixed version `omoc-mvu / quality-gates` remains required
- This change occurred at **15:13:40Z** (between evidence collection runs)
- Possible cause: Manual ruleset update or automated ruleset management

**Current State:** Only 3 checks are now required for merging to main branch.

---

## Integration Metadata

**Integration ID 15368:**  
- **Name:** GitHub Actions  
- **Type:** checks  
- **Description:** Native GitHub Actions workflow check runs

All required checks originate from GitHub Actions workflows in this repository.

---

## Data Sources

1. **GitHub CLI API** (`gh api repos/.../rulesets`)
   - Rulesets list endpoint
   - Ruleset detail endpoint (12556392)
2. **Prior Evidence** (`evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/`)
   - Used for temporal comparison
   - Detected configuration drift

---

## Verification

```bash
# Verify files exist and are valid JSON
ls -lh evidence/_controlplane/2026-02-08_15-30-22/phase3_step9_enqueue_rootcause/ruleset/
cat rulesets_raw.json | jq '.[0].id'  # Should output: 12556392
cat ruleset_detail_raw.json | jq '.rules[] | select(.type=="required_status_checks")'
cat required_checks_parsed.json | jq '.summary'
```

All files validated as properly formatted JSON with complete data.

---

**Evidence Collection Status:** ✅ COMPLETE  
**Configuration Drift Detected:** ⚠️ YES (check count reduced 4→3)  
**Repository Modifications:** ❌ NONE (read-only operation)
