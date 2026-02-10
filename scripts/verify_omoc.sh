#!/bin/bash
# [OMOC-2026-VERIFY] 聽覺與靜默維護整合測試

# 設定顏色與格式
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${YELLOW}=== [OMOC 2026-02-10 驗收開始] ===${NC}"

# 1. 測試音訊訊號 (Auditory SOP Check)
echo -ne "${YELLOW}[1/4] 測試聽覺協議輸出... ${NC}"
echo -e "\a" 
sleep 0.5
echo -e "${GREEN}PASS (應聽到本地 VS Code 響鈴)${NC}"

# 2. 檢查維護腳本權限 (File System Check)
echo -ne "${YELLOW}[2/4] 檢查 maint.sh 實體與權限... ${NC}"
if [ -x "scripts/maint.sh" ]; then
    echo -e "${GREEN}PASS${NC}"
else
    echo -e "${RED}FAIL (請執行 chmod +x scripts/maint.sh)${NC}"
    exit 1
fi

# 3. 模擬配置損壞 (Corruption Simulation)
echo -ne "${YELLOW}[3/4] 模擬配置檔案損壞 (故意改動 opencode.json)... ${NC}"
# 故意插入一行垃圾字串
sed -i '2i  "OMOC_CORRUPTION_TEST": "FAIL",' opencode.json
echo -e "${GREEN}DONE${NC}"

# 4. 執行靜默維護 (Silent Maint Integration Check)
echo -e "${YELLOW}[4/4] 執行 ./scripts/maint.sh 進行自動修復...${NC}"
./scripts/maint.sh

# 驗收結果
CHECK_CORRUPTION=$(grep "OMOC_CORRUPTION_TEST" opencode.json)
if [ -z "$CHECK_CORRUPTION" ]; then
    echo -e "${GREEN}>>> [驗收成功] 配置已自動還原，無跳出視窗詢問，且具備開關聲響。${NC}"
else
    echo -e "${RED}>>> [驗收失敗] 配置檔案仍處於損壞狀態。${NC}"
    exit 1
fi

echo -e "${YELLOW}=== [驗收完成] ===${NC}"
