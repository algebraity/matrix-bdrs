import RankTwoFactorization
import GramMoments
import ArcCovarianceTools
import MixedArcResponse

namespace BDRS.RankTwoArc
open BDRS.GlobalArc Set
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {I : Type*} [Fintype I] [DecidableEq I]

/-- Actual nonnegative row coefficients, prescribed positive row masses, and column extrema. -/
structure Rows (I : Type*) [Fintype I] where
  A : I → ℝ
  B : I → ℝ
  r : I → ℝ
  A_nonneg : ∀ i,0≤A i
  B_nonneg : ∀ i,0≤B i
  row_pos : ∀ i,0<A i+B i
  r_pos : ∀ i,0<r i
  pureA : I
  pureB : I
  atA : B pureA=0 ∧ 0<A pureA
  atB : A pureB=0 ∧ 0<B pureB
  low : ℝ
  width : ℝ
  low_pos : 0<low
  width_pos : 0<width

namespace Rows
variable (R : Rows I)
def den (m : ℝ) (i : I) : ℝ:=R.A i+R.B i*m
def U (m : ℝ) : ℝ:=∑ i,R.r i*R.A i/R.den m i
def V (m : ℝ) : ℝ:=∑ i,R.r i*R.B i/R.den m i
def phi (m : ℝ) : ℝ:=R.V m/R.U m
def rowTotal : ℝ:=∑ i,R.r i
def squareSum (m : ℝ) : ℝ:=∑ i,R.r i*(R.B i/R.den m i)^2
def base (i : I) : ℝ:=R.A i+R.low*R.B i
def lambda (i : I) : ℝ:=R.width*R.B i/R.base i
def lambdaMax : ℝ:=R.width/R.low

lemma den_pos {m : ℝ} (hm : 0<m) (i : I) : 0<R.den m i :=by
  by_cases hb : R.B i=0
  · have hh:=R.row_pos i
    simp only [hb,add_zero] at hh
    simpa [den,hb] using hh
  · have hb' : 0<R.B i :=lt_of_le_of_ne (R.B_nonneg i) (Ne.symm hb)
    exact add_pos_of_nonneg_of_pos (R.A_nonneg i) (mul_pos hb' hm)

lemma U_pos {m : ℝ} (hm : 0<m) : 0<R.U m :=by
  have hterm : 0<R.r R.pureA*R.A R.pureA/R.den m R.pureA :=
    div_pos (mul_pos (R.r_pos _) R.atA.2) (R.den_pos hm _)
  exact lt_of_lt_of_le hterm (Finset.single_le_sum
    (fun i _=>div_nonneg (mul_nonneg (R.r_pos i).le (R.A_nonneg i)) (R.den_pos hm i).le)
    (Finset.mem_univ R.pureA))

lemma V_pos {m : ℝ} (hm : 0<m) : 0<R.V m :=by
  have hterm : 0<R.r R.pureB*R.B R.pureB/R.den m R.pureB :=
    div_pos (mul_pos (R.r_pos _) R.atB.2) (R.den_pos hm _)
  exact lt_of_lt_of_le hterm (Finset.single_le_sum
    (fun i _=>div_nonneg (mul_nonneg (R.r_pos i).le (R.B_nonneg i)) (R.den_pos hm i).le)
    (Finset.mem_univ R.pureB))

lemma phi_pos {m : ℝ} (hm : 0<m) : 0<R.phi m :=div_pos (R.V_pos hm) (R.U_pos hm)

lemma total_identity {m : ℝ} (hm : 0<m) : R.U m+m*R.V m=R.rowTotal :=by
  unfold U V rowTotal
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  have hn:=ne_of_gt (R.den_pos hm i)
  unfold den
  dsimp [den] at hn
  field_simp [hn]
  <;>ring

lemma V_derivative {m : ℝ} (hm : 0<m) : HasDerivAt R.V (-R.squareSum m) m :=by
  have hh : HasDerivAt R.V (∑ i,-(R.r i*(R.B i/R.den m i)^2)) m :=by
    apply HasDerivAt.fun_sum
    intro i _
    have hd : HasDerivAt (fun t=>R.den t i) (R.B i) m :=by
      convert ((hasDerivAt_id m).const_mul (R.B i)).const_add (R.A i) using 1
      <;>simp [den,mul_comm]
    convert (hasDerivAt_const m (R.r i*R.B i)).div hd (ne_of_gt (R.den_pos hm i)) using 1
    field_simp [ne_of_gt (R.den_pos hm i)]
    <;>ring
  simpa only [Finset.sum_neg_distrib,squareSum] using hh

lemma U_derivative {m : ℝ} (hm : 0<m) :
    HasDerivAt R.U (-R.V m+m*R.squareSum m) m :=by
  have hh : HasDerivAt R.U (∑ i,-(R.r i*R.A i*R.B i/(R.den m i)^2)) m :=by
    apply HasDerivAt.fun_sum
    intro i _
    have hd : HasDerivAt (fun t=>R.den t i) (R.B i) m :=by
      convert ((hasDerivAt_id m).const_mul (R.B i)).const_add (R.A i) using 1
      <;>simp [den,mul_comm]
    convert (hasDerivAt_const m (R.r i*R.A i)).div hd (ne_of_gt (R.den_pos hm i)) using 1
    ring
  convert hh using 1
  unfold V squareSum
  rw [Finset.mul_sum,←Finset.sum_neg_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  have hn:=ne_of_gt (R.den_pos hm i)
  dsimp [den] at hn ⊢
  field_simp [hn]
  <;>ring

lemma variance_pos {m : ℝ} (hm : 0<m) :
    0<R.rowTotal*R.squareSum m-(R.V m)^2 :=by
  have hz : R.B R.pureA/R.den m R.pureA=0 :=by rw [R.atA.1,zero_div]
  have hp : 0<R.B R.pureB/R.den m R.pureB :=div_pos R.atB.2 (R.den_pos hm _)
  have hh:=BDRS.ConditionalMoments.minor_pos (k:=fun i=>R.B i/R.den m i) R.r_pos
    ⟨R.pureA,R.pureB,by rw [hz];exact ne_of_lt hp⟩
  have hv : (∑ i,R.r i*(R.B i/R.den m i))=R.V m :=by
    unfold V
    apply Finset.sum_congr rfl
    intro i _
    ring
  simpa only [BDRS.ConditionalMoments.minor,BDRS.ConditionalMoments.moment,
    zero_add,pow_zero,pow_one,mul_one,rowTotal,squareSum,hv] using hh

lemma phi_derivative {m : ℝ} (hm : 0<m) :
    HasDerivAt R.phi (- (R.rowTotal*R.squareSum m-(R.V m)^2)/(R.U m)^2) m :=by
  have hh:=(R.V_derivative hm).div (R.U_derivative hm) (ne_of_gt (R.U_pos hm))
  convert hh using 1
  · rfl
  · have ht:=R.total_identity hm
    congr 1
    rw [←ht]
    ring

lemma phi_strictAnti : StrictAntiOn R.phi (Ioi (0:ℝ)) :=by
  apply strictAntiOn_of_deriv_neg (convex_Ioi (0:ℝ))
    (fun m hm=>(R.phi_derivative hm).continuousAt.continuousWithinAt)
  intro m hm
  have hp : 0<m :=by simpa only [interior_Ioi,mem_Ioi] using hm
  rw [(R.phi_derivative hp).deriv]
  exact div_neg_of_neg_of_pos (neg_neg_of_pos (R.variance_pos hp)) (sq_pos_of_pos (R.U_pos hp))

lemma base_pos (i : I) : 0<R.base i :=by simpa [base,den,mul_comm] using R.den_pos R.low_pos i
lemma lambdaMax_pos : 0<R.lambdaMax :=div_pos R.width_pos R.low_pos
lemma lambda_nonneg (i : I) : 0≤R.lambda i :=
  div_nonneg (mul_nonneg R.width_pos.le (R.B_nonneg i)) (R.base_pos i).le
lemma lambda_le (i : I) : R.lambda i≤R.lambdaMax :=by
  apply (div_le_div_iff₀ (R.base_pos i) R.low_pos).2
  dsimp [base]
  nlinarith [mul_nonneg R.width_pos.le (R.A_nonneg i)]
@[simp] lemma lambda_pureA : R.lambda R.pureA=0 :=by simp [lambda,R.atA.1]
@[simp] lemma lambda_pureB : R.lambda R.pureB=R.lambdaMax :=by
  unfold lambda base lambdaMax
  rw [R.atB.1,zero_add]
  field_simp [ne_of_gt R.low_pos,ne_of_gt R.atB.2]

#print axioms phi_derivative
#print axioms phi_strictAnti
end Rows
end
end BDRS.RankTwoArc
