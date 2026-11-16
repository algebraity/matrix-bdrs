import IntegerProfile5

namespace BDRS.IntegerSquareProfile5
open BDRS.CyclicQuartic BDRS.CyclicQuarticSquares BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def threshold : ℝ := 12288/181825
def marginal (a : ℝ) : C → ℝ := ![a,a,a,a,1-4*a]
def uniformFive (_ : C) : ℝ := 1/5

lemma marginal_positive {a : ℝ} (ha : threshold ≤ a) (hau : a < 1/4) (j : C) :
    0 < marginal a j := by
  have ha0 : 0 < a := lt_of_lt_of_le (by norm_num [threshold]) ha
  fin_cases j <;> norm_num [marginal] <;> linarith

lemma marginal_invariant (a : ℝ) (k : T) (j : C) :
    marginal a (BDRS.C4RowMixture.idx k j)=marginal a j := by
  fin_cases k <;> fin_cases j <;> norm_num [marginal,BDRS.C4RowMixture.idx,BDRS.PartialRotation5.idx]

lemma weighted_numerator (a : ℝ) :
    (∑ j, Y j*marginal a j*Z j/q j)=(12288-181825*a)/128 := by
  norm_num [Y,marginal,Z,q,Fin.sum_univ_succ]
  ring

lemma marginal_target_nonpositive {a : ℝ} (ha : threshold ≤ a) (hau : a < 1/4) :
    BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target (marginal a) Z q) ≤ 0 := by
  have hAlpha := BDRS.C4RowMixture.alpha_pos (marginal_positive ha hau) Z_positive q_positive
  have heq : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target (marginal a) Z q)=
      (∑ j, Y j*marginal a j*Z j/q j)/BDRS.C4RowMixture.alpha (marginal a) Z q := by
    unfold BDRS.C4RowMixture.separator BDRS.C4RowMixture.target
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    field_simp [ne_of_gt hAlpha,ne_of_gt (q_positive j)]
    <;> ring
  rw [heq,weighted_numerator]
  have hnum : 12288-181825*a ≤ 0 := by
    norm_num [threshold] at ha
    linarith
  exact div_nonpos_of_nonpos_of_nonneg
    (div_nonpos_of_nonpos_of_nonneg hnum (by norm_num)) hAlpha.le

variable {I : Type*} [Fintype I] [Nonempty I]

/-- The closed threshold is included: the positive monomial part makes
every interior row response strictly positive even when target dot is zero. -/
theorem no_integer_marginal_profile {a : ℝ} (ha : threshold ≤ a) (hau : a < 1/4)
    {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r (marginal a) (BDRS.C4RowMixture.phase z k) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  intro hS
  have hh := BDRS.C4RowMixture.scaled_phase_equations lam
    (by norm_num : (0:ℝ)<16) hM hr z_positive scaled_input hS
  apply no_actual_phase_of_square_cone_weak_target beta left right (fun _ => 1)
    (fun k => (alpha_positive k).le) (fun g => (weights_positive g).le)
    (fun _ => le_rfl) (fun _ => by norm_num) ⟨0,alpha_positive 0⟩ numerator_decomposition
    (fun k => 16*lam k) hM hr (marginal_positive ha hau) Z_positive q_positive
    (marginal_invariant a) (fun k => mul_pos (by norm_num) (hlam k))
    (marginal_target_nonpositive ha hau)
  exact hh

lemma marginal_uniform : marginal (1/5)=uniformFive := by
  funext j
  fin_cases j <;> norm_num [marginal,uniformFive]

theorem no_integer_uniform_five_profile {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformFive (BDRS.C4RowMixture.phase z k) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  simpa only [marginal_uniform] using no_integer_marginal_profile
    (a:=1/5) (by norm_num [threshold]) (by norm_num) lam hM hr hlam

#print axioms no_integer_marginal_profile
#print axioms no_integer_uniform_five_profile
end
end BDRS.IntegerSquareProfile5
