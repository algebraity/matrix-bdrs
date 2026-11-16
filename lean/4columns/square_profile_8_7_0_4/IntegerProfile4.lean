import FourResponseBridge
import IntegerProfile5

namespace BDRS.IntegerSquareProfile4
open BDRS.Cycle BDRS.PureFourMixture
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
def uniformFour (_ : C) : ℝ := 1/4

lemma target_value : BDRS.PermutationMixture4.separator (take BDRS.IntegerSquareProfile5.Y)
    (BDRS.PermutationMixture4.target uniformFour (take BDRS.IntegerSquareProfile5.Z)
      (take BDRS.IntegerSquareProfile5.q))=(-132673:ℝ)/198657 := by
  norm_num [BDRS.PermutationMixture4.separator,BDRS.PermutationMixture4.target,
    BDRS.PermutationMixture4.alpha,take,inc,uniformFour,
    BDRS.IntegerSquareProfile5.Y,BDRS.IntegerSquareProfile5.Z,BDRS.IntegerSquareProfile5.q,
    Fin.sum_univ_succ]

lemma boundary_numerator_nonnegative (s : C → ℝ) (hs : ∀ j, 0 < s j) :
    0 ≤ BDRS.C4RowMixture.numerator BDRS.IntegerSquareProfile5.Y
      BDRS.IntegerSquareProfile5.Z (zeroLift s) := by
  rw [BDRS.IntegerSquareProfile5.numerator_decomposition]
  exact BDRS.CyclicQuarticSquares.cone_nonnegative
    BDRS.IntegerSquareProfile5.beta BDRS.IntegerSquareProfile5.left BDRS.IntegerSquareProfile5.right
    (fun _ => 1) (fun k => (BDRS.IntegerSquareProfile5.alpha_positive k).le)
    (fun g => (BDRS.IntegerSquareProfile5.weights_positive g).le)
    (fun _ => le_rfl) (fun _ => by norm_num) (zeroLift_nonnegative hs)

variable {I : Type*} [Fintype I] [Nonempty I]

/-- The literal four-coordinate profile uses a fresh positive m×4 kernel. -/
theorem no_integer_pure_four_profile {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformFour
      (BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.z) k) j=
      lam k*BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.q) k j) := by
  intro hS
  have hs := BDRS.PermutationMixture4.scaled_phase_equations per lam
    (by norm_num : (0:ℝ)<16) hM hr
    (fun j => BDRS.IntegerSquareProfile5.z_positive (inc j))
    (fun j => BDRS.IntegerSquareProfile5.scaled_input (inc j)) hS
  apply no_actual_phase_of_boundary_numerator
    (Y:=BDRS.IntegerSquareProfile5.Y) (Z:=BDRS.IntegerSquareProfile5.Z)
    (q:=take BDRS.IntegerSquareProfile5.q) (c:=uniformFour) (fun k => 16*lam k)
    hM hr (fun _ => by norm_num [uniformFour]) BDRS.IntegerSquareProfile5.Z_positive
    (fun j => BDRS.IntegerSquareProfile5.q_positive (inc j)) (fun _ _ => rfl)
    (fun k => mul_pos (by norm_num) (hlam k)) boundary_numerator_nonnegative
  · rw [target_value]
    norm_num
  · exact hs

theorem no_integer_pure_four_recurrence {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformFour
      (fun h => (BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.q) (k+1) h)^2/
        BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.q) (k+2) h) j=
      lam k*BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.q) k j) := by
  intro hS
  apply no_integer_pure_four_profile lam hM hr hlam
  intro k j
  have hf : BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.z) k=
      (fun h => (BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.q) (k+1) h)^2/
        BDRS.PermutationMixture4.phase per (take BDRS.IntegerSquareProfile5.q) (k+2) h) := by
    funext h
    rw [phase_take,phase_take,phase_take]
    exact BDRS.IntegerSquareProfile5.phase_input_from_q k (inc h)
  rw [hf]
  exact hS k j

#print axioms no_integer_pure_four_profile
#print axioms no_integer_pure_four_recurrence
end
end BDRS.IntegerSquareProfile4
