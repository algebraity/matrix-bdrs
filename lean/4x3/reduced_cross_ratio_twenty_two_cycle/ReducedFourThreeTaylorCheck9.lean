import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys9
import ReducedFourThreeTaylorPolys10

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_36 : ∀ i : State,
    phaseModel basinDegree 14 (fun j => ⟨taylorPoly36 j,taylorErrors 36 j⟩) i =
      some ⟨taylorPoly37 i,taylorLocalError36 i⟩ := by
  native_decide

theorem taylor_phase_37 : ∀ i : State,
    phaseModel basinDegree 15 (fun j => ⟨taylorPoly37 j,taylorErrors 37 j⟩) i =
      some ⟨taylorPoly38 i,taylorLocalError37 i⟩ := by
  native_decide

theorem taylor_phase_38 : ∀ i : State,
    phaseModel basinDegree 16 (fun j => ⟨taylorPoly38 j,taylorErrors 38 j⟩) i =
      some ⟨taylorPoly39 i,taylorLocalError38 i⟩ := by
  native_decide

theorem taylor_phase_39 : ∀ i : State,
    phaseModel basinDegree 17 (fun j => ⟨taylorPoly39 j,taylorErrors 39 j⟩) i =
      some ⟨taylorPoly40 i,taylorLocalError39 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
