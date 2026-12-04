import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys0
import ReducedFourThreeTaylorPolys1

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_0 : ∀ i : State,
    phaseModel basinDegree 0 (fun j => ⟨taylorPoly0 j,taylorErrors 0 j⟩) i =
      some ⟨taylorPoly1 i,taylorLocalError0 i⟩ := by
  native_decide

theorem taylor_phase_1 : ∀ i : State,
    phaseModel basinDegree 1 (fun j => ⟨taylorPoly1 j,taylorErrors 1 j⟩) i =
      some ⟨taylorPoly2 i,taylorLocalError1 i⟩ := by
  native_decide

theorem taylor_phase_2 : ∀ i : State,
    phaseModel basinDegree 2 (fun j => ⟨taylorPoly2 j,taylorErrors 2 j⟩) i =
      some ⟨taylorPoly3 i,taylorLocalError2 i⟩ := by
  native_decide

theorem taylor_phase_3 : ∀ i : State,
    phaseModel basinDegree 3 (fun j => ⟨taylorPoly3 j,taylorErrors 3 j⟩) i =
      some ⟨taylorPoly4 i,taylorLocalError3 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
