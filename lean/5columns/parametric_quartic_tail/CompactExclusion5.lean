import CompactSigns5
import CyclicSeparator

namespace BDRS.ParametricQuarticTail
open BDRS.Cycle
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

/-- The entire real tail, with arbitrary actual positive kernel, row count,
row marginal and phase gauges. No covariance or total-mass premise remains. -/
theorem no_parametric_four_profile {t : ℝ} (ht : 4096 ≤ t)
    {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c (BDRS.C4RowMixture.phase (z t) k) j=
      lam k*BDRS.C4RowMixture.phase (q t) k j) := by
  intro hS
  have ht0 : 0 < t := by linarith
  have ha : 0 < 128*t := mul_pos (by norm_num) ht0
  have hscaled := BDRS.C4RowMixture.scaled_phase_equations lam ha hM hr
    (z_pos ht0) (scaled_input ht0) hS
  apply BDRS.CyclicQuartic.no_actual_phase_of_coefficients
    (Y:=V t) (Z:=Z t) (q:=q t) (c:=c) (fun k => (128*t)*lam k)
    hM hr c_pos (Z_pos ht0) (q_pos ht0) c_invariant
    (fun k => mul_pos ha (hlam k))
    (fun k hk => (coefficients_positive ht k hk).le) (uniform_positive ht).le
    (target_separator_negative ht)
  exact hscaled

/-- Explicit original projective recurrence representatives, indexed by
inverse rotations. The input is the square of the previous direction
divided by the direction two phases earlier. -/
theorem no_parametric_recurrence_profile {t : ℝ} (ht : 4096 ≤ t)
    {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c
      (fun h => (BDRS.C4RowMixture.phase (q t) (k+1) h)^2/
        BDRS.C4RowMixture.phase (q t) (k+2) h) j=
      lam k*BDRS.C4RowMixture.phase (q t) k j) := by
  intro hS
  apply no_parametric_four_profile ht lam hM hr hlam
  intro k j
  have ht0 : 0 < t := by linarith
  have hf : BDRS.C4RowMixture.phase (z t) k=
      (fun h => (BDRS.C4RowMixture.phase (q t) (k+1) h)^2/
        BDRS.C4RowMixture.phase (q t) (k+2) h) := funext (phase_input_from_q ht0 k)
  rw [hf]
  exact hS k j

theorem no_profile_at_4096 {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c (BDRS.C4RowMixture.phase (z 4096) k) j=
      lam k*BDRS.C4RowMixture.phase (q 4096) k j) :=
  no_parametric_four_profile (by norm_num) lam hM hr hlam
theorem no_profile_at_8192 {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c (BDRS.C4RowMixture.phase (z 8192) k) j=
      lam k*BDRS.C4RowMixture.phase (q 8192) k j) :=
  no_parametric_four_profile (by norm_num) lam hM hr hlam

#print axioms no_parametric_four_profile
#print axioms no_parametric_recurrence_profile
#print axioms no_profile_at_4096
#print axioms no_profile_at_8192
end
end BDRS.ParametricQuarticTail
