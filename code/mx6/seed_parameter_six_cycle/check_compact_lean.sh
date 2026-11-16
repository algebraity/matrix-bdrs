#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sizes=("$@")
if [ ${#sizes[@]} -eq 0 ]; then sizes=(30 42 44 48); fi
bash code/mx6/seed_parameter_six_cycle/check_lean.sh "${sizes[@]}"
for module in ClosedBallRoot QuotientBounds AffinePosterior ModelBounds ModelDerivative FiniteMatrixBounds ModelRoot NormalizedRows OrbitModelBridge PaddedOrbitModel RowMinorBounds; do
  bash code/general/lean/check.sh -R lean/mx6/rational_seed_parameter_certificate \
    -o ".work/lean/$module.olean" "lean/mx6/rational_seed_parameter_certificate/$module.lean"
done
# All four frozen models use exactly the same C, inverse and center Jacobian.
bash code/general/lean/check.sh -R lean/30x6/seed_parameter_six_cycle \
  -o .work/lean/CenterPacket30.olean lean/30x6/seed_parameter_six_cycle/CenterPacket30.lean
for size in "${sizes[@]}"; do
  for module in NormalizedNewton PosteriorTable; do
    bash code/general/lean/check.sh -R "lean/${size}x6/seed_parameter_six_cycle" \
      -o ".work/lean/${module}${size}.olean" "lean/${size}x6/seed_parameter_six_cycle/${module}${size}.lean"
  done
  if [ "$size" != 30 ]; then
    bash code/general/lean/check.sh -R "lean/${size}x6/seed_parameter_six_cycle" \
      -o ".work/lean/CenterPacket${size}.olean" "lean/${size}x6/seed_parameter_six_cycle/CenterPacket${size}.lean"
  fi
  for module in CenterIdentity CertifiedRoot MinorCertificate StrictRows DistinctModel; do
    bash code/general/lean/check.sh -R "lean/${size}x6/seed_parameter_six_cycle" \
      -o ".work/lean/${module}${size}.olean" "lean/${size}x6/seed_parameter_six_cycle/${module}${size}.lean"
  done
done
