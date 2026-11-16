import PosteriorOverlap

namespace BDRS.PosteriorOverlap
open BDRS.OverlapPrimitives
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J]

lemma factored_dot (A pi : I → J → ℝ) (v : J → ℝ) (j : J) :
    (∑ h, jacobianRows A pi j h*v h) = ∑ i, pi i j*(∑ h, A i h*v h) := by
  unfold jacobianRows
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro h _
  ring

/-- Successive stochastic mixtures with two common parts multiply their oscillation constants. -/
theorem double_overlap_difference_bound {A pi : I → J → ℝ} {theta : I → ℝ} {t v : J → ℝ}
    {lo hi : ℝ} (hAcommon : ∀ i h, t h ≤ A i h) (hArow : ∀ i, ∑ h, A i h = 1)
    (hpicommon : ∀ i j, theta i ≤ pi i j) (hpirow : ∀ j, ∑ i, pi i j = 1)
    (hv : ∀ h, lo ≤ v h ∧ v h ≤ hi) (j l : J) :
    (∑ h, jacobianRows A pi j h*v h)-(∑ h, jacobianRows A pi l h*v h) ≤
      (1-∑ i, theta i)*(1-∑ h, t h)*(hi-lo) := by
  have hW : ∀ i, (∑ h, t h*v h)+(1-∑ h, t h)*lo ≤ (∑ h, A i h*v h) ∧
      (∑ h, A i h*v h) ≤ (∑ h, t h*v h)+(1-∑ h, t h)*hi :=
    fun i => common_row_bounds hAcommon hArow rfl hv i
  have hbound := common_row_difference_bound (A := fun j i => pi i j)
    (fun j i => hpicommon i j) hpirow rfl hW j l
  rw [factored_dot,factored_dot]
  convert hbound using 1 <;> ring

#print axioms double_overlap_difference_bound
end
end BDRS.PosteriorOverlap
