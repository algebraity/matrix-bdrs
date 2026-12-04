import ReducedFourThreeStability
import ReducedFourThreeWideBounds
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.ReducedFourThree
open BDRS.ProjectiveCycle Filter Metric Set
open scoped Topology Matrix.Norms.Operator NNReal ENNReal
noncomputable section

def basinRadius : ℝ := 1/10^10

private lemma basinStepBound (t : Times) {x : Coordinates}
    (hx : ∀ h, |x h-1| ≤ 413/10^12) :
    ‖stepJac t x-approxStep t‖ ≤ 133/10^7 :=
  (stepJac_variation t hx (by norm_num) (by norm_num)).trans (by norm_num)

private lemma basinRadius_pos : 0 < basinRadius := by norm_num [basinRadius]

private lemma prefix_derivative_on_box {x : Coordinates} (n : ℕ) (hn : n ≤ 22)
    (hx : ∀ k < n, inBox (relativePrefix k x)) :
    HasStrictFDerivAt (relativePrefix n)
      (asLinear (matrixPrefix (fun t => stepJac t (relativePrefix t.val x)) n)) x := by
  induction n with
  | zero =>
    rw [relativePrefix, matrixPrefix, linear_one]
    exact hasStrictFDerivAt_id _
  | succ n ih =>
    have hd := relativeStep_derivative (timeOf n) (hx n (by omega))
    have hi := ih (by omega) (fun k hk => hx k (by omega))
    have ht : (timeOf n).val = n := Nat.mod_eq_of_lt (by omega)
    change HasStrictFDerivAt (relativePrefix (n+1))
      (asLinear (stepJac (timeOf n) (relativePrefix (timeOf n).val x) *
        matrixPrefix (fun t => stepJac t (relativePrefix t.val x)) n)) x
    rw [ht, asLinear_mul]
    simpa only [relativePrefix, Function.comp_def] using hd.comp x hi

private lemma prefix_on_chart_derivative (n : ℕ) (hn : n ≤ 22) (x : Coordinates)
    (hx : ∀ k < n, ∀ h, |relativePrefix k (asLinear chart x) h-1| ≤ 413/10^12) :
    HasStrictFDerivAt (fun y => relativePrefix n (asLinear chart y))
      (asLinear (matrixPrefix
        (fun t => stepJac t (relativePrefix t.val (asLinear chart x))) n * chart)) x := by
  have hd := prefix_derivative_on_box (x := asLinear chart x) n hn
    (fun k hk h => (hx k hk h).trans (by norm_num [radius]))
  simpa only [asLinear_mul, Function.comp_def] using hd.comp x (asLinear chart).hasStrictFDerivAt

private lemma chart_prefix_tube {u : Controls → ℝ} (hs : ∀ h, |u h-1| ≤ 1/10^65)
    (hF : ∀ o, model.F u o = 0) (n : ℕ) (hn : n ≤ 22) :
    ∀ x ∈ closedBall (chartCoordinates u) basinRadius,
      ∀ h, |relativePrefix n (asLinear chart x) h-1| ≤ 413/10^12 := by
  have hu (h : Controls) : |u h-1| ≤ radius := (hs h).trans (by norm_num [radius])
  induction n using Nat.strong_induction_on with
  | h n ih =>
    let g := fun x => relativePrefix n (asLinear chart x)
    have hd (x : Coordinates) (hx : x ∈ closedBall (chartCoordinates u) basinRadius) :=
      prefix_on_chart_derivative n hn x (fun k hk => ih k hk (by omega) x hx)
    have hL : LipschitzOnWith (411/100) g (closedBall (chartCoordinates u) basinRadius) := by
      apply Convex.lipschitzOnWith_of_nnnorm_fderiv_le (𝕜 := ℝ)
      · exact fun x hx => (hd x hx).differentiableAt
      · intro x hx
        rw [(hd x hx).hasFDerivAt.fderiv]
        have hh := wide_prefix_chart_norm
          (fun t => stepJac t (relativePrefix t.val (asLinear chart x))) n hn
          (fun j hj => by
            have ht : (stepTime j).val = j := Nat.mod_eq_of_lt (by omega)
            apply basinStepBound
            simpa only [ht] using ih j hj (by omega) x hx)
        have hnorm : ‖asLinear (matrixPrefix
            (fun t => stepJac t (relativePrefix t.val (asLinear chart x))) n * chart)‖ ≤ 411/100 :=
          (asLinear_norm _).trans_le hh
        exact_mod_cast hnorm
      · exact convex_closedBall _ _
    have hzero : g (chartCoordinates u) = phaseCoords u (timeOf n) := by
      unfold g
      rw [chartCoordinates_actual, relativePrefix_phase hu hF]
    intro x hx i
    have hdist := hL.dist_le_mul x hx (chartCoordinates u) (mem_closedBall_self basinRadius_pos.le)
    rw [hzero] at hdist
    have hcoord : |g x i-phaseCoords u (timeOf n) i| ≤ dist (g x) (phaseCoords u (timeOf n)) := by
      simpa only [dist_eq_norm, Pi.sub_apply, Real.norm_eq_abs] using
        norm_le_pi_norm (g x-phaseCoords u (timeOf n)) i
    exact (abs_sub_le _ (phaseCoords u (timeOf n) i) _).trans
      ((add_le_add (hcoord.trans (hdist.trans
        (mul_le_mul_of_nonneg_left (mem_closedBall.mp hx) (by norm_num))))
        (phaseCoords_bound hs _ _)).trans (by norm_num [basinRadius]))

private lemma chart_prefix_box {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/10^65) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) basinRadius)
    (n : ℕ) (hn : n ≤ 22) : inBox (relativePrefix n (asLinear chart x)) :=
  fun h => (chart_prefix_tube hs hF n hn x hx h).trans (by norm_num [radius])

private lemma chart_return_derivative {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/10^65) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) basinRadius) :
    ∃ d : Coordinates →L[ℝ] Coordinates,
      HasStrictFDerivAt returnInChart d x ∧ ‖d‖ ≤ 999/1000 := by
  let y := asLinear chart x
  let m := fun t : Times => stepJac t (relativePrefix t.val y)
  have hd := prefix_derivative_on_box (x := y) 22 (by omega)
    (fun k hk => chart_prefix_box hs hF hx k (by omega))
  refine ⟨asLinear (invChart * matrixPrefix m 22 * chart), ?_, ?_⟩
  · have hi := hd.comp x (asLinear chart).hasStrictFDerivAt
    have ho := (asLinear invChart).hasStrictFDerivAt.comp x hi
    rw [show returnInChart = (fun x => asLinear invChart (relativePrefix 22 (asLinear chart x))) from rfl]
    simpa only [m, asLinear_mul, ContinuousLinearMap.comp_assoc,
      Function.comp_def] using ho
  · rw [asLinear_norm]
    exact wide_return_chart_bound (fun t => basinStepBound t
      (chart_prefix_tube hs hF t.val t.isLt.le x hx))

private lemma physical_prefix_on_ball {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/10^65) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) basinRadius)
    (n : ℕ) (hn : n ≤ 22) :
    (positiveStateStep K r c 2)^[n] (stateInChart x) =
      scaledState (timeOf n) (relativePrefix n (asLinear chart x)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih (by omega),
      scaledState_step (timeOf n) (chart_prefix_box hs hF hx n (by omega)),
      timeOf_succ, relativePrefix, Function.comp_apply]

private lemma physical_return_on_ball {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/10^65) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) basinRadius) :
    (positiveStateStep K r c 2)^[22] (stateInChart x) = stateInChart (returnInChart x) := by
  simpa only [stateInChart, returnInChart, apply_chart_inverse, show timeOf 22 = 0 by rfl]
    using physical_prefix_on_ball hs hF hx 22 le_rfl

private lemma fixed_chart {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/10^65) (hF : ∀ o, model.F u o = 0) :
    returnInChart (chartCoordinates u) = chartCoordinates u := by
  have hu (h : Controls) : |u h-1| ≤ radius := (hs h).trans (by norm_num [radius])
  unfold returnInChart
  rw [chartCoordinates_actual, relativePrefix_phase hu hF, show timeOf 22 = 0 by rfl]
  rfl

/-- An explicit invariant ball for the actual return, with the same rational chart as the
spectral certificate. -/
theorem invariant_return_ball {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/10^65) (hF : ∀ o, model.F u o = 0) :
    MapsTo returnInChart (closedBall (chartCoordinates u) basinRadius)
      (closedBall (chartCoordinates u) basinRadius) ∧
    LipschitzOnWith (999/1000) returnInChart (closedBall (chartCoordinates u) basinRadius) := by
  have hL : LipschitzOnWith (999/1000) returnInChart
      (closedBall (chartCoordinates u) basinRadius) := by
    apply Convex.lipschitzOnWith_of_nnnorm_fderiv_le (𝕜 := ℝ)
    · intro x hx
      obtain ⟨d, hd, _⟩ := chart_return_derivative hs hF hx
      exact hd.differentiableAt
    · intro x hx
      obtain ⟨d, hd, hnorm⟩ := chart_return_derivative hs hF hx
      rw [hd.hasFDerivAt.fderiv]
      exact_mod_cast hnorm
    · exact convex_closedBall _ _
  refine ⟨?_, hL⟩
  intro x hx
  have hh := hL.dist_le_mul x hx (chartCoordinates u) (mem_closedBall_self basinRadius_pos.le)
  rw [fixed_chart hs hF] at hh
  exact mem_closedBall.mpr (hh.trans ((mul_le_mul_of_nonneg_left (mem_closedBall.mp hx)
    (by norm_num)).trans (by norm_num; linarith [basinRadius_pos])))

/-- Every starting state in the certified ball approaches all twenty-two phases. -/
theorem state_converges_from_ball {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/10^65) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) basinRadius) (t : Times) :
    Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[22*n+t.val] (stateInChart x))
      atTop (𝓝 (phaseState u t)) := by
  have hu (h : Controls) : |u h-1| ≤ radius := (hs h).trans (by norm_num [radius])
  obtain ⟨hmap, hL⟩ := invariant_return_ball hs hF
  have hiter (n : ℕ) :
      ((positiveStateStep K r c 2)^[22])^[n] (stateInChart x) =
        stateInChart ((returnInChart^[n]) x) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, physical_return_on_ball hs hF (hmap.iterate n hx),
        Function.iterate_succ_apply']
  have hphase (n : ℕ) :
      (positiveStateStep K r c 2)^[22*n+t.val] (stateInChart x) =
        scaledState t (relativePrefix t.val (asLinear chart ((returnInChart^[n]) x))) := by
    rw [show 22*n+t.val = t.val+22*n by omega, Function.iterate_add_apply,
      Function.iterate_mul, hiter, physical_prefix_on_ball hs hF (hmap.iterate n hx) t.val t.isLt.le,
      timeOf_val]
  let G := fun y => scaledState t (relativePrefix t.val (asLinear chart y))
  have hc : ContinuousAt G (chartCoordinates u) := by
    have hx₀ := mem_closedBall_self (x := chartCoordinates u) basinRadius_pos.le
    have hp := prefix_on_chart_derivative t.val t.isLt.le (chartCoordinates u)
      (fun k hk => chart_prefix_tube hs hF k (by omega) (chartCoordinates u) hx₀)
    exact (scaledState_continuous t).continuousAt.comp hp.continuousAt
  have hG : G (chartCoordinates u) = phaseState u t := by
    unfold G
    rw [chartCoordinates_actual, relativePrefix_phase hu hF, timeOf_val, scaledState_phase]
  have ht := contraction_iterates (by norm_num) basinRadius_pos (fixed_chart hs hF) hx hmap hL
  simpa only [Function.comp_def, G, ← hphase, hG] using hc.tendsto.comp ht

/-- The specified ball is contained in the basin of the period-twenty-two cycle. -/
theorem reduced_four_three_basin :
    ∃ u : Controls → ℝ, (∀ h, |u h-1| ≤ 1/10^65) ∧ (∀ o, model.F u o = 0) ∧
      MapsTo returnInChart (closedBall (chartCoordinates u) basinRadius)
        (closedBall (chartCoordinates u) basinRadius) ∧
      LipschitzOnWith (999/1000) returnInChart (closedBall (chartCoordinates u) basinRadius) ∧
      ∀ x ∈ closedBall (chartCoordinates u) basinRadius, ∀ t : Times,
        Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[22*n+t.val] (stateInChart x))
          atTop (𝓝 (phaseState u t)) := by
  obtain ⟨u, hs, hF⟩ := exists_shooting_root
  have hs' : ∀ h, |u h-1| ≤ 1/10^65 := by simpa only [show (10:ℝ)^65 = 100000000000000000000000000000000000000000000000000000000000000000 by norm_num] using hs
  obtain ⟨hm, hL⟩ := invariant_return_ball hs' hF
  exact ⟨u, hs', hF, hm, hL, fun _ hx t => state_converges_from_ball hs' hF hx t⟩

#print axioms reduced_four_three_basin
end
end BDRS.ReducedFourThree
