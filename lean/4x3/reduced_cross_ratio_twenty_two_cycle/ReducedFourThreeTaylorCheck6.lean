import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys6
import ReducedFourThreeTaylorPolys7

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_24 : ∀ i : State,
    phaseModel basinDegree 2 (fun j => ⟨taylorPoly24 j,taylorErrors 24 j⟩) i =
      some ⟨taylorPoly25 i,taylorLocalError24 i⟩ := by
  native_decide

theorem taylor_phase_25 : ∀ i : State,
    phaseModel basinDegree 3 (fun j => ⟨taylorPoly25 j,taylorErrors 25 j⟩) i =
      some ⟨taylorPoly26 i,taylorLocalError25 i⟩ := by
  native_decide

theorem taylor_phase_26 : ∀ i : State,
    phaseModel basinDegree 4 (fun j => ⟨taylorPoly26 j,taylorErrors 26 j⟩) i =
      some ⟨taylorPoly27 i,taylorLocalError26 i⟩ := by
  native_decide

theorem taylor_phase_27 : ∀ i : State,
    phaseModel basinDegree 5 (fun j => ⟨taylorPoly27 j,taylorErrors 27 j⟩) i =
      some ⟨taylorPoly28 i,taylorLocalError27 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
