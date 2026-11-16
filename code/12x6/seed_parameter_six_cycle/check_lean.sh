#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
# The compact rational-center model is distinct from the interval model.
for module in Cycle Dynamics; do
  bash code/general/lean/check.sh -R lean/general/dynamics \
    -o ".work/lean/$module.olean" "lean/general/dynamics/$module.lean"
done
bash code/general/lean/check.sh -R lean/general/projective_reduction \
  -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
for module in RotatingData RealCovariantSix OrbitBlocks OrbitCounterexample; do
  bash code/general/lean/check.sh -R lean/mx6/seed_parameter_six_cycle \
    -o ".work/lean/$module.olean" "lean/mx6/seed_parameter_six_cycle/$module.lean"
done
for module in ClosedBallRoot QuotientBounds AffinePosterior ModelBounds ModelDerivative FiniteMatrixBounds ModelRoot NormalizedRows OrbitModelBridge PaddedOrbitModel RowMinorBounds; do
  bash code/general/lean/check.sh -R lean/mx6/rational_seed_parameter_certificate \
    -o ".work/lean/$module.olean" "lean/mx6/rational_seed_parameter_certificate/$module.lean"
done
for module in RationalNewton12 NormalizedNewton12 PosteriorTable12 CenterPacket12 CenterIdentity12 CertifiedRoot12 MinorCertificate12 StrictRows12 DistinctModel12; do
  bash code/general/lean/check.sh -R lean/12x6/seed_parameter_six_cycle \
    -o ".work/lean/$module.olean" "lean/12x6/seed_parameter_six_cycle/$module.lean"
done
