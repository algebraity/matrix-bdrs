import CorrelationReflection
import ArcMinimumDiagonal

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

namespace RowParameters
variable (R : RowParameters)
def fracA : ℝ := R.a+R.rho*R.width
def fracB : ℝ := R.a+(1+R.rho)*R.width
def fracC : ℝ := R.a
def fracD : ℝ := R.a+R.width
def fracDelta : ℝ := R.fracA*R.fracD-R.fracB*R.fracC
def correlationRate : ℝ := R.fracDelta/(R.fracA*R.fracD+R.fracB*R.fracC)
def chi (n : ℝ) : ℝ := n*R.fracDelta/((R.fracA*n+R.fracB)*(R.fracC*n+R.fracD))

lemma frac_pos : 0<R.fracA ∧ 0<R.fracB ∧ 0<R.fracC ∧ 0<R.fracD :=by
  dsimp [fracA,fracB,fracC,fracD]
  have ha:=R.a_pos
  have hr:=R.rho_pos
  have hw:=R.width_pos
  constructor
  · positivity
  constructor
  · positivity
  exact ⟨ha,by positivity⟩

lemma fracDelta_eq : R.fracDelta=R.rho*R.width^2 :=by
  dsimp [fracDelta,fracA,fracB,fracC,fracD]
  ring

lemma fracDelta_pos : 0<R.fracDelta :=by
  rw [R.fracDelta_eq]
  exact mul_pos R.rho_pos (sq_pos_of_pos R.width_pos)

lemma correlationRate_bounds : 0<R.correlationRate ∧ R.correlationRate<1 :=by
  obtain ⟨hA,hB,hC,hD⟩:=R.frac_pos
  have hden:=add_pos (mul_pos hA hD) (mul_pos hB hC)
  constructor
  · exact div_pos R.fracDelta_pos hden
  · apply (div_lt_one hden).2
    dsimp [fracDelta]
    nlinarith [mul_pos hB hC]

lemma chi_pos {n : ℝ} (hn : 0<n) : 0<R.chi n :=by
  obtain ⟨hA,hB,hC,hD⟩:=R.frac_pos
  exact div_pos (mul_pos hn R.fracDelta_pos)
    (mul_pos (by positivity) (by positivity))

lemma chi_bound {n : ℝ} (hn : 0<n) : R.chi n≤R.correlationRate :=by
  obtain ⟨hA,hB,hC,hD⟩:=R.frac_pos
  have hden : 0<(R.fracA*n+R.fracB)*(R.fracC*n+R.fracD) :=by positivity
  have hbase : 0<R.fracA*R.fracD+R.fracB*R.fracC :=by positivity
  have hextra : 0<R.fracA*R.fracC*n^2+R.fracB*R.fracD :=by positivity
  have hgap : n*(R.fracA*R.fracD+R.fracB*R.fracC)≤
      (R.fracA*n+R.fracB)*(R.fracC*n+R.fracD) :=by nlinarith
  unfold chi correlationRate
  apply (div_le_div_iff₀ hden hbase).2
  have hh:=mul_le_mul_of_nonneg_left hgap R.fracDelta_pos.le
  nlinarith

lemma chi_odds {m : ℝ} (hm : 0<m) (hm1 : m<1) :
    R.chi ((1-m)/m)=R.rho*R.width^2*m*(1-m)/(R.U m*(R.U m+R.rho*R.width)) :=by
  have hn : 0<(1-m)/m :=div_pos (by linarith) hm
  obtain ⟨hA,hB,hC,hD⟩:=R.frac_pos
  have hleft : R.fracA*((1-m)/m)+R.fracB≠0 :=ne_of_gt (by positivity)
  have hright : R.fracC*((1-m)/m)+R.fracD≠0 :=ne_of_gt (by positivity)
  have hu:=R.U_pos hm.le
  have hv : 0<R.U m+R.rho*R.width :=add_pos hu (mul_pos R.rho_pos R.width_pos)
  unfold chi
  rw [R.fracDelta_eq]
  field_simp [ne_of_gt hm,ne_of_gt hu,ne_of_gt hv,hleft,hright]
  dsimp [fracA,fracB,fracC,fracD,U]
  ring

end RowParameters

namespace Model
variable (P : Model J) (R : RowParameters)

lemma exp_meanOdds (w : ℝ) :
    Real.exp (P.meanOdds w)=(1-P.meanW w)/P.meanW w :=by
  have hm:=P.meanW_bounds w
  unfold meanOdds
  rw [Real.exp_sub,Real.exp_log (by linarith),Real.exp_log hm.1]

lemma inputMagnitude_endpoint (w : ℝ) :
    P.inputMagnitude w=P.meanOddsSlope w*P.meanW w*(1-P.meanW w) :=by
  unfold inputMagnitude meanOddsSlope meanW M
  have hH:=ne_of_gt (P.H_pos (P.exp_domain w))
  have hQ:=ne_of_gt (P.Q_pos (P.exp_domain w))
  have hrest:=ne_of_gt (P.H_sub_Q_pos (P.exp_domain w))
  field_simp [hH,hQ,hrest]

lemma diagonalSlope_chi (w : ℝ) :
    P.diagonalSlope R w=R.chi (Real.exp (P.meanOdds w))*P.meanOddsSlope w :=by
  rw [P.exp_meanOdds,R.chi_odds (P.meanW_bounds w).1 (P.meanW_bounds w).2]
  unfold diagonalSlope
  rw [P.inputMagnitude_endpoint]
  ring

/-- Actual arc slope expressed using the SAME finite endpoint variance and literal row response. -/
lemma arcSlope_correlation_identity (q : ℝ) :
    P.arcSlope R q=
      R.chi (Real.exp (P.meanOdds (P.arcIso.symm q)))*
      P.speed (P.arcIso.symm q)*P.speed (P.diagonalW R (P.arcIso.symm q))/
      (P.endpointMean (P.arcIso.symm q)*(1-P.endpointMean (P.arcIso.symm q))) :=by
  unfold arcSlope
  rw [P.diagonalSlope_chi,P.meanOddsSlope_endpoint_identity]
  have hs : (P.speed (P.arcIso.symm q))^2=P.varianceW (P.arcIso.symm q) :=by
    exact Real.sq_sqrt (P.varianceW_pos _).le
  have hp:=P.endpointMean_bounds (P.arcIso.symm q)
  field_simp [ne_of_gt (P.speed_pos (P.arcIso.symm q)),ne_of_gt hp.1,
    ne_of_gt (by linarith : 0<1-P.endpointMean (P.arcIso.symm q))]
  rw [←hs]

lemma arcSlope_correlation_bound (q : ℝ) :
    P.arcSlope R q*P.correlation (P.arcIso.symm q) (P.diagonalW R (P.arcIso.symm q))≤
      R.correlationRate :=by
  let w:=P.arcIso.symm q
  let s:=P.diagonalW R w
  have hp:=P.endpointMean_bounds w
  have hden : 0<P.endpointMean w*(1-P.endpointMean w) :=mul_pos hp.1 (by linarith)
  have hchi:=R.chi_pos (Real.exp_pos (P.meanOdds w))
  have he : P.arcSlope R q*P.correlation w s=
      R.chi (Real.exp (P.meanOdds w))*P.endpointCov w s/
        (P.endpointMean w*(1-P.endpointMean w)) :=by
    rw [P.arcSlope_correlation_identity]
    unfold correlation
    dsimp [w,s]
    field_simp [ne_of_gt (P.speed_pos (P.arcIso.symm q)),
      ne_of_gt (P.speed_pos (P.diagonalW R (P.arcIso.symm q))),
      ne_of_gt hp.1,ne_of_gt (by linarith : 0<1-P.endpointMean w)]
  rw [he]
  have hb:=P.endpointCov_probability_bound w s
  calc
    R.chi (Real.exp (P.meanOdds w))*P.endpointCov w s/
        (P.endpointMean w*(1-P.endpointMean w))≤R.chi (Real.exp (P.meanOdds w)) :=by
      apply (div_le_iff₀ hden).2
      have hh:=mul_le_mul_of_nonneg_left hb hchi.le
      nlinarith
    _≤R.correlationRate :=R.chi_bound (Real.exp_pos _)

/-- General finite-measure coupled slope; no global diagonal-arc contraction is assumed. -/
theorem actual_ordered_coupled_slope (q r : ℝ)
    (hs : P.arcDiagonal R (P.reflection q r)∈Set.uIcc (P.reflection q r) r) :
    0<P.arcSlope R (P.reflection q r)*(-deriv (P.reflection q) r) ∧
      P.arcSlope R (P.reflection q r)*(-deriv (P.reflection q) r)≤R.correlationRate :=by
  constructor
  · exact mul_pos (P.arcSlope_pos R _) (neg_pos.2 (P.reflection_lag_bounds q r).2)
  · have hh:=mul_le_mul_of_nonneg_left (P.reflection_lag_correlation_between q r _ hs)
      (P.arcSlope_pos R (P.reflection q r)).le
    have hi : P.arcIso.symm (P.arcDiagonal R (P.reflection q r))=
        P.diagonalW R (P.arcIso.symm (P.reflection q r)) :=by
      exact P.arcIso.symm_apply_apply _
    rw [hi] at hh
    exact hh.trans (P.arcSlope_correlation_bound R _)

#print axioms RowParameters.correlationRate_bounds
#print axioms RowParameters.chi_bound
#print axioms diagonalSlope_chi
#print axioms arcSlope_correlation_identity
#print axioms actual_ordered_coupled_slope
end Model
end
end BDRS.GlobalArc
