import TwoColumn

namespace BDRS.BoundedMoments
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def cap (m M : ℝ) : ℝ := (m+M)^2/(4*m*M)

lemma cap_ge_one {m M : ℝ} (hm : 0 < m) (hM : 0 < M) : 1 ≤ cap m M := by
  unfold cap
  apply (le_div_iff₀ (by positivity : 0 < 4*m*M)).2
  nlinarith [sq_nonneg (m-M)]

/-- The sharp positive weighted reciprocal-moment estimate, including m=M. -/
theorem reciprocal_product_bounds {T : Type*} [Fintype T] [Nonempty T]
    {omega s : T → ℝ} {m M : ℝ}
    (hw : ∀ j, 0 < omega j) (hws : ∑ j, omega j = 1)
    (hm : 0 < m) (hbound : ∀ j, m ≤ s j ∧ s j ≤ M) :
    1 ≤ (∑ j, omega j*s j)*(∑ j, omega j/s j) ∧
      (∑ j, omega j*s j)*(∑ j, omega j/s j) ≤ cap m M := by
  have hs : ∀ j, 0 < s j := fun j => hm.trans_le (hbound j).1
  have hM : 0 < M := (hs (Classical.arbitrary T)).trans_le (hbound _).2
  let U : ℝ := ∑ j, omega j*s j
  let V : ℝ := ∑ j, omega j/s j
  have hU : 0 < U := Finset.sum_pos (fun j _ => mul_pos (hw j) (hs j)) Finset.univ_nonempty
  have hV : 0 < V := Finset.sum_pos (fun j _ => div_pos (hw j) (hs j)) Finset.univ_nonempty
  have hfirst : (∑ j, (omega j/s j)*s j) = 1 := by
    simp only [div_mul_cancel₀ _ (ne_of_gt (hs _))]
    exact hws
  have hsecond : (∑ j, (omega j/s j)*(s j)^2) = U := by
    apply Finset.sum_congr rfl
    intro j _
    field_simp [ne_of_gt (hs j)]
  have hvariance := BDRS.TwoColumn.variance_nonneg (a:=s) (fun j => div_pos (hw j) (hs j))
  rw [hfirst,hsecond] at hvariance
  have hlower : 1 ≤ U*V := by
    change 0 ≤ V*U-1^2 at hvariance
    nlinarith
  have hcell : ∀ j, s j+m*M/s j ≤ m+M := by
    intro j
    calc
      s j+m*M/s j = ((s j)^2+m*M)/s j := by field_simp [ne_of_gt (hs j)]
      _ ≤ m+M := (div_le_iff₀ (hs j)).2 (by
        have hh := mul_nonneg (sub_nonneg.2 (hbound j).1) (sub_nonneg.2 (hbound j).2)
        nlinarith)
  have hsum := Finset.sum_le_sum (s:=Finset.univ)
    (fun j _ => mul_le_mul_of_nonneg_left (hcell j) (hw j).le)
  have hleft : (∑ j, omega j*(s j+m*M/s j)) = U+m*M*V := by
    calc
      _ = ∑ j, (omega j*s j+(m*M)*(omega j/s j)) := by
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by rw [Finset.sum_add_distrib,←Finset.mul_sum]
  have hright : (∑ j, omega j*(m+M)) = m+M := by rw [←Finset.sum_mul,hws,one_mul]
  rw [hleft,hright] at hsum
  have hsq : (U+m*M*V)^2 ≤ (m+M)^2 := by
    have hp := mul_nonneg (sub_nonneg.2 hsum)
      (add_nonneg (add_nonneg hm.le hM.le) (add_nonneg hU.le (by positivity : 0 ≤ m*M*V)))
    nlinarith
  have hfour : 4*m*M*(U*V) ≤ (U+m*M*V)^2 := by nlinarith [sq_nonneg (U-m*M*V)]
  refine ⟨hlower,?_⟩
  unfold cap
  apply (le_div_iff₀ (by positivity : 0 < 4*m*M)).2
  nlinarith

/-- Equal endpoint masses attain the exact finite constant. -/
theorem two_endpoints_attain {m M : ℝ} (hm : 0 < m) (hM : 0 < M) :
    ((1:ℝ)/2*m+1/2*M)*(1/2/m+1/2/M) = cap m M := by
  unfold cap
  field_simp [ne_of_gt hm,ne_of_gt hM]
  ring

#print axioms reciprocal_product_bounds
#print axioms two_endpoints_attain
end
end BDRS.BoundedMoments
