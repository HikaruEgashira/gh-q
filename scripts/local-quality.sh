#!/usr/bin/env bash
# The checks behind .github/local-runs/quality. Run from anywhere in the checkout.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

mapfile -t scripts < <({ echo gh-q; git ls-files '*.sh'; } | sort -u)
bash -n "${scripts[@]}"
shellcheck "${scripts[@]}"
echo "local quality passed: ${#scripts[@]} scripts"
