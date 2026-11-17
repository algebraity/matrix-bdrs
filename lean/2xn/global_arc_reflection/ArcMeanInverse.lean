import ArcDifferentiation
import ArcRealLine

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

lemma rest_ge_endpoint {t : ℝ} (ht : -1<t) : P.c P.zeroIndex≤P.H t-P.Q t := by
  rw [P.H_sub_Q ht]
  have hh:=Finset.single_le_sum (fun j _=>div_nonneg
    (mul_nonneg (P.c_pos j).le (sub_nonneg.2 (P.beta_le_one j)))
      (P.L_pos ht j).le) (Finset.mem_univ P.zeroIndex)
  simpa only [P.beta_zero,P.L_zero,sub_zero,mul_one,div_one] using hh

lemma Q_ge_endpoint (w : ℝ) :
    P.c P.oneIndex/Real.exp w≤P.Q (Real.exp w-1) := by
  have ht:=P.exp_domain w
  have hh:=Finset.single_le_sum (fun j _=>
    mul_nonneg (P.c_pos j).le (P.u_nonneg ht j)) (Finset.mem_univ P.oneIndex)
  have he:1+(Real.exp w-1)=Real.exp w := by ring
  simpa only [P.u_one,he,mul_one_div,Model.Q] using hh

lemma Q_times_exp_le (w : ℝ) : P.Q (Real.exp w-1)*Real.exp w≤1 := by
  have ht:=P.exp_domain w
  have hcell : ∀ j,P.u (Real.exp w-1) j*Real.exp w≤1 := by
    intro j
    unfold u
    rw [div_mul_eq_mul_div]
    apply (div_le_one (P.L_pos ht j)).2
    dsimp [L]
    nlinarith [P.beta_le_one j]
  have hh:=Finset.sum_le_sum (s:=Finset.univ)
    (fun j _=>mul_le_mul_of_nonneg_left (hcell j) (P.c_pos j).le)
  have he : (∑ j,P.c j*(P.u (Real.exp w-1) j*Real.exp w))=
      P.Q (Real.exp w-1)*Real.exp w := by
    unfold Q
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he] at hh
  simpa only [mul_one,P.mass] using hh

lemma rest_le_one (w : ℝ) : P.H (Real.exp w-1)-P.Q (Real.exp w-1)≤1 := by
  rw [P.H_sub_Q (P.exp_domain w)]
  conv_rhs => rw [←P.mass]
  apply Finset.sum_le_sum
  intro j _
  apply (div_le_iff₀ (P.L_pos (P.exp_domain w) j)).2
  dsimp [L]
  have hh:=mul_nonneg (P.beta_nonneg j) (Real.exp_pos w).le
  have hc:=P.c_pos j
  nlinarith [mul_nonneg hc.le hh]

lemma meanOdds_as_log_ratio (w : ℝ) :
    P.meanOdds w=Real.log ((P.H (Real.exp w-1)-P.Q (Real.exp w-1))/P.Q (Real.exp w-1)) := by
  have ht:=P.exp_domain w
  have hH:=ne_of_gt (P.H_pos ht)
  have hQ:=ne_of_gt (P.Q_pos ht)
  have hrest:=ne_of_gt (P.H_sub_Q_pos ht)
  have he : 1-P.Q (Real.exp w-1)/P.H (Real.exp w-1)=
      (P.H (Real.exp w-1)-P.Q (Real.exp w-1))/P.H (Real.exp w-1) := by
    field_simp
  dsimp [meanOdds,meanW,M]
  rw [he,Real.log_div hrest hH,Real.log_div hQ hH,Real.log_div hrest hQ]
  ring

lemma meanOdds_global_bounds (w : ℝ) :
    w+Real.log (P.c P.zeroIndex)≤P.meanOdds w ∧
    P.meanOdds w≤w-Real.log (P.c P.oneIndex) := by
  let t:=Real.exp w-1
  have ht : -1<t := P.exp_domain w
  have hQ:=P.Q_pos ht
  have hr:=P.H_sub_Q_pos ht
  have hc0:=P.c_pos P.zeroIndex
  have hc1:=P.c_pos P.oneIndex
  have hlower : P.c P.zeroIndex*Real.exp w≤(P.H t-P.Q t)/P.Q t := by
    apply (le_div_iff₀ hQ).2
    have hh:=mul_le_mul_of_nonneg_left (P.Q_times_exp_le w) hc0.le
    have hh':=P.rest_ge_endpoint ht
    dsimp [t] at *
    nlinarith
  have hupper : (P.H t-P.Q t)/P.Q t≤Real.exp w/P.c P.oneIndex := by
    apply (div_le_iff₀ hQ).2
    have hh:=mul_le_mul_of_nonneg_left (P.Q_ge_endpoint w)
      (div_pos (Real.exp_pos w) hc1).le
    have he : (Real.exp w/P.c P.oneIndex)*(P.c P.oneIndex/Real.exp w)=1 := by
      field_simp
    rw [he] at hh
    have hh':=P.rest_le_one w
    exact le_trans hh' (by simpa [mul_comm] using hh)
  have hlo:=Real.log_le_log (mul_pos hc0 (Real.exp_pos w)) hlower
  have hup:=Real.log_le_log (div_pos hr hQ) hupper
  rw [P.meanOdds_as_log_ratio]
  constructor
  · rw [Real.log_mul (ne_of_gt hc0) (Real.exp_ne_zero w),Real.log_exp] at hlo
    simpa [add_comm,t] using hlo
  · rw [Real.log_div (Real.exp_ne_zero w) (ne_of_gt hc1),Real.log_exp] at hup
    exact hup

lemma meanOdds_surjective : Function.Surjective P.meanOdds := by
  have hc : Continuous P.meanOdds :=
    continuous_iff_continuousAt.2 (fun w=>(P.meanOdds_derivative w).continuousAt)
  apply real_surjective_of_brackets hc
  intro y
  refine ⟨y+Real.log (P.c P.oneIndex)-1,
    y-Real.log (P.c P.zeroIndex)+1,?_,?_⟩
  · have hh:=(P.meanOdds_global_bounds (y+Real.log (P.c P.oneIndex)-1)).2
    linarith
  · have hh:=(P.meanOdds_global_bounds (y-Real.log (P.c P.zeroIndex)+1)).1
    linarith

def meanIso : ℝ ≃o ℝ := realIso P.meanOdds P.meanOdds_strictMono P.meanOdds_surjective

@[simp] lemma meanIso_apply (w : ℝ) : P.meanIso w=P.meanOdds w := rfl

lemma meanIso_inverse_derivative (z : ℝ) :
    HasDerivAt P.meanIso.symm ((P.meanOddsSlope (P.meanIso.symm z))⁻¹) z := by
  apply realIso_inverse_derivative P.meanIso
  · intro w
    exact P.meanOdds_derivative w
  · intro w
    exact ne_of_gt (P.meanOddsSlope_pos w)

lemma log_odds_injective {a b : ℝ} (ha : 0<a) (ha1 : a<1)
    (hb : 0<b) (hb1 : b<1)
    (he : Real.log (1-a)-Real.log a=Real.log (1-b)-Real.log b) : a=b := by
  have hh:=congrArg Real.exp he
  rw [Real.exp_sub,Real.exp_sub,Real.exp_log (sub_pos.2 ha1),Real.exp_log ha,
    Real.exp_log (sub_pos.2 hb1),Real.exp_log hb] at hh
  field_simp [ne_of_gt ha,ne_of_gt hb] at hh
  linarith

lemma meanIso_inverse_match {a : ℝ} (ha : 0<a) (ha1 : a<1) :
    P.meanW (P.meanIso.symm (Real.log (1-a)-Real.log a))=a := by
  let w:=P.meanIso.symm (Real.log (1-a)-Real.log a)
  have hw:=P.meanW_bounds w
  apply log_odds_injective hw.1 hw.2 ha ha1
  change P.meanOdds w=Real.log (1-a)-Real.log a
  exact P.meanIso.apply_symm_apply _

#print axioms meanOdds_global_bounds
#print axioms meanOdds_surjective
#print axioms meanIso_inverse_derivative
#print axioms meanIso_inverse_match
end Model
end
end BDRS.GlobalArc
