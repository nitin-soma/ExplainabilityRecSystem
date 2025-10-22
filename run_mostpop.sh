#!/bin/bash
# Script to generate Most Popular baseline for both datasets
# This is needed for calculating Serendipity metric in evaluation

echo "Generating Most Popular baseline..."
echo ""

# ML1M dataset
echo "Processing ML1M dataset..."
cd models/traditional/most_pop
python3 MostPop.py --data ml1m --k 100
cd ../../..
echo ""

# LFM1M dataset
echo "Processing LFM1M dataset..."
cd models/traditional/most_pop
python3 MostPop.py --data lfm1m --k 100
cd ../../..
echo ""

echo "✓ Most Popular baselines generated successfully!"
echo "  - results/ml1m/most_pop/item_topks.pkl"
echo "  - results/lfm1m/most_pop/item_topks.pkl"
