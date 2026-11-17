import ArcModel
import PowerMoments
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

/-- The derivative proof only needs positive affine denominators, so zero beta is allowed. -/
lemma power_derivative {t : ℝ} (ht : -1<t) (p n : ℕ) :
    HasDerivAt (fun u=>BDRS.ConditionalMoments.powerMoment P.beta P.c (p+1) u n)
      (-(p+1:ℝ)*BDRS.ConditionalMoments.powerMoment P.beta P.c (p+2) t (n+1)) t := by
  have hterm : ∀ j ∈ (Finset.univ : Finset J),
      HasDerivAt (fun u=>P.c j/(1+P.beta j*u)^(p+1)*(P.beta j)^n)
        (-(p+1:ℝ)*(P.c j/(1+P.beta j*t)^(p+2)*(P.beta j)^(n+1))) t := by
    intro j _
    have hd : 1+P.beta j*t≠0 := ne_of_gt (P.L_pos ht j)
    have hh:=((hasDerivAt_const t (P.c j)).div
      ((((hasDerivAt_id t).const_mul (P.beta j)).const_add 1).pow (p+1))
        (pow_ne_zero (p+1) hd)).mul_const ((P.beta j)^n)
    simp only [Pi.pow_apply,Pi.div_apply,id_eq] at hh
    convert hh using 1
    simp only [id_eq,Nat.add_sub_cancel,one_mul,zero_mul,zero_sub,pow_succ]
    field_simp [hd,pow_ne_zero p hd]
    <;> push_cast <;> ring
  convert HasDerivAt.fun_sum hterm using 1
  · rfl
  · unfold BDRS.ConditionalMoments.powerMoment BDRS.ConditionalMoments.moment
      BDRS.ConditionalMoments.powerWeight
    rw [Finset.mul_sum]

lemma H_asPower (t : ℝ) :
    P.H t=BDRS.ConditionalMoments.powerMoment P.beta P.c 1 t 0 := by
  simp [H,L,BDRS.ConditionalMoments.powerMoment,BDRS.ConditionalMoments.moment,
    BDRS.ConditionalMoments.powerWeight]

lemma Q_asPower (t : ℝ) :
    P.Q t=BDRS.ConditionalMoments.powerMoment P.beta P.c 1 t 1 := by
  simp [Q,u,L,BDRS.ConditionalMoments.powerMoment,BDRS.ConditionalMoments.moment,
    BDRS.ConditionalMoments.powerWeight,div_eq_mul_inv,mul_comm,mul_left_comm,mul_assoc]

lemma B_asPower (t : ℝ) :
    P.B t=BDRS.ConditionalMoments.powerMoment P.beta P.c 2 t 1 := by
  simp [B,L,BDRS.ConditionalMoments.powerMoment,BDRS.ConditionalMoments.moment,
    BDRS.ConditionalMoments.powerWeight,div_eq_mul_inv,mul_comm,mul_left_comm,mul_assoc]

lemma C_asPower (t : ℝ) :
    P.C t=BDRS.ConditionalMoments.powerMoment P.beta P.c 2 t 2 := by
  simp [C,L,BDRS.ConditionalMoments.powerMoment,BDRS.ConditionalMoments.moment,
    BDRS.ConditionalMoments.powerWeight,div_eq_mul_inv,mul_comm,mul_left_comm,mul_assoc]

lemma H_derivative {t : ℝ} (ht : -1<t) : HasDerivAt P.H (-P.B t) t := by
  have hh:=P.power_derivative ht 0 0
  norm_num only [Nat.cast_zero,zero_add,neg_mul,one_mul] at hh
  have hfun : P.H=(fun u=>BDRS.ConditionalMoments.powerMoment P.beta P.c 1 u 0) :=
    funext P.H_asPower
  rw [hfun]
  simpa only [←P.B_asPower] using hh

lemma Q_derivative {t : ℝ} (ht : -1<t) : HasDerivAt P.Q (-P.C t) t := by
  have hh:=P.power_derivative ht 0 1
  norm_num only [Nat.cast_zero,zero_add,neg_mul,one_mul] at hh
  have hfun : P.Q=(fun u=>BDRS.ConditionalMoments.powerMoment P.beta P.c 1 u 1) :=
    funext P.Q_asPower
  rw [hfun]
  simpa only [←P.C_asPower] using hh

lemma C_continuousAt {t : ℝ} (ht : -1<t) : ContinuousAt P.C t := by
  have hh:=(P.power_derivative ht 1 2).continuousAt
  have hfun : P.C=(fun u=>BDRS.ConditionalMoments.powerMoment P.beta P.c 2 u 2) :=
    funext P.C_asPower
  rw [hfun]
  exact hh

lemma G_continuousAt {t : ℝ} (ht : -1<t) : ContinuousAt P.G t :=
  (P.C_continuousAt ht).sub ((P.Q_derivative ht).continuousAt.pow 2)

lemma M_derivative {t : ℝ} (ht : -1<t) :
    HasDerivAt P.M (-P.G t/(P.H t)^2) t := by
  have hh:=(P.Q_derivative ht).div (P.H_derivative ht) (ne_of_gt (P.H_pos ht))
  convert hh using 1
  · rfl
  · rw [P.G_determinant ht,P.H_eq_A_add_tB ht,P.Q_eq_B_add_tC ht]
    ring

def meanW (w : ℝ) : ℝ := P.M (Real.exp w-1)
def varianceW (w : ℝ) : ℝ := (Real.exp w)^2*P.G (Real.exp w-1)
def meanOdds (w : ℝ) : ℝ := Real.log (1-P.meanW w)-Real.log (P.meanW w)
def meanOddsSlope (w : ℝ) : ℝ :=
  Real.exp w*P.G (Real.exp w-1)/
    (P.Q (Real.exp w-1)*(P.H (Real.exp w-1)-P.Q (Real.exp w-1)))

lemma exp_domain (_P : Model J) (w : ℝ) : -1<Real.exp w-1 := by linarith [Real.exp_pos w]

lemma meanW_bounds (w : ℝ) : 0<P.meanW w ∧ P.meanW w<1 :=
  P.M_bounds (P.exp_domain w)

lemma meanW_derivative (w : ℝ) :
    HasDerivAt P.meanW (-Real.exp w*P.G (Real.exp w-1)/(P.H (Real.exp w-1))^2) w := by
  convert (P.M_derivative (P.exp_domain w)).comp w
    ((Real.hasDerivAt_exp w).sub_const 1) using 1
  · rfl
  · ring

lemma varianceW_continuous : Continuous P.varianceW := by
  apply continuous_iff_continuousAt.2
  intro w
  have ht : ContinuousAt (fun z : ℝ=>Real.exp z-1) w := by fun_prop
  have hg : ContinuousAt (fun z : ℝ=>P.G (Real.exp z-1)) w :=
    (P.G_continuousAt (P.exp_domain w)).comp (f:=fun z : ℝ=>Real.exp z-1) ht
  exact (Real.continuous_exp.continuousAt.pow 2).mul
    hg

lemma varianceW_lower (w : ℝ) :
    P.c P.zeroIndex*P.c P.oneIndex≤P.varianceW w := by
  have hh:=mul_le_mul_of_nonneg_left (P.endpoint_variance_lower (P.exp_domain w))
    (sq_nonneg (Real.exp w))
  have hid : (Real.exp w)^2*(P.c P.zeroIndex*P.c P.oneIndex/
      (1+(Real.exp w-1))^2)=P.c P.zeroIndex*P.c P.oneIndex := by
    have he:1+(Real.exp w-1)=Real.exp w := by ring
    rw [he]
    field_simp
  rw [hid] at hh
  exact hh

lemma varianceW_pos (w : ℝ) : 0<P.varianceW w :=
  lt_of_lt_of_le (mul_pos (P.c_pos _) (P.c_pos _)) (P.varianceW_lower w)

lemma meanOdds_derivative (w : ℝ) :
    HasDerivAt P.meanOdds (P.meanOddsSlope w) w := by
  have hm:=P.meanW_bounds w
  have hd:=P.meanW_derivative w
  have hh:=(((hasDerivAt_const w (1:ℝ)).sub hd).log
    (ne_of_gt (sub_pos.2 hm.2))).sub (hd.log (ne_of_gt hm.1))
  convert hh using 1
  · rfl
  · dsimp [meanOddsSlope,meanW,M]
    have hH:=ne_of_gt (P.H_pos (P.exp_domain w))
    have hQ:=ne_of_gt (P.Q_pos (P.exp_domain w))
    have hHQ:=ne_of_gt (P.H_sub_Q_pos (P.exp_domain w))
    field_simp [hH,hQ,hHQ]
    <;> ring

lemma meanOddsSlope_pos (w : ℝ) : 0<P.meanOddsSlope w := by
  exact div_pos (mul_pos (Real.exp_pos w) (P.G_pos (P.exp_domain w)))
    (mul_pos (P.Q_pos (P.exp_domain w)) (P.H_sub_Q_pos (P.exp_domain w)))

lemma meanOdds_strictMono : StrictMono P.meanOdds :=
  strictMono_of_hasDerivAt_pos P.meanOdds_derivative P.meanOddsSlope_pos

lemma meanW_continuous : Continuous P.meanW :=
  continuous_iff_continuousAt.2 (fun w=>(P.meanW_derivative w).continuousAt)

lemma H_exp_continuous : Continuous (fun w : ℝ=>P.H (Real.exp w-1)) := by
  apply continuous_iff_continuousAt.2
  intro w
  have ht : ContinuousAt (fun z : ℝ=>Real.exp z-1) w := by fun_prop
  exact (P.H_derivative (P.exp_domain w)).continuousAt.comp
    (f:=fun z : ℝ=>Real.exp z-1) ht

lemma G_exp_continuous : Continuous (fun w : ℝ=>P.G (Real.exp w-1)) := by
  apply continuous_iff_continuousAt.2
  intro w
  have ht : ContinuousAt (fun z : ℝ=>Real.exp z-1) w := by fun_prop
  exact (P.G_continuousAt (P.exp_domain w)).comp
    (f:=fun z : ℝ=>Real.exp z-1) ht

#print axioms power_derivative
#print axioms M_derivative
#print axioms varianceW_lower
#print axioms meanOdds_derivative
#print axioms meanOdds_strictMono
end Model
end
end BDRS.GlobalArc
