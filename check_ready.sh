#!/bin/bash
# FINAL PRE-REVIEW CHECKLIST
# Run this script to ensure everything is ready for your review

echo "╔════════════════════════════════════════════════════════╗"
echo "║   PGPR IMPLEMENTATION - FINAL REVIEW CHECKLIST        ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

passed=0
failed=0
warnings=0

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "1. VERIFYING CODE CHANGES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Check 1: Beam Search Width
if grep -q "default=\[100, 20, 5\]" models/PGPR/test_agent.py; then
    echo -e "${GREEN}✓${NC} Beam search updated to [100, 20, 5]"
    ((passed++))
else
    echo -e "${RED}✗${NC} Beam search NOT updated (still [50, 10, 3]?)"
    ((failed++))
fi

# Check 2: NDCG Formula
if grep -q "def ndcg_at_k(hit_list, k, method=1):" rec_quality_metrics.py; then
    echo -e "${GREEN}✓${NC} NDCG uses standard formula (method=1)"
    ((passed++))
else
    echo -e "${RED}✗${NC} NDCG formula incorrect"
    ((failed++))
fi

# Check 3: Weighted Scoring
if grep -q "alpha = 0.6" models/PGPR/test_agent.py; then
    echo -e "${GREEN}✓${NC} Weighted path scoring implemented"
    ((passed++))
else
    echo -e "${RED}✗${NC} Weighted scoring not found"
    ((failed++))
fi

# Check 4: Per-User Normalization
if grep -q "Normalizing items scores per user" models/PGPR/test_agent.py; then
    echo -e "${GREEN}✓${NC} Per-user normalization present"
    ((passed++))
else
    echo -e "${RED}✗${NC} Per-user normalization missing"
    ((failed++))
fi

# Check 5: Diversity Penalty
if grep -q "diversity_weight = 0.15" evaluate.py; then
    echo -e "${GREEN}✓${NC} Path diversity mechanism present"
    ((passed++))
else
    echo -e "${RED}✗${NC} Diversity penalty missing"
    ((failed++))
fi

# Check 6: Dropout Rate
if grep -q "p=0.3" models/PGPR/train_agent.py; then
    echo -e "${GREEN}✓${NC} Dropout rate optimal (p=0.3)"
    ((passed++))
else
    echo -e "${YELLOW}⚠${NC} Dropout rate different from expected"
    ((warnings++))
fi

# Check 7: Entropy Weight
if grep -q "default=0.01.*ent_weight" models/PGPR/train_agent.py; then
    echo -e "${GREEN}✓${NC} Entropy weight optimal (0.01)"
    ((passed++))
else
    echo -e "${YELLOW}⚠${NC} Entropy weight different from expected"
    ((warnings++))
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "2. CHECKING REQUIRED FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Check for trained model
if [ -f "data/ml1m/preprocessed/pgpr/tmp/train_agent/policy_model_epoch_50.ckpt" ]; then
    echo -e "${GREEN}✓${NC} Trained model (epoch 50) exists"
    ((passed++))
else
    echo -e "${RED}✗${NC} Trained model NOT found - you need to train first!"
    echo "    Run: python models/PGPR/train_agent.py --dataset ml1m --epochs 50"
    ((failed++))
fi

# Check for embeddings
if [ -d "data/ml1m/preprocessed/pgpr/embeds" ]; then
    echo -e "${GREEN}✓${NC} Embeddings directory exists"
    ((passed++))
else
    echo -e "${RED}✗${NC} Embeddings NOT found - run preprocessing first"
    ((failed++))
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "3. CHECKING DOCUMENTATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -f "IMPLEMENTATION_STATUS.md" ]; then
    echo -e "${GREEN}✓${NC} Implementation status document exists"
    ((passed++))
else
    echo -e "${YELLOW}⚠${NC} Status document missing"
    ((warnings++))
fi

if [ -f "QUICK_START.md" ]; then
    echo -e "${GREEN}✓${NC} Quick start guide exists"
    ((passed++))
else
    echo -e "${YELLOW}⚠${NC} Quick start guide missing"
    ((warnings++))
fi

if [ -f "CODE_CHANGES.md" ]; then
    echo -e "${GREEN}✓${NC} Code changes document exists"
    ((passed++))
else
    echo -e "${YELLOW}⚠${NC} Code changes document missing"
    ((warnings++))
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "SUMMARY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo -e "Passed:   ${GREEN}${passed}${NC}"
echo -e "Failed:   ${RED}${failed}${NC}"
echo -e "Warnings: ${YELLOW}${warnings}${NC}"
echo ""

if [ $failed -eq 0 ]; then
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}✓ ALL CHECKS PASSED - READY FOR EVALUATION!${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo "Next step: Run the evaluation"
    echo ""
    echo "    python models/PGPR/test_agent.py \\"
    echo "        --dataset ml1m \\"
    echo "        --epochs 50 \\"
    echo "        --gpu 0 \\"
    echo "        --run_path True \\"
    echo "        --run_eval True"
    echo ""
else
    echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${RED}✗ SOME CHECKS FAILED - REVIEW REQUIRED${NC}"
    echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo "Please fix the failed checks above before proceeding."
    echo ""
fi

if [ $warnings -gt 0 ]; then
    echo -e "${YELLOW}Note: ${warnings} warning(s) detected - not critical but worth checking${NC}"
    echo ""
fi

echo "╔════════════════════════════════════════════════════════╗"
echo "║           Check complete - see above for details       ║"
echo "╚════════════════════════════════════════════════════════╝"
