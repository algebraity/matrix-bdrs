import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys2
import ReducedFourThreeTaylorPolys3

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_8 : ∀ i : State,
    phaseModel basinDegree 8 (fun j => ⟨taylorPoly8 j,taylorErrors 8 j⟩) i =
      some ⟨taylorPoly9 i,taylorLocalError8 i⟩ := by
  native_decide

theorem taylor_phase_9 : ∀ i : State,
    phaseModel basinDegree 9 (fun j => ⟨taylorPoly9 j,taylorErrors 9 j⟩) i =
      some ⟨taylorPoly10 i,taylorLocalError9 i⟩ := by
  native_decide

theorem taylor_phase_10 : ∀ i : State,
    phaseModel basinDegree 10 (fun j => ⟨taylorPoly10 j,taylorErrors 10 j⟩) i =
      some ⟨taylorPoly11 i,taylorLocalError10 i⟩ := by
  native_decide

theorem taylor_phase_11 : ∀ i : State,
    phaseModel basinDegree 11 (fun j => ⟨taylorPoly11 j,taylorErrors 11 j⟩) i =
      some ⟨taylorPoly12 i,taylorLocalError11 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
