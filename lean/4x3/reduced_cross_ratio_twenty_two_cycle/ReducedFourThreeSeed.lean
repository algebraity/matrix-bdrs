import ReducedFourThreeBasin

namespace BDRS.ReducedFourThree
open BDRS.ProjectiveCycle BDRS.ProjectiveReduction BDRS.RationalRoot BDRS.Cycle Filter Metric Set
open scoped Topology BigOperators Matrix.Norms.Operator ENNReal
noncomputable section

def seedValue (i : State) : ℝ := (seedNum i : ℝ)/seedDen i
def seedPair : (Cols → ℝ) × (Cols → ℝ) :=
  (fun j => factor (localCur j) seedValue, fun j => factor (localPrev j) seedValue)

def rationalInput : Rows → Cols → ℝ := fun i j => K i j*seedPair.1 j
def rationalAuxiliary : Cols → ℝ := fun j => seedPair.1 j/seedPair.2 j

private def seedTime (i : State) : Times := if i.val < 2 then 0 else 0-1
private def seedColumn (i : State) : Cols := ⟨i.val%2, by omega⟩
def seedRelative (i : State) : ℝ := seedValue i / center (seedTime i) (seedColumn i)

private theorem seedNum_pos : ∀ i : State, 0 < seedNum i := by decide +kernel
private theorem seedDen_pos : ∀ i : State, 0 < seedDen i := by decide +kernel

private theorem seed_integer_close : ∀ i : State,
    10^90 * |(seedNum i : ℤ)*(centerDen (seedTime i) (seedColumn i) : ℤ) -
      (seedDen i : ℤ)*(centerNum (seedTime i) (seedColumn i) : ℤ)| ≤
      (seedDen i : ℤ)*(centerNum (seedTime i) (seedColumn i) : ℤ) := by
  decide +kernel

private lemma seed_relative_close (i : State) : |seedRelative i-1| ≤ 1/10^90 := by
  have hsd : 0 < (seedDen i : ℝ) := by exact_mod_cast seedDen_pos i
  have hcn : 0 < (centerNum (seedTime i) (seedColumn i) : ℝ) := by
    exact_mod_cast centerNum_pos (seedTime i) (seedColumn i)
  have hcd : 0 < (centerDen (seedTime i) (seedColumn i) : ℝ) := by
    exact_mod_cast centerDen_pos (seedTime i) (seedColumn i)
  have hh : (10 : ℝ)^90 * |(seedNum i : ℝ)*(centerDen (seedTime i) (seedColumn i) : ℝ) -
      (seedDen i : ℝ)*(centerNum (seedTime i) (seedColumn i) : ℝ)| ≤
      (seedDen i : ℝ)*(centerNum (seedTime i) (seedColumn i) : ℝ) := by
    exact_mod_cast seed_integer_close i
  have he : seedRelative i-1 =
      ((seedNum i : ℝ)*(centerDen (seedTime i) (seedColumn i) : ℝ) -
        (seedDen i : ℝ)*(centerNum (seedTime i) (seedColumn i) : ℝ)) /
      ((seedDen i : ℝ)*(centerNum (seedTime i) (seedColumn i) : ℝ)) := by
    unfold seedRelative seedValue center
    field_simp [hsd.ne', hcn.ne', hcd.ne']
  rw [he, abs_div, abs_of_pos (mul_pos hsd hcn)]
  apply (div_le_iff₀ (mul_pos hsd hcn)).2
  calc
    _ ≤ ((seedDen i : ℝ)*(centerNum (seedTime i) (seedColumn i) : ℝ))/10^90 :=
      (le_div_iff₀ (by norm_num : (0:ℝ) < 10^90)).2 (by simpa only [mul_comm] using hh)
    _ = _ := by ring

private lemma seed_pair_actual : scaledState 0 seedRelative = seedPair := by
  apply Prod.ext <;> funext j <;> by_cases hj : j.val < 2
  · simp only [scaledState, seedPair, localCur, dite_eq_left hj, factor, seedRelative]
    have ht : seedTime (first ⟨j.val,hj⟩) = 0 := by
      unfold seedTime
      exact ite_eq_left hj
    have hc : seedColumn (first ⟨j.val,hj⟩) = j := by
      apply Fin.ext
      simpa [seedColumn, first] using Nat.mod_eq_of_lt hj
    rw [ht, hc]
    field_simp [(center_pos 0 j).ne']
  · have h : j=2 := by apply Fin.ext; omega
    subst j
    simp [scaledState, seedPair, localCur, factor, center_last]
  · simp only [scaledState, seedPair, localPrev, dite_eq_left hj, factor, seedRelative]
    have ht : seedTime (second ⟨j.val,hj⟩) = 0-1 := by
      unfold seedTime
      apply ite_eq_right
      dsimp [second]
      omega
    have hc : seedColumn (second ⟨j.val,hj⟩) = j := by
      apply Fin.ext
      dsimp [seedColumn, second]
      omega
    rw [ht, hc, ← mul_div_assoc]
    exact (div_eq_iff (center_pos (0-1) j).ne').2 (mul_comm _ _)
  · have h : j=2 := by apply Fin.ext; omega
    subst j
    simp [scaledState, seedPair, localPrev, factor, center_last]

private lemma seedValue_pos (i : State) : 0 < seedValue i := by
  apply div_pos
  · exact_mod_cast seedNum_pos i
  · exact_mod_cast seedDen_pos i

lemma seedPair_pos : (∀ j, 0 < seedPair.1 j) ∧ (∀ j, 0 < seedPair.2 j) := by
  have h (o : Option State) : 0 < factor o seedValue := by
    cases o with
    | none => norm_num [factor]
    | some i => exact seedValue_pos i
  exact ⟨fun j => h (localCur j), fun j => h (localPrev j)⟩

def seedInChart : Coordinates := asLinear invChart seedRelative

private lemma seed_in_ball {u : Controls → ℝ} (hs : ∀ h, |u h-1| ≤ 1/10^65) :
    seedInChart ∈ closedBall (chartCoordinates u) basinRadius := by
  have hd : dist seedRelative (phaseCoords u 0) ≤ 1/10^90+1/10^65 := by
    rw [dist_eq_norm, pi_norm_le_iff_of_nonneg (by positivity)]
    intro i
    simp only [Pi.sub_apply, Real.norm_eq_abs]
    exact (abs_sub_le _ 1 _).trans (add_le_add (seed_relative_close i)
      (by simpa only [abs_sub_comm] using phaseCoords_bound hs 0 i))
  apply mem_closedBall.mpr
  apply ((asLinear invChart).dist_le_opNorm _ _).trans
  rw [asLinear_norm]
  exact (mul_le_mul inv_chart_norm hd dist_nonneg (by norm_num)).trans (by norm_num [basinRadius])

private lemma stateInChart_seed : stateInChart seedInChart = seedPair := by
  unfold stateInChart seedInChart
  rw [apply_chart_inverse, seed_pair_actual]

/-- The exact rational seed from the interval certificate belongs to the Lean-certified basin. -/
theorem rational_seed_attracted :
    ∃ u : Controls → ℝ, (∀ h, |u h-1| ≤ 1/10^65) ∧ (∀ o, model.F u o=0) ∧
      seedInChart ∈ closedBall (chartCoordinates u) basinRadius ∧
      ∀ t : Times, Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[22*n+t.val] seedPair)
        atTop (𝓝 (phaseState u t)) := by
  obtain ⟨u, hs, hF⟩ := exists_shooting_root
  have hs' : ∀ h, |u h-1| ≤ 1/10^65 := by simpa only [show (10:ℝ)^65 = 100000000000000000000000000000000000000000000000000000000000000000 by norm_num] using hs
  have hseed := seed_in_ball hs'
  refine ⟨u, hs', hF, hseed, fun t => ?_⟩
  simpa only [stateInChart_seed] using state_converges_from_ball hs' hF hseed t

/-- One exact shooting root witnesses the original counterexample, the spectral bound,
the invariant return ball, and membership of the given rational seed. -/
theorem certified_attracting_twenty_two_cycle :
    ∃ (u : Controls → ℝ) (a : RealMatrix),
      (∀ h, |u h-1| ≤ 1/10^65) ∧ (∀ o, model.F u o = 0) ∧
      IsFourThreeCounterexample (inputMatrix u) (auxiliaryStart u) ∧
      HasStrictFDerivAt (relativePrefix 22) (asLinear a) (phaseCoords u 0) ∧
      spectralRadius ℂ (complexMatrix a) < (891/1000 : ℝ≥0∞) ∧
      MapsTo returnInChart (closedBall (chartCoordinates u) basinRadius)
        (closedBall (chartCoordinates u) basinRadius) ∧
      LipschitzOnWith (999/1000) returnInChart (closedBall (chartCoordinates u) basinRadius) ∧
      seedInChart ∈ closedBall (chartCoordinates u) basinRadius ∧
      ∀ x ∈ closedBall (chartCoordinates u) basinRadius, ∀ t : Times,
        Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[22*n+t.val] (stateInChart x))
          atTop (𝓝 (phaseState u t)) := by
  obtain ⟨u, hs, hF⟩ := exists_shooting_root
  have hs' : ∀ h, |u h-1| ≤ 1/10^65 := by simpa only [show (10:ℝ)^65 = 100000000000000000000000000000000000000000000000000000000000000000 by norm_num] using hs
  have hu (h : Controls) : |u h-1| ≤ radius := (hs' h).trans (by norm_num [radius])
  have ht (h : Controls) : |u h-1| ≤ 1/10^32 := (hs' h).trans (by norm_num)
  have hd := relativePrefix_derivative hu hF 22
  have hρ := spectral_radius_of_chart_bound (return_chart_bound
    (fun t => stepJac_close t (phaseCoords_bound ht t)))
  obtain ⟨hm, hL⟩ := invariant_return_ball hs' hF
  exact ⟨u, _, hs', hF, four_by_three_period_twenty_two_realization hu hF,
    hd, hρ, hm, hL, seed_in_ball hs', fun _ hx t => state_converges_from_ball hs' hF hx t⟩

#print axioms rational_seed_attracted
#print axioms certified_attracting_twenty_two_cycle
end
end BDRS.ReducedFourThree
