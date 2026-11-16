import VelocityCurvature

namespace BDRS.RelativeAmplitude
open BDRS.TwoRow BDRS.TwoRow.Bernoulli BDRS.TwoRow.Elasticity
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def physicalResponse (k c : J → ℝ) (rho x v : ℝ) : ℝ :=
  Real.log (scalarMap k c rho x (x*Real.exp (-v)))-Real.log (scalarMap k c rho x x)

def physicalVelocity (k c : J → ℝ) (rho t v : ℝ) : ℝ :=
  Real.log (scalarMap k c rho (Real.exp t) (Real.exp (t-v)))-diagonalLog k c rho t

lemma scaled_moment_cauchy {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) :
    (x*moment1 k c x)^2≤moment0 k c x*(x^2*moment2 k c x) := by
  have hh := mul_nonneg (sq_nonneg x) (moment_variance_nonneg hk hc hx)
  nlinarith

lemma scalarMap_scaled {k c : J → ℝ} {rho x : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (v : ℝ) :
    scalarMap k c rho x (x*Real.exp (-v))=
      rho*x*(moment0 k c x+(x*moment1 k c x)*Real.exp (-v))/
        (x*moment1 k c x+(x^2*moment2 k c x)*Real.exp (-v)) := by
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc hx
  have hd1 : 0<moment1 k c x+x*Real.exp (-v)*moment2 k c x := by positivity
  have hd2 : 0<x*moment1 k c x+(x^2*moment2 k c x)*Real.exp (-v) := by positivity
  rw [scalarMap_fraction]
  field_simp [ne_of_gt hd1,ne_of_gt hd2] <;> ring

lemma log_scaled_ratio {rho x A B C : ℝ} (hrho : 0<rho) (hx : 0<x)
    (hA : 0<A) (hB : 0<B) (hC : 0<C) (v : ℝ) :
    Real.log (rho*x*(A+B*Real.exp (-v))/(B+C*Real.exp (-v)))=
      Real.log rho+Real.log x+Real.log (A+B*Real.exp (-v))-
        Real.log (B+C*Real.exp (-v)) := by
  rw [Real.log_div (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity),
    Real.log_mul (ne_of_gt hrho) (ne_of_gt hx)]

/-- Exact response of the same physical map; no probability normalization is needed here. -/
theorem physicalResponse_identity {k c : J → ℝ} {rho x : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (hx : 0<x) :
    physicalResponse k c rho x=
      response (moment0 k c x) (x*moment1 k c x) (x^2*moment2 k c x) := by
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc hx
  have hB' := mul_pos hx hB
  have hC' := mul_pos (sq_pos_of_pos hx) hC
  have hzero : scalarMap k c rho x x=
      rho*x*(moment0 k c x+x*moment1 k c x)/(x*moment1 k c x+x^2*moment2 k c x) := by
    simpa only [neg_zero,Real.exp_zero,mul_one] using scalarMap_scaled hk hc hx (rho:=rho) 0
  funext v
  unfold physicalResponse
  rw [scalarMap_scaled hk hc hx v,hzero]
  rw [log_scaled_ratio hrho hx hA hB' hC' v]
  have hh := log_scaled_ratio hrho hx hA hB' hC' 0
  simp only [neg_zero,Real.exp_zero,mul_one] at hh
  rw [hh]
  unfold response
  ring

lemma scaled_beta_zero {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1) (hx : 0<x) :
    beta (moment0 k c x) (x*moment1 k c x) (x^2*moment2 k c x) 0=fraction k c x := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hmass := moments_unit_mass hk hcs hx
  have hpm := probability_moments (c:=c) hk hx
  have hab : moment0 k c x+x*moment1 k c x=1-probability k c x := by nlinarith
  have hbc : x*moment1 k c x+x^2*moment2 k c x=probability k c x := by nlinarith
  have hfr := fraction_factor hk hc hcs hx
  unfold beta tilt
  simp only [neg_zero,Real.exp_zero,mul_one]
  rw [hab,hbc]
  field_simp [ne_of_gt hp,ne_of_gt (sub_pos.mpr hp1)]
  nlinarith

lemma physicalVelocity_identity {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (t : ℝ) :
    physicalVelocity k c rho t=
      response (moment0 k c (Real.exp t)) (Real.exp t*moment1 k c (Real.exp t))
        ((Real.exp t)^2*moment2 k c (Real.exp t)) := by
  have hfun : physicalVelocity k c rho t=physicalResponse k c rho (Real.exp t) := by
    funext v
    unfold physicalVelocity physicalResponse diagonalLog
    simp only [sub_eq_add_neg,Real.exp_add]
  rw [hfun]
  exact physicalResponse_identity hk hc hrho (Real.exp_pos t)

theorem physicalVelocity_zero {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (t : ℝ) :
    physicalVelocity k c rho t 0=0 := by
  rw [physicalVelocity_identity hk hc hrho t]
  simp [response]

theorem physicalVelocity_derivative_zero {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hrho : 0<rho) (t : ℝ) :
    HasDerivAt (physicalVelocity k c rho t) (fraction k c (Real.exp t)) 0 := by
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc (Real.exp_pos t)
  rw [physicalVelocity_identity hk hc hrho t]
  rw [← scaled_beta_zero hk hc hcs (Real.exp_pos t)]
  exact response_derivative hA (by positivity) (by positivity) 0

/-- All velocity values use the same physical current, kernel, masses and damping. -/
theorem physicalVelocity_curvature {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hrho : 0<rho) (t v : ℝ) :
    |deriv (deriv (physicalVelocity k c rho t)) v|≤
      Real.exp |v| * eta k c t := by
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc (Real.exp_pos t)
  rw [physicalVelocity_identity hk hc hrho t]
  have hh := response_curvature hA (mul_pos (Real.exp_pos t) hB)
    (mul_pos (sq_pos_of_pos (Real.exp_pos t)) hC)
    (scaled_moment_cauchy hk hc (Real.exp_pos t)) v
  rwa [scaled_beta_zero hk hc hcs (Real.exp_pos t)] at hh

/-- Transport from an arbitrary reference current retains its same physical eta. -/
theorem physicalVelocity_relative_curvature {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hrho : 0<rho) (m t v : ℝ) :
    |deriv (deriv (physicalVelocity k c rho t)) v|≤
      Real.exp (|v|+|t-m|)*eta k c m := by
  calc
    _ ≤Real.exp |v| * eta k c t := physicalVelocity_curvature hk hc hcs hrho t v
    _ ≤Real.exp |v| * (Real.exp |t-m| * eta k c m) :=
      mul_le_mul_of_nonneg_left (actual_eta_transport hk hc hcs m t) (Real.exp_pos _).le
    _ =Real.exp (|v|+|t-m|)*eta k c m := by rw [Real.exp_add]; ring

#print axioms physicalResponse_identity
#print axioms physicalVelocity_derivative_zero
#print axioms physicalVelocity_curvature
#print axioms physicalVelocity_relative_curvature
end
end BDRS.RelativeAmplitude
