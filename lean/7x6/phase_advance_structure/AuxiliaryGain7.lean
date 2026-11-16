import PosteriorBounds7
import CompactSevenCounterexample
import OriginalCycleScalars

namespace BDRS.SevenAuxiliaryGain
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle
open BDRS.CompactSeven BDRS.AuxiliaryLogDrift
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def phaseEntropy (u : Controls → ℝ) (t : Times) : ℝ := relativeEntropy c (phaseMass u t)
def phaseGauge (u : Controls → ℝ) (t : Times) : ℝ := sinkhorn K r c (phaseInput u t) 5

lemma phaseGauge_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) :
    0 < phaseGauge u t := div_pos (c_pos 5) (colDen_pos K_pos r_pos (phaseInput_pos hu t) 5)

lemma phase_equations {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) (t : Times) (j : Cols) :
    sinkhorn K r c (phaseInput u t) j = phaseGauge u t*phaseVector u (t+1) j := by
  have hh := congrFun (shooting_root_phase_equations hu hF t) j
  change sinkhorn K r c (phaseInput u t) j/phaseGauge u t = phaseVector u (t+1) j at hh
  exact ((div_eq_iff (ne_of_gt (phaseGauge_pos hu t))).1 hh).trans (mul_comm _ _)

lemma phaseEntropy_nonneg {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) :
    0 ≤ phaseEntropy u t := by
  apply relativeEntropy_nonneg c_pos (phaseMass_pos hu t)
  rw [c_sum,phaseMass_sum hu]

lemma rare_entropy_gains {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) :
    (46*Real.log 2-1)/6 < phaseEntropy u 1 ∧
      (44*Real.log 2-1)/6 < phaseEntropy u 3 ∧
      (49*Real.log 2-1)/6 < phaseEntropy u 5 := by
  have hm (t : Times) : (∑ j, c j) = ∑ j, phaseMass u t j := by rw [c_sum,phaseMass_sum hu]
  have hW := rare_center_majorities
  have hr := rare_mass_bounds
  constructor
  · have hh := rare_coordinate_entropy_lower c_pos (phaseMass_pos hu 1) (hm 1) 5 50
      (by norm_num [c]) (mass_posterior_le_row hu 1 0 5)
      (posterior_gt_half hu 1 0 5 hW.1) hr.1
    norm_num at hh
    exact hh
  · constructor
    · have hh := rare_coordinate_entropy_lower c_pos (phaseMass_pos hu 3) (hm 3) 1 48
        (by norm_num [c]) (mass_posterior_le_row hu 3 2 1)
        (posterior_gt_half hu 3 2 1 hW.2.1) hr.2.1
      norm_num at hh
      exact hh
    · have hh := rare_coordinate_entropy_lower c_pos (phaseMass_pos hu 5) (hm 5) 3 53
        (by norm_num [c]) (mass_posterior_le_row hu 5 4 3)
        (posterior_gt_half hu 5 4 3 hW.2.2) hr.2.2
      norm_num at hh
      exact hh

lemma sum_times (f : Times → ℝ) : (∑ t, f t) = f 0+f 1+f 2+f 3+f 4+f 5 := by
  norm_num [Fin.sum_univ_succ]
  ring

lemma phase_entropy_identity {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) :
    (∑ t, phaseEntropy u t) = Real.log (∏ t, phaseGauge u t) := by
  have h := periodic_cycle_entropy_identity (phaseVector u) (phaseGauge u)
    K_pos r_pos c_pos (phaseVector_pos hu) (phaseGauge_pos hu) (phase_equations hu hF)
  rw [c_sum,one_mul] at h
  exact h

/-- A kernel-checked whole-box bound on the exact scalar multiplier at every shooting root. -/
theorem phase_product_gt_two_pow_twenty_two {u : Controls → ℝ}
    (hu : ∀ h, |u h-1| ≤ radius) (hF : ∀ o, model.F u o = 0) :
    (2:ℝ)^22 < ∏ t, phaseGauge u t := by
  have hg := rare_entropy_gains hu
  have h0 := phaseEntropy_nonneg hu 0
  have h2 := phaseEntropy_nonneg hu 2
  have h4 := phaseEntropy_nonneg hu 4
  have hs := sum_times (phaseEntropy u)
  have hi := phase_entropy_identity hu hF
  have hl2 := half_le_log_two
  have hlog : 22*Real.log 2 < Real.log (∏ t, phaseGauge u t) := by linarith
  have hlogpow : Real.log ((2:ℝ)^22) = 22*Real.log 2 := by rw [Real.log_pow]; norm_num
  rw [←hlogpow] at hlog
  have hh := Real.exp_lt_exp.mpr hlog
  simpa only [Real.exp_log (by positivity : (0:ℝ) < (2:ℝ)^22),
    Real.exp_log (Finset.prod_pos (fun t _ => phaseGauge_pos hu t))] using hh

/-- The selected root is genuine; no posterior, root or multiplier bound premise remains. -/
theorem exists_root_with_large_phase_product : ∃ u : Controls → ℝ,
    (∀ h, |u h-1| ≤ radius) ∧ (∀ o, model.F u o = 0) ∧
      (2:ℝ)^22 < ∏ t, phaseGauge u t := by
  obtain ⟨u,hu,hF⟩ := exists_shooting_root
  change ∀ h, |u h-1| ≤ radius at hu
  exact ⟨u,hu,hF,phase_product_gt_two_pow_twenty_two hu hF⟩

#print axioms phase_product_gt_two_pow_twenty_two
#print axioms exists_root_with_large_phase_product
end
end BDRS.SevenAuxiliaryGain
