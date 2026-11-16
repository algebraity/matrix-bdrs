import CompactSigns5
import CyclicSeparator

namespace BDRS.ParametricQuarticTail
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def marginal (a : ℝ) : C → ℝ := ![a,a,a,a,1-4*a]
def uniformFive (_ : C) : ℝ := 1/5

lemma marginal_pos {a : ℝ} (ha : 1/6 ≤ a) (hau : a < 1/4) (j : C) : 0 < marginal a j := by
  fin_cases j <;> norm_num [marginal] <;> linarith
lemma marginal_invariant (a : ℝ) (k : T) (j : C) :
    marginal a (BDRS.C4RowMixture.idx k j)=marginal a j := by
  fin_cases k <;> fin_cases j <;> norm_num [marginal,BDRS.C4RowMixture.idx,BDRS.PartialRotation5.idx]
lemma marginal_mass (a : ℝ) : (∑ j, marginal a j)=1 := by
  norm_num [marginal,Fin.sum_univ_succ]
  ring

lemma weighted_numerator_identity {t : ℝ} (ht : 0 < t) (a : ℝ) :
    t*(∑ j, V t j*marginal a j*Z t j/q t j)=
      a*targetNumerator t+128*(1-6*a)*t^2*320 := by
  norm_num [V,marginal,Z,q,targetNumerator,Fin.sum_univ_succ]
  field_simp [ne_of_gt ht]
  <;> ring

lemma weighted_numerator_negative {t a : ℝ} (ht : 4096 ≤ t) (ha : 1/6 ≤ a) :
    (∑ j, V t j*marginal a j*Z t j/q t j) < 0 := by
  have ht0 : 0 < t := by linarith
  have ha0 : 0 < a := by linarith
  have hfirst : a*targetNumerator t < 0 := mul_neg_of_pos_of_neg ha0 (targetNumerator_negative ht)
  have hsecond : 128*(1-6*a)*t^2*320 ≤ 0 := by
    have hh : 1-6*a ≤ 0 := by linarith
    have hp : (0:ℝ) ≤ 128*t^2*320 := by positivity
    have heq : 128*(1-6*a)*t^2*320=(1-6*a)*(128*t^2*320) := by ring
    rw [heq]
    exact mul_nonpos_of_nonpos_of_nonneg hh hp
  have hnegative : a*targetNumerator t+128*(1-6*a)*t^2*320 < 0 := by linarith
  by_contra hn
  have hnn : 0 ≤ ∑ j, V t j*marginal a j*Z t j/q t j := le_of_not_gt hn
  have hh := mul_nonneg ht0.le hnn
  rw [weighted_numerator_identity ht0 a] at hh
  linarith

theorem marginal_target_negative {t a : ℝ} (ht : 4096 ≤ t) (ha : 1/6 ≤ a) (hau : a < 1/4) :
    BDRS.C4RowMixture.separator (V t) (BDRS.C4RowMixture.target (marginal a) (Z t) (q t)) < 0 := by
  have ht0 : 0 < t := by linarith
  have hAlpha := BDRS.C4RowMixture.alpha_pos (marginal_pos ha hau) (Z_pos ht0) (q_pos ht0)
  have heq : BDRS.C4RowMixture.separator (V t) (BDRS.C4RowMixture.target (marginal a) (Z t) (q t))=
      (∑ j, V t j*marginal a j*Z t j/q t j)/BDRS.C4RowMixture.alpha (marginal a) (Z t) (q t) := by
    unfold BDRS.C4RowMixture.separator BDRS.C4RowMixture.target
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    field_simp [ne_of_gt hAlpha,ne_of_gt (q_pos ht0 j)]
    <;> ring
  rw [heq]
  exact div_neg_of_neg_of_pos (weighted_numerator_negative ht ha) hAlpha

variable {I : Type*} [Fintype I] [Nonempty I]

/-- The full invariant marginal strip, including uniform five columns. -/
theorem no_marginal_strip_profile {t a : ℝ} (ht : 4096 ≤ t) (ha : 1/6 ≤ a) (hau : a < 1/4)
    {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r (marginal a) (BDRS.C4RowMixture.phase (z t) k) j=
      lam k*BDRS.C4RowMixture.phase (q t) k j) := by
  intro hS
  have ht0 : 0 < t := by linarith
  have hb : 0 < 128*t := mul_pos (by norm_num) ht0
  have hscaled := BDRS.C4RowMixture.scaled_phase_equations lam hb hM hr
    (z_pos ht0) (scaled_input ht0) hS
  apply BDRS.CyclicQuartic.no_actual_phase_of_coefficients
    (Y:=V t) (Z:=Z t) (q:=q t) (c:=marginal a) (fun k => (128*t)*lam k)
    hM hr (marginal_pos ha hau) (Z_pos ht0) (q_pos ht0) (marginal_invariant a)
    (fun k => mul_pos hb (hlam k)) (fun k hk => (coefficients_positive ht k hk).le)
    (uniform_positive ht).le (marginal_target_negative ht ha hau)
  exact hscaled

lemma marginal_uniform : marginal (1/5)=uniformFive := by
  funext j
  fin_cases j <;> norm_num [marginal,uniformFive]

theorem no_uniform_five_profile {t : ℝ} (ht : 4096 ≤ t)
    {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r uniformFive (BDRS.C4RowMixture.phase (z t) k) j=
      lam k*BDRS.C4RowMixture.phase (q t) k j) := by
  simpa only [marginal_uniform] using no_marginal_strip_profile ht
    (a:=1/5) (by norm_num) (by norm_num) lam hM hr hlam

#print axioms no_marginal_strip_profile
#print axioms no_uniform_five_profile
end
end BDRS.ParametricQuarticTail
