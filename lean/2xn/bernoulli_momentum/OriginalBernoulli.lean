import BernoulliResponse
import TwoRowConvergenceTransfer

namespace BDRS.TwoRow.Bernoulli
open BDRS.TwoRow BDRS.Cycle BDRS.ProjectiveReduction
open Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def normalizedMasses (c : J → ℝ) (j : J) : ℝ := c j/(∑ h, c h)

lemma normalizedMasses_pos {c : J → ℝ} (hc : ∀ j, 0 < c j) :
    ∀ j, 0 < normalizedMasses c j := fun j =>
  div_pos (hc j) (Finset.sum_pos (fun h _ => hc h) Finset.univ_nonempty)

lemma normalizedMasses_sum {c : J → ℝ} (hc : ∀ j, 0 < c j) :
    ∑ j, normalizedMasses c j = 1 := by
  unfold normalizedMasses
  rw [←Finset.sum_div]
  exact div_self (ne_of_gt (Finset.sum_pos (fun h _ => hc h) Finset.univ_nonempty))

lemma normalized_scalarMap {k c : J → ℝ} {rho x y : ℝ} (hc : ∀ j, 0 < c j) :
    scalarMap k (normalizedMasses c) rho x y = scalarMap k c rho x y := by
  have hR : (∑ j, c j) ≠ 0 :=
    ne_of_gt (Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty)
  have heq : normalizedMasses c = fun j => (1/(∑ h, c h))*c j := by
    funext j
    dsimp [normalizedMasses]
    ring
  rw [heq]
  exact scalarMap_mass_scaling k c rho x y (one_div_ne_zero hR)

/-- Every positive original start has the accepted Bernoulli identities along its ACTUAL
scalar recurrence. This theorem has no scalar convergence or energy hypothesis/conclusion. -/
theorem original_start_bernoulli_identities {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) :
    let k : J → ℝ := fun j => K 0 j/K 1 j
    let cn := normalizedMasses c
    let rho := r 0/r 1
    ∃ (Q : ℕ → J → ℝ) (x : ℕ → ℝ),
      (∀ n j, 0 < Q n j) ∧ (∀ n, 0 < x n) ∧ seed K Q = (K,v) ∧
      (∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) ∧
      (∀ n j, Q (n+2) j = (rowDen K (extrap Q n) 1/r 1)*
        profile k (fun j => K 1 j) c (x n) j) ∧
      (∀ n, x (n+2) = scalarMap k cn rho (x (n+1)) (x n)) ∧
      (∀ n, 0 < probability k cn (x n) ∧ probability k cn (x n) < 1 ∧
        0 ≤ fraction k cn (x n) ∧ fraction k cn (x n) < 1) ∧
      (∀ n, rho*x (n+1)/(x (n+2)+rho*x (n+1)) =
        (1-fraction k cn (x (n+1)))*probability k cn (x (n+1))+
          fraction k cn (x (n+1))*tiltedProbability (probability k cn (x (n+1))) (x (n+1)) (x n)) ∧
      (∀ n, velocitySlope (rowProbability rho) (Real.log (x (n+2))-Real.log (x (n+1)))+
        (probability k cn (x (n+1))-rowProbability rho) =
        fraction k cn (x (n+1))*velocitySlope (probability k cn (x (n+1)))
          (Real.log (x (n+1))-Real.log (x n))) := by
  dsimp only
  let k : J → ℝ := fun j => K 0 j/K 1 j
  let cn := normalizedMasses c
  let rho := r 0/r 1
  have hk : ∀ j, 0 < k j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hcn : ∀ j, 0 < cn j := normalizedMasses_pos hc
  have hcns : ∑ j, cn j = 1 := normalizedMasses_sum hc
  have hro : 0 < rho := div_pos (hr 0) (hr 1)
  obtain ⟨Q,x,hQ,hx,hrec,hseed,himage,hxr⟩ := original_has_two_row_scalar_recurrence hK hr hc hv
  have hxn : ∀ n, x (n+2) = scalarMap k cn rho (x (n+1)) (x n) := by
    intro n
    rw [normalized_scalarMap hc]
    exact hxr n
  refine ⟨Q,x,hQ,hx,hseed,hrec,himage,hxn,?_,?_,?_⟩
  · intro n
    exact ⟨(probability_bounds hk hcn hcns (hx n)).1,(probability_bounds hk hcn hcns (hx n)).2,
      (fraction_bounds hk hcn hcns (hx n)).1,(fraction_bounds hk hcn hcns (hx n)).2⟩
  · intro n
    rw [hxn]
    exact probability_mixture hk hcn hcns hro (hx (n+1)) (hx n)
  · intro n
    rw [hxn]
    exact logarithmic_momentum hk hcn hcns hro (hx (n+1)) (hx n)

#print axioms normalized_scalarMap
#print axioms original_start_bernoulli_identities
end
end BDRS.TwoRow.Bernoulli
