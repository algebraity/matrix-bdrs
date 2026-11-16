#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
checker="code/general/lean/check.sh"
bash "$checker" -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
bash "$checker" -R lean/general/dynamics -o .work/lean/Dynamics.olean lean/general/dynamics/Dynamics.lean
bash "$checker" -R lean/general/projective_reduction -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
bash "$checker" -R lean/general/no_period_two -o .work/lean/NoPeriodTwo.olean lean/general/no_period_two/NoPeriodTwo.lean
bash "$checker" -R lean/general/no_period_three -o .work/lean/NoPeriodThree.olean lean/general/no_period_three/NoPeriodThree.lean
bash "$checker" -R lean/general/multiplicative_cycle_constraints \
  -o .work/lean/MultiplicativeCycle.olean lean/general/multiplicative_cycle_constraints/MultiplicativeCycle.lean
