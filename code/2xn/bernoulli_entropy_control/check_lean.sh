#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/bernoulli_momentum/check_lean.sh
for module in ElasticityMoments ActualElasticity ElasticityCurvature; do
  bash code/general/lean/check.sh -R lean/2xn/bernoulli_entropy_control \
    -o ".work/lean/$module.olean" "lean/2xn/bernoulli_entropy_control/$module.lean"
done
