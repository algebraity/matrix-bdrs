import ReducedFourThreeReturn

namespace BDRS.ReducedFourThree
open BDRS.ProjectiveCycle BDRS.RationalRoot Filter Metric Set
open scoped Topology Matrix.Norms.Operator NNReal ENNReal
noncomputable section

def relativePrefix : ℕ → Coordinates → Coordinates
  | 0 => id
  | n+1 => relativeStep (timeOf n) ∘ relativePrefix n

lemma phaseCoords_bound {u : Controls → ℝ} {δ : ℝ}
    (hu : ∀ h, |u h-1| ≤ δ) (t : Times) (i : State) : |phaseCoords u t i-1| ≤ δ := by
  unfold phaseCoords
  split <;> exact hu _

lemma relativePrefix_phase {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) (n : ℕ) :
    relativePrefix n (phaseCoords u 0) = phaseCoords u (timeOf n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [relativePrefix, Function.comp_apply, ih, relativeStep_phase hu hF, timeOf_succ]

lemma linear_one : asLinear (1 : RealMatrix) = ContinuousLinearMap.id ℝ Coordinates := by
  apply ContinuousLinearMap.ext
  intro v
  change (1 : RealMatrix).mulVec v = v
  simp

lemma relativePrefix_derivative {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) (n : ℕ) :
    HasStrictFDerivAt (relativePrefix n)
      (asLinear (matrixPrefix (fun t => stepJac t (phaseCoords u t)) n)) (phaseCoords u 0) := by
  induction n with
  | zero =>
    rw [relativePrefix, matrixPrefix, linear_one]
    exact hasStrictFDerivAt_id _
  | succ n ih =>
    have h := relativeStep_derivative (timeOf n) (phaseCoords_bound hu (timeOf n))
    rw [← relativePrefix_phase hu hF n] at h
    simpa only [relativePrefix, matrixPrefix, asLinear_mul, timeOf, Function.comp_def,
      relativePrefix_phase hu hF] using h.comp (phaseCoords u 0) ih

private lemma phaseCoords_neighborhood {u : Controls → ℝ}
    (hu : ∀ h, |u h-1| ≤ 1/100000000000000000000000000000000000000000000000000000000000000000) (t : Times) :
    ∀ᶠ x in 𝓝 (phaseCoords u t), inBox x := by
  filter_upwards [ball_mem_nhds (phaseCoords u t) (show 0 < radius/2 by norm_num [radius])]
    with x hx
  intro i
  have hd : |x i-phaseCoords u t i| ≤ dist x (phaseCoords u t) := by
    simpa only [dist_eq_norm, Pi.sub_apply, Real.norm_eq_abs] using
      (norm_le_pi_norm (x-phaseCoords u t) i)
  have hx' : dist x (phaseCoords u t) < radius/2 := hx
  have hb : (1/100000000000000000000000000000000000000000000000000000000000000000 : ℝ) ≤ radius/2 := by norm_num [radius]
  exact (abs_sub_le _ (phaseCoords u t i) _).trans (by linarith [phaseCoords_bound hu t i])

lemma physicalPrefix {u : Controls → ℝ} (hs : ∀ h, |u h-1| ≤ 1/100000000000000000000000000000000000000000000000000000000000000000)
    (hF : ∀ o, model.F u o = 0) (n : ℕ) :
    ∀ᶠ x in 𝓝 (phaseCoords u 0),
      (positiveStateStep K r c 2)^[n] (scaledState 0 x) =
        scaledState (timeOf n) (relativePrefix n x) := by
  have hu (h : Controls) : |u h-1| ≤ radius := (hs h).trans (by norm_num [radius])
  induction n with
  | zero => exact Filter.Eventually.of_forall (fun _ => rfl)
  | succ n ih =>
    have hc := (relativePrefix_derivative hu hF n).continuousAt.tendsto
    rw [relativePrefix_phase hu hF n] at hc
    filter_upwards [ih, hc.eventually (phaseCoords_neighborhood hs (timeOf n))] with x hx hbox
    rw [Function.iterate_succ_apply', hx, scaledState_step (timeOf n) hbox,
      timeOf_succ, relativePrefix, Function.comp_apply]

private theorem local_contraction {f : Coordinates → Coordinates} {d : Coordinates →L[ℝ] Coordinates}
    {x : Coordinates} (hd : HasStrictFDerivAt f d x) (hx : f x=x)
    (hn : ‖d‖ ≤ 8901/10000) {w : Set Coordinates} (hw : w ∈ 𝓝 x) :
    ∃ ε > 0, MapsTo f (closedBall x ε) (closedBall x ε) ∧
      LipschitzOnWith (891/1000) f (closedBall x ε) ∧ closedBall x ε ⊆ w := by
  have hn' : ‖d‖₊ < (891/1000 : ℝ≥0) := by
    exact_mod_cast (hn.trans_lt (by norm_num : (8901/10000 : ℝ) < 891/1000))
  obtain ⟨s, hs, hL⟩ := hd.exists_lipschitzOnWith_of_nnnorm_lt (891/1000) hn'
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (inter_mem hs hw)
  have hsubset : closedBall x (ε/2) ⊆ s ∩ w :=
    (closedBall_subset_ball (by linarith)).trans hsub
  have hL' := hL.mono (hsubset.trans inter_subset_left)
  refine ⟨ε/2, by positivity, ?_, hL', hsubset.trans inter_subset_right⟩
  intro y hy
  have hdist := hL'.dist_le_mul y hy x (mem_closedBall_self (by positivity))
  rw [hx] at hdist
  exact hdist.trans ((mul_le_mul_of_nonneg_left (mem_closedBall.mp hy)
    (by norm_num)).trans (by norm_num; linarith))

lemma contraction_iterates {f : Coordinates → Coordinates} {x z : Coordinates} {ε : ℝ}
    {q : ℝ≥0} (hq : q < 1) (hε : 0 < ε) (hx : f x=x) (hz : z ∈ closedBall x ε)
    (hmap : MapsTo f (closedBall x ε) (closedBall x ε))
    (hL : LipschitzOnWith q f (closedBall x ε)) :
    Tendsto (fun n => (f^[n]) z) atTop (𝓝 x) := by
  let s := closedBall x ε
  have hc : ContractingWith q (hmap.restrict f s s) :=
    ⟨hq, LipschitzWith.of_dist_le_mul fun a b =>
      hL.dist_le_mul a a.property b b.property⟩
  obtain ⟨y, hy, hyf, ht, _⟩ := hc.exists_fixedPoint' isClosed_closedBall.isComplete hmap hz
    (edist_ne_top z (f z))
  have hdist := hL.dist_le_mul y hy x (mem_closedBall_self hε.le)
  rw [hyf.eq, hx] at hdist
  have hzero : dist y x = 0 := by
    by_contra he
    have hd : 0 < dist y x := lt_of_le_of_ne dist_nonneg (Ne.symm he)
    exact (not_lt_of_ge hdist) (by
      simpa using mul_lt_mul_of_pos_right (show (q : ℝ) < 1 by exact_mod_cast hq) hd)
  rwa [dist_eq_zero.mp hzero] at ht

lemma scaledState_continuous (t : Times) : Continuous (scaledState t) := by
  have hf (o : Option State) : Continuous (factor o : Coordinates → ℝ) := by
    cases o with
    | none => exact continuous_const
    | some j => exact continuous_apply j
  exact (continuous_pi fun j => continuous_const.mul (hf (localCur j))).prodMk
    (continuous_pi fun j => continuous_const.mul (hf (localPrev j)))


def chartCoordinates (u : Controls → ℝ) : Coordinates := asLinear invChart (phaseCoords u 0)

def returnInChart (x : Coordinates) : Coordinates :=
  asLinear invChart (relativePrefix 22 (asLinear chart x))

def stateInChart (x : Coordinates) : (Cols → ℝ) × (Cols → ℝ) :=
  scaledState 0 (asLinear chart x)

lemma apply_chart_inverse (x : Coordinates) : asLinear chart (asLinear invChart x) = x := by
  change ((asLinear chart).comp (asLinear invChart)) x = x
  rw [← asLinear_mul, chart_inverse, linear_one]
  rfl

lemma apply_inv_chart_inverse (x : Coordinates) : asLinear invChart (asLinear chart x) = x := by
  change ((asLinear invChart).comp (asLinear chart)) x = x
  rw [← asLinear_mul, inv_chart_inverse, linear_one]
  rfl

lemma chartCoordinates_actual (u : Controls → ℝ) :
    asLinear chart (chartCoordinates u) = phaseCoords u 0 :=
  apply_chart_inverse _

private lemma physicalReturnInChart {u : Controls → ℝ}
    (hs : ∀ h, |u h-1| ≤ 1/100000000000000000000000000000000000000000000000000000000000000000) (hF : ∀ o, model.F u o=0) :
    ∀ᶠ x in 𝓝 (chartCoordinates u),
      (positiveStateStep K r c 2)^[22] (stateInChart x) = stateInChart (returnInChart x) := by
  have hc : Tendsto (asLinear chart) (𝓝 (chartCoordinates u))
      (𝓝 (asLinear chart (chartCoordinates u))) := (asLinear chart).continuous.continuousAt
  rw [chartCoordinates_actual] at hc
  filter_upwards [hc.eventually (physicalPrefix hs hF 22)] with x hx
  simpa only [stateInChart, returnInChart, apply_chart_inverse, show timeOf 22 = 0 by rfl] using hx

/-- The period-twenty-two root is attracting for the actual normalized BDRS state.
The twenty-two-step derivative has complex spectral radius below 0.891, and
the physical return is locally contracting in the rational chart. -/
theorem attracting_twenty_two_cycle :
    ∃ u : Controls → ℝ,
      (∀ h, |u h-1| ≤ radius) ∧ (∀ o, model.F u o=0) ∧
      (positiveStateStep K r c 2)^[22] (phaseState u 0) = phaseState u 0 ∧
      Function.Injective (fun k : Times => stateCurrent K r c 2 (phaseState u 0) k.val) ∧
      IsFourThreeCounterexample (inputMatrix u) (auxiliaryStart u) ∧
      ∃ a : RealMatrix,
        HasStrictFDerivAt (relativePrefix 22) (asLinear a) (phaseCoords u 0) ∧
        spectralRadius ℂ (complexMatrix a) < (891/1000 : ℝ≥0∞) ∧
        (∀ᶠ x in 𝓝 (chartCoordinates u),
          (positiveStateStep K r c 2)^[22] (stateInChart x) = stateInChart (returnInChart x)) ∧
        ∃ ε > 0, MapsTo returnInChart (closedBall (chartCoordinates u) ε)
          (closedBall (chartCoordinates u) ε) ∧
          LipschitzOnWith (891/1000) returnInChart (closedBall (chartCoordinates u) ε) ∧
          ∀ x ∈ closedBall (chartCoordinates u) ε,
            Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[22*n] (stateInChart x))
              atTop (𝓝 (phaseState u 0)) := by
  obtain ⟨u, hs, hF⟩ := exists_shooting_root
  have hu (h : Controls) : |u h-1| ≤ radius := (hs h).trans (by norm_num [radius])
  have ht (h : Controls) : |u h-1| ≤ 1/10^32 := (hs h).trans (by norm_num)
  let a := matrixPrefix (fun t => stepJac t (phaseCoords u t)) 22
  have hd : HasStrictFDerivAt (relativePrefix 22) (asLinear a) (phaseCoords u 0) :=
    relativePrefix_derivative hu hF 22
  have hfix : relativePrefix 22 (phaseCoords u 0)=phaseCoords u 0 := relativePrefix_phase hu hF 22
  have hbound : ‖invChart * a * chart‖ ≤ 8901/10000 :=
    return_chart_bound (fun t => stepJac_close t (phaseCoords_bound ht t))
  have hphys := physicalReturnInChart hs hF
  refine ⟨u, hu, hF, phase_state_return hu hF, state_current_phase_injective hu hF,
    four_by_three_period_twenty_two_realization hu hF, a, hd, spectral_radius_of_chart_bound hbound, hphys, ?_⟩
  have hfixChart : returnInChart (chartCoordinates u) = chartCoordinates u := by
    unfold returnInChart
    rw [chartCoordinates_actual, hfix]
    rfl
  have hderivChart : HasStrictFDerivAt returnInChart
      (asLinear (invChart * a * chart)) (chartCoordinates u) := by
    rw [← chartCoordinates_actual u] at hd
    have hi := hd.comp (chartCoordinates u) (asLinear chart).hasStrictFDerivAt
    have ho := (asLinear invChart).hasStrictFDerivAt.comp (chartCoordinates u) hi
    rw [show returnInChart = (fun x => asLinear invChart (relativePrefix 22 (asLinear chart x))) from rfl]
    simpa only [asLinear_mul, ContinuousLinearMap.comp_assoc, Function.comp_def]
      using ho
  obtain ⟨ε, hε, hmap, hL, hstep⟩ := local_contraction hderivChart hfixChart
    (by simpa only [asLinear_norm] using hbound) hphys
  refine ⟨ε, hε, hmap, hL, ?_⟩
  intro x hx
  have hstep' (z : Coordinates) (hz : z ∈ closedBall (chartCoordinates u) ε) :
      (positiveStateStep K r c 2)^[22] (stateInChart z) = stateInChart (returnInChart z) :=
    hstep hz
  have hiter (n : ℕ) :
      ((positiveStateStep K r c 2)^[22])^[n] (stateInChart x) =
        stateInChart ((returnInChart^[n]) x) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, hstep' _ (hmap.iterate n hx), Function.iterate_succ_apply']
  have hcontinuous : Continuous (stateInChart) :=
    (scaledState_continuous 0).comp (asLinear chart).continuous
  have hstate : stateInChart (chartCoordinates u) = phaseState u 0 := by
    unfold stateInChart
    rw [chartCoordinates_actual, scaledState_phase]
  simpa only [Function.iterate_mul, hiter, Function.comp_def, hstate] using
    hcontinuous.continuousAt.tendsto.comp (contraction_iterates (by norm_num) hε hfixChart hx hmap hL)

#print axioms attracting_twenty_two_cycle
end
end BDRS.ReducedFourThree
