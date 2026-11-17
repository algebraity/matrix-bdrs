import ArcSOSGap
import ArcEffectiveInput

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

lemma L_ratio {R : ℝ} (hR : -1<R) (x : ℝ) (j : J) :
    P.L x j/P.L R j=1+(x-R)*P.u R j := by
  unfold u
  field_simp [ne_of_gt (P.L_pos hR j)]
  dsimp [L]
  ring

lemma u_transform {y R : ℝ} (hy : -1<y) (hR : -1<R) (j : J) :
    P.u y j=P.u R j/(1+(y-R)*P.u R j) := by
  rw [←P.L_ratio hR y j]
  unfold u
  field_simp [ne_of_gt (P.L_pos hy j),ne_of_gt (P.L_pos hR j)]

lemma ratio_shift_pos {x R : ℝ} (hx : -1<x) (hR : -1<R) (j : J) :
    0<1+(x-R)*P.u R j := by
  rw [←P.L_ratio hR x j]
  exact div_pos (P.L_pos hx j) (P.L_pos hR j)

lemma tilt_as_density {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R) :
    P.tilt x y R=matchedDensity P.c (P.u R) (x-R) (y-R) (P.tiltNormalizer x y R) := by
  funext j
  unfold tilt matchedDensity extrapWeight
  rw [←P.L_ratio hR x j,←P.L_ratio hR y j]
  field_simp [ne_of_gt (P.L_pos hx j),ne_of_gt (P.L_pos hR j),
    ne_of_gt (P.tiltNormalizer_pos hx hy hR)]
  <;>ring

lemma shift_mean_pos {y R : ℝ} (hy : -1<y) (hR : -1<R) :
    0<1+(y-R)*average P.c (P.u R) := by
  change 0<1+(y-R)*P.Q R
  have h0:=P.H_add_tQ hR
  have hr:=P.H_sub_Q_pos hR
  have hq:=P.Q_pos hR
  have hp:=mul_pos (show 0<1+y by linarith) hq
  nlinarith

lemma tilt_cross_moment {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R) :
    (∑ j,P.tilt x y R j*P.u R j*P.u y j)=P.C x/P.tiltNormalizer x y R := by
  have hpoint : ∀ j,P.tilt x y R j*P.u R j*P.u y j=
      (P.c j*(P.beta j)^2/(P.L x j)^2)/P.tiltNormalizer x y R := by
    intro j
    unfold tilt u extrapWeight
    field_simp [ne_of_gt (P.L_pos hx j),ne_of_gt (P.L_pos hy j),
      ne_of_gt (P.L_pos hR j),ne_of_gt (P.tiltNormalizer_pos hx hy hR)]
    <;>ring
  simp_rw [hpoint]
  rw [←Finset.sum_div]
  rfl

lemma tilt_lag_mean {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R) :
    average (P.tilt x y R) (P.u y)=(P.B x+R*P.C x)/P.tiltNormalizer x y R := by
  have hpoint : ∀ j,P.tilt x y R j*P.u y j=
      (P.c j*P.beta j*P.L R j/(P.L x j)^2)/P.tiltNormalizer x y R := by
    intro j
    unfold tilt u extrapWeight
    field_simp [ne_of_gt (P.L_pos hx j),ne_of_gt (P.L_pos hy j),
      ne_of_gt (P.tiltNormalizer_pos hx hy hR)]
    <;>ring
  unfold average
  simp_rw [hpoint]
  rw [←Finset.sum_div]
  congr 1
  unfold B C
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [L]
  ring

lemma matched_Q {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R)
    (hmatch : P.M R=P.rawMean x y) :
    P.Q R=P.rawNumerator x y/P.tiltNormalizer x y R := by
  have hH:=ne_of_gt (P.H_pos hR)
  have hN:=ne_of_gt (P.N_pos hx hy)
  have hm : P.Q R*P.N x y=P.rawNumerator x y*P.H R :=
    (div_eq_div_iff hH hN).1 hmatch
  rw [P.tiltNormalizer_matched hx hy hR hmatch]
  field_simp [hH,hN]
  nlinarith

/-- The covariance of the actual tilted probability is the actual derivative numerator. -/
theorem tilt_covariance_exact {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R)
    (hmatch : P.M R=P.rawMean x y) :
    covariance (P.tilt x y R) (P.u R) (P.u y)=
      P.G x/(P.tiltNormalizer x y R)^2 := by
  unfold covariance
  rw [P.tilt_cross_moment hx hy hR,P.tilt_lag_mean hx hy hR]
  have hmean : average (P.tilt x y R) (P.u R)=P.Q R :=P.tilt_mean hx hy hR hmatch
  rw [hmean,P.matched_Q hx hy hR hmatch]
  have hD:=ne_of_gt (P.tiltNormalizer_pos hx hy hR)
  have hD' : P.A x+y*P.B x+R*(P.B x+y*P.C x)≠0 := by
    simpa only [P.tiltNormalizer_affine,P.N_affine,P.rawNumerator_affine] using hD
  rw [P.tiltNormalizer_affine,P.N_affine,P.rawNumerator_affine,P.G_determinant hx]
  field_simp [hD']
  <;>ring

theorem actual_covariance_bound {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R)
    (hmatch : P.M R=P.rawMean x y) (hne : y≠x) :
    P.G x/(P.tiltNormalizer x y R)^2≤Real.sqrt (P.G R)*Real.sqrt (P.G y) := by
  have he:=P.tilt_as_density hx hy hR
  have hp : (∑ j,matchedDensity P.c (P.u R) (x-R) (y-R) (P.tiltNormalizer x y R) j)=1 := by
    rw [←he]
    exact P.tilt_mass hx hy hR
  have hm : average (matchedDensity P.c (P.u R) (x-R) (y-R) (P.tiltNormalizer x y R))
      (P.u R)=average P.c (P.u R) := by
    rw [←he]
    exact P.tilt_mean hx hy hR hmatch
  have hde : (y-R)-(x-R)≠0 := by intro hh;apply hne;linarith
  have hg:=covariance_square_gap_nonneg P.c_pos P.mass hp hm
    (P.tiltNormalizer_pos hx hy hR) hde (P.shift_mean_pos hy hR)
      (P.ratio_shift_pos hx hR) (P.ratio_shift_pos hy hR)
  have hv : (fun j=>P.u R j/(1+(y-R)*P.u R j))=P.u y := by
    funext j
    exact (P.u_transform hy hR j).symm
  rw [←he,hv,P.tilt_covariance_exact hx hy hR hmatch] at hg
  have hc:=covariance_cauchy (f:=P.u R) (g:=P.u y) (fun j=>(P.c_pos j).le) P.mass
  rw [P.covariance_u_self R,P.covariance_u_self y] at hc
  have hs:=Real.le_sqrt_of_sq_le hc
  rw [Real.sqrt_mul (P.G_pos hR).le] at hs
  exact hg.trans hs

#print axioms tilt_as_density
#print axioms tilt_covariance_exact
#print axioms actual_covariance_bound
end Model
end
end BDRS.GlobalArc
