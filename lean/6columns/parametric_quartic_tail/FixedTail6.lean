import MarginalStrip5
import CompactExclusion5
import FixedPairMerge

namespace BDRS.ParametricQuarticTail6
open BDRS.Cycle BDRS.FixedPairMerge
noncomputable section
set_option maxHeartbeats 0
abbrev T := Fin 4
def uniformSix (_ : Fin 6) : ℝ := 1/6

lemma merged_uniform : mergeMarginal uniformSix=BDRS.ParametricQuarticTail.c := by
  funext j
  fin_cases j <;> norm_num [mergeMarginal,uniformSix,BDRS.ParametricQuarticTail.c,BDRS.PartialRotation5.c]

variable {I : Type*} [Fintype I] [Nonempty I]

/-- The two fixed columns may be arbitrary positive old kernel columns. -/
theorem no_tail_fixed_pair_profile {t a : ℝ} (ht : 4096 ≤ t) (ha : 1/6 ≤ a) (hau : a < 1/4)
    {M : I → Fin 6 → ℝ} {r : I → ℝ} {c6 : Fin 6 → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc6 : ∀ j, 0 < c6 j)
    (hmerge : mergeMarginal c6=BDRS.ParametricQuarticTail.marginal a) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c6
      (lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.z t) k)) j=
      lam k*lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.q t) k) j) := by
  intro hS
  apply BDRS.ParametricQuarticTail.no_marginal_strip_profile ht ha hau lam (mergeKernel_pos hM) hr hlam
  intro k j
  have ht0 : 0 < t := by linarith
  have hh := sinkhorn_merge hM hr hc6
    (fun h => BDRS.ParametricQuarticTail.z_pos ht0 (BDRS.C4RowMixture.back k h))
    (fun h => BDRS.ParametricQuarticTail.q_pos ht0 (BDRS.C4RowMixture.back k h)) (hlam k) (hS k) j
  rw [hmerge] at hh
  exact hh

theorem no_uniform_six_tail_profile {t : ℝ} (ht : 4096 ≤ t)
    {M : I → Fin 6 → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformSix
      (lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.z t) k)) j=
      lam k*lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.q t) k) j) := by
  intro hS
  apply BDRS.ParametricQuarticTail.no_parametric_four_profile ht lam (mergeKernel_pos hM) hr hlam
  intro k j
  have ht0 : 0 < t := by linarith
  have hh := sinkhorn_merge hM hr (fun _ => by norm_num [uniformSix])
    (fun h => BDRS.ParametricQuarticTail.z_pos ht0 (BDRS.C4RowMixture.back k h))
    (fun h => BDRS.ParametricQuarticTail.q_pos ht0 (BDRS.C4RowMixture.back k h)) (hlam k) (hS k) j
  rw [merged_uniform] at hh
  exact hh

theorem no_uniform_six_tail_recurrence {t : ℝ} (ht : 4096 ≤ t)
    {M : I → Fin 6 → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformSix
      (fun h => (lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.q t) (k+1)) h)^2/
        lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.q t) (k+2)) h) j=
      lam k*lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.q t) k) j) := by
  intro hS
  apply no_uniform_six_tail_profile ht lam hM hr hlam
  intro k j
  have ht0 : 0 < t := by linarith
  have h5 := funext (BDRS.ParametricQuarticTail.phase_input_from_q ht0 k)
  have hf : lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.z t) k)=
      (fun h => (lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.q t) (k+1)) h)^2/
        lift (BDRS.C4RowMixture.phase (BDRS.ParametricQuarticTail.q t) (k+2)) h) := by
    funext h
    rw [h5,lift_square_div]
  rw [hf]
  exact hS k j

#print axioms no_tail_fixed_pair_profile
#print axioms no_uniform_six_tail_profile
#print axioms no_uniform_six_tail_recurrence
end
end BDRS.ParametricQuarticTail6
