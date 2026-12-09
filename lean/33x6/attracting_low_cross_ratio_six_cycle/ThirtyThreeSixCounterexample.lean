import ThirtyThreeSixPhysical
import ThirtyThreeSixContrast
import PositiveStateRealization

namespace BDRS.ThirtyThreeSix
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle Filter
open scoped BigOperators Topology
noncomputable section
set_option maxRecDepth 100000

def phaseState (u : Controls → ℝ) (t : Times) : (Cols → ℝ) × (Cols → ℝ) :=
  (phaseVector u t, phaseVector u (t-1))

def timeOf (n : ℕ) : Times := ⟨n%6, by omega⟩
lemma timeOf_succ (n : ℕ) : timeOf (n+1) = timeOf n+1 := by
  apply Fin.ext
  change (n+1)%6 = (n%6+1)%6
  omega
lemma timeOf_val (k : Times) : timeOf k.val = k := by
  apply Fin.ext
  simp [timeOf, Nat.mod_eq_of_lt k.isLt]

lemma phase_state_step {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) (t : Times) :
    positiveStateStep K r c 5 (phaseState u t) = phaseState u (t+1) := by
  apply Prod.ext
  · exact shooting_root_phase_equations hu hF t
  · change phaseVector u t = phaseVector u ((t+1)-1)
    rw [add_sub_cancel_right]

lemma phase_state_iterate {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) :
    ∀ n : ℕ, (positiveStateStep K r c 5)^[n] (phaseState u 0) = phaseState u (timeOf n) := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [Function.iterate_succ_apply', ih, phase_state_step hu hF]
      congr 1
      exact (timeOf_succ n).symm

lemma phase_state_return {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) :
    (positiveStateStep K r c 5)^[6] (phaseState u 0) = phaseState u 0 := by
  simpa only [show timeOf 6 = 0 by rfl] using phase_state_iterate hu hF 6

lemma rational_gap {a b da db M : ℝ} (hda : 0 < da) (hdb : 0 < db) (hM : 0 < M)
    (hgap : b*(M+1)*da < a*(M-1)*db) :
    (b/db)*(1+1/M) < (a/da)*(1-1/M) := by
  have hid : (a/da)*(1-1/M)-(b/db)*(1+1/M) =
      (a*(M-1)*db-b*(M+1)*da)/(da*db*M) := by
    field_simp [ne_of_gt hda, ne_of_gt hdb, ne_of_gt hM]
  apply sub_pos.mp
  rw [hid]
  exact div_pos (sub_pos.mpr hgap) (by positivity)

lemma center_phase_gaps (a b : Times) (hne : a ≠ b) :
    center b 0*(1+radius) < center a 0*(1-radius) ∨
      center a 0*(1+radius) < center b 0*(1-radius) := by
  obtain hg | hg := phase_gaps a b hne
  · left
    apply rational_gap (by exact_mod_cast centerDen_pos a 0)
      (by exact_mod_cast centerDen_pos b 0) (by norm_num : (0:ℝ) < 100000000000000000000)
    norm_num at hg ⊢
    exact_mod_cast hg
  · right
    apply rational_gap (by exact_mod_cast centerDen_pos b 0)
      (by exact_mod_cast centerDen_pos a 0) (by norm_num : (0:ℝ) < 100000000000000000000)
    norm_num at hg ⊢
    exact_mod_cast hg

lemma phaseVector_bounds {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) :
    center t 0*(1-radius) ≤ phaseVector u t 0 ∧
      phaseVector u t 0 ≤ center t 0*(1+radius) := by
  have hb := abs_le.mp (hu (slot t 0))
  have he : phaseVector u t 0 = center t 0*u (slot t 0) := by
    rfl
  rw [he]
  have hc := center_pos t 0
  constructor <;> nlinarith

lemma phaseVector_injective {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) :
    Function.Injective (phaseVector u) := by
  intro a b he
  by_contra hne
  have hg := center_phase_gaps a b hne
  have ha := phaseVector_bounds hu a
  have hb := phaseVector_bounds hu b
  have hh := congrFun he 0
  cases hg <;> linarith

lemma state_current_phase_injective {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) :
    Function.Injective (fun k : Times => stateCurrent K r c 5 (phaseState u 0) k.val) := by
  have hcurrent (k : Times) : stateCurrent K r c 5 (phaseState u 0) k.val = phaseVector u k := by
    unfold stateCurrent
    rw [phase_state_iterate hu hF]
    rw [timeOf_val]
    rfl
  intro a b he
  change stateCurrent K r c 5 (phaseState u 0) a.val =
    stateCurrent K r c 5 (phaseState u 0) b.val at he
  rw [hcurrent, hcurrent] at he
  exact phaseVector_injective hu he

/-- The original BDRS start reconstructed from a certified shooting root. -/
def inputMatrix (u : Controls → ℝ) : Rows → Cols → ℝ :=
  fun i j => K i j * phaseVector u 0 j

def auxiliaryStart (u : Controls → ℝ) : Cols → ℝ :=
  fun j => phaseVector u 0 j / phaseVector u (0-1) j

/-- Positive input and marginals, exact contrast bounds, and a nonconvergent
original matrix history of least tail period six. -/
def IsThirtyThreeSixCounterexample (M : Rows → Cols → ℝ) (v : Cols → ℝ) : Prop :=
    (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧ CrossRatioBounds M ∧
    (∀ i, 0 < r i) ∧ (∀ j, 0 < c j) ∧ (∑ i, r i = 1) ∧ (∑ j, c j = 1) ∧
    (∀ n, ((bdrsStep r c)^[n+7] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) ∧
    Function.Injective (fun k : Times => ((bdrsStep r c)^[k.val+1] (M,v)).1) ∧
    (∀ d, 0 < d →
      (∀ n, ((bdrsStep r c)^[n+d+1] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) → 6 ≤ d) ∧
    ¬ ∃ L : Rows → Cols → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L)

theorem thirty_three_by_six_period_six_realization {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) : IsThirtyThreeSixCounterexample (inputMatrix u) (auxiliaryStart u) := by
  have h := distinct_normalized_state_root_realization 5 K_pos r_pos c_pos
    (phaseVector_pos hu 0) (phaseVector_pos hu (0-1))
    (phaseVector_last u 0) (phaseVector_last u (0-1)) (by norm_num : 2 ≤ 6)
    (phase_state_return hu hF) (state_current_phase_injective hu hF)
  dsimp only [phaseState] at h
  unfold IsThirtyThreeSixCounterexample inputMatrix auxiliaryStart
  refine ⟨h.1, h.2.1, kernel_column_scaling_contrast (phaseVector_pos hu 0),
    r_pos, c_pos, r_sum, c_sum, ?_, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩
  simpa only [inputMatrix, auxiliaryStart, show ∀ n : ℕ, n+6+1 = n+7 by intro n; omega] using h.2.2.1

theorem thirty_three_by_six_period_six_counterexample :
    ∃ M : Rows → Cols → ℝ, ∃ v : Cols → ℝ, IsThirtyThreeSixCounterexample M v := by
  obtain ⟨u, hsmall, hF⟩ := exists_shooting_root
  have hu (h : Controls) : |u h-1| ≤ radius := (hsmall h).trans (by norm_num [radius])
  exact ⟨inputMatrix u, auxiliaryStart u, thirty_three_by_six_period_six_realization hu hF⟩

#print axioms thirty_three_by_six_period_six_counterexample
end
end BDRS.ThirtyThreeSix
