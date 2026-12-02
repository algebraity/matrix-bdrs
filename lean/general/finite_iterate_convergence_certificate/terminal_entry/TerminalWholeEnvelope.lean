import TerminalResidualComparison

namespace BDRS.CalibrationTerminal
open Set
noncomputable section
set_option maxHeartbeats 500000

def globalDelta : ℝ := 1/16777216
def shrinkU (U : ℝ) : ℝ := 1+(91:ℝ)/100*(U-1)+1/1000000

lemma globalDelta_bounds : 0<globalDelta ∧ globalDelta<delta0 := by norm_num [globalDelta,delta0]
lemma relativeChi_expanded (delta : ℝ) :
    relativeChi delta=(1+delta)^2*(1+2*delta)^2/(1-2*delta)^4 := by
  by_cases h : 1-2*delta=0
  · simp [relativeChi,residualBeta,h]
  unfold relativeChi residualBeta
  field_simp
  <;> ring
lemma chi_polynomial_identity (delta : ℝ) :
    (1+16*delta)*(1-2*delta)^4-(1+delta)^2*(1+2*delta)^2=
      delta*(2-117*delta+340*delta^2-500*delta^3+256*delta^4) := by ring

lemma relativeChi_bound {delta : ℝ} (h0 : 0≤delta) (hd : delta≤delta0) :
    1≤relativeChi delta ∧ relativeChi delta≤1+16*delta := by
  have hhalf : delta<(1:ℝ)/2 := hd.trans_lt (by norm_num [delta0])
  have hb := residualBeta_one h0 hhalf
  have hk : 1≤(1+delta)^2 := by nlinarith
  have hb2 : 1≤(residualBeta delta)^2 := by nlinarith
  constructor
  · unfold relativeChi
    nlinarith [mul_le_mul hk hb2 (by norm_num : (0:ℝ)≤1) (sq_nonneg (1+delta))]
  · rw [relativeChi_expanded]
    apply (div_le_iff₀ (pow_pos (by linarith : 0<1-2*delta) 4)).2
    have hd1 : delta≤1 := hd.trans (by norm_num [delta0])
    have hs : delta^2≤delta := by nlinarith [mul_nonneg h0 (sub_nonneg.2 hd1)]
    have hc : delta^3≤delta := by
      have hm := mul_le_mul_of_nonneg_right hd1 (sq_nonneg delta)
      nlinarith
    have hbr : 0≤2-117*delta+340*delta^2-500*delta^3+256*delta^4 := by
      have hcap : delta≤(1:ℝ)/32768 := hd
      nlinarith [sq_nonneg delta,pow_nonneg h0 4]
    have hp := mul_nonneg h0 hbr
    have hi := chi_polynomial_identity delta
    nlinarith

lemma chi_phi_envelope {delta U : ℝ} (h0 : 0≤delta) (hd : delta≤globalDelta) (hU : 1≤U) :
    relativeChi delta*phi U≤shrinkU U := by
  have hchi := relativeChi_bound h0 (hd.trans globalDelta_bounds.2.le)
  have hphi := phi_interval_budget hU
  have hdelta : 16*delta≤(1:ℝ)/1000000 := by norm_num [globalDelta] at hd; linarith
  have hcoeff : (9:ℝ)/10*(1+16*delta)≤91/100 := by linarith
  have hm := mul_le_mul_of_nonneg_right hcoeff (sub_nonneg.2 hU)
  calc
    relativeChi delta*phi U≤(1+16*delta)*(1+(9:ℝ)/10*(U-1)) :=
      mul_le_mul hchi.2 hphi.2 (by linarith [hphi.1]) (by linarith)
    _ ≤shrinkU U := by unfold shrinkU; nlinarith

/-- Whole four-dimensional physical envelope with both residuals and every d retained. -/
theorem actual_whole_top_envelope {d : Col → ℝ} {U delta : ℝ}
    (h0 : 0≤delta) (hdelta : delta≤globalDelta) (hU : 1≤U) (hU10 : U≤10)
    (hd : ∀ i,0≤d i ∧ d i≤delta) {p : SignedState} (hp : p∈controlledBox U delta) :
    (signedStep d p) 0∈Icc (1/shrinkU U) (shrinkU U) ∧
      (signedStep d p) 1∈Icc (-delta) delta := by
  have hhalf : delta<(1:ℝ)/2 := hdelta.trans_lt (globalDelta_bounds.2.trans (by norm_num [delta0]))
  have hchi := relativeChi_bound h0 (hdelta.trans globalDelta_bounds.2.le)
  have hphi := phi_interval_budget hU
  have hR := actual_reference_relative hU hU10 h0 hhalf hd hp
  have hF := base_reference_range hU hp.1 hp.2.2.1
  have hcp : 0<relativeChi delta*phi U := by nlinarith
  have hbound := chi_phi_envelope h0 hdelta hU
  have hupper : signedStep d p 0≤relativeChi delta*phi U :=
    hR.2.trans (mul_le_mul_of_nonneg_left hF.2 (by linarith [hchi.1]))
  have hlower : 1/(relativeChi delta*phi U)≤signedStep d p 0 := by
    calc
      1/(relativeChi delta*phi U)=(1/phi U)/relativeChi delta := by ring
      _ ≤baseScalar (p 0) (p 2)/relativeChi delta :=
        div_le_div_of_nonneg_right hF.1 (by linarith [hchi.1])
      _ ≤_ := hR.1
  have ht := signed_top_range h0 hhalf.le hd
    (sourceBox_domain hhalf.le (controlledBox_source hU hU10 hp))
  exact ⟨⟨(one_div_le_one_div_of_le hcp hbound).trans hlower,hupper.trans hbound⟩,ht.2⟩

#print axioms actual_whole_top_envelope
end
end BDRS.CalibrationTerminal
