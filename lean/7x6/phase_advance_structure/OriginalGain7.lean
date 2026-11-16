import AuxiliaryGain7
import OriginalAuxiliaryGain

namespace BDRS.SevenAuxiliaryGain
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle Filter
open BDRS.CompactSeven BDRS.AuxiliaryLogDrift
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The natural-number profile starts with previous phase five and current phase zero. -/
def naturalProfile (u : Controls → ℝ) (n : ℕ) : Cols → ℝ := phaseVector u (timeOf (n+5))
def naturalGauge (u : Controls → ℝ) (n : ℕ) : ℝ := phaseGauge u (timeOf n)
def inputMatrix (u : Controls → ℝ) (i : Rows) (j : Cols) : ℝ := K i j*phaseVector u 0 j
def inputAuxiliary (u : Controls → ℝ) (j : Cols) : ℝ := phaseVector u 0 j/phaseVector u 5 j

lemma timeOf_add_six (n : ℕ) : timeOf (n+6) = timeOf n := by
  apply Fin.ext
  dsimp [timeOf]
  omega

lemma timeOf_previous (n : ℕ) : timeOf (n+5) = timeOf n-1 := by
  have hh : timeOf (n+5)+1 = timeOf n := by
    rw [←timeOf_succ,show n+5+1 = n+6 by omega,timeOf_add_six]
  calc
    timeOf (n+5) = (timeOf (n+5)+1)-1 := (add_sub_cancel_right _ _).symm
    _ = timeOf n-1 := by rw [hh]

lemma naturalProfile_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) :
    ∀ n j, 0 < naturalProfile u n j := fun n j => phaseVector_pos hu _ j

lemma naturalProfile_current (u : Controls → ℝ) (n : ℕ) :
    naturalProfile u (n+1) = phaseVector u (timeOf n) := by
  unfold naturalProfile
  rw [show n+1+5 = n+6 by omega,timeOf_add_six]

lemma naturalProfile_previous (u : Controls → ℝ) (n : ℕ) :
    naturalProfile u n = phaseVector u (timeOf n-1) := by
  unfold naturalProfile
  rw [timeOf_previous]

lemma naturalProfile_next (u : Controls → ℝ) (n : ℕ) :
    naturalProfile u (n+2) = phaseVector u (timeOf n+1) := by
  rw [show n+2 = (n+1)+1 by omega,naturalProfile_current,timeOf_succ]

lemma naturalProfile_periodic (u : Controls → ℝ) (n : ℕ) :
    naturalProfile u (n+6) = naturalProfile u n := by
  unfold naturalProfile
  rw [show n+6+5 = (n+5)+6 by omega,timeOf_add_six]

lemma natural_extrap (u : Controls → ℝ) (n : ℕ) :
    extrap (naturalProfile u) n = phaseInput u (timeOf n) := by
  funext j
  unfold extrap
  rw [naturalProfile_current,naturalProfile_previous]
  rfl

lemma natural_recurrence {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) (n : ℕ) (j : Cols) :
    sinkhorn K r c (extrap (naturalProfile u) n) j =
      naturalGauge u n*naturalProfile u (n+2) j := by
  rw [natural_extrap,naturalProfile_next]
  exact phase_equations hu hF _ _

lemma natural_seed (u : Controls → ℝ) :
    seed K (naturalProfile u) = (inputMatrix u,inputAuxiliary u) := by
  rfl

lemma natural_multiplier (u : Controls → ℝ) :
    multiplierPrefix (naturalGauge u) 6 = ∏ t, phaseGauge u t := by
  norm_num [multiplierPrefix,naturalGauge,Finset.prod_range_succ,Fin.prod_univ_succ,timeOf]
  ring

lemma inputMatrix_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) :
    ∀ i j, 0 < inputMatrix u i j := fun i j => mul_pos (K_pos i j) (phaseVector_pos hu 0 j)
lemma inputAuxiliary_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) :
    ∀ j, 0 < inputAuxiliary u j := fun j =>
      div_pos (phaseVector_pos hu 0 j) (phaseVector_pos hu 5 j)

/-- The multiplier is attached to literal original auxiliaries, including the initial start. -/
theorem original_six_step_multiplier {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) :
    ∀ n j, ((bdrsStep r c)^[n+6] (inputMatrix u,inputAuxiliary u)).2 j =
      (∏ t, phaseGauge u t)*((bdrsStep r c)^[n] (inputMatrix u,inputAuxiliary u)).2 j := by
  intro n j
  cases n with
  | zero =>
      have hh := original_auxiliary_prefix (lam := naturalGauge u) K_pos r_pos (naturalProfile_pos hu)
        (fun n => phaseGauge_pos hu _) (natural_recurrence hu hF) 5 j
      rw [natural_seed,natural_multiplier] at hh
      simpa [naturalProfile,timeOf,inputAuxiliary,mul_div_assoc] using hh
  | succ n =>
      have hh := original_auxiliary_cycle_multiplier (lam := naturalGauge u) K_pos r_pos (naturalProfile_pos hu)
        (fun n => phaseGauge_pos hu _) (natural_recurrence hu hF) (naturalProfile_periodic u) n j
      rw [natural_seed,natural_multiplier] at hh
      simpa only [Nat.add_assoc] using hh

/-- Every literal coordinate grows by more than two to the twenty-two per six original steps. -/
theorem original_six_step_growth {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) :
    ∀ n j, (2:ℝ)^22*((bdrsStep r c)^[n] (inputMatrix u,inputAuxiliary u)).2 j <
      ((bdrsStep r c)^[n+6] (inputMatrix u,inputAuxiliary u)).2 j := by
  intro n j
  have hp := (original_orbit_positive (inputMatrix_pos hu) r_pos c_pos (inputAuxiliary_pos hu) n).2 j
  rw [original_six_step_multiplier hu hF]
  exact mul_lt_mul_of_pos_right (phase_product_gt_two_pow_twenty_two hu hF) hp

/-- One proved original seven-by-six matrix cycle and its exact, rapidly growing literal auxiliaries. -/
theorem seven_by_six_counterexample_with_auxiliary_growth :
    ∃ M : Rows → Cols → ℝ, ∃ v : Cols → ℝ, ∃ L : ℝ,
      (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧
      (∀ i, 0 < r i) ∧ (∀ j, 0 < c j) ∧ (∑ i, r i = 1) ∧ (∑ j, c j = 1) ∧
      (2:ℝ)^22 < L ∧
      (∀ n, ((bdrsStep r c)^[n+7] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) ∧
      Function.Injective (fun k : Times => ((bdrsStep r c)^[k.val+1] (M,v)).1) ∧
      (∀ d, 0 < d →
        (∀ n, ((bdrsStep r c)^[n+d+1] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) → 6 ≤ d) ∧
      (¬ ∃ A : Rows → Cols → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 A)) ∧
      (∀ n j, ((bdrsStep r c)^[n+6] (M,v)).2 j = L*((bdrsStep r c)^[n] (M,v)).2 j) ∧
      (∀ n j, (2:ℝ)^22*((bdrsStep r c)^[n] (M,v)).2 j <
        ((bdrsStep r c)^[n+6] (M,v)).2 j) := by
  obtain ⟨u,hu,hF⟩ := exists_shooting_root
  change ∀ h, |u h-1| ≤ radius at hu
  have hh := distinct_normalized_state_root_realization 5 K_pos r_pos c_pos
    (phaseVector_pos hu 0) (phaseVector_pos hu (0-1))
    (phaseVector_last u 0) (phaseVector_last u (0-1)) (by norm_num : 2 ≤ 6)
    (phase_state_return hu hF) (state_current_phase_injective hu hF)
  dsimp only [phaseState] at hh
  have hpair : ((fun i j => K i j*phaseVector u 0 j),
      (fun j => phaseVector u 0 j/phaseVector u (0-1) j)) =
      (inputMatrix u,inputAuxiliary u) := rfl
  rw [hpair] at hh
  change (∀ i j, 0 < inputMatrix u i j) ∧ (∀ j, 0 < inputAuxiliary u j) ∧ _ at hh
  refine ⟨inputMatrix u,inputAuxiliary u,∏ t, phaseGauge u t,
    hh.1,hh.2.1,r_pos,c_pos,r_sum,c_sum,phase_product_gt_two_pow_twenty_two hu hF,
    ?_,hh.2.2.2.1,hh.2.2.2.2.1,hh.2.2.2.2.2,
    original_six_step_multiplier hu hF,original_six_step_growth hu hF⟩
  simpa only [inputMatrix,inputAuxiliary,show (0:Times)-1 = 5 by rfl,
    show ∀ n : ℕ, n+6+1 = n+7 by intro n; omega] using hh.2.2.1

#print axioms original_six_step_multiplier
#print axioms original_six_step_growth
#print axioms seven_by_six_counterexample_with_auxiliary_growth
end
end BDRS.SevenAuxiliaryGain
