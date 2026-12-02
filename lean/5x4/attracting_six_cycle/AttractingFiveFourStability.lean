import AttractingFiveFourReturn

namespace BDRS.AttractingFiveFour
open BDRS.ProjectiveCycle BDRS.RationalRoot Filter Metric Set
open scoped Topology Matrix.Norms.Operator NNReal ENNReal
noncomputable section

def relativePrefix : ℕ → Coordinates → Coordinates
  | 0 => id
  | n+1 => relativeStep (timeOf n) ∘ relativePrefix n

private lemma phaseCoords_bound {u : Controls → ℝ} {δ : ℝ}
    (hu : ∀ h, |u h-1| ≤ δ) (t : Times) (i : State) : |phaseCoords u t i-1| ≤ δ := by
  unfold phaseCoords
  split <;> exact hu _

private lemma relativePrefix_phase {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) (n : ℕ) :
    relativePrefix n (phaseCoords u 0) = phaseCoords u (timeOf n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [relativePrefix, Function.comp_apply, ih, relativeStep_phase hu hF, timeOf_succ]

private lemma linear_one : asLinear (1 : RealMatrix) = ContinuousLinearMap.id ℝ Coordinates := by
  apply ContinuousLinearMap.ext
  intro v
  change (1 : RealMatrix).mulVec v = v
  simp

private lemma relativePrefix_derivative {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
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
    (hu : ∀ h, |u h-1| ≤ 1/1000000000000000000000000) (t : Times) :
    ∀ᶠ x in 𝓝 (phaseCoords u t), inBox x := by
  filter_upwards [ball_mem_nhds (phaseCoords u t) (show 0 < radius/2 by norm_num [radius])]
    with x hx
  intro i
  have hd : |x i-phaseCoords u t i| ≤ dist x (phaseCoords u t) := by
    simpa only [dist_eq_norm, Pi.sub_apply, Real.norm_eq_abs] using
      (norm_le_pi_norm (x-phaseCoords u t) i)
  have hx' : dist x (phaseCoords u t) < radius/2 := hx
  have hb : (1/1000000000000000000000000 : ℝ) ≤ radius/2 := by norm_num [radius]
  exact (abs_sub_le _ (phaseCoords u t i) _).trans (by linarith [phaseCoords_bound hu t i])

private lemma physicalPrefix {u : Controls → ℝ} (hs : ∀ h, |u h-1| ≤ 1/1000000000000000000000000)
    (hF : ∀ o, model.F u o = 0) (n : ℕ) :
    ∀ᶠ x in 𝓝 (phaseCoords u 0),
      (positiveStateStep K r c 3)^[n] (scaledState 0 x) =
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

private lemma relativePrefix_add_period (n : ℕ) :
    relativePrefix (n+6) = relativePrefix n ∘ relativePrefix 6 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show n+1+6 = n+6+1 by omega]
    change relativeStep (timeOf (n+6)) ∘ relativePrefix (n+6) =
      (relativeStep (timeOf n) ∘ relativePrefix n) ∘ relativePrefix 6
    rw [ih, Function.comp_assoc,
      show timeOf (n+6) = timeOf n from Fin.ext (by change (n+6)%6 = n%6; omega)]

private lemma relativePrefix_mul_period (n : ℕ) :
    relativePrefix (6*n) = (relativePrefix 6)^[n] := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.mul_succ, relativePrefix_add_period, ih, Function.iterate_succ]

private lemma strict_derivative_iterate {f : Coordinates → Coordinates} {a : RealMatrix}
    {x : Coordinates} (h : HasStrictFDerivAt f (asLinear a) x) (hx : f x=x) (n : ℕ) :
    HasStrictFDerivAt (f^[n]) (asLinear (a^n)) x := by
  induction n with
  | zero => simpa only [Function.iterate_zero, pow_zero, linear_one] using hasStrictFDerivAt_id x
  | succ n ih =>
    have he : (f^[n]) x = x := (show Function.IsFixedPt f x from hx).iterate n
    have h' : HasStrictFDerivAt f (asLinear a) ((f^[n]) x) := by rw [he]; exact h
    simpa only [Function.iterate_succ', pow_succ', asLinear_mul, Function.comp_def] using
      h'.comp x ih

private theorem local_contraction {f : Coordinates → Coordinates} {d : Coordinates →L[ℝ] Coordinates}
    {x : Coordinates} (hd : HasStrictFDerivAt f d x) (hx : f x=x)
    (hn : ‖d‖ ≤ 7563/10000) {w : Set Coordinates} (hw : w ∈ 𝓝 x) :
    ∃ ε > 0, MapsTo f (closedBall x ε) (closedBall x ε) ∧
      LipschitzOnWith (4/5) f (closedBall x ε) ∧ closedBall x ε ⊆ w := by
  have hn' : ‖d‖₊ < (4/5 : ℝ≥0) := by
    exact_mod_cast (hn.trans_lt (by norm_num : (7563/10000 : ℝ) < 4/5))
  obtain ⟨s, hs, hL⟩ := hd.exists_lipschitzOnWith_of_nnnorm_lt (4/5) hn'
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

private lemma contraction_iterates {f : Coordinates → Coordinates} {x z : Coordinates} {ε : ℝ}
    (hε : 0 < ε) (hx : f x=x) (hz : z ∈ closedBall x ε)
    (hmap : MapsTo f (closedBall x ε) (closedBall x ε))
    (hL : LipschitzOnWith (4/5) f (closedBall x ε)) :
    Tendsto (fun n => (f^[n]) z) atTop (𝓝 x) := by
  let s := closedBall x ε
  have hc : ContractingWith (4/5) (hmap.restrict f s s) :=
    ⟨by norm_num, LipschitzWith.of_dist_le_mul fun a b =>
      hL.dist_le_mul a a.property b b.property⟩
  obtain ⟨y, hy, hyf, ht, _⟩ := hc.exists_fixedPoint' isClosed_closedBall.isComplete hmap hz
    (edist_ne_top z (f z))
  have hdist := hL.dist_le_mul y hy x (mem_closedBall_self hε.le)
  rw [hyf.eq, hx] at hdist
  have hzero : dist y x = 0 := by
    norm_num at hdist
    linarith [dist_nonneg (x := y) (y := x)]
  rwa [dist_eq_zero.mp hzero] at ht

private lemma scaledState_continuous (t : Times) : Continuous (scaledState t) := by
  have hf (o : Option State) : Continuous (factor o : Coordinates → ℝ) := by
    cases o with
    | none => exact continuous_const
    | some j => exact continuous_apply j
  exact (continuous_pi fun j => continuous_const.mul (hf (localCur j))).prodMk
    (continuous_pi fun j => continuous_const.mul (hf (localPrev j)))

/-- At the attracting 5×4 root the six-step derivative has complex spectral
radius below 0.966. A neighborhood is invariant and contracting under eight
repeats of the six-step return. The local charts agree with the original
normalized BDRS pair update. -/
theorem attracting_six_cycle :
    ∃ u : Controls → ℝ,
      (∀ h, |u h-1| ≤ radius) ∧ (∀ o, model.F u o=0) ∧
      (positiveStateStep K r c 3)^[6] (phaseState u 0) = phaseState u 0 ∧
      Function.Injective (fun k : Times => stateCurrent K r c 3 (phaseState u 0) k.val) ∧
      ∃ a : RealMatrix,
        HasStrictFDerivAt (relativePrefix 6) (asLinear a) (phaseCoords u 0) ∧
        spectralRadius ℂ (complexMatrix a) < (483/500 : ℝ≥0∞) ∧
        (∀ᶠ x in 𝓝 (phaseCoords u 0), (positiveStateStep K r c 3)^[6] (scaledState 0 x) =
          scaledState 0 (relativePrefix 6 x)) ∧
        ∃ ε > 0, MapsTo ((relativePrefix 6)^[8]) (closedBall (phaseCoords u 0) ε)
          (closedBall (phaseCoords u 0) ε) ∧
          LipschitzOnWith (4/5) ((relativePrefix 6)^[8]) (closedBall (phaseCoords u 0) ε) ∧
          ∀ x ∈ closedBall (phaseCoords u 0) ε,
            Tendsto (fun n : ℕ => (positiveStateStep K r c 3)^[48*n] (scaledState 0 x))
              atTop (𝓝 (phaseState u 0)) := by
  obtain ⟨u, hs, hF⟩ := exists_shooting_root
  have hu (h : Controls) : |u h-1| ≤ radius := (hs h).trans (by norm_num [radius])
  let a := matrixPrefix (fun t => stepJac t (phaseCoords u t)) 6
  have hd : HasStrictFDerivAt (relativePrefix 6) (asLinear a) (phaseCoords u 0) :=
    relativePrefix_derivative hu hF 6
  have hfix : relativePrefix 6 (phaseCoords u 0)=phaseCoords u 0 := relativePrefix_phase hu hF 6
  have hpow : ‖a^8‖ ≤ 7563/10000 :=
    return_power_bound (fun t => stepJac_close t (phaseCoords_bound hu t))
  refine ⟨u, hu, hF, phase_state_return hu hF, state_current_phase_injective hu hF,
    a, hd, spectral_radius_of_power_bound hpow, physicalPrefix hs hF 6, ?_⟩
  have hphys : ∀ᶠ x in 𝓝 (phaseCoords u 0),
      (positiveStateStep K r c 3)^[48] (scaledState 0 x) =
        scaledState 0 (((relativePrefix 6)^[8]) x) := by
    simpa only [show timeOf 48 = 0 by rfl, relativePrefix_mul_period 8] using physicalPrefix hs hF 48
  have hfix8 := (show Function.IsFixedPt (relativePrefix 6) (phaseCoords u 0) from hfix).iterate 8
  obtain ⟨ε, hε, hmap, hL, hstep⟩ := local_contraction (strict_derivative_iterate hd hfix 8) hfix8
    (by simpa only [asLinear_norm] using hpow) hphys
  refine ⟨ε, hε, hmap, hL, ?_⟩
  intro x hx
  let f := (relativePrefix 6)^[8]
  have hstep' (z : Coordinates) (hz : z ∈ closedBall (phaseCoords u 0) ε) :
      (positiveStateStep K r c 3)^[48] (scaledState 0 z) = scaledState 0 (f z) := hstep hz
  have hiter (n : ℕ) :
      ((positiveStateStep K r c 3)^[48])^[n] (scaledState 0 x) = scaledState 0 ((f^[n]) x) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, hstep' _ (hmap.iterate n hx), Function.iterate_succ_apply']
  simpa only [Function.iterate_mul, hiter, Function.comp_def, scaledState_phase] using
    (scaledState_continuous 0).continuousAt.tendsto.comp (contraction_iterates hε hfix8 hx hmap hL)

#print axioms attracting_six_cycle
end
end BDRS.AttractingFiveFour
