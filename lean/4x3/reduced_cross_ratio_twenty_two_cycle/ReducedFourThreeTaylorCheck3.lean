import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys3
import ReducedFourThreeTaylorPolys4

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_12 : ∀ i : State,
    phaseModel basinDegree 12 (fun j => ⟨taylorPoly12 j,taylorErrors 12 j⟩) i =
      some ⟨taylorPoly13 i,taylorLocalError12 i⟩ := by
  native_decide

theorem taylor_phase_13 : ∀ i : State,
    phaseModel basinDegree 13 (fun j => ⟨taylorPoly13 j,taylorErrors 13 j⟩) i =
      some ⟨taylorPoly14 i,taylorLocalError13 i⟩ := by
  native_decide

theorem taylor_phase_14 : ∀ i : State,
    phaseModel basinDegree 14 (fun j => ⟨taylorPoly14 j,taylorErrors 14 j⟩) i =
      some ⟨taylorPoly15 i,taylorLocalError14 i⟩ := by
  native_decide

theorem taylor_phase_15 : ∀ i : State,
    phaseModel basinDegree 15 (fun j => ⟨taylorPoly15 j,taylorErrors 15 j⟩) i =
      some ⟨taylorPoly16 i,taylorLocalError15 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
