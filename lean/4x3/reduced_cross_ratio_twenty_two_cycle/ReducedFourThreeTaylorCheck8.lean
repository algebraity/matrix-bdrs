import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys8
import ReducedFourThreeTaylorPolys9

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_32 : ∀ i : State,
    phaseModel basinDegree 10 (fun j => ⟨taylorPoly32 j,taylorErrors 32 j⟩) i =
      some ⟨taylorPoly33 i,taylorLocalError32 i⟩ := by
  native_decide

theorem taylor_phase_33 : ∀ i : State,
    phaseModel basinDegree 11 (fun j => ⟨taylorPoly33 j,taylorErrors 33 j⟩) i =
      some ⟨taylorPoly34 i,taylorLocalError33 i⟩ := by
  native_decide

theorem taylor_phase_34 : ∀ i : State,
    phaseModel basinDegree 12 (fun j => ⟨taylorPoly34 j,taylorErrors 34 j⟩) i =
      some ⟨taylorPoly35 i,taylorLocalError34 i⟩ := by
  native_decide

theorem taylor_phase_35 : ∀ i : State,
    phaseModel basinDegree 13 (fun j => ⟨taylorPoly35 j,taylorErrors 35 j⟩) i =
      some ⟨taylorPoly36 i,taylorLocalError35 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
