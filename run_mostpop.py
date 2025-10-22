#!/usr/bin/env python3
"""
Wrapper script to generate Most Popular baseline from the project root directory
Usage: python3 run_mostpop.py --dataset ml1m
       python3 run_mostpop.py --dataset lfm1m
       python3 run_mostpop.py --all
"""
import argparse
import subprocess
import sys
import os

def run_mostpop(dataset, k=100):
    """Run MostPop.py for a given dataset"""
    print(f"\n{'='*60}")
    print(f"Generating Most Popular baseline for {dataset.upper()}")
    print(f"{'='*60}\n")
    
    # Change to the most_pop directory
    original_dir = os.getcwd()
    target_dir = "models/traditional/most_pop"
    
    try:
        os.chdir(target_dir)
        
        # Run the MostPop.py script
        cmd = ["python3", "MostPop.py", "--data", dataset, "--k", str(k)]
        result = subprocess.run(cmd, check=True)
        
        print(f"\n✓ Successfully generated Most Popular baseline for {dataset.upper()}")
        print(f"  Output: results/{dataset}/most_pop/item_topks.pkl\n")
        
        return result.returncode == 0
        
    except subprocess.CalledProcessError as e:
        print(f"\n✗ Error generating baseline for {dataset}: {e}")
        return False
    finally:
        # Always return to original directory
        os.chdir(original_dir)


def main():
    parser = argparse.ArgumentParser(
        description='Generate Most Popular baseline for evaluation',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  python3 run_mostpop.py --dataset ml1m
  python3 run_mostpop.py --dataset lfm1m
  python3 run_mostpop.py --all
        """
    )
    parser.add_argument('--dataset', type=str,
                        help='Dataset name (ml1m or lfm1m)')
    parser.add_argument('--all', action='store_true',
                        help='Generate for all datasets')
    parser.add_argument('--k', type=int, default=100,
                        help='Number of items to recommend (default: 100)')
    
    args = parser.parse_args()
    
    # Check if either --dataset or --all is provided
    if not args.dataset and not args.all:
        parser.error("Either --dataset or --all must be specified")
    
    if args.all:
        # Generate for all datasets
        datasets = ['ml1m', 'lfm1m']
        success = True
        for dataset in datasets:
            if not run_mostpop(dataset, args.k):
                success = False
        
        if success:
            print("\n" + "="*60)
            print("✓ All Most Popular baselines generated successfully!")
            print("="*60)
            sys.exit(0)
        else:
            print("\n" + "="*60)
            print("✗ Some baselines failed to generate")
            print("="*60)
            sys.exit(1)
    else:
        # Generate for specified dataset
        dataset = args.dataset.lower()
        if dataset not in ['ml1m', 'lfm1m']:
            print(f"Error: Invalid dataset '{dataset}'. Must be ml1m or lfm1m")
            sys.exit(1)
        
        success = run_mostpop(dataset, args.k)
        sys.exit(0 if success else 1)


if __name__ == '__main__':
    main()
