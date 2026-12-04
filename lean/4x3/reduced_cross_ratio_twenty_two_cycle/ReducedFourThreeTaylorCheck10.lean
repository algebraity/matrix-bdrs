import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys10
import ReducedFourThreeTaylorPolys11

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_40 : ∀ i : State,
    phaseModel basinDegree 18 (fun j => ⟨taylorPoly40 j,taylorErrors 40 j⟩) i =
      some ⟨taylorPoly41 i,taylorLocalError40 i⟩ := by
  native_decide

theorem taylor_phase_41 : ∀ i : State,
    phaseModel basinDegree 19 (fun j => ⟨taylorPoly41 j,taylorErrors 41 j⟩) i =
      some ⟨taylorPoly42 i,taylorLocalError41 i⟩ := by
  native_decide

theorem taylor_phase_42 : ∀ i : State,
    phaseModel basinDegree 20 (fun j => ⟨taylorPoly42 j,taylorErrors 42 j⟩) i =
      some ⟨taylorPoly43 i,taylorLocalError42 i⟩ := by
  native_decide

theorem taylor_phase_43 : ∀ i : State,
    phaseModel basinDegree 21 (fun j => ⟨taylorPoly43 j,taylorErrors 43 j⟩) i =
      some ⟨taylorPoly44 i,taylorLocalError43 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
