import CycleProduct
import Mathlib.Logic.Equiv.Fin.Rotate

namespace BDRS.AuxiliaryLogDrift
open BDRS.Cycle
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma cycleInput_finRotate {p : ℕ} [NeZero p] (x : Fin p → J → ℝ) (t : Fin p) :
    cycleInput (finRotate p) x t = fun j => (x t j)^2/x (t-1) j := by
  funext j
  simp only [cycleInput,finRotate_symm_apply]

/-- The exact entropy/product identity for the usual modulo-p previous/current/next convention. -/
theorem periodic_cycle_entropy_identity {p : ℕ} [NeZero p]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (x : Fin p → J → ℝ) (lam : Fin p → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (fun j => (x t j)^2/x (t-1) j) j = lam t*x (t+1) j) :
    (∑ t, relativeEntropy c (auxiliaryMass K r (fun j => (x t j)^2/x (t-1) j))) =
      (∑ j, c j)*Real.log (∏ t, lam t) := by
  have hs : ∀ t j, sinkhorn K r c (cycleInput (finRotate p) x t) j = lam t*x (finRotate p t) j := by
    simpa only [cycleInput_finRotate,finRotate_apply] using hS
  simpa only [cycleInput_finRotate] using
    cycle_entropy_identity (finRotate p) x lam hK hr hc hx hlam hs

/-- Any genuinely moving projective phase in an actual p-cycle forces strict product. -/
theorem periodic_cycle_product_gt_one {p : ℕ} [NeZero p]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (x : Fin p → J → ℝ) (lam : Fin p → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hS : ∀ t j, sinkhorn K r c (fun j => (x t j)^2/x (t-1) j) j = lam t*x (t+1) j)
    (hmove : ∃ t, ¬ ∃ a : ℝ, 0 < a ∧ ∀ j, x (t+1) j = a*x t j) :
    1 < ∏ t, lam t := by
  have hs : ∀ t j, sinkhorn K r c (cycleInput (finRotate p) x t) j = lam t*x (finRotate p t) j := by
    simpa only [cycleInput_finRotate,finRotate_apply] using hS
  apply nonconstant_cycle_product_gt_one (finRotate p) x lam hK hr hc hx hlam hmass hs
  simpa only [finRotate_apply] using hmove

/-- A normalized positive nonconstant p-cycle has multiplier product strictly greater than one. -/
theorem normalized_periodic_cycle_product_gt_one {p : ℕ} [NeZero p]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (anchor : J) (x : Fin p → J → ℝ) (lam : Fin p → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hS : ∀ t j, sinkhorn K r c (fun j => (x t j)^2/x (t-1) j) j = lam t*x (t+1) j)
    (ha : ∀ t, x t anchor = 1) (hmove : ∃ t, x (t+1) ≠ x t) :
    1 < ∏ t, lam t := by
  have hs : ∀ t j, sinkhorn K r c (cycleInput (finRotate p) x t) j = lam t*x (finRotate p t) j := by
    simpa only [cycleInput_finRotate,finRotate_apply] using hS
  apply normalized_cycle_product_gt_one anchor (finRotate p) x lam hK hr hc hx hlam hmass hs ha
  simpa only [finRotate_apply] using hmove

/-- Euler removes all multiplier variables from the strict necessary product constraint. -/
theorem periodic_orbit_data_product_gt_one {p : ℕ} [NeZero p]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (anchor : J) (x : Fin p → J → ℝ) (lam : Fin p → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hS : ∀ t j, sinkhorn K r c (fun j => (x t j)^2/x (t-1) j) j = lam t*x (t+1) j)
    (ha : ∀ t, x t anchor = 1) (hmove : ∃ t, x (t+1) ≠ x t) :
    1 < ∏ t, (∑ j, c j*(x t j)^2/(x (t-1) j*x (t+1) j))/(∑ i, r i) := by
  have hR : (∑ i, r i) ≠ 0 := ne_of_gt
    (Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty)
  have he (t : Fin p) : (∑ j, c j*(x t j)^2/(x (t-1) j*x (t+1) j))/(∑ i, r i) = lam t := by
    have hh := BDRS.OutputLogConvexity.transition_mass_identity hK hr
      (fun j => div_pos (sq_pos_of_pos (hx t j)) (hx (t-1) j))
      (hx (t+1)) (hlam t) (hS t)
    have hn : (∑ j, c j*(x t j)^2/(x (t-1) j*x (t+1) j)) = lam t*(∑ i, r i) := by
      convert hh using 1
      apply Finset.sum_congr rfl
      intro j _
      ring
    rw [hn]
    exact mul_div_cancel_right₀ _ hR
  simp_rw [he]
  exact normalized_periodic_cycle_product_gt_one anchor x lam hK hr hc hx hlam hmass hS ha hmove

#print axioms periodic_orbit_data_product_gt_one

#print axioms periodic_cycle_entropy_identity
#print axioms periodic_cycle_product_gt_one
#print axioms normalized_periodic_cycle_product_gt_one
end
end BDRS.AuxiliaryLogDrift
