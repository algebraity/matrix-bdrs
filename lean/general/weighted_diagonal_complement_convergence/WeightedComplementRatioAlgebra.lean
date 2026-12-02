import ComplementResponseAlgebra

namespace BDRS.WeightedDiagonalComplement
open BDRS.SymmetricComplement
noncomputable section
set_option maxHeartbeats 0

lemma quotient_decreasing {V V0 A B : ℝ} (hV : V0≤V) (hA : B≤A)
    (h0 : A<V0) : (V-B)/(V-A)≤(V0-B)/(V0-A) := by
  apply (div_le_div_iff₀ (by linarith : 0<V-A) (by linarith : 0<V0-A)).2
  nlinarith [mul_nonneg (sub_nonneg.2 hV) (sub_nonneg.2 hA)]

lemma quotient_add_decreasing {U U0 A B : ℝ} (hU : U0≤U) (hAB : B≤A)
    (hB : 0<B+U0) : (A+U)/(B+U)≤(A+U0)/(B+U0) := by
  apply (div_le_div_iff₀ (by linarith : 0<B+U) hB).2
  nlinarith [mul_nonneg (sub_nonneg.2 hU) (sub_nonneg.2 hAB)]

lemma envelope_mono {R R' : ℝ} (hR : 1≤R) (hRR : R≤R') : envelope R≤envelope R' := by
  unfold envelope
  apply (div_le_div_iff₀ (by linarith : 0<2*R+1) (by linarith : 0<2*R'+1)).2
  have hR0 : 0≤R:=by linarith
  have hR'0 : 0≤R':=by linarith
  have h := mul_nonneg (sub_nonneg.2 hRR)
    (show 0≤2*R*R'+R'+R+2 by positivity)
  nlinarith

lemma geometry_quotient {X Y Z : ℝ} (hX : 0<X) (hY : 0<Y) (hZ : 0≤Z) :
    (1/(Y+Z)+1/(X+Y+Z))/(1/(X+Z)+1/(X+Y+Z))=
      (X+Z)*(X+2*Y+2*Z)/((Y+Z)*(2*X+Y+2*Z)) := by
  have hd : 0<1/(X+Z)+1/(X+Y+Z):=by positivity
  field_simp [ne_of_gt hX,ne_of_gt hY,ne_of_gt (show 0<X+Z by positivity),
    ne_of_gt (show 0<Y+Z by positivity),ne_of_gt (show 0<X+Y+Z by positivity),
    ne_of_gt (show 0<2*X+Y+2*Z by positivity),ne_of_gt hd]
  ring

lemma geometry_envelope {X Y Z : ℝ} (hY : 0<Y) (hXY : Y≤X) (hZ : 0≤Z) :
    (X+Z)*(X+2*Y+2*Z)/((Y+Z)*(2*X+Y+2*Z))≤envelope (X/Y) := by
  have hX : 0<X:=hY.trans_le hXY
  have hden : 0<(Y+Z)*(2*X+Y+2*Z):=by positivity
  have he : envelope (X/Y)=X*(X+2*Y)/(Y*(2*X+Y)) := by
    unfold envelope
    field_simp [ne_of_gt hY,ne_of_gt (show 0<2*X+Y by positivity),
      ne_of_gt (show 0<2*(X/Y)+1 by positivity)]
  rw [he]
  apply (div_le_div_iff₀ hden (by positivity : 0<Y*(2*X+Y))).2
  have hprod : 0≤(X-Y)*Z*(2*X^2+3*X*Y+2*Y^2+2*(X+Y)*Z) := by
    exact mul_nonneg (mul_nonneg (sub_nonneg.2 hXY) hZ) (by positivity)
  nlinarith [show X*(X+2*Y)*((Y+Z)*(2*X+Y+2*Z))-
    (X+Z)*(X+2*Y+2*Z)*(Y*(2*X+Y))=
    (X-Y)*Z*(2*X^2+3*X*Y+2*Y^2+2*(X+Y)*Z) by ring]

lemma shifted_ratio_le {X Y k : ℝ} (hY : 0<Y) (hXY : Y≤X) (hk : 0≤k) :
    (X+k)/(Y+k)≤X/Y := by
  apply (div_le_div_iff₀ (by positivity : 0<Y+k) hY).2
  nlinarith [mul_nonneg hk (sub_nonneg.2 hXY)]

lemma low_triple_bound {d0 di dj : ℝ} (h0 : 0<d0) (hi : 0<di) (hj : 0<dj)
    (h0i : d0≤di) (hij : di≤dj) (hj1 : dj≤1) (hs : 1≤d0+di) :
    dj*(d0+di)/(di*(d0+dj))≤(4:ℝ)/3 := by
  have hi1 : di≤1:=hij.trans hj1
  have hhalf : (1:ℝ)/2≤di:=by linarith
  have hA : dj*(d0+di)/(di*(d0+dj))≤(d0+di)/(di*(d0+1)) := by
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    have hh:=mul_nonneg (mul_nonneg (sub_nonneg.2 hj1) h0.le)
      (mul_nonneg hi.le (by positivity : 0≤d0+di))
    nlinarith
  have hB : (d0+di)/(di*(d0+1))≤2/(1+di) := by
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    have hh:=mul_nonpos_of_nonpos_of_nonneg (show di-1≤0 by linarith)
      (sub_nonneg.2 h0i)
    nlinarith
  have hC : (2:ℝ)/(1+di)≤4/3 := by
    apply (div_le_iff₀ (by positivity : 0<1+di)).2
    linarith
  exact hA.trans (hB.trans hC)

#print axioms geometry_envelope
#print axioms low_triple_bound
end
end BDRS.WeightedDiagonalComplement
