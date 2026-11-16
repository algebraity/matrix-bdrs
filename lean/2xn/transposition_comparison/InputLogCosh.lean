import InputHilbertGap
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series

namespace BDRS.RowTransposeComparison
open BDRS.Cycle
noncomputable section
set_option maxHeartbeats 0

lemma cosh_half_log_square {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    (Real.cosh ((Real.log x-Real.log y)/2))^2 = (x+y)^2/(4*x*y) := by
  let v := (Real.log x-Real.log y)/2
  have hE : (Real.exp v)^2 = x/y := by
    calc
      _ = Real.exp (2*v) := (Real.exp_nat_mul v 2).symm
      _ = Real.exp (Real.log x-Real.log y) := by congr 1; dsimp [v]; ring
      _ = x/y := by rw [Real.exp_sub,Real.exp_log hx,Real.exp_log hy]
  have hid : (Real.cosh v)^2 = ((Real.exp v)^2+1)^2/(4*(Real.exp v)^2) := by
    rw [Real.cosh_eq,Real.exp_neg]
    field_simp [ne_of_gt (Real.exp_pos v)]
    <;> ring
  change (Real.cosh v)^2 = _
  rw [hid,hE]
  field_simp [ne_of_gt hx,ne_of_gt hy]
  <;> ring

/-- The exact cap is a log-cosh function of the logarithmic input spread. -/
theorem log_cap_eq_two_log_cosh {m M : ℝ} (hm : 0 < m) (hM : 0 < M) :
    Real.log (BDRS.BoundedMoments.cap m M) =
      2*Real.log (Real.cosh ((Real.log M-Real.log m)/2)) := by
  have hid : BDRS.BoundedMoments.cap m M =
      (Real.cosh ((Real.log M-Real.log m)/2))^2 := by
    rw [cosh_half_log_square hM hm]
    unfold BDRS.BoundedMoments.cap
    ring
  rw [hid,Real.log_pow]
  norm_num

theorem log_cap_le_quadratic {m M : ℝ} (hm : 0 < m) (hM : 0 < M) :
    Real.log (BDRS.BoundedMoments.cap m M) ≤ (Real.log M-Real.log m)^2/4 := by
  rw [log_cap_eq_two_log_cosh hm hM]
  have hh := Real.log_le_log (Real.cosh_pos ((Real.log M-Real.log m)/2))
    (Real.cosh_le_exp_half_sq ((Real.log M-Real.log m)/2))
  rw [Real.log_exp] at hh
  nlinarith

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- A quantitative one-step error, with no assertion that the velocities decay. -/
theorem rowMap_hilbert_error_quadratic {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b : I → ℝ} {m M : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hm : 0 < m) (hbound : ∀ i, m ≤ a i/b i ∧ a i/b i ≤ M) :
    BDRS.Oscillation.osc (fun i => Real.log (rowMap K r c a b i)-
      Real.log (sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i)) ≤
        (Real.log M-Real.log m)^2/4 := by
  have hM : 0 < M := (div_pos (ha (Classical.arbitrary I)) (hb _)).trans_le (hbound _).2
  exact (rowMap_hilbert_error_le hK hr hc ha hb hm hbound).trans (log_cap_le_quadratic hm hM)

theorem two_row_log_direction_error_quadratic {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ}
    {c : J → ℝ} {x y : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : 0 < x) (hy : 0 < y) :
    |Real.log (rowMap K r c ![x,1] ![y,1] 0/rowMap K r c ![x,1] ![y,1] 1)-
      Real.log (sinkhorn (fun j i => K i j) c r (fun i => (![x,1] i)^2/![y,1] i) 0/
        sinkhorn (fun j i => K i j) c r (fun i => (![x,1] i)^2/![y,1] i) 1)| ≤
      (Real.log x-Real.log y)^2/4 := by
  have hcap : Real.log ((x+y)^2/(4*x*y)) ≤ (Real.log x-Real.log y)^2/4 := by
    have hh := log_cap_le_quadratic hy hx
    unfold BDRS.BoundedMoments.cap at hh
    convert hh using 1 <;> ring
  exact (two_row_log_direction_error_le hK hr hc hx hy).trans hcap

#print axioms log_cap_eq_two_log_cosh
#print axioms log_cap_le_quadratic
#print axioms rowMap_hilbert_error_quadratic
#print axioms two_row_log_direction_error_quadratic
end
end BDRS.RowTransposeComparison
