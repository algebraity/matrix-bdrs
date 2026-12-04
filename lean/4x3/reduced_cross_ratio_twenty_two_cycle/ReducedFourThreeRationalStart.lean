import ReducedFourThreeSeed

namespace BDRS.ReducedFourThree
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle Filter
open scoped Topology
noncomputable section

private def stateOutput (s : (Cols → ℝ) × (Cols → ℝ)) : Rows → Cols → ℝ :=
  scaledOutput K r c (fun j => (s.1 j)^2/s.2 j)

private lemma actual_output_at {s : (Cols → ℝ) × (Cols → ℝ)}
    (hp : ∀ j, 0 < s.1 j) (hq : ∀ j, 0 < s.2 j) (n : ℕ) :
    ((bdrsStep r c)^[n+1]
      (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j)).1 =
      stateOutput ((positiveStateStep K r c 2)^[n] s) := by
  obtain ⟨lam, hpos, hrec⟩ := stateProfile_projective_recurrence 2 K_pos r_pos c_pos hp hq
  have hh := projective_original_matrix K_pos r_pos
    (stateProfile_pos 2 K_pos r_pos c_pos hp hq) hpos hrec n
  rw [stateProfile_seed, extrap_eq, stateProfile_succ] at hh
  exact hh

private lemma state_output_tendsto {s : ℕ → (Cols → ℝ) × (Cols → ℝ)}
    {q : (Cols → ℝ) × (Cols → ℝ)} (hs : Tendsto s atTop (𝓝 q))
    (hcur : ∀ j, 0 < q.1 j) (hprev : ∀ j, 0 < q.2 j) :
    Tendsto (fun n => stateOutput (s n)) atTop (𝓝 (stateOutput q)) := by
  have hp : ∀ j, 0 < (q.1 j)^2/q.2 j :=
    fun j => div_pos (sq_pos_of_pos (hcur j)) (hprev j)
  have hz (j : Cols) : Tendsto (fun n => ((s n).1 j)^2/(s n).2 j)
      atTop (𝓝 ((q.1 j)^2/q.2 j)) := by
    have hu := ((continuous_apply j).comp continuous_fst).continuousAt.tendsto.comp hs
    have hv := ((continuous_apply j).comp continuous_snd).continuousAt.tendsto.comp hs
    exact (hu.pow 2).div hv (hprev j).ne'
  exact output_tendsto hz (fun i => (rowDen_pos K_pos hp i).ne')
    (fun j => (colDen_pos K_pos r_pos hp j).ne')

/-- All twenty-two original matrix subsequences from the exact rational input
approach distinct phases of the attracting cycle. -/
theorem rational_start_counterexample :
    (∀ i j, 0 < rationalInput i j) ∧ (∀ j, 0 < rationalAuxiliary j) ∧
    CrossRatioBounds rationalInput ∧
    ∃ L : Times → Rows → Cols → ℝ, Function.Injective L ∧
      (∀ t : Times, Tendsto
        (fun n : ℕ => ((bdrsStep r c)^[22*n+t.val+1] (rationalInput,rationalAuxiliary)).1)
        atTop (𝓝 (L t))) ∧
      ¬ ∃ M : Rows → Cols → ℝ, Tendsto
        (fun n : ℕ => ((bdrsStep r c)^[n] (rationalInput,rationalAuxiliary)).1) atTop (𝓝 M) := by
  obtain ⟨u, hs, hF, _, hlimit⟩ := rational_seed_attracted
  have hu (h : Controls) : |u h-1| ≤ radius := (hs h).trans (by norm_num [radius])
  let L := fun t : Times => stateOutput (phaseState u t)
  have hroot := four_by_three_period_twenty_two_realization hu hF
  have heq (t : Times) :
      ((bdrsStep r c)^[t.val+1] (inputMatrix u,auxiliaryStart u)).1 = L t := by
    have hh := actual_output_at (s := phaseState u 0)
      (phaseVector_pos hu 0) (phaseVector_pos hu (0-1)) t.val
    change ((bdrsStep r c)^[t.val+1] (inputMatrix u,auxiliaryStart u)).1 =
      stateOutput ((positiveStateStep K r c 2)^[t.val] (phaseState u 0)) at hh
    rw [phase_state_iterate hu hF, timeOf_val] at hh
    exact hh
  have hinj : Function.Injective L := fun a b h => hroot.2.2.2.2.2.2.2.2.1
    ((heq a).trans (h.trans (heq b).symm))
  have hlim (t : Times) : Tendsto
      (fun n : ℕ => ((bdrsStep r c)^[22*n+t.val+1] (rationalInput,rationalAuxiliary)).1)
      atTop (𝓝 (L t)) := by
    have hh := state_output_tendsto (hlimit t) (phaseVector_pos hu t) (phaseVector_pos hu (t-1))
    have he (n : ℕ) :
        ((bdrsStep r c)^[22*n+t.val+1] (rationalInput,rationalAuxiliary)).1 =
          stateOutput ((positiveStateStep K r c 2)^[22*n+t.val] seedPair) :=
      actual_output_at (s := seedPair) seedPair_pos.1 seedPair_pos.2 (22*n+t.val)
    simpa only [← he, L] using hh
  refine ⟨fun i j => mul_pos (K_pos i j) (seedPair_pos.1 j),
    fun j => div_pos (seedPair_pos.1 j) (seedPair_pos.2 j),
    kernel_column_scaling_contrast seedPair_pos.1, L, hinj, hlim, ?_⟩
  rintro ⟨M, hM⟩
  have ht (t : Times) : Tendsto (fun n : ℕ => 22*n+t.val+1) atTop atTop := by
    refine tendsto_atTop.2 fun b => eventually_atTop.2 ⟨b, fun n hn => ?_⟩
    omega
  have hvalue (t : Times) : L t = M := tendsto_nhds_unique (hlim t) (hM.comp (ht t))
  have hzero : (0 : Times) = 1 := hinj ((hvalue 0).trans (hvalue 1).symm)
  exact (by decide : (0 : Times) ≠ 1) hzero

#print axioms rational_start_counterexample
end
end BDRS.ReducedFourThree
