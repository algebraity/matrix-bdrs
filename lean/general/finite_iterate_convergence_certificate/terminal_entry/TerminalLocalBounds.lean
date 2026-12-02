import TerminalAnchoredSensitivity

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.RankTwoNeighborhood BDRS.MarginalOverlap Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

lemma coefficient_row_bound {d : Col → ℝ} (hd : admissible d) (w : Col → ℝ) (j : Fin 2) :
    (∑ h,|coefficient (kernel d) w j h|)≤(36:ℝ)/121+8*‖w‖+12*delta0 := by
  have hs := coefficient_state_difference_bound (kernel_pos (fun i => (hd i).1)) w j
  have hp := coefficient_parameter_difference_bound hd j
  have hb := base_coefficient_row_bound j
  have htri : (∑ h,|coefficient (kernel d) w j h|)≤
      (∑ h,|coefficient (kernel d) w j h-coefficient (kernel d) (fun _ => 0) j h|)+
      (∑ h,|coefficient (kernel d) (fun _ => 0) j h-coefficient base (fun _ => 0) j h|)+
      (∑ h,|coefficient base (fun _ => 0) j h|) := by
    rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro h _
    let a := coefficient (kernel d) w j h
    let b := coefficient (kernel d) (fun _ => 0) j h
    let c := coefficient base (fun _ => 0) j h
    have heq : a=(a-b)+(b-c)+c := by ring
    change |a|≤|a-b|+|b-c|+|c|
    calc
      |a|=|(a-b)+(b-c)+c| := congrArg abs heq
      _ ≤ |a-b|+|b-c|+|c| := by
        have h1 := abs_add_le (a-b) (b-c)
        have h2 := abs_add_le ((a-b)+(b-c)) c
        linarith
  linarith

lemma coefficient_local_bound {d : Col → ℝ} (hd : admissible d)
    {w : Col → ℝ} (hw : ‖w‖≤3*radius) (j : Fin 2) :
    (∑ h,|coefficient (kernel d) w j h|)<(5:ℝ)/16 := by
  have hb := coefficient_row_bound hd w j
  have ha := radius_bounds.2
  have hc := local_derivative_arithmetic
  nlinarith

def centerDen (d : Col → ℝ) (j : Col) : ℝ :=
  ∑ i,kernel d i j/((33:ℝ)/2+d i)

lemma rowDen_kernel_one (d : Col → ℝ) (i : Col) :
    rowDen (kernel d) (fun _ => 1) i=(33:ℝ)/2+d i := by
  simpa only [rowDen,mul_one] using kernel_row_sum d i

lemma centerDen_eq_actual (d : Col → ℝ) (j : Col) :
    colDen (kernel d) (fun _ => 1) (fun _ => 1) j=centerDen d j := by
  unfold colDen centerDen
  simp_rw [rowDen_kernel_one]
  apply Finset.sum_congr rfl
  intro i _
  ring

lemma centerDen_pos {d : Col → ℝ} (hd : admissible d) (j : Col) : 0<centerDen d j := by
  apply Finset.sum_pos _ Finset.univ_nonempty
  intro i _
  exact div_pos (kernel_pos (fun i => (hd i).1) i j) (by linarith [(hd i).1])

lemma centerDen_bounds {d : Col → ℝ} (hd : admissible d) (j : Col) :
    1/(1+delta0/((33:ℝ)/2))≤centerDen d j ∧
      centerDen d j≤1+delta0/((33:ℝ)/2) := by
  let s : ℝ := 33/2
  have hs : 0<s := by norm_num [s]
  have hsD : 0<s+delta0 := by linarith [delta0_pos]
  have hD : ∀ i,0<s+d i := fun i => by linarith [(hd i).1]
  have hlo : (s+d j)/(s+delta0)≤centerDen d j := by
    rw [←kernel_col_sum d j,Finset.sum_div]
    apply Finset.sum_le_sum
    intro i _
    exact div_le_div_of_nonneg_left (kernel_pos (fun i => (hd i).1) i j).le
      (hD i) (by linarith [(hd i).2])
  have hhi : centerDen d j≤(s+d j)/s := by
    rw [←kernel_col_sum d j,Finset.sum_div]
    apply Finset.sum_le_sum
    intro i _
    exact div_le_div_of_nonneg_left (kernel_pos (fun i => (hd i).1) i j).le
      hs (by linarith [(hd i).1])
  constructor
  · have hh : s/(s+delta0)≤(s+d j)/(s+delta0) :=
      (div_le_div_iff_of_pos_right hsD).2 (by linarith [(hd j).1])
    have heq : 1/(1+delta0/((33:ℝ)/2))=s/(s+delta0) := by norm_num [s,delta0]
    rw [heq]
    exact hh.trans hlo
  · have hh : (s+d j)/s≤(s+delta0)/s :=
      (div_le_div_iff_of_pos_right hs).2 (by linarith [(hd j).2])
    have heq : (s+delta0)/s=1+delta0/((33:ℝ)/2) := by norm_num [s,delta0]
    exact (hhi.trans hh).trans_eq heq

lemma ordinary_zero_apply (d : Col → ℝ) (j : Col) :
    ((ordinary d 0 : anchorSpace (2:Col)):Col → ℝ) j=
      Real.log (centerDen d 2)-Real.log (centerDen d j) := by
  change logMap (kernel d) (fun _ => 1) (fun _ => 1) (fun _ => 0) j-
    logMap (kernel d) (fun _ => 1) (fun _ => 1) (fun _ => 0) 2=_
  unfold logMap
  simp only [Real.log_one,Real.exp_zero,centerDen_eq_actual]
  ring

/-- The actual center drift is uniformly bounded by elementary log inequalities. -/
theorem actual_center_drift {d : Col → ℝ} (hd : admissible d) :
    ‖ordinary d 0‖<radius/16 := by
  let U : ℝ := 1+delta0/((33:ℝ)/2)
  have hU : 0<U := by norm_num [U,delta0]
  have hUn : 1≤U := by norm_num [U,delta0]
  have hlog : 0≤Real.log U := Real.log_nonneg hUn
  have hcomponent : ∀ j : Col,|((ordinary d 0 : anchorSpace (2:Col)):Col → ℝ) j|≤2*Real.log U := by
    intro j
    have hj := centerDen_bounds hd j
    have h2 := centerDen_bounds hd 2
    have hpj := centerDen_pos hd j
    have hp2 := centerDen_pos hd 2
    have hlu : Real.log (1/U)=-Real.log U := by simp
    have hlj : -Real.log U≤Real.log (centerDen d j) := by
      rw [←hlu]
      exact (Real.log_le_log_iff (one_div_pos.2 hU) hpj).2 hj.1
    have hlj2 : -Real.log U≤Real.log (centerDen d 2) := by
      rw [←hlu]
      exact (Real.log_le_log_iff (one_div_pos.2 hU) hp2).2 h2.1
    have huj : Real.log (centerDen d j)≤Real.log U := (Real.log_le_log_iff hpj hU).2 hj.2
    have hu2 : Real.log (centerDen d 2)≤Real.log U := (Real.log_le_log_iff hp2 hU).2 h2.2
    rw [ordinary_zero_apply]
    exact abs_le.2 ⟨by linarith,by linarith⟩
  have hn : ‖ordinary d 0‖≤2*Real.log U := by
    change ‖((ordinary d 0 : anchorSpace (2:Col)):Col → ℝ)‖≤_
    exact (pi_norm_le_iff_of_nonneg (by positivity)).2 hcomponent
  have hl : Real.log U≤delta0/((33:ℝ)/2) := by
    exact (Real.log_le_sub_one_of_pos hU).trans_eq (by dsimp [U]; ring)
  have ha := center_drift_arithmetic
  nlinarith

#print axioms coefficient_local_bound
#print axioms actual_center_drift
end
end BDRS.CalibrationTerminal
