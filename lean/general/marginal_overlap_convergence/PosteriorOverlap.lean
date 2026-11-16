import OverlapPrimitives
import Cycle

namespace BDRS.PosteriorOverlap
open BDRS.Cycle BDRS.OverlapPrimitives
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def rowProb (K : I → J → ℝ) (z : J → ℝ) (i : I) (j : J) : ℝ := K i j*z j/rowDen K z i

def posteriorDen (r : I → ℝ) (A : I → J → ℝ) (j : J) : ℝ := ∑ i, r i*A i j

def posterior (r : I → ℝ) (A : I → J → ℝ) (i : I) (j : J) : ℝ :=
  r i*A i j/posteriorDen r A j

def overlapWeight (r : I → ℝ) (spread : I → I → ℝ) (i : I) : ℝ :=
  r i/(∑ l, r l*spread l i)

def jacobianRows (A pi : I → J → ℝ) (j h : J) : ℝ := ∑ i, pi i j*A i h

def commonPart (A : I → J → ℝ) (theta : I → ℝ) (h : J) : ℝ := ∑ i, theta i*A i h

lemma rowProb_pos {K : I → J → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (i : I) (j : J) :
    0 < rowProb K z i j := div_pos (mul_pos (hK i j) (hz j)) (rowDen_pos hK hz i)

lemma rowProb_sum {K : I → J → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (i : I) : ∑ j, rowProb K z i j = 1 := by
  unfold rowProb
  rw [←Finset.sum_div]
  change rowDen K z i/rowDen K z i = 1
  exact div_self (ne_of_gt (rowDen_pos hK hz i))

lemma rowProb_spread {K : I → J → ℝ} {z : J → ℝ} {spread : I → I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h) (l i : I) (j : J) :
    rowProb K z l j ≤ spread l i*rowProb K z i j := by
  have hsum : K l j*rowDen K z i ≤ spread l i*K i j*rowDen K z l := by
    unfold rowDen
    rw [Finset.mul_sum,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro h _
    have hh := mul_le_mul_of_nonneg_right (hcross l i j h) (hz h).le
    nlinarith
  have hprod := mul_le_mul_of_nonneg_right hsum (hz j).le
  have hh : K l j*z j/rowDen K z l ≤ (spread l i*K i j*z j)/rowDen K z i :=
    (div_le_div_iff₀ (rowDen_pos hK hz l) (rowDen_pos hK hz i)).2 (by nlinarith)
  convert hh using 1 <;> unfold rowProb <;> ring

lemma posterior_lower {r : I → ℝ} {A : I → J → ℝ} {spread : I → I → ℝ}
    (hr : ∀ i, 0 < r i) (hA : ∀ i j, 0 < A i j) (hs : ∀ l i, 0 < spread l i)
    (hspread : ∀ l i j, A l j ≤ spread l i*A i j) (i : I) (j : J) :
    overlapWeight r spread i ≤ posterior r A i j := by
  have hd : 0 < posteriorDen r A j := Finset.sum_pos
    (fun l _ => mul_pos (hr l) (hA l j)) Finset.univ_nonempty
  have hsden : 0 < ∑ l, r l*spread l i := Finset.sum_pos
    (fun l _ => mul_pos (hr l) (hs l i)) Finset.univ_nonempty
  have hbound : posteriorDen r A j ≤ A i j*(∑ l, r l*spread l i) := by
    unfold posteriorDen
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro l _
    have hh := mul_le_mul_of_nonneg_left (hspread l i j) (hr l).le
    nlinarith
  unfold overlapWeight posterior
  apply (div_le_div_iff₀ hsden hd).2
  have hh := mul_le_mul_of_nonneg_left hbound (hr i).le
  nlinarith

lemma posterior_sum {r : I → ℝ} {A : I → J → ℝ}
    (hr : ∀ i, 0 < r i) (hA : ∀ i j, 0 < A i j) (j : J) : ∑ i, posterior r A i j = 1 := by
  unfold posterior
  rw [←Finset.sum_div]
  exact div_self (ne_of_gt (Finset.sum_pos (fun i _ => mul_pos (hr i) (hA i j)) Finset.univ_nonempty))

lemma jacobian_row_sum {A pi : I → J → ℝ} (hA : ∀ i, ∑ h, A i h = 1)
    (hpi : ∀ j, ∑ i, pi i j = 1) (j : J) : ∑ h, jacobianRows A pi j h = 1 := by
  unfold jacobianRows
  rw [Finset.sum_comm]
  simp_rw [←Finset.mul_sum,hA,mul_one]
  exact hpi j

lemma common_part_mass {A : I → J → ℝ} {theta : I → ℝ} (hA : ∀ i, ∑ h, A i h = 1) :
    ∑ h, commonPart A theta h = ∑ i, theta i := by
  unfold commonPart
  rw [Finset.sum_comm]
  simp_rw [←Finset.mul_sum,hA,mul_one]

lemma jacobian_common_lower {A pi : I → J → ℝ} {theta : I → ℝ}
    (hA : ∀ i h, 0 ≤ A i h) (hpi : ∀ i j, theta i ≤ pi i j) (j h : J) :
    commonPart A theta h ≤ jacobianRows A pi j h :=
  Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_right (hpi i j) (hA i h))

/-- The exact algebraic overlap estimate for the factored Sinkhorn Jacobian. -/
theorem posterior_jacobian_difference_bound {K : I → J → ℝ} {z v : J → ℝ}
    {r : I → ℝ} {spread : I → I → ℝ} {lo hi : ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (hr : ∀ i, 0 < r i)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hv : ∀ j, lo ≤ v j ∧ v j ≤ hi) (j l : J) :
    (∑ h, jacobianRows (rowProb K z) (posterior r (rowProb K z)) j h*v h)-
      (∑ h, jacobianRows (rowProb K z) (posterior r (rowProb K z)) l h*v h) ≤
      (1-∑ i, overlapWeight r spread i)*(hi-lo) := by
  have hA := rowProb_pos hK hz
  have hpi := posterior_lower hr hA hs (rowProb_spread hK hz hcross)
  exact common_row_difference_bound
    (jacobian_common_lower (fun i h => (hA i h).le) hpi)
    (jacobian_row_sum (rowProb_sum hK hz) (posterior_sum hr hA))
    (common_part_mass (rowProb_sum hK hz)) hv j l

#print axioms posterior_jacobian_difference_bound
end
end BDRS.PosteriorOverlap
