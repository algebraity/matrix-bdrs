import WeakPolynomial5
import OrbitModel5

namespace BDRS.PartialRotation5
open BDRS.Cycle
open scoped BigOperators
noncomputable section
variable {I : Type*} [Fintype I] [Nonempty I]

/-- Exclusion of the full prescribed four-phase projective profile for every
positive kernel, row count and row marginal. Phase gauges are arbitrary.
The input/output convention is recorded by z_from_profile. -/
theorem no_projective_rotating_four_profile {K : I → C → ℝ} {r : I → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hlam : ∀ t, 0 < lam t) :
    ¬ (∀ t j, sinkhorn K r c (phaseInput t) j=lam t*phaseQ t j) := by
  intro hS
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  apply no_positive_weak_mixture (fun i => r i/(∑ h, r h)) K
    (fun i => div_pos (hr i) hR) hK
  exact phase_equations_imply_mixture (fun t => 1024*lam t) hK hr
    (fun t => mul_pos (by norm_num) (hlam t))
    (fun t => scaled_phase_equation t hK hr (hS t))

#print axioms no_projective_rotating_four_profile
end
end BDRS.PartialRotation5
