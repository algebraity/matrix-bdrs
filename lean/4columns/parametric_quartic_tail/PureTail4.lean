import FourResponseBridge
import CompactSigns5

namespace BDRS.ParametricQuarticTail4
open BDRS.Cycle BDRS.PureFourMixture
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def uniformFour (_ : C) : ℝ := 1/4

lemma weighted_target_identity {t : ℝ} (ht : 0 < t) :
    4*t*(∑ j : C, take (BDRS.ParametricQuarticTail.V t) j*uniformFour j*
      take (BDRS.ParametricQuarticTail.Z t) j/take (BDRS.ParametricQuarticTail.q t) j)=
      BDRS.ParametricQuarticTail.targetNumerator t-81920*t^2 := by
  norm_num [take,inc,uniformFour,BDRS.ParametricQuarticTail.V,BDRS.ParametricQuarticTail.Z,
    BDRS.ParametricQuarticTail.q,BDRS.ParametricQuarticTail.targetNumerator,Fin.sum_univ_succ]
  field_simp [ne_of_gt ht]
  <;> ring

lemma target_negative {t : ℝ} (ht : 4096 ≤ t) :
    BDRS.PermutationMixture4.separator (take (BDRS.ParametricQuarticTail.V t))
      (BDRS.PermutationMixture4.target uniformFour (take (BDRS.ParametricQuarticTail.Z t))
        (take (BDRS.ParametricQuarticTail.q t))) < 0 := by
  have ht0 : 0 < t := by linarith
  have hc : ∀ j : C, 0 < uniformFour j := fun _ => by norm_num [uniformFour]
  have hZ : ∀ j : C, 0 < take (BDRS.ParametricQuarticTail.Z t) j :=
    fun j => BDRS.ParametricQuarticTail.Z_pos ht0 (inc j)
  have hq : ∀ j : C, 0 < take (BDRS.ParametricQuarticTail.q t) j :=
    fun j => BDRS.ParametricQuarticTail.q_pos ht0 (inc j)
  have hAlpha := BDRS.PermutationMixture4.alpha_pos hc hZ hq
  have heq : BDRS.PermutationMixture4.separator (take (BDRS.ParametricQuarticTail.V t))
      (BDRS.PermutationMixture4.target uniformFour (take (BDRS.ParametricQuarticTail.Z t))
        (take (BDRS.ParametricQuarticTail.q t)))=
      (∑ j : C, take (BDRS.ParametricQuarticTail.V t) j*uniformFour j*
        take (BDRS.ParametricQuarticTail.Z t) j/take (BDRS.ParametricQuarticTail.q t) j)/
      BDRS.PermutationMixture4.alpha uniformFour (take (BDRS.ParametricQuarticTail.Z t))
        (take (BDRS.ParametricQuarticTail.q t)) := by
    unfold BDRS.PermutationMixture4.separator BDRS.PermutationMixture4.target
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    field_simp [ne_of_gt hAlpha,ne_of_gt (hq j)]
    <;> ring
  rw [heq]
  apply div_neg_of_neg_of_pos ?_ hAlpha
  by_contra hh
  have hnn := le_of_not_gt hh
  have hm := mul_nonneg (by positivity : (0:ℝ) ≤ 4*t) hnn
  rw [weighted_target_identity ht0] at hm
  nlinarith [BDRS.ParametricQuarticTail.targetNumerator_negative ht,sq_nonneg t]

lemma boundary_numerator_nonnegative {t : ℝ} (ht : 4096 ≤ t)
    (s : C → ℝ) (hs : ∀ j, 0 < s j) :
    0 ≤ BDRS.C4RowMixture.numerator (BDRS.ParametricQuarticTail.V t)
      (BDRS.ParametricQuarticTail.Z t) (zeroLift s) := by
  rw [BDRS.CyclicQuartic.numerator_orbit_identity]
  exact BDRS.CyclicQuartic.quartic_center_nonnegative _
    (fun k hk => (BDRS.ParametricQuarticTail.coefficients_positive ht k hk).le)
    (BDRS.ParametricQuarticTail.uniform_positive ht).le (zeroLift_nonnegative hs)

variable {I : Type*} [Fintype I] [Nonempty I]

/-- Fresh positive four-column theorem; no fifth actual kernel or marginal. -/
theorem no_pure_four_tail_profile {t : ℝ} (ht : 4096 ≤ t)
    {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformFour
      (BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.z t)) k) j=
      lam k*BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.q t)) k j) := by
  intro hS
  have ht0 : 0 < t := by linarith
  have hb : 0 < 128*t := mul_pos (by norm_num) ht0
  have hs := BDRS.PermutationMixture4.scaled_phase_equations per lam hb hM hr
    (fun j => BDRS.ParametricQuarticTail.z_pos ht0 (inc j))
    (fun j => BDRS.ParametricQuarticTail.scaled_input ht0 (inc j)) hS
  apply no_actual_phase_of_boundary_numerator
    (Y:=BDRS.ParametricQuarticTail.V t) (Z:=BDRS.ParametricQuarticTail.Z t)
    (q:=take (BDRS.ParametricQuarticTail.q t)) (c:=uniformFour) (fun k => (128*t)*lam k)
    hM hr (fun _ => by norm_num [uniformFour]) (BDRS.ParametricQuarticTail.Z_pos ht0)
    (fun j => BDRS.ParametricQuarticTail.q_pos ht0 (inc j)) (fun _ _ => rfl)
    (fun k => mul_pos hb (hlam k)) (boundary_numerator_nonnegative ht) (target_negative ht)
  exact hs

theorem no_pure_four_tail_recurrence {t : ℝ} (ht : 4096 ≤ t)
    {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformFour
      (fun h => (BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.q t)) (k+1) h)^2/
        BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.q t)) (k+2) h) j=
      lam k*BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.q t)) k j) := by
  intro hS
  apply no_pure_four_tail_profile ht lam hM hr hlam
  intro k j
  have ht0 : 0 < t := by linarith
  have hf : BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.z t)) k=
      (fun h => (BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.q t)) (k+1) h)^2/
        BDRS.PermutationMixture4.phase per (take (BDRS.ParametricQuarticTail.q t)) (k+2) h) := by
    funext h
    rw [phase_take,phase_take,phase_take]
    exact BDRS.ParametricQuarticTail.phase_input_from_q ht0 k (inc h)
  rw [hf]
  exact hS k j

#print axioms no_pure_four_tail_profile
#print axioms no_pure_four_tail_recurrence
end
end BDRS.ParametricQuarticTail4
