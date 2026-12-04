import ReducedFourThreeTaylorNumbers
import ReducedFourThreeTaylorPolys4
import ReducedFourThreeTaylorPolys5

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

theorem taylor_phase_16 : ∀ i : State,
    phaseModel basinDegree 16 (fun j => ⟨taylorPoly16 j,taylorErrors 16 j⟩) i =
      some ⟨taylorPoly17 i,taylorLocalError16 i⟩ := by
  native_decide

theorem taylor_phase_17 : ∀ i : State,
    phaseModel basinDegree 17 (fun j => ⟨taylorPoly17 j,taylorErrors 17 j⟩) i =
      some ⟨taylorPoly18 i,taylorLocalError17 i⟩ := by
  native_decide

theorem taylor_phase_18 : ∀ i : State,
    phaseModel basinDegree 18 (fun j => ⟨taylorPoly18 j,taylorErrors 18 j⟩) i =
      some ⟨taylorPoly19 i,taylorLocalError18 i⟩ := by
  native_decide

theorem taylor_phase_19 : ∀ i : State,
    phaseModel basinDegree 19 (fun j => ⟨taylorPoly19 j,taylorErrors 19 j⟩) i =
      some ⟨taylorPoly20 i,taylorLocalError19 i⟩ := by
  native_decide

end BDRS.ReducedFourThree
