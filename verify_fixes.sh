#!/bin/bash
# Verification Script for PGPR Implementation Improvements

echo "=================================="
echo "PGPR Implementation Verification"
echo "=================================="
echo ""

# Check 1: NDCG Calculation
echo "✓ Check 1: NDCG uses standard method=1"
if grep -q "def ndcg_at_k(hit_list, k, method=1):" rec_quality_metrics.py; then
    echo "  ✅ PASSED: rec_quality_metrics.py uses method=1"
else
    echo "  ❌ FAILED: NDCG not using standard formula"
fi
echo ""

# Check 2: Beam Search Width
echo "✓ Check 2: Beam search width increased"
if grep -q "default=\[100, 20, 5\]" models/PGPR/test_agent.py; then
    echo "  ✅ PASSED: Beam search set to [100, 20, 5]"
elif grep -q "default=\[50, 10, 3\]" models/PGPR/test_agent.py; then
    echo "  ⚠️  WARNING: Still using [50, 10, 3] - should be [100, 20, 5]"
else
    echo "  ❌ FAILED: Cannot find beam search configuration"
fi
echo ""

# Check 3: Weighted Path Scoring
echo "✓ Check 3: Weighted path scoring implementation"
if grep -q "alpha = 0.6" models/PGPR/test_agent.py; then
    echo "  ✅ PASSED: Weighted scoring with alpha=0.6 found"
else
    echo "  ❌ FAILED: Weighted path scoring not found"
fi
echo ""

# Check 4: Per-User Normalization
echo "✓ Check 4: Per-user normalization"
if grep -q "Normalizing items scores per user" models/PGPR/test_agent.py; then
    echo "  ✅ PASSED: Per-user normalization implemented"
else
    echo "  ❌ FAILED: Per-user normalization not found"
fi
echo ""

# Check 5: Path Diversity
echo "✓ Check 5: Path diversity penalty"
if grep -q "diversity_weight = 0.15" evaluate.py; then
    echo "  ✅ PASSED: Diversity penalty (0.15) implemented"
else
    echo "  ❌ FAILED: Diversity penalty not found"
fi
echo ""

# Check 6: Dropout Rate
echo "✓ Check 6: Dropout rate optimization"
if grep -q "F.dropout(F.elu(x), p=0.3)" models/PGPR/train_agent.py; then
    echo "  ✅ PASSED: Dropout set to 0.3"
else
    echo "  ⚠️  WARNING: Dropout rate different from expected"
fi
echo ""

# Check 7: Entropy Weight
echo "✓ Check 7: Entropy weight optimization"
if grep -q "default=0.01.*ent_weight" models/PGPR/train_agent.py; then
    echo "  ✅ PASSED: Entropy weight set to 0.01"
else
    echo "  ⚠️  WARNING: Entropy weight different from expected"
fi
echo ""

echo "=================================="
echo "Verification Complete!"
echo "=================================="
echo ""
echo "Next Steps:"
echo "1. Run: python models/PGPR/test_agent.py --dataset ml1m --epochs 50"
echo "2. Check results in: results/ml1m/pgpr/"
echo "3. Compare NDCG@10 improvements"
echo ""
