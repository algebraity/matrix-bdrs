import TraceActualEnergy
import TraceRowRatios

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
noncomputable section
set_option maxHeartbeats 450000

lemma log_abs_of_terminal_window {E nu : ℝ} (hE : 0≤E) (hsmall : E≤(1:ℝ)/8)
    (hnu : 0<nu) (hlo : 1-4*E≤nu) (hhi : nu≤1+8*E) : |Real.log nu|≤8*E := by
  have hu := Real.log_le_sub_one_of_pos hnu
  have hl := Real.log_le_sub_one_of_pos (one_div_pos.2 hnu)
  rw [one_div,Real.log_inv] at hl
  have hm := mul_le_mul_of_nonneg_left hlo (by linarith : 0≤1+8*E)
  have hp : 1≤(1+8*E)*nu := by
    nlinarith [mul_nonneg hE (by linarith : 0≤1-8*E)]
  have hr : 1/nu≤1+8*E := (div_le_iff₀ hnu).2 hp
  rw [one_div] at hr
  exact abs_le.2 ⟨by linarith,by linarith⟩

theorem actual_terminal_outgoing_bound {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (p : Vec × Vec)
    (hterminal : actualEnergy K hK hdiag hcrit p≤tau) :
    ‖(actualPairMap K p).1-p.1‖≤(33:ℝ)/4096 := by
  let E := actualEnergy K hK hdiag hcrit p
  let v := p.1-p.2
  let z := (2:ℝ) • p.1-p.2
  have hE : 0≤E := actualEnergy_nonneg hK hdiag hcrit p
  have hEt : E≤tau := hterminal
  have hW := actualStorage_nonneg hK hdiag hcrit p.1
  have hVlower := (actualStorage_bounds hK hdiag hcrit p.1).1
  have hkin : ‖v‖^2≤2*E := by
    dsimp [E,actualEnergy,v]
    linarith
  have hv : ‖v‖≤(1:ℝ)/128 := by
    norm_num [tau] at hEt
    nlinarith [norm_nonneg v]
  have hV : potential K p.1≤E := by
    dsimp [E,actualEnergy]
    linarith [sq_nonneg ‖p.1-p.2‖]
  have hEhalf : E≤(1:ℝ)/2 := hEt.trans (by norm_num [tau])
  have hrow (i : Index) : rowOffRatio K p.1 i≤2*E := by
    have hr := rowOffRatio_le_exp_potential hK hdiag p.1 i
    have he := Real.exp_le_exp.2 hV
    have htwo := exp_le_one_add_two hE hEhalf
    linarith
  have hbare : z=p.1+v := by dsimp [z,v]; module
  have hrowBare (i : Index) : rowOffRatio K z i≤4*E := by
    rw [hbare]
    have hh := rowOffRatio_add_bound hK p.1 v (by linarith : ‖v‖≤(1:ℝ)/4) i
    linarith [hrow i]
  have hlog (j : Index) : |Real.log (mass K (profile z) j)|≤8*E := by
    have hw := actual_column_window_of_row_ratios hK hdiag z hrowBare j
    apply log_abs_of_terminal_window hE (hEt.trans (by norm_num [tau]))
      (mass_pos hK (profile_pos z) j)
    · linarith [hw.1]
    · linarith [hw.2]
  have hnormRaw : ‖rawLog (mass K (profile z))‖≤Real.sqrt 3*(8*E) :=
    norm_le_sqrt_three (by linarith) hlog
  have hroot : Real.sqrt 3≤2 := by
    nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ)≤3),Real.sqrt_nonneg (3:ℝ)]
  have hnormG : ‖actualForce K z‖≤16*E := by
    have hc := centered_norm_le (rawLog (mass K (profile z)))
    have hm := mul_le_mul_of_nonneg_right hroot (by linarith : 0≤8*E)
    change ‖actualForce K z‖≤_ at hc
    linarith
  have heq : (actualPairMap K p).1-p.1=v-actualForce K z := by
    dsimp [actualPairMap,actualOutput,v,z]
    module
  rw [heq]
  have hh := norm_sub_le v (actualForce K z)
  norm_num [tau] at hEt
  linarith

theorem actual_terminal_step_payment {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (p : Vec × Vec)
    (hterminal : actualEnergy K hK hdiag hcrit p≤tau) :
    actualEnergy K hK hdiag hcrit (actualPairMap K p)≤actualEnergy K hK hdiag hcrit p-
      (1:ℝ)/4*‖actualForce K ((2:ℝ) • p.1-p.2)‖^2 := by
  apply actual_slow_step_payment hK hdiag hcrit p
  exact (actual_terminal_outgoing_bound hK hdiag hcrit p hterminal).trans (by norm_num)

theorem actual_terminal_invariant {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (p : Vec × Vec)
    (hterminal : actualEnergy K hK hdiag hcrit p≤tau) :
    actualEnergy K hK hdiag hcrit (actualPairMap K p)≤tau := by
  have hh := actual_terminal_step_payment hK hdiag hcrit p hterminal
  nlinarith [sq_nonneg ‖actualForce K ((2:ℝ) • p.1-p.2)‖]

#print axioms actual_terminal_outgoing_bound
#print axioms actual_terminal_step_payment
#print axioms actual_terminal_invariant
end
end BDRS.DiagonalTrace
