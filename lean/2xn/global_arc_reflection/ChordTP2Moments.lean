import ChordTP2Algebra

namespace BDRS.GlobalArc
open Matrix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def endpointAt (x : ℝ) (j : J) : ℝ :=x*P.beta j/P.L (x-1) j
def endpointTriple (x y : ℝ) : Matrix J (Fin 3) ℝ :=fun j=>![1,P.endpointAt x j,P.endpointAt y j]
def fourWeight (x1 x2 y1 y2 : ℝ) (j : J) : ℝ :=
  P.c j/(P.L (x1-1) j*P.L (x2-1) j*P.L (y1-1) j*P.L (y2-1) j)

lemma positiveEndpoint_den {x : ℝ} (hx : 0<x) (j : J) : 0<P.L (x-1) j :=
  P.L_pos (by linarith) j

lemma fourWeight_pos {x1 x2 y1 y2 : ℝ}
    (hx1 : 0<x1) (hx2 : 0<x2) (hy1 : 0<y1) (hy2 : 0<y2) (j : J) :
    0<P.fourWeight x1 x2 y1 y2 j :=by
  exact div_pos (P.c_pos j) (mul_pos (mul_pos (mul_pos (P.positiveEndpoint_den hx1 j)
    (P.positiveEndpoint_den hx2 j)) (P.positiveEndpoint_den hy1 j)) (P.positiveEndpoint_den hy2 j))

lemma endpointTriple_clear {x y : ℝ} (hx : 0<x) (hy : 0<y) (j : J) (i : Fin 3) :
    P.endpointTriple x y j i=
      Chord.evaluations (Chord.coefficients x y) P.beta j i/
        (P.L (x-1) j*P.L (y-1) j) :=by
  have hvalues:=Chord.coefficients_values x y (P.beta j)
  have hdx:=ne_of_gt (P.positiveEndpoint_den hx j)
  have hdy:=ne_of_gt (P.positiveEndpoint_den hy j)
  fin_cases i
  · change 1=Chord.polynomialRow (Chord.coefficients x y) 0 (P.beta j)/_
    rw [hvalues.1]
    have he : (1+(x-1)*P.beta j)*(1+(y-1)*P.beta j)=P.L (x-1) j*P.L (y-1) j :=by
      dsimp [L]
      ring
    rw [he,div_self (mul_ne_zero hdx hdy)]
  · change P.endpointAt x j=Chord.polynomialRow (Chord.coefficients x y) 1 (P.beta j)/_
    rw [hvalues.2.1]
    unfold endpointAt
    field_simp [hdx,hdy]
    dsimp [L]
  · change P.endpointAt y j=Chord.polynomialRow (Chord.coefficients x y) 2 (P.beta j)/_
    rw [hvalues.2.2]
    unfold endpointAt
    field_simp [hdx,hdy]
    dsimp [L]

lemma actual_four_weight_transport {x1 x2 y1 y2 : ℝ}
    (hx1 : 0<x1) (hx2 : 0<x2) (hy1 : 0<y1) (hy2 : 0<y2) :
    Chord.crossMoment P.c (P.endpointTriple x1 x2) (P.endpointTriple y1 y2)=
      Chord.crossMoment (P.fourWeight x1 x2 y1 y2)
        (Chord.evaluations (Chord.coefficients x1 x2) P.beta)
        (Chord.evaluations (Chord.coefficients y1 y2) P.beta) :=by
  ext i k
  unfold Chord.crossMoment
  apply Finset.sum_congr rfl
  intro j _
  rw [P.endpointTriple_clear hx1 hx2,P.endpointTriple_clear hy1 hy2]
  unfold fourWeight
  field_simp [ne_of_gt (P.positiveEndpoint_den hx1 j),ne_of_gt (P.positiveEndpoint_den hx2 j),
    ne_of_gt (P.positiveEndpoint_den hy1 j),ne_of_gt (P.positiveEndpoint_den hy2 j)]

/-- The full physical covariance minor factors through one positive four-denominator Hankel Gram. -/
theorem endpointAt_covariance_factor {x1 x2 y1 y2 : ℝ}
    (hx1 : 0<x1) (hx2 : 0<x2) (hy1 : 0<y1) (hy2 : 0<y2) :
    covariance P.c (P.endpointAt x1) (P.endpointAt y1)*
        covariance P.c (P.endpointAt x2) (P.endpointAt y2)-
      covariance P.c (P.endpointAt x1) (P.endpointAt y2)*
        covariance P.c (P.endpointAt x2) (P.endpointAt y1)=
      x1*x2*y1*y2*(x2-x1)*(y2-y1)*
        BDRS.ConditionalMoments.hankel
          (BDRS.ConditionalMoments.moment (P.fourWeight x1 x2 y1 y2) P.beta) :=by
  rw [←Chord.crossMoment_covariance_det _ _ _ _ _ P.mass]
  change (Chord.crossMoment P.c (P.endpointTriple x1 x2) (P.endpointTriple y1 y2)).det=_
  rw [P.actual_four_weight_transport hx1 hx2 hy1 hy2,Chord.crossMoment_transport_det]

lemma endpointAt_covariance_tp2 {x1 x2 y1 y2 : ℝ}
    (hx1 : 0<x1) (hx2 : 0<x2) (hy1 : 0<y1) (hy2 : 0<y2)
    (hx : x1≤x2) (hy : y1≤y2) :
    covariance P.c (P.endpointAt x1) (P.endpointAt y2)*
        covariance P.c (P.endpointAt x2) (P.endpointAt y1)≤
      covariance P.c (P.endpointAt x1) (P.endpointAt y1)*
        covariance P.c (P.endpointAt x2) (P.endpointAt y2) :=by
  have hg:=BDRS.ConditionalMoments.hankel_nonneg (k:=P.beta)
    (fun j=>(P.fourWeight_pos hx1 hx2 hy1 hy2 j).le)
  have hsign : 0≤x1*x2*y1*y2*(x2-x1)*(y2-y1)*
      BDRS.ConditionalMoments.hankel
        (BDRS.ConditionalMoments.moment (P.fourWeight x1 x2 y1 y2) P.beta) :=by positivity
  rw [←P.endpointAt_covariance_factor hx1 hx2 hy1 hy2] at hsign
  linarith

lemma endpointCell_as_endpointAt (w : ℝ) : P.endpointCell w=P.endpointAt (Real.exp w) :=by
  funext j
  unfold endpointCell endpointAt u
  ring

theorem endpointCov_tp2 {w1 w2 v1 v2 : ℝ} (hw : w1≤w2) (hv : v1≤v2) :
    P.endpointCov w1 v2*P.endpointCov w2 v1≤P.endpointCov w1 v1*P.endpointCov w2 v2 :=by
  unfold endpointCov
  simp_rw [P.endpointCell_as_endpointAt]
  exact P.endpointAt_covariance_tp2 (Real.exp_pos _) (Real.exp_pos _) (Real.exp_pos _)
    (Real.exp_pos _) (Real.exp_le_exp.2 hw) (Real.exp_le_exp.2 hv)

theorem correlation_tp2 {w1 w2 v1 v2 : ℝ} (hw : w1≤w2) (hv : v1≤v2) :
    P.correlation w1 v2*P.correlation w2 v1≤P.correlation w1 v1*P.correlation w2 v2 :=by
  have hh:=P.endpointCov_tp2 hw hv
  have hid : P.correlation w1 v1*P.correlation w2 v2-
      P.correlation w1 v2*P.correlation w2 v1=
      (P.endpointCov w1 v1*P.endpointCov w2 v2-P.endpointCov w1 v2*P.endpointCov w2 v1)/
        (P.speed w1*P.speed w2*P.speed v1*P.speed v2) :=by
    unfold correlation
    field_simp [ne_of_gt (P.speed_pos w1),ne_of_gt (P.speed_pos w2),
      ne_of_gt (P.speed_pos v1),ne_of_gt (P.speed_pos v2)]
  have hn:=div_nonneg (sub_nonneg.2 hh)
    (mul_pos (mul_pos (mul_pos (P.speed_pos w1) (P.speed_pos w2)) (P.speed_pos v1))
      (P.speed_pos v2)).le
  rw [←hid] at hn
  linarith

#print axioms endpointAt_covariance_factor
#print axioms endpointCov_tp2
#print axioms correlation_tp2
end Model
end
end BDRS.GlobalArc
