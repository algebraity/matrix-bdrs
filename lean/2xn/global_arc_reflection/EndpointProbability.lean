import ArcHilbertArc
import ArcMeanInverse
import ArcCovarianceTools

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def endpointMean (w : ℝ) : ℝ := average P.c (P.endpointCell w)
def endpointCov (w v : ℝ) : ℝ := covariance P.c (P.endpointCell w) (P.endpointCell v)
def correlation (w v : ℝ) : ℝ := P.endpointCov w v/(P.speed w*P.speed v)
def correlationSquared (w v : ℝ) : ℝ :=
  (P.endpointCov w v)^2/(P.varianceW w*P.varianceW v)

lemma endpointCell_bounds (w : ℝ) (j : J) :
    0≤P.endpointCell w j ∧ P.endpointCell w j≤1 := by
  have ht:=P.exp_domain w
  have hL:=P.L_pos ht j
  have he : P.endpointCell w j=(Real.exp w*P.beta j)/P.L (Real.exp w-1) j :=by
    unfold endpointCell u
    ring
  rw [he]
  constructor
  · exact div_nonneg (mul_nonneg (Real.exp_pos w).le (P.beta_nonneg j)) hL.le
  · apply (div_le_one hL).2
    dsimp [L]
    nlinarith [P.beta_le_one j]

@[simp] lemma endpointCell_zero (w : ℝ) : P.endpointCell w P.zeroIndex=0 := by
  simp [endpointCell,u,P.beta_zero]

@[simp] lemma endpointCell_one (w : ℝ) : P.endpointCell w P.oneIndex=1 := by
  simp [endpointCell,u,L,P.beta_one,Real.exp_ne_zero]

lemma endpointCell_derivative (w : ℝ) (j : J) :
    HasDerivAt (fun v=>P.endpointCell v j)
      (P.endpointCell w j*(1-P.endpointCell w j)) w := by
  have hn:=(Real.hasDerivAt_exp w).mul_const (P.beta j)
  have hd:=(((Real.hasDerivAt_exp w).sub_const 1).const_mul (P.beta j)).const_add 1
  have hh:=hn.div hd (ne_of_gt (P.L_pos (P.exp_domain w) j))
  convert hh using 1
  · funext v
    dsimp only [Pi.div_apply]
    unfold endpointCell u L
    ring
  · unfold endpointCell u L
    have hden : 1+P.beta j*(Real.exp w-1)≠0 :=ne_of_gt (P.L_pos (P.exp_domain w) j)
    field_simp [hden]
    <;>ring

lemma endpointCell_eq_iff (w : ℝ) (i j : J) :
    P.endpointCell w i=P.endpointCell w j ↔ P.beta i=P.beta j := by
  constructor
  · intro he
    unfold endpointCell u at he
    field_simp [ne_of_gt (P.L_pos (P.exp_domain w) i),
      ne_of_gt (P.L_pos (P.exp_domain w) j)] at he
    have hh : P.beta i-P.beta j=0 :=by dsimp [L] at he;nlinarith
    exact sub_eq_zero.1 hh
  · intro he
    simp only [endpointCell,u,L,he]

lemma endpointMean_as_Q (w : ℝ) :
    P.endpointMean w=Real.exp w*P.Q (Real.exp w-1) := by
  unfold endpointMean average endpointCell Q
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma endpointMean_complement (w : ℝ) :
    1-P.endpointMean w=P.H (Real.exp w-1)-P.Q (Real.exp w-1) := by
  rw [P.endpointMean_as_Q]
  have hh:=P.H_add_tQ (P.exp_domain w)
  nlinarith

lemma endpointMean_bounds (w : ℝ) : 0<P.endpointMean w ∧ P.endpointMean w<1 := by
  constructor
  · rw [P.endpointMean_as_Q]
    exact mul_pos (Real.exp_pos w) (P.Q_pos (P.exp_domain w))
  · have hh:=P.H_sub_Q_pos (P.exp_domain w)
    rw [←P.endpointMean_complement] at hh
    linarith

lemma endpointCov_self (w : ℝ) : P.endpointCov w w=P.varianceW w := by
  have he : (∑ j,P.c j*P.endpointCell w j*P.endpointCell w j)=
      ∑ j,P.c j*(P.endpointCell w j)^2 :=by
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold endpointCov covariance average
  rw [he]
  have hh:=P.varianceW_actual_cells w
  nlinarith

lemma endpointMean_derivative (w : ℝ) :
    HasDerivAt P.endpointMean
      (P.endpointMean w*(1-P.endpointMean w)-P.varianceW w) w := by
  have hd : ∀ j∈(Finset.univ : Finset J),
      HasDerivAt (fun v=>P.c j*P.endpointCell v j)
        (P.c j*(P.endpointCell w j*(1-P.endpointCell w j))) w :=by
    intro j _
    exact (P.endpointCell_derivative w j).const_mul (P.c j)
  have hh:=HasDerivAt.fun_sum hd
  have he : (∑ j,P.c j*(P.endpointCell w j*(1-P.endpointCell w j)))=
      P.endpointMean w-(∑ j,P.c j*(P.endpointCell w j)^2) :=by
    unfold endpointMean average
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he] at hh
  convert hh using 1
  · rfl
  · have hv:=P.varianceW_actual_cells w
    change P.varianceW w=(∑ j,P.c j*(P.endpointCell w j)^2)-(P.endpointMean w)^2 at hv
    nlinarith

lemma meanOdds_endpoint_identity (w : ℝ) :
    P.meanOdds w=w-(Real.log (P.endpointMean w)-Real.log (1-P.endpointMean w)) := by
  have ht:=P.exp_domain w
  have hh:=P.meanOdds_as_log_ratio w
  rw [Real.log_div (ne_of_gt (P.H_sub_Q_pos ht)) (ne_of_gt (P.Q_pos ht)),
    ←P.endpointMean_complement w] at hh
  have hp : Real.log (P.endpointMean w)=w+Real.log (P.Q (Real.exp w-1)) :=by
    rw [P.endpointMean_as_Q,Real.log_mul (Real.exp_ne_zero w) (ne_of_gt (P.Q_pos ht)),Real.log_exp]
  rw [hh,hp]
  ring

lemma meanOddsSlope_endpoint_identity (w : ℝ) :
    P.meanOddsSlope w=P.varianceW w/(P.endpointMean w*(1-P.endpointMean w)) := by
  rw [P.endpointMean_complement,P.endpointMean_as_Q]
  unfold meanOddsSlope varianceW
  field_simp [Real.exp_ne_zero w,ne_of_gt (P.Q_pos (P.exp_domain w)),
    ne_of_gt (P.H_sub_Q_pos (P.exp_domain w))]
  <;>ring

#print axioms endpointCell_derivative
#print axioms endpointCell_eq_iff
#print axioms endpointMean_derivative
#print axioms endpointCov_self
#print axioms meanOdds_endpoint_identity
#print axioms meanOddsSlope_endpoint_identity
end Model
end
end BDRS.GlobalArc
