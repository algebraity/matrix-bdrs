import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys7
import ReducedFourThreeTaylorPolys8

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_28 : ∀ i : State,
    phaseModel basinDegree 6 (fun j => ⟨taylorPoly28 j,taylorErrors 28 j⟩) i =
      some ⟨taylorPoly29 i,taylorLocalError28 i⟩ := by
  native_decide

theorem taylor_phase_29 : ∀ i : State,
    phaseModel basinDegree 7 (fun j => ⟨taylorPoly29 j,taylorErrors 29 j⟩) i =
      some ⟨taylorPoly30 i,taylorLocalError29 i⟩ := by
  native_decide

theorem taylor_phase_30 : ∀ i : State,
    phaseModel basinDegree 8 (fun j => ⟨taylorPoly30 j,taylorErrors 30 j⟩) i =
      some ⟨taylorPoly31 i,taylorLocalError30 i⟩ := by
  native_decide

theorem taylor_phase_31 : ∀ i : State,
    phaseModel basinDegree 9 (fun j => ⟨taylorPoly31 j,taylorErrors 31 j⟩) i =
      some ⟨taylorPoly32 i,taylorLocalError31 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
