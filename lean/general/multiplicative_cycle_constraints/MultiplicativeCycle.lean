import NoPeriodThree

namespace BDRS.MultiplicativeCycle
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.NoPeriodTwo BDRS.NoPeriodThree
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def dotDen (K : I → J → ℝ) (r : I → ℝ) (z w : J → ℝ) : ℝ := ∑ j, colDen K r z j*w j

lemma dotDen_pos {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) : 0 < dotDen K r z w :=
  Finset.sum_pos (fun j _ => mul_pos (colDen_pos hK hr hz j) (hw j)) Finset.univ_nonempty

lemma dotDen_row_formula (K : I → J → ℝ) (r : I → ℝ) (z w : J → ℝ) :
    dotDen K r z w = ∑ i, r i*(rowDen K w i/rowDen K z i) := by
  unfold dotDen colDen
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  unfold rowDen
  rw [Finset.sum_div,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma potential_log_ratio {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) :
    potential K r w-potential K r z = ∑ i, r i*Real.log (rowDen K w i/rowDen K z i) := by
  unfold potential
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [Real.log_div (ne_of_gt (rowDen_pos hK hw i)) (ne_of_gt (rowDen_pos hK hz i))]
  ring

/-- Sharpened tangent inequality using exact logarithmic homogeneity. -/
theorem logarithmic_tangent {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) :
    potential K r w-potential K r z ≤ (∑ i, r i)*Real.log (dotDen K r z w/(∑ i, r i)) := by
  let R := ∑ i, r i
  let a := dotDen K r z w/R
  let t : I → ℝ := fun i => rowDen K w i/rowDen K z i
  have hR : 0 < R := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have ha : 0 < a := div_pos (dotDen_pos hK hr hz hw) hR
  have ht : ∀ i, 0 < t i := fun i => div_pos (rowDen_pos hK hw i) (rowDen_pos hK hz i)
  have hsum : (∑ i, r i*(Real.log (t i)-Real.log a)) ≤ ∑ i, r i*((t i-a)/a) :=
    Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (log_tangent ha (ht i)) (hr i).le)
  have hleft : (∑ i, r i*(Real.log (t i)-Real.log a)) =
      potential K r w-potential K r z-R*Real.log a := by
    rw [potential_log_ratio hK hz hw]
    dsimp [t,R]
    simp only [mul_sub,Finset.sum_sub_distrib,Finset.sum_mul]
  have hright : (∑ i, r i*((t i-a)/a)) = 0 := by
    calc
      (∑ i, r i*((t i-a)/a)) = ((∑ i, r i*t i)-a*R)/a := by
        dsimp [R]
        rw [Finset.mul_sum,←Finset.sum_sub_distrib,Finset.sum_div]
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = (dotDen K r z w-a*R)/a := by rw [dotDen_row_formula]
      _ = 0 := by dsimp [a]; field_simp [ne_of_gt hR,ne_of_gt (dotDen_pos hK hr hz hw)] <;> ring
  rw [hleft,hright] at hsum
  change potential K r w-potential K r z ≤ R*Real.log a
  linarith

/-- Every finite permutation of positive inputs obeys the multiplicative cycle inequality. -/
theorem multiplicative_permutation_constraint {T : Type*} [Fintype T]
    {K : I → J → ℝ} {r : I → ℝ} (z : T → J → ℝ) (next : T ≃ T)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ k j, 0 < z k j) :
    1 ≤ ∏ k, dotDen K r (z k) (z (next k))/(∑ i, r i) := by
  let R := ∑ i, r i
  have hR : 0 < R := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have ht : ∀ k, 0 < dotDen K r (z k) (z (next k))/R :=
    fun k => div_pos (dotDen_pos hK hr (hz k) (hz (next k))) hR
  have hsum := Finset.sum_le_sum (s := Finset.univ)
    (fun k _ => logarithmic_tangent hK hr (hz k) (hz (next k)))
  have htele : (∑ k, (potential K r (z (next k))-potential K r (z k))) = 0 := by
    rw [Finset.sum_sub_distrib]
    have hreindex : (∑ k, potential K r (z (next k))) = ∑ k, potential K r (z k) :=
      Fintype.sum_equiv next _ _ (fun _ => rfl)
    rw [hreindex,sub_self]
  rw [htele,←Finset.mul_sum] at hsum
  have hlogsum : 0 ≤ ∑ k, Real.log (dotDen K r (z k) (z (next k))/R) :=
    nonneg_of_mul_nonneg_right hsum hR
  have hp : 0 < ∏ k, dotDen K r (z k) (z (next k))/R := Finset.prod_pos (fun k _ => ht k)
  apply (Real.log_nonneg_iff hp).1
  rw [Real.log_prod (fun k _ => ne_of_gt (ht k))]
  exact hlogsum

/-- The orbit-data ratio is exactly the normalized derivative pairing; the cycle multiplier cancels. -/
lemma orbit_data_ratio {K : I → J → ℝ} {r : I → ℝ} {c z w q : J → ℝ} {lam : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (hq : ∀ j, 0 < q j) (hlam : 0 < lam)
    (hS : ∀ j, sinkhorn K r c z j = lam*q j) :
    dotDen K r z w/(∑ i, r i) = (∑ j, c j*w j/q j)/(∑ j, c j*z j/q j) := by
  have hD := colDen_of_sinkhorn hK hr hz hq hlam hS
  have hdw : dotDen K r z w = (∑ j, c j*w j/q j)/lam := by
    unfold dotDen
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    rw [hD]
    field_simp [ne_of_gt (hq j),ne_of_gt hlam]
    <;> ring
  have heuler : dotDen K r z z = ∑ i, r i := by
    unfold dotDen
    have hh := marginal_mass_identity (r := r) (fun i => ne_of_gt (rowDen_pos hK hz i))
    convert hh using 1
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hdz : dotDen K r z z = (∑ j, c j*z j/q j)/lam := by
    unfold dotDen
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    rw [hD]
    field_simp [ne_of_gt (hq j),ne_of_gt hlam]
    <;> ring
  have hR : (∑ i, r i) ≠ 0 := ne_of_gt (Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty)
  have hcrosspos : 0 < ∑ j, c j*z j/q j := Finset.sum_pos
    (fun j _ => div_pos (mul_pos (hc j) (hz j)) (hq j)) Finset.univ_nonempty
  have heq : (∑ i, r i)*lam = ∑ j, c j*z j/q j := by
    rw [heuler] at hdz
    exact (eq_div_iff (ne_of_gt hlam)).1 hdz
  rw [hdw]
  field_simp [ne_of_gt hlam,hR,ne_of_gt hcrosspos]
  rw [←heq]
  ring

theorem orbit_data_permutation_constraint {T : Type*} [Fintype T]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (z q : T → J → ℝ) (lam : T → ℝ) (next : T ≃ T)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ k j, 0 < z k j) (hq : ∀ k j, 0 < q k j) (hlam : ∀ k, 0 < lam k)
    (hS : ∀ k j, sinkhorn K r c (z k) j = lam k*q k j) :
    1 ≤ ∏ k, (∑ j, c j*z (next k) j/q k j)/(∑ j, c j*z k j/q k j) := by
  have h := multiplicative_permutation_constraint z next hK hr hz
  convert h using 1
  apply Finset.prod_congr rfl
  intro k _
  exact (orbit_data_ratio hK hr hc (hz k) (hz (next k)) (hq k) (hlam k) (hS k)).symm

#print axioms orbit_data_permutation_constraint
#print axioms multiplicative_permutation_constraint
#print axioms orbit_data_ratio
end
end BDRS.MultiplicativeCycle
