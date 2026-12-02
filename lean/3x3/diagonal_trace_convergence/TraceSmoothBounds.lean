import TraceHessianNorm
import TraceInverseStorage
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators Topology NNReal
open Filter Set MeasureTheory
noncomputable section
set_option maxHeartbeats 600000

lemma affine_line_hasDerivAt (x v : Vec) (t : ℝ) :
    HasDerivAt (fun s : ℝ => x+s • v) v t := by
  simpa using ((hasDerivAt_id t).smul_const v).const_add x

lemma actual_potential_line_hasDerivAt {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x v : Vec) (t : ℝ) :
    HasDerivAt (fun s : ℝ => potential K (x+s • v))
      (inner ℝ (physicalGradient K (x+t • v)) v) t := by
  have hh := (actual_potential_hasGradientAt hK (x+t • v)).hasFDerivAt.comp_hasDerivAt_of_eq t
    (affine_line_hasDerivAt x v t) rfl
  simpa only [Function.comp_def,InnerProductSpace.toDual_apply_apply] using hh

lemma actual_gradient_line_inner_deriv {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x v : Vec) (t : ℝ) :
    HasDerivAt (fun s : ℝ => inner ℝ (physicalGradient K (x+s • v)) v)
      (inner ℝ (physicalHessian K (x+t • v) v) v) t := by
  have hh := (actual_gradient_hasFDerivAt hK (x+t • v)).comp_hasDerivAt t
    (affine_line_hasDerivAt x v t)
  simpa using hh.inner ℝ (hasDerivAt_const t v)

lemma actual_gradient_line_monotone {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x v : Vec) :
    Monotone (fun t : ℝ => inner ℝ (physicalGradient K (x+t • v)) v) := by
  apply monotone_of_deriv_nonneg (fun t => (actual_gradient_line_inner_deriv hK x v t).differentiableAt)
  intro t
  rw [(actual_gradient_line_inner_deriv hK x v t).deriv]
  have hc : inner ℝ (physicalHessian K (x+t • v) v) v=
      inner ℝ v (physicalHessian K (x+t • v) v) := real_inner_comm _ _
  rw [hc,hessian_quadratic]
  exact actual_probability_curvature_nonneg hK (profile_pos _) v

lemma actual_potential_integral {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x v : Vec) :
    (∫ t in (0:ℝ)..1,inner ℝ (physicalGradient K (x+t • v)) v)=
      potential K (x+v)-potential K x := by
  have hG := (physicalGradient_contDiff hK).continuous
  have hcont : Continuous (fun t : ℝ => inner ℝ (physicalGradient K (x+t • v)) v) := by fun_prop
  have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => actual_potential_line_hasDerivAt hK x v t) (hcont.intervalIntegrable 0 1)
  simpa using hh

theorem actual_potential_support {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x z : Vec) :
    potential K x+inner ℝ (physicalGradient K x) (z-x)≤potential K z := by
  let v := z-x
  let c := inner ℝ (physicalGradient K x) v
  have hG := (physicalGradient_contDiff hK).continuous
  have hcont : Continuous (fun t : ℝ => inner ℝ (physicalGradient K (x+t • v)) v) := by fun_prop
  have hmono := actual_gradient_line_monotone hK x v
  have hc : IntervalIntegrable (fun _ : ℝ => c) volume 0 1 := continuous_const.intervalIntegrable 0 1
  have hh := intervalIntegral.integral_mono_on (μ:=volume) (by norm_num : (0:ℝ)≤1)
    hc
    (hcont.intervalIntegrable 0 1) (fun t ht => by simpa [c] using hmono ht.1)
  rw [actual_potential_integral hK x v] at hh
  have hx : x+v=z := by dsimp [v]; abel
  rw [hx] at hh
  have heval : (∫ _ in (0:ℝ)..1,c)=c := by simp
  rw [heval] at hh
  dsimp [c,v] at hh
  linarith

theorem actual_potential_upper {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (x z : Vec) :
    potential K z≤potential K x+inner ℝ (physicalGradient K x) (z-x)+(7:ℝ)/16*‖z-x‖^2 := by
  let v := z-x
  let c := inner ℝ (physicalGradient K x) v
  have hG := (physicalGradient_contDiff hK).continuous
  have hcont : Continuous (fun t : ℝ => inner ℝ (physicalGradient K (x+t • v)) v) := by fun_prop
  have hpoly : Continuous (fun t : ℝ => c+(7:ℝ)/8*t*‖v‖^2) := by fun_prop
  have hpoint (t : ℝ) (ht : t∈Icc (0:ℝ) 1) :
      inner ℝ (physicalGradient K (x+t • v)) v≤c+(7:ℝ)/8*t*‖v‖^2 := by
    have hnorm := (actual_gradient_lipschitz hK hdiag hcrit).dist_le_mul (x+t • v) x
    have hd : (x+t • v)-x=t • v := by abel
    have hg : ‖physicalGradient K (x+t • v)-physicalGradient K x‖≤(7:ℝ)/8*t*‖v‖ := by
      simpa [dist_eq_norm,hd,norm_smul,abs_of_nonneg ht.1,mul_assoc] using hnorm
    have hc := real_inner_le_norm (physicalGradient K (x+t • v)-physicalGradient K x) v
    rw [inner_sub_left] at hc
    have hm := mul_le_mul_of_nonneg_right hg (norm_nonneg v)
    dsimp [c]
    nlinarith
  have hh := intervalIntegral.integral_mono_on (μ:=volume) (by norm_num : (0:ℝ)≤1)
    (hcont.intervalIntegrable 0 1) (hpoly.intervalIntegrable 0 1) hpoint
  rw [actual_potential_integral hK x v] at hh
  have heval : (∫ t in (0:ℝ)..1,c+(7:ℝ)/8*t*‖v‖^2)=c+(7:ℝ)/16*‖v‖^2 := by
    have hc : IntervalIntegrable (fun _ : ℝ => c) volume 0 1 := continuous_const.intervalIntegrable 0 1
    have hl : IntervalIntegrable (fun t : ℝ => (7:ℝ)/8*t*‖v‖^2) volume 0 1 := by
      exact (by fun_prop : Continuous (fun t : ℝ => (7:ℝ)/8*t*‖v‖^2)).intervalIntegrable 0 1
    rw [intervalIntegral.integral_add hc hl]
    rw [intervalIntegral.integral_mul_const,intervalIntegral.integral_const_mul,integral_id]
    norm_num
    <;> ring
  rw [heval] at hh
  have hx : x+v=z := by dsimp [v]; abel
  rw [hx] at hh
  dsimp [c,v] at hh
  linarith

/-- Every generic energy field is derived for the SAME physical kernel. -/
theorem actual_inverse_storage_data {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) :
    InverseStorageData (potential K) (physicalGradient K) where
  nonnegative := potential_nonneg hK hdiag
  lipschitz := actual_gradient_lipschitz hK hdiag hcrit
  support := actual_potential_support hK
  upper := actual_potential_upper hK hdiag hcrit

#print axioms actual_potential_support
#print axioms actual_potential_upper
#print axioms actual_inverse_storage_data
end
end BDRS.DiagonalTrace
