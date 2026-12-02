import ContinuationFiveFourData
import ShootingIntegerCenter

namespace BDRS.ContinuationFiveFour
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem Jnum_selector_identity : ∀ o h, Jnum o h =
    BDRS.Shooting.centerInt
      (fun i j => (p64 (phase o) i j : ℤ))
      (fun i => (w64 (phase o) i 3 : ℤ))
      (fun i => (w64 (phase o) i ⟨(column o).val, by omega⟩ : ℤ))
      (cur (phase o)) (prev (phase o)) (next o) (L64 : ℤ) h := by decide +kernel

#print axioms Jnum_selector_identity
end BDRS.ContinuationFiveFour
