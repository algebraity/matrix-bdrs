import TracePotential
import TraceCurvature
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 500000

lemma probabilityCov_centered {p : Index → ℝ} (hs : ∑ j,p j=1) (x y : Vec) :
    probabilityCov p x y=∑ j,p j*(x j-probabilityMean p x)*(y j-probabilityMean p y) :=
  BDRS.GlobalArc.covariance_centered hs

lemma actual_hessian_cauchy {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x h v : Vec) :
    (inner ℝ h (physicalHessian K x v))^2≤
      inner ℝ h (physicalHessian K x h)*inner ℝ v (physicalHessian K x v) := by
  let p : Index × Index → ℝ := fun ij => rowProb K (profile x) ij.1 ij.2
  let a : Index × Index → ℝ := fun ij => h ij.2-probabilityMean (rowProb K (profile x) ij.1) h
  let b : Index × Index → ℝ := fun ij => v ij.2-probabilityMean (rowProb K (profile x) ij.1) v
  have hc := BDRS.GlobalArc.weighted_cauchy (w:=p) (f:=a) (g:=b)
    (fun ij => (rowProb_pos hK (profile_pos x) ij.1 ij.2).le)
  have hcross : (∑ ij,p ij*a ij*b ij)=inner ℝ h (physicalHessian K x v) := by
    rw [Fintype.sum_prod_type,hessian_inner]
    apply Finset.sum_congr rfl
    intro i _
    rw [probabilityCov_centered (rowProb_sum hK (profile_pos x) i)]
  have ha : (∑ ij,p ij*a ij^2)=inner ℝ h (physicalHessian K x h) := by
    rw [Fintype.sum_prod_type,hessian_quadratic]
    apply Finset.sum_congr rfl
    intro i _
    rw [variance_centered (rowProb_sum hK (profile_pos x) i)]
  have hb : (∑ ij,p ij*b ij^2)=inner ℝ v (physicalHessian K x v) := by
    rw [Fintype.sum_prod_type,hessian_quadratic]
    apply Finset.sum_congr rfl
    intro i _
    rw [variance_centered (rowProb_sum hK (profile_pos x) i)]
  rwa [hcross,ha,hb] at hc

lemma gram_operator_norm_le (A : Vec →L[ℝ] Vec) {kappa : ℝ} (hk : 0≤kappa)
    (hn : ∀ h,0≤ inner ℝ h (A h))
    (hc : ∀ h v,(inner ℝ h (A v))^2≤ inner ℝ h (A h)*inner ℝ v (A v))
    (hb : ∀ h,inner ℝ h (A h)≤kappa*‖h‖^2) : ‖A‖≤kappa := by
  apply ContinuousLinearMap.opNorm_le_bound _ hk
  intro v
  by_cases hz : A v=0
  · rw [hz,norm_zero]
    exact mul_nonneg hk (norm_nonneg v)
  · have hp : 0<‖A v‖^2 := sq_pos_of_pos (norm_pos_iff.2 hz)
    have hh := hc (A v) v
    rw [real_inner_self_eq_norm_sq] at hh
    have hm := mul_le_mul (hb (A v)) (hb v) (hn v) (mul_nonneg hk (sq_nonneg ‖A v‖))
    have hs : ‖A v‖^2*‖A v‖^2≤‖A v‖^2*(kappa^2*‖v‖^2) := by
      calc
        _ =(‖A v‖^2)^2 := by ring
        _ ≤ inner ℝ (A v) (A (A v))*inner ℝ v (A v) := hh
        _ ≤(kappa*‖A v‖^2)*(kappa*‖v‖^2) := hm
        _ =_ := by ring
    have hs' : ‖A v‖^2≤kappa^2*‖v‖^2 := le_of_mul_le_mul_left hs hp
    nlinarith [norm_nonneg (A v),norm_nonneg v,mul_nonneg hk (norm_nonneg v)]

theorem actual_hessian_norm_le {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (x : Vec) :
    ‖physicalHessian K x‖≤(7:ℝ)/8 := by
  apply gram_operator_norm_le _ (by norm_num)
  · intro h
    rw [hessian_quadratic]
    exact actual_probability_curvature_nonneg hK (profile_pos x) h
  · exact actual_hessian_cauchy hK x
  · intro h
    rw [hessian_quadratic]
    exact actual_probability_curvature hK (profile_pos x) hdiag hcrit h

theorem actual_gradient_lipschitz {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) :
    LipschitzWith (7/8) (physicalGradient K) := by
  apply lipschitzWith_of_nnnorm_fderiv_le ((physicalGradient_contDiff hK).differentiable (by norm_num))
  intro x
  rw [(actual_gradient_hasFDerivAt hK x).fderiv]
  exact_mod_cast actual_hessian_norm_le hK hdiag hcrit x

#print axioms actual_hessian_norm_le
#print axioms actual_gradient_lipschitz
end
end BDRS.DiagonalTrace
