#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/lean/check.sh -R lean/general/marginal_overlap_convergence -o .work/lean/OverlapPrimitives.olean lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
bash code/general/lean/check.sh -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
bash code/general/lean/check.sh -R lean/general/marginal_overlap_convergence -o .work/lean/PosteriorOverlap.olean lean/general/marginal_overlap_convergence/PosteriorOverlap.lean
bash code/general/lean/check.sh -R lean/general/marginal_overlap_convergence -o .work/lean/LogPath.olean lean/general/marginal_overlap_convergence/LogPath.lean
bash code/general/lean/check.sh -R lean/general/dynamics -o .work/lean/Dynamics.olean lean/general/dynamics/Dynamics.lean
bash code/general/lean/check.sh -R lean/general/projective_reduction -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
bash code/general/lean/check.sh -R lean/general/no_period_two -o .work/lean/NoPeriodTwo.olean lean/general/no_period_two/NoPeriodTwo.lean
bash code/general/lean/check.sh -R lean/general/no_period_three -o .work/lean/NoPeriodThree.olean lean/general/no_period_three/NoPeriodThree.lean
bash code/general/lean/check.sh -R lean/general/multiplicative_cycle_constraints -o .work/lean/MultiplicativeCycle.olean lean/general/multiplicative_cycle_constraints/MultiplicativeCycle.lean
bash code/general/lean/check.sh -R lean/general/output_log_convexity -o .work/lean/OutputLogConvexity.olean lean/general/output_log_convexity/OutputLogConvexity.lean
bash code/general/lean/check.sh -R lean/general/transposition_four_cycle_exclusion -o .work/lean/OutputLogEquality.olean lean/general/transposition_four_cycle_exclusion/OutputLogEquality.lean
bash code/general/lean/check.sh -R lean/general/auxiliary_log_drift -o .work/lean/AuxiliaryLogGain.olean lean/general/auxiliary_log_drift/AuxiliaryLogGain.lean
bash code/general/lean/check.sh -R lean/general/auxiliary_log_drift -o .work/lean/OriginalAuxiliaryGain.olean lean/general/auxiliary_log_drift/OriginalAuxiliaryGain.lean
bash code/general/lean/check.sh -R lean/general/auxiliary_log_drift -o .work/lean/CycleProduct.olean lean/general/auxiliary_log_drift/CycleProduct.lean
bash code/general/lean/check.sh -R lean/general/auxiliary_log_drift -o .work/lean/PeriodicCycleProduct.olean lean/general/auxiliary_log_drift/PeriodicCycleProduct.lean
bash code/general/lean/check.sh -R lean/general/projective_cycle_realization -o .work/lean/ProjectiveLift.olean lean/general/projective_cycle_realization/ProjectiveLift.lean
bash code/general/lean/check.sh -R lean/general/auxiliary_log_drift -o .work/lean/OriginalCycleScalars.olean lean/general/auxiliary_log_drift/OriginalCycleScalars.lean
