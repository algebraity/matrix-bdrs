import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys1
import ReducedFourThreeTaylorPolys2

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_4 : ∀ i : State,
    phaseModel basinDegree 4 (fun j => ⟨taylorPoly4 j,taylorErrors 4 j⟩) i =
      some ⟨taylorPoly5 i,taylorLocalError4 i⟩ := by
  native_decide

theorem taylor_phase_5 : ∀ i : State,
    phaseModel basinDegree 5 (fun j => ⟨taylorPoly5 j,taylorErrors 5 j⟩) i =
      some ⟨taylorPoly6 i,taylorLocalError5 i⟩ := by
  native_decide

theorem taylor_phase_6 : ∀ i : State,
    phaseModel basinDegree 6 (fun j => ⟨taylorPoly6 j,taylorErrors 6 j⟩) i =
      some ⟨taylorPoly7 i,taylorLocalError6 i⟩ := by
  native_decide

theorem taylor_phase_7 : ∀ i : State,
    phaseModel basinDegree 7 (fun j => ⟨taylorPoly7 j,taylorErrors 7 j⟩) i =
      some ⟨taylorPoly8 i,taylorLocalError7 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
