import InputLogCosh
import RowRatio

namespace BDRS.RowTransposeComparison
open BDRS.Cycle
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma normalized_columnCoefficients {k c : J → ℝ} (x : ℝ) (j : J) :
    columnCoefficients (BDRS.TwoRow.matrix k (fun _ => 1)) c ![x,1] j =
      BDRS.TwoRow.profile k (fun _ => 1) c x j := by
  simp [columnCoefficients,transDen,BDRS.TwoRow.matrix,BDRS.TwoRow.profile,
    Fin.sum_univ_two,add_comm,mul_comm]

lemma normalized_rowMap_direction {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho)
    (hx : 0 < x) (hy : 0 < y) :
    rowMap (BDRS.TwoRow.matrix k (fun _ => 1)) ![rho,1] c ![x,1] ![y,1] 0/
      rowMap (BDRS.TwoRow.matrix k (fun _ => 1)) ![rho,1] c ![x,1] ![y,1] 1 =
        BDRS.TwoRow.scalarMap k c rho x y := by
  have hr : ∀ i : Fin 2, 0 < ![rho,1] i := by intro i; fin_cases i <;> simp [hrho]
  have hh := BDRS.TwoRow.rowRatio_profile_extrap hk (fun _ => zero_lt_one) hc hr hx hy
  simp only [Matrix.cons_val_zero,Matrix.cons_val_one,Matrix.cons_val_fin_one,div_one] at hh
  rw [←hh]
  unfold rowMap BDRS.TwoRow.rowRatio
  congr 3 <;> funext j <;> rw [normalized_columnCoefficients,normalized_columnCoefficients]

lemma normalized_transposed_direction {k c : J → ℝ} {rho z : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho) (hz : 0 < z) :
    sinkhorn (fun j i => BDRS.TwoRow.matrix k (fun _ => 1) i j) c ![rho,1] ![z,1] 0/
      sinkhorn (fun j i => BDRS.TwoRow.matrix k (fun _ => 1) i j) c ![rho,1] ![z,1] 1 =
        BDRS.TwoRow.scalarMap k c rho z z := by
  have hK := BDRS.TwoRow.matrix_pos hk (fun _ => zero_lt_one)
  have ha : ∀ i : Fin 2, 0 < ![z,1] i := by intro i; fin_cases i <;> simp [hz]
  have hid : (fun i : Fin 2 => (![z,1] i)^2/![z,1] i) = ![z,1] := by
    funext i
    field_simp [ne_of_gt (ha i)]
  have heq := fun i => rowMap_eq_transposed_of_proportional (r:=![rho,1]) hK hc ha ha
    zero_lt_one (fun i => (one_mul (![z,1] i)).symm) i
  simp only [hid] at heq
  have hh := normalized_rowMap_direction hk hc hrho hz hz
  rwa [heq 0,heq 1] at hh

/-- Exact scalar identity on both sides of the input comparison; no proxy direction. -/
theorem scalarMap_input_log_error_le {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho)
    (hx : 0 < x) (hy : 0 < y) :
    |Real.log (BDRS.TwoRow.scalarMap k c rho x y)-
      Real.log (BDRS.TwoRow.scalarMap k c rho (x^2/y) (x^2/y))| ≤
        Real.log ((x+y)^2/(4*x*y)) := by
  have hK := BDRS.TwoRow.matrix_pos hk (fun _ => zero_lt_one)
  have hr : ∀ i : Fin 2, 0 < ![rho,1] i := by intro i; fin_cases i <;> simp [hrho]
  have hh := two_row_log_direction_error_le hK hr hc hx hy
  rw [normalized_rowMap_direction hk hc hrho hx hy] at hh
  have hid : (fun i : Fin 2 => (![x,1] i)^2/![y,1] i) = ![x^2/y,1] := by
    funext i
    fin_cases i <;> simp
  rw [hid,normalized_transposed_direction hk hc hrho (div_pos (sq_pos_of_pos hx) hy)] at hh
  exact hh

theorem scalarMap_input_log_error_log_cosh {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho)
    (hx : 0 < x) (hy : 0 < y) :
    |Real.log (BDRS.TwoRow.scalarMap k c rho x y)-
      Real.log (BDRS.TwoRow.scalarMap k c rho (x^2/y) (x^2/y))| ≤
        2*Real.log (Real.cosh ((Real.log x-Real.log y)/2)) := by
  have hh := scalarMap_input_log_error_le hk hc hrho hx hy
  have hcap : BDRS.BoundedMoments.cap y x = (x+y)^2/(4*x*y) := by
    unfold BDRS.BoundedMoments.cap
    ring
  rwa [←hcap,log_cap_eq_two_log_cosh hy hx] at hh

theorem scalarMap_input_log_error_quadratic {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho)
    (hx : 0 < x) (hy : 0 < y) :
    |Real.log (BDRS.TwoRow.scalarMap k c rho x y)-
      Real.log (BDRS.TwoRow.scalarMap k c rho (x^2/y) (x^2/y))| ≤
        (Real.log x-Real.log y)^2/4 := by
  have hh := log_cap_le_quadratic hy hx
  have hcap : BDRS.BoundedMoments.cap y x = (x+y)^2/(4*x*y) := by
    unfold BDRS.BoundedMoments.cap
    ring
  rw [hcap] at hh
  exact (scalarMap_input_log_error_le hk hc hrho hx hy).trans hh

#print axioms normalized_rowMap_direction
#print axioms normalized_transposed_direction
#print axioms scalarMap_input_log_error_le
#print axioms scalarMap_input_log_error_log_cosh
#print axioms scalarMap_input_log_error_quadratic
end
end BDRS.RowTransposeComparison
