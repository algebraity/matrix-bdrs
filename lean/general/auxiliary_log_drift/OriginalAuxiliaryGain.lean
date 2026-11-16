import AuxiliaryLogGain

namespace BDRS.AuxiliaryLogDrift
open BDRS.Cycle
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma original_step_positive {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) :
    (∀ i j, 0 < matrixUpdate X r c v i j) ∧ (∀ j, 0 < colUpdate X r c v j) := by
  refine ⟨?_,colUpdate_pos hX hr hc hv⟩
  intro i j
  exact mul_pos (mul_pos (div_pos (hr i) (rowDen_pos hX hv i)) (hX i j))
    (colUpdate_pos hX hr hc hv j)

/-- Every matrix and literal auxiliary produced by a valid original start stays positive. -/
theorem original_orbit_positive {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) :
    ∀ n, (∀ i j, 0 < ((bdrsStep r c)^[n] (X,v)).1 i j) ∧
      (∀ j, 0 < ((bdrsStep r c)^[n] (X,v)).2 j) := by
  intro n
  induction n with
  | zero => exact ⟨hX,hv⟩
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact original_step_positive ih.1 hr hc ih.2

/-- Exact KL gain at EVERY actual original iteration from any positive matrix/start. -/
theorem original_orbit_log_gain {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) (n : ℕ) :
    logMean c ((bdrsStep r c)^[n+1] (X,v)).2-logMean c ((bdrsStep r c)^[n] (X,v)).2 =
      relativeEntropy c (auxiliaryMass ((bdrsStep r c)^[n] (X,v)).1 r
        ((bdrsStep r c)^[n] (X,v)).2)/(∑ j, c j) := by
  have hp := original_orbit_positive hX hr hc hv n
  simpa only [Function.iterate_succ_apply',bdrsStep] using
    original_step_log_gain hp.1 hr hc hp.2

/-- The exact unrenormalized auxiliary log mean is monotone for every original start. -/
theorem original_orbit_log_mean_monotone {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j)
    (hmass : ∑ i, r i = ∑ j, c j) :
    Monotone (fun n : ℕ => logMean c ((bdrsStep r c)^[n] (X,v)).2) := by
  apply monotone_nat_of_le_succ
  intro n
  have hp := original_orbit_positive hX hr hc hv n
  simpa only [Function.iterate_succ_apply',bdrsStep] using
    original_step_log_mean_nondec hp.1 hr hc hp.2 hmass

/-- Equality in any gain means literal consecutive auxiliaries are identical. -/
theorem original_orbit_log_mean_eq_iff {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j)
    (hmass : ∑ i, r i = ∑ j, c j) (n : ℕ) :
    logMean c ((bdrsStep r c)^[n+1] (X,v)).2 = logMean c ((bdrsStep r c)^[n] (X,v)).2 ↔
      ((bdrsStep r c)^[n+1] (X,v)).2 = ((bdrsStep r c)^[n] (X,v)).2 := by
  have hp := original_orbit_positive hX hr hc hv n
  simpa only [Function.iterate_succ_apply',bdrsStep] using
    original_step_log_mean_eq_iff hp.1 hr hc hp.2 hmass

#print axioms original_orbit_log_gain
#print axioms original_orbit_log_mean_monotone
#print axioms original_orbit_log_mean_eq_iff
end
end BDRS.AuxiliaryLogDrift
