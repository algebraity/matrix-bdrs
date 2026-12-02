import TerminalLogBasin
import TerminalSignedGeometry

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.RankTwoNeighborhood Set Filter Function
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 250000

def terminalInterval : Set ℝ := Icc ((10000:ℝ)/10001) ((10001:ℝ)/10000)
def terminalValues (p : SignedState) : Prop :=
  p 0∈terminalInterval ∧ middle (p 0) (p 1)∈terminalInterval ∧
    p 2∈terminalInterval ∧ middle (p 2) (p 3)∈terminalInterval

def profileBox (p : LogPair) : Prop :=
  Real.exp ((p.1:Col → ℝ) 0)∈terminalInterval ∧
  Real.exp ((p.1:Col → ℝ) 1)∈terminalInterval ∧
  Real.exp ((p.2:Col → ℝ) 0)∈terminalInterval ∧
  Real.exp ((p.2:Col → ℝ) 1)∈terminalInterval

lemma terminalValues_domain {p : SignedState} (hp : terminalValues p) : signedDomain p := by
  have hpos : (0:ℝ)<10000/10001 := by norm_num
  exact ⟨hpos.trans_le hp.1.1,hpos.trans_le hp.2.1.1,
    hpos.trans_le hp.2.2.1.1,hpos.trans_le hp.2.2.2.1⟩

lemma exp_neg_mem_terminal_iff (x : ℝ) :
    Real.exp (-x)∈terminalInterval ↔ |x|≤radius := by
  have hT : (0:ℝ)<10001/10000 := by norm_num
  have hI : (0:ℝ)<10000/10001 := by norm_num
  have hlogI : Real.log ((10000:ℝ)/10001)=-radius := by
    rw [show ((10000:ℝ)/10001)=terminalRatio⁻¹ by norm_num [terminalRatio],Real.log_inv]
    rfl
  have heA : Real.exp radius=terminalRatio := Real.exp_log (by norm_num [terminalRatio])
  have heNA : Real.exp (-radius)=(10000:ℝ)/10001 := by
    rw [Real.exp_neg,heA]
    norm_num [terminalRatio]
  constructor
  · intro hx
    have hlo := (Real.log_le_log_iff hI (Real.exp_pos (-x))).2 hx.1
    have hhi := (Real.log_le_log_iff (Real.exp_pos (-x)) hT).2 hx.2
    rw [hlogI,Real.log_exp] at hlo
    rw [Real.log_exp] at hhi
    change -x≤radius at hhi
    exact abs_le.2 ⟨by linarith,by linarith⟩
  · intro hx
    have h := abs_le.1 hx
    have hlo := Real.exp_le_exp.2 (show -radius≤-x by linarith)
    have hhi := Real.exp_le_exp.2 (show -x≤radius by linarith)
    rw [heNA] at hlo
    rw [heA] at hhi
    exact ⟨hlo,hhi⟩

lemma exp_mem_terminal_iff (x : ℝ) :
    Real.exp x∈terminalInterval ↔ |x|≤radius := by
  simpa only [neg_neg,abs_neg] using exp_neg_mem_terminal_iff (-x)

lemma anchor_norm_le_radius_iff (x : anchorSpace (2:Col)) :
    ‖x‖≤radius ↔ |(x:Col → ℝ) 0|≤radius ∧ |(x:Col → ℝ) 1|≤radius := by
  constructor
  · intro hx
    change ‖(x:Col → ℝ)‖≤radius at hx
    constructor
    · exact (show |(x:Col → ℝ) 0|≤‖(x:Col → ℝ)‖ by
        simpa only [Real.norm_eq_abs] using norm_le_pi_norm (x:Col → ℝ) (0:Col)).trans hx
    · exact (show |(x:Col → ℝ) 1|≤‖(x:Col → ℝ)‖ by
        simpa only [Real.norm_eq_abs] using norm_le_pi_norm (x:Col → ℝ) (1:Col)).trans hx
  · intro hx
    change ‖(x:Col → ℝ)‖≤radius
    apply (pi_norm_le_iff_of_nonneg radius_pos.le).2
    intro j
    fin_cases j
    · exact hx.1
    · exact hx.2
    · have h := x.property
      change |(x:Col → ℝ) 2|≤radius
      rw [h,abs_zero]
      exact radius_pos.le

lemma mem_logBasin_iff (p : LogPair) :
    p∈logBasin ↔ ‖p.1‖≤radius ∧ ‖p.2‖≤radius := by
  simp only [logBasin,Metric.mem_closedBall,dist_eq_norm,sub_zero,Prod.norm_def,max_le_iff]

lemma terminal_encode_iff (p : LogPair) : terminalValues (encode p) ↔ p∈logBasin := by
  unfold terminalValues
  rw [middle_encode_current,middle_encode_previous,mem_logBasin_iff,
    anchor_norm_le_radius_iff,anchor_norm_le_radius_iff]
  change (Real.exp (-(p.1:Col → ℝ) 0)∈terminalInterval ∧ _ ∧
    Real.exp (-(p.2:Col → ℝ) 0)∈terminalInterval ∧ _) ↔ _
  simp only [exp_neg_mem_terminal_iff]
  tauto

lemma profile_box_iff (p : LogPair) : profileBox p ↔ p∈logBasin := by
  unfold profileBox
  rw [mem_logBasin_iff,anchor_norm_le_radius_iff,anchor_norm_le_radius_iff]
  simp only [exp_mem_terminal_iff]
  tauto

lemma terminal_decode_mem {p : SignedState} (hp : terminalValues p) : decode p∈logBasin := by
  apply (terminal_encode_iff (decode p)).1
  rw [encode_decode (terminalValues_domain hp)]
  exact hp

/-- The literal four-free-profile interval I^4 is invariant under the actual
physical update. The anchors are exactly1 since the log coordinates lie in E. -/
theorem physical_profile_box_invariant {d : Col → ℝ} (hd : admissible d)
    {p : LogPair} (hp : profileBox p) : profileBox (dynamics d p) :=
  (profile_box_iff _).2 (actual_local_invariance hd ((profile_box_iff _).1 hp))

lemma encode_continuous : Continuous encode := by
  have hc (j : Col) : Continuous (fun p : LogPair => (p.1:Col → ℝ) j) :=
    (continuous_apply j).comp (continuous_subtype_val.comp continuous_fst)
  have hp (j : Col) : Continuous (fun p : LogPair => (p.2:Col → ℝ) j) :=
    (continuous_apply j).comp (continuous_subtype_val.comp continuous_snd)
  have hce (j : Col) : Continuous (fun p : LogPair => Real.exp (-(p.1:Col → ℝ) j)) :=
    Real.continuous_exp.comp (hc j).neg
  have hpe (j : Col) : Continuous (fun p : LogPair => Real.exp (-(p.2:Col → ℝ) j)) :=
    Real.continuous_exp.comp (hp j).neg
  apply continuous_pi
  intro j
  fin_cases j
  · exact hce 0
  · exact (hce 1).sub (((hce 0).add continuous_const).div_const 2)
  · exact hpe 0
  · exact (hpe 1).sub (((hpe 0).add continuous_const).div_const 2)

/-- The local fixed point and its basin refer to actual positive profiles in
literal I, with all physical derivative/invariance premises already derived. -/
theorem actual_profile_local_attraction {d : Col → ℝ} (hd : admissible d) :
    ∃ z : LogPair,profileBox z ∧ IsFixedPt (dynamics d) z ∧
      ∀ p,profileBox p → Tendsto (fun n => (dynamics d)^[n] p) atTop (𝓝 z) := by
  obtain ⟨_,_,z,hz,hfix,hlim,_⟩ := actual_local_basin hd
  exact ⟨z,(profile_box_iff _).2 hz,hfix,fun p hp => hlim p ((profile_box_iff _).1 hp)⟩

#print axioms physical_profile_box_invariant
#print axioms actual_profile_local_attraction
end
end BDRS.CalibrationTerminal
