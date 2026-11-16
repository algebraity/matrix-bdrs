import IntegerMarginals5
import FixedPairMerge

namespace BDRS.IntegerSquareProfile6
open BDRS.Cycle BDRS.FixedPairMerge
noncomputable section
set_option maxHeartbeats 0
abbrev T := Fin 4
def uniformSix (_ : Fin 6) : ℝ := 1/6

lemma merged_uniform : mergeMarginal uniformSix=BDRS.IntegerSquareProfile5.c := by
  funext j
  fin_cases j <;> norm_num [mergeMarginal,uniformSix,BDRS.IntegerSquareProfile5.c]

variable {I : Type*} [Fintype I] [Nonempty I]

theorem no_integer_fixed_pair_profile {a : ℝ} (ha : BDRS.IntegerSquareProfile5.threshold ≤ a) (hau : a < 1/4)
    {M : I → Fin 6 → ℝ} {r : I → ℝ} {c6 : Fin 6 → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc6 : ∀ j, 0 < c6 j)
    (hmerge : mergeMarginal c6=BDRS.IntegerSquareProfile5.marginal a) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c6
      (lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.z k)) j=
      lam k*lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.q k) j) := by
  intro hS
  apply BDRS.IntegerSquareProfile5.no_integer_marginal_profile ha hau lam (mergeKernel_pos hM) hr hlam
  intro k j
  have hh := sinkhorn_merge hM hr hc6
    (fun h => BDRS.IntegerSquareProfile5.z_positive (BDRS.C4RowMixture.back k h))
    (fun h => BDRS.IntegerSquareProfile5.q_positive (BDRS.C4RowMixture.back k h)) (hlam k) (hS k) j
  rw [hmerge] at hh
  exact hh

theorem no_integer_uniform_six_profile {M : I → Fin 6 → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformSix
      (lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.z k)) j=
      lam k*lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.q k) j) := by
  intro hS
  apply BDRS.IntegerSquareProfile5.no_integer_profile lam (mergeKernel_pos hM) hr hlam
  intro k j
  have hh := sinkhorn_merge hM hr (fun _ => by norm_num [uniformSix])
    (fun h => BDRS.IntegerSquareProfile5.z_positive (BDRS.C4RowMixture.back k h))
    (fun h => BDRS.IntegerSquareProfile5.q_positive (BDRS.C4RowMixture.back k h)) (hlam k) (hS k) j
  rw [merged_uniform] at hh
  exact hh

theorem no_integer_uniform_six_recurrence {M : I → Fin 6 → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformSix
      (fun h => (lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.q (k+1)) h)^2/
        lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.q (k+2)) h) j=
      lam k*lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.q k) j) := by
  intro hS
  apply no_integer_uniform_six_profile lam hM hr hlam
  intro k j
  have h5 := funext (BDRS.IntegerSquareProfile5.phase_input_from_q k)
  have hf : lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.z k)=
      (fun h => (lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.q (k+1)) h)^2/
        lift (BDRS.C4RowMixture.phase BDRS.IntegerSquareProfile5.q (k+2)) h) := by
    funext h
    rw [h5,lift_square_div]
  rw [hf]
  exact hS k j

#print axioms no_integer_fixed_pair_profile
#print axioms no_integer_uniform_six_profile
#print axioms no_integer_uniform_six_recurrence
end
end BDRS.IntegerSquareProfile6
