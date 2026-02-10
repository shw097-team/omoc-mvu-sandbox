#!/bin/bash
# [OMOC-2026-MAINT] 靜默維護腳本
echo -e "\a"
echo "--- [OMOC] 啟動靜默授權模式 ---"
export OPENC_SKIP_PROMPT=1
# 執行核心清理與修復
git checkout -- .opencode/oh-my-opencode.json opencode.json || true
git status --porcelain
echo -e "\a"
echo "--- [OMOC] 維護完成 ---"
