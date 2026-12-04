import ReducedFourThreeData
import ShootingIntegerCenter

namespace BDRS.ReducedFourThree
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem Jnum_selector_identity : ∀ o h, Jnum o h =
    BDRS.Shooting.centerInt
      (fun i j => (p96 (phase o) i j : ℤ))
      (fun i => (w96 (phase o) i 2 : ℤ))
      (fun i => (w96 (phase o) i ⟨(column o).val, by omega⟩ : ℤ))
      (cur (phase o)) (prev (phase o)) (next o) (L96 : ℤ) h := by decide +kernel

#print axioms Jnum_selector_identity
end BDRS.ReducedFourThree
