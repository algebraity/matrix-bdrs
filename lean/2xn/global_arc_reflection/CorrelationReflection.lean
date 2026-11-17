import CorrelationMonotonicity
import ArcReflection

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

lemma covariance_scale (c f g : J → ℝ) (a b : ℝ) :
    covariance c (fun j=>a*f j) (fun j=>b*g j)=a*b*covariance c f g :=by
  unfold covariance average
  have h1 : (∑ j,c j*(a*f j)*(b*g j))=a*b*∑ j,c j*f j*g j :=by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have h2 : (∑ j,c j*(a*f j))=a*∑ j,c j*f j :=by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have h3 : (∑ j,c j*(b*g j))=b*∑ j,c j*g j :=by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [h1,h2,h3]
  ring

namespace Model
variable (P : Model J)

lemma actual_covariance_sharp {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R)
    (hmatch : P.M R=P.rawMean x y) (hne : y≠x) :
    P.G x/(P.tiltNormalizer x y R)^2≤covariance P.c (P.u R) (P.u y) :=by
  have he:=P.tilt_as_density hx hy hR
  have hp : (∑ j,matchedDensity P.c (P.u R) (x-R) (y-R) (P.tiltNormalizer x y R) j)=1 :=by
    rw [←he]
    exact P.tilt_mass hx hy hR
  have hm : average (matchedDensity P.c (P.u R) (x-R) (y-R) (P.tiltNormalizer x y R))
      (P.u R)=average P.c (P.u R) :=by
    rw [←he]
    exact P.tilt_mean hx hy hR hmatch
  have hde : (y-R)-(x-R)≠0 :=by intro hh;apply hne;linarith
  have hg:=covariance_square_gap_nonneg P.c_pos P.mass hp hm
    (P.tiltNormalizer_pos hx hy hR) hde (P.shift_mean_pos hy hR)
      (P.ratio_shift_pos hx hR) (P.ratio_shift_pos hy hR)
  have hv : (fun j=>P.u R j/(1+(y-R)*P.u R j))=P.u y :=by
    funext j
    exact (P.u_transform hy hR j).symm
  rwa [←he,hv,P.tilt_covariance_exact hx hy hR hmatch] at hg

lemma matched_covariance_sharp {x y : ℝ} (hx : -1<x) (hy : -1<y) :
    P.G x/(P.tiltNormalizer x y (P.matched x y))^2≤
      covariance P.c (P.u (P.matched x y)) (P.u y) :=by
  by_cases he : y=x
  · subst y
    rw [P.matched_self hx,P.tiltNormalizer_self hx,P.covariance_u_self]
    simp
  · exact P.actual_covariance_sharp hx hy (P.matched_domain x y) (P.matched_match hx hy) he

lemma correlation_as_u (w v : ℝ) :
    P.correlation w v=covariance P.c (P.u (Real.exp w-1)) (P.u (Real.exp v-1))/
      (Real.sqrt (P.G (Real.exp w-1))*Real.sqrt (P.G (Real.exp v-1))) :=by
  unfold correlation endpointCov endpointCell
  rw [covariance_scale,P.speed_as_G,P.speed_as_G]
  field_simp [Real.exp_ne_zero w,Real.exp_ne_zero v,
    ne_of_gt (Real.sqrt_pos.2 (P.G_pos (P.exp_domain w))),
    ne_of_gt (Real.sqrt_pos.2 (P.G_pos (P.exp_domain v)))]

/-- Retaining the ordinary covariance in the SAME actual SOS gives Pearson rather than one. -/
theorem reflection_lag_correlation (q r : ℝ) :
    -deriv (P.reflection q) r≤
      P.correlation (P.arcIso.symm (P.reflection q r)) (P.arcIso.symm r) :=by
  let x:=P.arcPoint q
  let y:=P.arcPoint r
  let R:=P.matched x y
  have hx : -1<x :=P.arcPoint_domain q
  have hy : -1<y :=P.arcPoint_domain r
  have hR : -1<R :=P.matched_domain x y
  have hcoord : P.arcIso.symm (P.reflection q r)=Real.log (1+R) :=by
    change P.arcIso.symm (P.arcIso (Real.log (1+R)))=Real.log (1+R)
    exact P.arcIso.symm_apply_apply _
  have he : Real.exp (Real.log (1+R))-1=R :=by
    rw [Real.exp_log (by linarith : 0<1+R)]
    ring
  rw [hcoord,P.correlation_as_u,he]
  change -deriv (P.reflection q) r≤
    covariance P.c (P.u R) (P.u y)/(Real.sqrt (P.G R)*Real.sqrt (P.G y))
  rw [(P.reflection_lag_derivative q r).deriv]
  have hD:=P.tiltNormalizer_pos hx hy hR
  have hden:=mul_pos (Real.sqrt_pos.2 (P.G_pos hR)) (Real.sqrt_pos.2 (P.G_pos hy))
  have hh:=div_le_div_of_nonneg_right (P.matched_covariance_sharp hx hy) hden.le
  convert hh using 1 <;>dsimp [x,y,R] <;>ring

theorem reflection_lag_correlation_between (q r s : ℝ)
    (hs : s∈Set.uIcc (P.reflection q r) r) :
    -deriv (P.reflection q) r≤
      P.correlation (P.arcIso.symm (P.reflection q r)) (P.arcIso.symm s) :=by
  have hbetween : P.arcIso.symm s∈Set.uIcc
      (P.arcIso.symm (P.reflection q r)) (P.arcIso.symm r) :=by
    rcases le_total (P.reflection q r) r with hr|hr
    · rw [Set.uIcc_of_le hr] at hs
      rw [Set.uIcc_of_le (P.arcIso.symm.monotone hr)]
      exact ⟨P.arcIso.symm.monotone hs.1,P.arcIso.symm.monotone hs.2⟩
    · rw [Set.uIcc_of_ge hr] at hs
      rw [Set.uIcc_of_ge (P.arcIso.symm.monotone hr)]
      exact ⟨P.arcIso.symm.monotone hs.1,P.arcIso.symm.monotone hs.2⟩
  exact (P.reflection_lag_correlation q r).trans (P.correlation_between _ _ _ hbetween)

#print axioms actual_covariance_sharp
#print axioms reflection_lag_correlation
#print axioms reflection_lag_correlation_between
end Model
end
end BDRS.GlobalArc
