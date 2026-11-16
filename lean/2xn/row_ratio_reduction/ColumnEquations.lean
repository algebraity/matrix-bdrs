import RowRatio

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

def response (rho prev cur next k : ℝ) : ℝ := (1+k*prev)*(k*next-rho)/(1+k*cur)^2

lemma weighted_response_identity (k c : J → ℝ) (rho x y z : ℝ) :
    (∑ j, c j*response rho y x z (k j)) = z*denominator k c x y-rho*numerator k c x y := by
  unfold response numerator denominator
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- The two-row recurrence is exactly a finite system linear in the positive column masses. -/
theorem scalarMap_eq_iff_column_equation {k c : J → ℝ} {rho x y z : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hx : 0 < x) (hy : 0 < y) :
    scalarMap k c rho x y = z ↔ ∑ j, c j*response rho y x z (k j) = 0 := by
  rw [weighted_response_identity]
  unfold scalarMap
  rw [div_eq_iff (ne_of_gt (denominator_pos hk hc hx hy))]
  constructor <;> intro h <;> linarith

section Clearing
variable [DecidableEq J]
def clearedEquation (k c : J → ℝ) (rho x y z : ℝ) : ℝ :=
  ∑ j, c j*(1+k j*y)*(k j*z-rho)*∏ l ∈ Finset.univ.erase j, (1+k l*x)^2

lemma clearedEquation_identity {k c : J → ℝ} {rho x y z : ℝ}
    (hk : ∀ j, 0 < k j) (hx : 0 < x) :
    clearedEquation k c rho x y z = (∏ j, (1+k j*x)^2)*(∑ j, c j*response rho y x z (k j)) := by
  unfold clearedEquation
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [←Finset.mul_prod_erase Finset.univ (fun l => (1+k l*x)^2) (Finset.mem_univ j)]
  unfold response
  have hd : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
  generalize (∏ l ∈ Finset.univ.erase j, (1+k l*x)^2) = P
  field_simp [hd]
  <;> ring

theorem scalarMap_eq_iff_cleared_equation {k c : J → ℝ} {rho x y z : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hx : 0 < x) (hy : 0 < y) :
    scalarMap k c rho x y = z ↔ clearedEquation k c rho x y z = 0 := by
  rw [scalarMap_eq_iff_column_equation hk hc hx hy,clearedEquation_identity hk hx]
  have hp : (∏ j, (1+k j*x)^2) ≠ 0 := ne_of_gt (Finset.prod_pos (fun j _ =>
    sq_pos_of_pos (by nlinarith [mul_pos (hk j) hx])))
  exact (mul_eq_zero.trans (or_iff_right hp)).symm
end Clearing

section Separator
variable {T : Type*} [Fintype T] [DecidableEq T]

def orbitDenominator (x : T → ℝ) (k : ℝ) : ℝ := ∏ t, (1+k*x t)^2
def orbitSeparator (x : T → ℝ) (prev next : T → T) (rho y0 : ℝ) (y : T → ℝ) (k : ℝ) : ℝ :=
  y0*orbitDenominator x k+
    ∑ t, y t*(1+k*x (prev t))*(k*x (next t)-rho)*∏ h ∈ Finset.univ.erase t, (1+k*x h)^2

lemma orbitDenominator_pos {x : T → ℝ} {k : ℝ} (hx : ∀ t, 0 < x t) (hk : 0 < k) :
    0 < orbitDenominator x k := by
  exact Finset.prod_pos (fun t _ => sq_pos_of_pos (by nlinarith [mul_pos hk (hx t)]))

lemma orbitSeparator_identity {x : T → ℝ} {prev next : T → T} {rho y0 : ℝ} {y : T → ℝ} {k : ℝ}
    (hx : ∀ t, 0 < x t) (hk : 0 < k) :
    orbitSeparator x prev next rho y0 y k =
      orbitDenominator x k*(y0+∑ t, y t*response rho (x (prev t)) (x t) (x (next t)) k) := by
  unfold orbitSeparator
  rw [mul_add,Finset.mul_sum,mul_comm y0]
  congr 1
  apply Finset.sum_congr rfl
  intro t _
  unfold orbitDenominator
  rw [←Finset.mul_prod_erase Finset.univ (fun h => (1+k*x h)^2) (Finset.mem_univ t)]
  unfold response
  have hd : 1+k*x t ≠ 0 := ne_of_gt (by nlinarith [mul_pos hk (hx t)])
  field_simp [hd]
  <;> ring

/-- An exact positive-axis separator rules out every finite positive mixture of column ratios. -/
theorem no_positive_column_mixture_of_separator {x : T → ℝ} {prev next : T → T}
    {rho y0 : ℝ} {y : T → ℝ}
    (hx : ∀ t, 0 < x t) (hy0 : y0 ≤ 0)
    (hsep : ∀ k : ℝ, 0 < k → 0 < orbitSeparator x prev next rho y0 y k) :
    ¬ ∃ k c : J → ℝ, (∀ j, 0 < k j) ∧ (∀ j, 0 < c j) ∧
      (∀ t, scalarMap k c rho (x t) (x (prev t)) = x (next t)) := by
  rintro ⟨k,c,hk,hc,hrec⟩
  have heq : ∀ t, ∑ j, c j*response rho (x (prev t)) (x t) (x (next t)) (k j) = 0 :=
    fun t => (scalarMap_eq_iff_column_equation hk hc (hx t) (hx (prev t))).1 (hrec t)
  have hrow : ∀ j, 0 < y0+∑ t, y t*response rho (x (prev t)) (x t) (x (next t)) (k j) := by
    intro j
    have h := hsep (k j) (hk j)
    rw [orbitSeparator_identity hx (hk j)] at h
    exact (mul_pos_iff_of_pos_left (orbitDenominator_pos hx (hk j))).1 h
  have hpos : 0 < ∑ j, c j*(y0+∑ t, y t*response rho (x (prev t)) (x t) (x (next t)) (k j)) :=
    Finset.sum_pos (fun j _ => mul_pos (hc j) (hrow j)) Finset.univ_nonempty
  have htotal : (∑ j, c j*(y0+∑ t, y t*response rho (x (prev t)) (x t) (x (next t)) (k j))) =
      y0*(∑ j, c j) := by
    simp_rw [mul_add,Finset.sum_add_distrib,Finset.mul_sum]
    rw [Finset.sum_comm]
    have ht : (∑ t, ∑ j, c j*(y t*response rho (x (prev t)) (x t) (x (next t)) (k j))) = 0 := by
      apply Finset.sum_eq_zero
      intro t _
      calc
        (∑ j, c j*(y t*response rho (x (prev t)) (x t) (x (next t)) (k j))) =
            y t*(∑ j, c j*response rho (x (prev t)) (x t) (x (next t)) (k j)) := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro j _
          ring
        _ = 0 := by rw [heq]; ring
    rw [ht]
    rw [add_zero]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [htotal] at hpos
  have hnonpos : y0*(∑ j, c j) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hy0
    (Finset.sum_nonneg (fun j _ => (hc j).le))
  linarith

lemma nonnegative_coefficients_positive {N : ℕ} {a : Fin N → ℝ} {k : ℝ}
    (ha : ∀ d, 0 ≤ a d) (hapos : ∃ d, 0 < a d) (hk : 0 < k) :
    0 < ∑ d, a d*k^(d.val) := by
  apply Finset.sum_pos'
  · intro d _
    exact mul_nonneg (ha d) (pow_pos hk _).le
  · obtain ⟨d,hd⟩ := hapos
    exact ⟨d,Finset.mem_univ _,mul_pos hd (pow_pos hk _)⟩

/-- Kernel-checkable coefficient identities turn the fixed-data filter into an exact universal exclusion. -/
theorem no_positive_column_mixture_of_coefficients {x : T → ℝ} {prev next : T → T}
    {rho y0 : ℝ} {y : T → ℝ} {N : ℕ} {a : Fin N → ℝ}
    (hx : ∀ t, 0 < x t) (hy0 : y0 ≤ 0) (ha : ∀ d, 0 ≤ a d) (hapos : ∃ d, 0 < a d)
    (hid : ∀ k : ℝ, orbitSeparator x prev next rho y0 y k = ∑ d, a d*k^(d.val)) :
    ¬ ∃ k c : J → ℝ, (∀ j, 0 < k j) ∧ (∀ j, 0 < c j) ∧
      (∀ t, scalarMap k c rho (x t) (x (prev t)) = x (next t)) := by
  apply no_positive_column_mixture_of_separator hx hy0
  intro k hk
  rw [hid]
  exact nonnegative_coefficients_positive ha hapos hk

end Separator
#print axioms scalarMap_eq_iff_column_equation
#print axioms scalarMap_eq_iff_cleared_equation
#print axioms no_positive_column_mixture_of_coefficients
end
end BDRS.TwoRow
