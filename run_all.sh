#!/usr/bin/env bash
set -euo pipefail

KERNEL_DIR="linux"
PATCHES=("patch1.diff" "patch2.diff" "patch3.diff")

echo "==> [1/3] Checking requirements..."
command -v make >/dev/null || { echo "make not found"; exit 1; }
command -v gcc  >/dev/null || echo "warning: gcc not found (you may use clang instead)"
command -v stress-ng >/dev/null || { echo "stress-ng not found. Install it: sudo apt install stress-ng"; exit 1; }

echo "==> [2/3] Applying patches (if not already applied)..."
cd "$KERNEL_DIR"

for p in "${PATCHES[@]}"; do
  if git apply --check "../$p" 2>/dev/null; then
    echo "Applying $p"
    git apply "../$p"
  else
    echo "Skipping $p (already applied or conflicts)"
  fi
done

echo "==> Configuring kernel..."
make defconfig >/dev/null

echo "==> Building kernel..."
make -j"$(nproc)"

cd ..

echo "==> [3/3] Running benchmark..."
chmod +x benchmark.sh
./benchmark.sh

echo "==> Done."
