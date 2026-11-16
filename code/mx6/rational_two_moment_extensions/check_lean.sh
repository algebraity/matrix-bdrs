#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
driver=code/general/lean/check.sh
compile_module() {
  local source="$1" module
  module="$(basename -- "$source" .lean)"
  bash "$driver" -R "$(dirname -- "$source")" -o ".work/lean/$module.olean" "$source"
}
for source in \
  lean/general/dynamics/Cycle.lean \
  lean/general/dynamics/Dynamics.lean \
  lean/general/projective_reduction/ProjectiveReduction.lean \
  lean/24x6/reduced_crossratio_six_cycle/Witness24Reduced.lean \
  lean/24x6/reduced_crossratio_six_cycle/Binding24Reduced.lean \
  lean/24x6/reduced_crossratio_six_cycle/Counterexample24Reduced.lean \
  lean/24x6/reduced_crossratio_six_cycle/CrossRatio24Reduced.lean \
  lean/mx6/seed_parameter_six_cycle/RotatingData.lean \
  lean/mx6/seed_parameter_six_cycle/RealCovariantSix.lean \
  lean/mx6/seed_parameter_six_cycle/OrbitBlocks.lean \
  lean/mx6/seed_parameter_six_cycle/OrbitCounterexample.lean \
  lean/mx6/rational_two_moment_extensions/TwoOrbitMoments.lean \
  lean/mx6/rational_two_moment_extensions/PositiveMomentMasses.lean \
  lean/mx6/rational_two_moment_extensions/SourceMoments24.lean \
  lean/mx6/rational_two_moment_extensions/MomentFamilySix.lean \
  lean/mx6/rational_two_moment_extensions/RationalInputScale.lean \
  lean/mx6/rational_two_moment_extensions/SourceRationals24.lean \
  lean/mx6/rational_two_moment_extensions/RetainedRowFacts.lean \
  lean/mx6/rational_two_moment_extensions/FamilyRationality.lean \
  lean/mx6/rational_two_moment_extensions/AlternatingRows.lean \
  lean/mx6/rational_two_moment_extensions/DistinctMomentRows.lean \
  lean/mx6/rational_two_moment_extensions/MomentCrossRatios.lean \
  lean/mx6/rational_two_moment_extensions/ScalarTransport.lean \
  lean/mx6/rational_two_moment_extensions/IntegerOrbitModel.lean \
  lean/mx6/rational_two_moment_extensions/SourceInteger24.lean \
  lean/mx6/rational_two_moment_extensions/IntegerMomentFamily.lean; do
  compile_module "$source"
done
