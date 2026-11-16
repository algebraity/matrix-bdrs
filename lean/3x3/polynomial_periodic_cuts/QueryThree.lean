import FinitePolynomialQuery
import ClearedThree

namespace BDRS.FiniteQuery
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

abbrev HybridClauses (g : ℝ) (theta tau : Fin 3 → ℝ) : Prop :=
  (g+1)^2 ≤ 3*(g-1)^2 ∧
    g+1 ≤ 3*(g-1)*(1-∑ i, theta i) ∧
    g+1 ≤ 3*(g-1)*(1-∑ j, tau j) ∧
    1 ≤ 3*(1-∑ i, theta i)*(1-∑ j, tau j)

def upperPairs (K : Fin 3 → Fin 3 → ℝ) (b : Fin 3 → ℝ) : Prop :=
  ∀ i k, i < k → ∀ j h, j < h →
    K i j*K k h ≤ pairBounds b i k*K i h*K k j ∧
    K i h*K k j ≤ pairBounds b i k*K i j*K k h

/-- These are the positive upper-cross and theta/tau equations literally emitted by query.py.
Attaining equalities and exact g maxima may be added; this implication needs no such extra premise. -/
structure OverlapQuery (K : Fin 3 → Fin 3 → ℝ) (r c br bc theta tau : Fin 3 → ℝ) (g : ℝ) : Prop where
  row_ge_one : ∀ k, 1 ≤ br k
  col_ge_one : ∀ k, 1 ≤ bc k
  row_cross : upperPairs K br
  col_cross : upperPairs (fun j i => K i j) bc
  global_ge_one : 1 ≤ g
  global_row : ∀ k, br k ≤ g^2
  theta_equations : ∀ i, theta i*(∑ l, r l*pairBounds br l i) = r i
  tau_equations : ∀ j, tau j*(∑ h, c h*(pairBounds bc h j)^2) = c j

/-- A shared positive polynomial model implies all four clauses at the exact query variables. -/
theorem three_polynomial_query_cuts {p : ℕ} [NeZero p]
    {K : Fin 3 → Fin 3 → ℝ} {r c br bc theta tau : Fin 3 → ℝ} {g : ℝ}
    {q z D : Fin p → Fin 3 → ℝ} {a : Fin p → Fin 3 → ℝ} {scale gamma : Fin p → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hq : ∀ t j, 0 < q t j)
    (hz : ∀ t j, 0 < z t j) (hs : ∀ t, 0 < scale t) (hgam : ∀ t, 0 < gamma t)
    (hanchor : ∀ t, q t 2 = 1)
    (hzrel : ∀ t j, z t j*q (t-1) j = scale t*(q t j)^2)
    (ha : ∀ t i, a t i*rowDen K (z t) i = r i)
    (hD : ∀ t j, D t j = gamma t*(∑ i, K i j*a t i))
    (hpoly : ∀ t j, c 2*q (t+1) j*D t j = c j*D t 2)
    (hnonconstant : ∃ t j, q t j ≠ q 0 j)
    (hcert : OverlapQuery K r c br bc theta tau g) : HybridClauses g theta tau := by
  have hrow := triangular_cross_bounds hK (pairBounds_ge_one hcert.row_ge_one)
    (pairBounds_symm br) hcert.row_cross
  have hcol := triangular_cross_bounds (fun j i => hK i j)
    (pairBounds_ge_one hcert.col_ge_one) (pairBounds_symm bc) hcert.col_cross
  exact polynomial_query_overlap_cuts 2 hK hr hc hmass hq hz hs hgam hanchor hzrel ha hD
    hpoly hnonconstant (pairBounds_pos hcert.row_ge_one) (pairBounds_pos hcert.col_ge_one)
    (by intro i l j h; simpa only [mul_comm,mul_left_comm,mul_assoc] using hrow i l j h)
    (by intro i l j h; simpa only [mul_comm,mul_left_comm,mul_assoc] using hcol j h i l) hcert.global_ge_one
    (pairBounds_global hcert.global_ge_one hcert.global_row) hcert.theta_equations hcert.tau_equations

lemma anchor_polynomial {p : ℕ} [NeZero p] {q D : Fin p → Fin 3 → ℝ} {c : Fin 3 → ℝ}
    (hq : ∀ t, q t 2 = 1)
    (hpoly : ∀ t j, j ≠ 2 → c 2*q (t+1) j*D t j = c j*D t 2) :
    ∀ t j, c 2*q (t+1) j*D t j = c j*D t 2 := by
  intro t j
  by_cases hj : j=2
  · subst j
    rw [hq]
    ring
  · exact hpoly t j hj

/-- Both factored and cubic encodings: the anchor input equation is correctly redundant. -/
theorem factored_query_four_cuts {p : ℕ} [NeZero p]
    {K : Fin 3 → Fin 3 → ℝ} {r c br bc theta tau : Fin 3 → ℝ} {g : ℝ}
    {q z D : Fin p → Fin 3 → ℝ} {a : Fin p → Fin 3 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hq : ∀ t j, 0 < q t j) (hz : ∀ t j, 0 < z t j)
    (hqanchor : ∀ t, q t 2 = 1) (hzanchor : ∀ t, z t 2 = 1)
    (hzrel : ∀ t j, j ≠ 2 → z t j*q (t-1) j = (q t j)^2)
    (ha : ∀ t i, a t i*rowDen K (z t) i = r i)
    (hD : ∀ t j, D t j = ∑ i, K i j*a t i)
    (hpoly : ∀ t j, j ≠ 2 → c 2*q (t+1) j*D t j = c j*D t 2)
    (hnonconstant : ∃ t j, q t j ≠ q 0 j)
    (hcert : OverlapQuery K r c br bc theta tau g) : HybridClauses g theta tau := by
  have hzr : ∀ t j, z t j*q (t-1) j = (1:ℝ)*(q t j)^2 := by
    intro t j
    by_cases hj : j=2
    · subst j
      simp only [hzanchor,hqanchor,one_mul,one_pow]
    · simpa only [one_mul] using hzrel t j hj
  exact three_polynomial_query_cuts (scale:=fun _ => 1) (gamma:=fun _ => 1)
    hK hr hc hmass hq hz (fun _ => by norm_num)
    (fun _ => by norm_num) hqanchor hzr ha (by simpa only [one_mul] using hD)
    (anchor_polynomial hqanchor hpoly) hnonconstant hcert

/-- The full denominator-cleared degree-polynomial encoding has the same four cuts. -/
theorem cleared_query_four_cuts {p : ℕ} [NeZero p]
    {K : Fin 3 → Fin 3 → ℝ} {r c br bc theta tau : Fin 3 → ℝ} {g : ℝ}
    {q : Fin p → Fin 3 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hq : ∀ t j, 0 < q t j)
    (hanchor : ∀ t, q t 2 = 1)
    (hpoly : ∀ t j, j ≠ 2 →
      c 2*q (t+1) j*clearedGradient K r (clearedInput (q (t-1)) (q t)) j =
      c j*clearedGradient K r (clearedInput (q (t-1)) (q t)) 2)
    (hnonconstant : ∃ t j, q t j ≠ q 0 j)
    (hcert : OverlapQuery K r c br bc theta tau g) : HybridClauses g theta tau := by
  let z : Fin p → Fin 3 → ℝ := fun t => clearedInput (q (t-1)) (q t)
  let D : Fin p → Fin 3 → ℝ := fun t => clearedGradient K r (z t)
  let a : Fin p → Fin 3 → ℝ := fun t i => r i/rowDen K (z t) i
  let scale : Fin p → ℝ := fun t => prod3 (q (t-1))
  let gamma : Fin p → ℝ := fun t => prod3 (rowDen K (z t))
  have hz : ∀ t j, 0 < z t j := fun t => clearedInput_pos (hq (t-1)) (hq t)
  have hL : ∀ t i, 0 < rowDen K (z t) i := fun t => rowDen_pos hK (hz t)
  have hD : ∀ t j, D t j = gamma t*(∑ i, K i j*a t i) := by
    intro t j
    exact clearedGradient_identity hK (hz t) j
  have ha : ∀ t i, a t i*rowDen K (z t) i = r i := by
    intro t i
    exact div_mul_cancel₀ (r i) (ne_of_gt (hL t i))
  exact three_polynomial_query_cuts hK hr hc hmass hq hz
    (fun t => prod3_pos (hq (t-1))) (fun t => prod3_pos (hL t)) hanchor
    (fun t => clearedInput_relation (q (t-1)) (q t)) ha hD
    (anchor_polynomial hanchor hpoly) hnonconstant hcert

#print axioms three_polynomial_query_cuts
#print axioms factored_query_four_cuts
#print axioms cleared_query_four_cuts
end
end BDRS.FiniteQuery
