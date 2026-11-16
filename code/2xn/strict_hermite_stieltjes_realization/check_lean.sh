#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/scalar_cycle_realization/check_lean.sh
for module in PencilAlgebra HermitePencilData SchurPositive PencilWhitening \
  SpectralMoments StrictInterpolation HermiteResponse HermitePeriodicWitness \
  FiniteHermiteWitness CholeskyPositive SixHermiteWitness; do
  bash code/general/lean/check.sh -R lean/2xn/strict_hermite_stieltjes_realization \
    -o ".work/lean/$module.olean" "lean/2xn/strict_hermite_stieltjes_realization/$module.lean"
done
