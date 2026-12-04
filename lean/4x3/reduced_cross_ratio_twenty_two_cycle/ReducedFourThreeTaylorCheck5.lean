import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys5
import ReducedFourThreeTaylorPolys6

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_20 : ∀ i : State,
    phaseModel basinDegree 20 (fun j => ⟨taylorPoly20 j,taylorErrors 20 j⟩) i =
      some ⟨taylorPoly21 i,taylorLocalError20 i⟩ := by
  native_decide

theorem taylor_phase_21 : ∀ i : State,
    phaseModel basinDegree 21 (fun j => ⟨taylorPoly21 j,taylorErrors 21 j⟩) i =
      some ⟨taylorPoly22 i,taylorLocalError21 i⟩ := by
  native_decide

theorem taylor_phase_22 : ∀ i : State,
    phaseModel basinDegree 0 (fun j => ⟨taylorPoly22 j,taylorErrors 22 j⟩) i =
      some ⟨taylorPoly23 i,taylorLocalError22 i⟩ := by
  native_decide

theorem taylor_phase_23 : ∀ i : State,
    phaseModel basinDegree 1 (fun j => ⟨taylorPoly23 j,taylorErrors 23 j⟩) i =
      some ⟨taylorPoly24 i,taylorLocalError23 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
