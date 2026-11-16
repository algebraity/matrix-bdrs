#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/mx6/seed_parameter_six_cycle/check_lean.sh 18
for module in ClosedBallRoot QuotientBounds AffinePosterior ModelBounds ModelDerivative FiniteMatrixBounds ModelRoot NormalizedRows OrbitModelBridge RowMinorBounds; do
  bash code/general/lean/check.sh -R lean/mx6/rational_seed_parameter_certificate \
    -o ".work/lean/$module.olean" "lean/mx6/rational_seed_parameter_certificate/$module.lean"
done
for module in Preconditioner18 CenterValues18 CenterBounds18 Normalized18 CenterRows18 CenterMatch18 Root18 DistinctRows18 DistinctCounterexample18; do
  bash code/general/lean/check.sh -R lean/18x6/seed_parameter_six_cycle \
    -o ".work/lean/$module.olean" "lean/18x6/seed_parameter_six_cycle/$module.lean"
done
