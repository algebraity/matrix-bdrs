#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/lean/check.sh -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
bash code/general/lean/check.sh -R lean/general/dynamics -o .work/lean/Dynamics.olean lean/general/dynamics/Dynamics.lean
bash code/general/lean/check.sh -R lean/general/projective_reduction -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
bash code/general/lean/check.sh -R lean/general/no_period_two -o .work/lean/NoPeriodTwo.olean lean/general/no_period_two/NoPeriodTwo.lean
bash code/general/lean/check.sh -R lean/mxn/periodic_gradient_rank -o .work/lean/PeriodicGradientRank.olean lean/mxn/periodic_gradient_rank/PeriodicGradientRank.lean
