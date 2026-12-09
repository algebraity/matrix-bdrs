import ThirtyThreeSixStability
import AttractingLifts

/-!
# The 33×6 example as an attracting counterexample in normalized log coordinates

The stability proof `attracting_six_cycle` works with positive states `(cur, prev)` of
`positiveStateStep K r c 5` in a rational chart. Here its chart bound is transferred to the
shape-independent predicate `BDRS.Attracting.IsAttractingCounterexample`, which is stated for
the normalized log state map `Φ(a, b) = (P₀ b, P₀ N(2b - a))` of the input matrix
`M = K diag(w)`, `w = phaseVector u 0`.

The map `toLog (cur, prev) = (P₀(log prev - log w), P₀(log cur - log w))` conjugates
`positiveStateStep K r c 5` to `Φ`. With `ψ = toLog ∘ scaledState 0` and the explicit smooth map
`χ` satisfying `ψ ∘ χ = P₀ × P₀`, the derivative `D` of `Φ^[6]` at the cycle point satisfies
`D^k = Dψ ∘ A^k ∘ Dχ` for `k ≥ 1`, where `A` is the derivative of the return map in the
original coordinates. The certified chart bound `‖chart⁻¹ A chart‖ ≤ 7911/10000` then gives
`‖D^k‖ ≤ C (7911/10000)^k`.
-/

namespace BDRS.ThirtyThreeSix
open BDRS.Cycle BDRS.ProjectiveCycle BDRS.ProjectiveReduction BDRS.RationalRoot Filter Set
open scoped Topology BigOperators Matrix.Norms.Operator
noncomputable section

/-! ## The conjugacy to the normalized log state map -/

/-- The scaling `w` of the input matrix `M = K diag(w)`. -/
def wv (u : Controls → ℝ) : Cols → ℝ := phaseVector u 0

/-- Normalized log coordinates of a positive state `(cur, prev)`. -/
def toLog (u : Controls → ℝ) (x : (Cols → ℝ) × (Cols → ℝ)) : Attracting.LogState Cols :=
  (Attracting.meanZero (fun j => Real.log (x.2 j) - Real.log (wv u j)),
   Attracting.meanZero (fun j => Real.log (x.1 j) - Real.log (wv u j)))

section
variable {u : Controls → ℝ} (hu : ∀ h, |u h - 1| ≤ radius)
include hu

lemma wv_pos (j : Cols) : 0 < wv u j := phaseVector_pos hu 0 j

lemma inputMatrix_pos : ∀ i j, 0 < inputMatrix u i j :=
  fun i j => mul_pos (K_pos i j) (wv_pos hu j)

lemma sinkhorn_input {z : Cols → ℝ} (hz : ∀ j, 0 < z j) (j : Cols) :
    sinkhorn (inputMatrix u) r c (fun j => z j / wv u j) j =
      sinkhorn K r c z j / wv u j := by
  have hw := wv_pos hu
  have hrow : ∀ i, rowDen (inputMatrix u) (fun j => z j / wv u j) i = rowDen K z i := by
    intro i; unfold rowDen inputMatrix
    apply Finset.sum_congr rfl; intro h _
    have := (hw h).ne'
    simp only [wv] at this ⊢
    field_simp
  unfold sinkhorn colDen
  simp only [hrow]
  have he : ∑ i, inputMatrix u i j * (r i / rowDen K z i) =
      wv u j * ∑ i, K i j * (r i / rowDen K z i) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; unfold inputMatrix wv; ring
  rw [he]
  have hC := (colDen_pos (fun i j => K_pos i j) r_pos hz j).ne'
  unfold colDen at hC
  field_simp

lemma toLog_conj {x : (Cols → ℝ) × (Cols → ℝ)} (hcur : ∀ j, 0 < x.1 j) (hprev : ∀ j, 0 < x.2 j) :
    Attracting.stateMap (inputMatrix u) r c (toLog u x) =
      toLog u (positiveStateStep K r c 5 x) := by
  have hw := wv_pos hu
  have hM := inputMatrix_pos hu
  set z : Cols → ℝ := fun j => (x.1 j) ^ 2 / x.2 j with hz_def
  have hz : ∀ j, 0 < z j := fun j => div_pos (pow_pos (hcur j) 2) (hprev j)
  have hS : ∀ j, 0 < sinkhorn K r c z j := fun j => div_pos (c_pos j) (colDen_pos K_pos r_pos hz j)
  obtain ⟨t1, h1⟩ := Attracting.ex_add (fun j => Real.log (x.2 j) - Real.log (wv u j))
  obtain ⟨t2, h2⟩ := Attracting.ex_add (fun j => Real.log (x.1 j) - Real.log (wv u j))
  unfold toLog Attracting.stateMap positiveStateStep
  simp only
  refine Prod.ext ?_ ?_
  · simp only [Attracting.meanZero_meanZero]
  · simp only
    rw [h1, h2]
    have harg : (fun j => 2 * (Real.log (x.1 j) - Real.log (wv u j) + t2) -
        (Real.log (x.2 j) - Real.log (wv u j) + t1)) =
        fun j => Real.log (z j / wv u j) + (2 * t2 - t1) := by
      funext j
      rw [Real.log_div (hz j).ne' (hw j).ne', hz_def]
      simp only
      rw [Real.log_div (pow_pos (hcur j) 2).ne' (hprev j).ne', Real.log_pow]
      push_cast; ring
    rw [harg, Attracting.logSinkhorn_add_const hM r_pos c_pos,
      Attracting.meanZero_add_const,
      Attracting.logSinkhorn_log hM r_pos c_pos (fun j => div_pos (hz j) (hw j))]
    simp only [sinkhorn_input hu hz]
    have he : (fun j => Real.log (sinkhorn K r c z j / wv u j)) =
        fun j => (Real.log (BDRS.ProjectiveReduction.normalize 5 (sinkhorn K r c z) j) - Real.log (wv u j)) +
          Real.log (sinkhorn K r c z 5) := by
      funext j
      unfold BDRS.ProjectiveReduction.normalize
      rw [Real.log_div (hS j).ne' (hw j).ne', Real.log_div (hS j).ne' (hS 5).ne']
      ring
    rw [he, Attracting.meanZero_add_const]

lemma toLog_conj_iterate {x : (Cols → ℝ) × (Cols → ℝ)} (hcur : ∀ j, 0 < x.1 j)
    (hprev : ∀ j, 0 < x.2 j) (n : ℕ) :
    (Attracting.stateMap (inputMatrix u) r c)^[n] (toLog u x) =
      toLog u ((positiveStateStep K r c 5)^[n] x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    have hpos := positiveStateStep_pos (K := K) (r := r) (c := c) (s := x) 5 K_pos r_pos c_pos
      hcur hprev
    rw [Function.iterate_succ_apply, toLog_conj hu hcur hprev, ih hpos.1 hpos.2,
      Function.iterate_succ_apply]

end

/-! ## Smoothness of the coordinate maps -/

lemma factor_differentiable (o : Option State) :
    Differentiable ℝ (fun x : Coordinates => factor o x) := by
  cases o with
  | none => exact differentiable_const _
  | some k => exact differentiable_apply k

lemma scaledState_differentiable (t : Times) : Differentiable ℝ (scaledState t) := by
  unfold scaledState
  exact (differentiable_pi.2 fun j => (factor_differentiable _).const_mul _).prodMk
    (differentiable_pi.2 fun j => (factor_differentiable _).const_mul _)

lemma toLog_differentiableAt (u : Controls → ℝ) {x : (Cols → ℝ) × (Cols → ℝ)}
    (hcur : ∀ j, 0 < x.1 j) (hprev : ∀ j, 0 < x.2 j) : DifferentiableAt ℝ (toLog u) x := by
  have h1 : DifferentiableAt ℝ (fun y : (Cols → ℝ) × (Cols → ℝ) =>
      fun j => Real.log (y.2 j) - Real.log (wv u j)) x := by
    rw [differentiableAt_pi]; intro j
    have hc : DifferentiableAt ℝ (fun y : (Cols → ℝ) × (Cols → ℝ) => y.2 j) x := by fun_prop
    exact (hc.log (hprev j).ne').sub_const _
  have h2 : DifferentiableAt ℝ (fun y : (Cols → ℝ) × (Cols → ℝ) =>
      fun j => Real.log (y.1 j) - Real.log (wv u j)) x := by
    rw [differentiableAt_pi]; intro j
    have hc : DifferentiableAt ℝ (fun y : (Cols → ℝ) × (Cols → ℝ) => y.1 j) x := by fun_prop
    exact (hc.log (hcur j).ne').sub_const _
  exact ((Attracting.meanZeroL (J := Cols)).differentiableAt.comp x h1).prodMk
    ((Attracting.meanZeroL (J := Cols)).differentiableAt.comp x h2)

/-- A smooth right inverse of `ψ = toLog ∘ scaledState 0` modulo constants. -/
def chi (u : Controls → ℝ) (s : Attracting.LogState Cols) : Coordinates := fun i =>
  if h : i.val < 5 then
    wv u ⟨i.val, by omega⟩ * Real.exp (s.2 ⟨i.val, by omega⟩ - s.2 5) / center 0 ⟨i.val, by omega⟩
  else
    wv u ⟨i.val - 5, by omega⟩ * Real.exp (s.1 ⟨i.val - 5, by omega⟩ - s.1 5) /
      center (0 - 1) ⟨i.val - 5, by omega⟩

lemma chi_differentiable (u : Controls → ℝ) : Differentiable ℝ (chi u) := by
  apply differentiable_pi.2
  intro i
  unfold chi
  by_cases h : i.val < 5
  · simp only [h, dite_true]; fun_prop
  · simp only [h, dite_false]; fun_prop

/-- The cycle point in normalized log coordinates. -/
def sStar (u : Controls → ℝ) : Attracting.LogState Cols := toLog u (scaledState 0 (phaseCoords u 0))

lemma meanZero_diff (x : Cols → ℝ) (j k : Cols) :
    Attracting.meanZero x j - Attracting.meanZero x k = x j - x k := by
  unfold Attracting.meanZero; ring

private lemma second_index (j : Fin 5) :
    (⟨(second j).val - 5, by dsimp [second]; omega⟩ : Cols) = ⟨j.val, by omega⟩ := by
  apply Fin.ext
  dsimp [second]
  omega

lemma chi_first (u : Controls → ℝ) (s : Attracting.LogState Cols) (j : Fin 5) :
    chi u s (first j) = wv u ⟨j.val, by omega⟩ * Real.exp (s.2 ⟨j.val, by omega⟩ - s.2 5) /
      center 0 ⟨j.val, by omega⟩ := by
  unfold chi
  rw [dite_eq_left (show (first j).val < 5 from j.isLt)]
  rfl

lemma chi_second (u : Controls → ℝ) (s : Attracting.LogState Cols) (j : Fin 5) :
    chi u s (second j) = wv u ⟨j.val, by omega⟩ * Real.exp (s.1 ⟨j.val, by omega⟩ - s.1 5) /
      center (0 - 1) ⟨j.val, by omega⟩ := by
  unfold chi
  rw [dite_eq_right (show ¬ (second j).val < 5 by dsimp [second]; omega), second_index]

lemma localCur_free {j : Cols} (hj : j.val < 5) : localCur j = some (first ⟨j.val, hj⟩) := by
  simp only [localCur, dite_eq_left hj]

lemma localPrev_free {j : Cols} (hj : j.val < 5) : localPrev j = some (second ⟨j.val, hj⟩) := by
  simp only [localPrev, dite_eq_left hj]

lemma localCur_last {j : Cols} (hj : ¬ j.val < 5) : localCur j = none := by
  simp only [localCur, dite_eq_right hj]

lemma localPrev_last {j : Cols} (hj : ¬ j.val < 5) : localPrev j = none := by
  simp only [localPrev, dite_eq_right hj]

section
variable {u : Controls → ℝ} (hu : ∀ h, |u h - 1| ≤ radius)
include hu

lemma wv_last : wv u 5 = 1 := phaseVector_last u 0

lemma scaledState_chi (s : Attracting.LogState Cols) :
    scaledState 0 (chi u s) = (fun j => wv u j * Real.exp (s.2 j - s.2 5),
      fun j => wv u j * Real.exp (s.1 j - s.1 5)) := by
  have hw5 := wv_last hu
  apply Prod.ext <;> funext j <;> by_cases hj : j.val < 5
  · have hc := (center_pos 0 j).ne'
    simp only [scaledState, localCur_free hj, factor, chi_first, Fin.eta]
    field_simp
  · have hlast : j = 5 := by apply Fin.ext; omega
    subst hlast
    simp [scaledState, localCur_last hj, factor, center_last, hw5]
  · have hc := (center_pos (0 - 1) j).ne'
    simp only [scaledState, localPrev_free hj, factor, chi_second, Fin.eta]
    field_simp
  · have hlast : j = 5 := by apply Fin.ext; omega
    subst hlast
    simp [scaledState, localPrev_last hj, factor, center_last, hw5]

lemma psi_chi (s : Attracting.LogState Cols) :
    toLog u (scaledState 0 (chi u s)) = (Attracting.meanZero s.1, Attracting.meanZero s.2) := by
  have hw := wv_pos hu
  rw [scaledState_chi hu]
  unfold toLog
  simp only
  have he : ∀ y : Cols → ℝ, (fun j => Real.log (wv u j * Real.exp (y j - y 5)) - Real.log (wv u j)) =
      fun j => y j + (-y 5) := by
    intro y; funext j
    rw [Real.log_mul (hw j).ne' (Real.exp_pos _).ne', Real.log_exp]; ring
  rw [he, he, Attracting.meanZero_add_const, Attracting.meanZero_add_const]

lemma sStar_eq : sStar u = (Attracting.meanZero (fun j => Real.log (phaseVector u (0 - 1) j) -
    Real.log (wv u j)), fun _ => 0) := by
  unfold sStar toLog
  rw [scaledState_phase]
  simp only [phaseState]
  congr 1
  have : (fun j => Real.log (phaseVector u 0 j) - Real.log (wv u j)) = fun _ => 0 := by
    funext j; simp [wv]
  rw [this, Attracting.meanZero_zero]

lemma chi_sStar : chi u (sStar u) = phaseCoords u 0 := by
  have hw := wv_pos hu
  have hp := phaseVector_pos hu (0 - 1)
  have hw5 := wv_last hu
  have hp5 : phaseVector u (0 - 1) 5 = 1 := phaseVector_last u (0 - 1)
  rw [sStar_eq hu]
  funext i
  by_cases hi : i.val < 5
  · let j : Fin 5 := ⟨i.val, hi⟩
    have hi' : first j = i := Fin.ext rfl
    rw [← hi', chi_first, phaseCoords_first]
    have hc := (center_pos 0 ⟨j.val, by omega⟩).ne'
    have hpv : wv u ⟨j.val, by omega⟩ = center 0 ⟨j.val, by omega⟩ * u (slot 0 j) := by
      simp only [wv, phaseVector, cur, dite_eq_left j.isLt, factor]
    simp only [sub_self, Real.exp_zero, mul_one, hpv]
    field_simp
  · let j : Fin 5 := ⟨i.val - 5, by omega⟩
    have hi' : second j = i := by apply Fin.ext; dsimp [second, j]; omega
    rw [← hi', chi_second, phaseCoords_second, meanZero_diff]
    simp only [hp5, hw5, Real.log_one, sub_zero]
    have hc := (center_pos (0 - 1) ⟨j.val, by omega⟩).ne'
    have hpv : phaseVector u (0 - 1) ⟨j.val, by omega⟩ =
        center (0 - 1) ⟨j.val, by omega⟩ * u (slot (0 - 1) j) := by
      simp only [phaseVector, cur, dite_eq_left j.isLt, factor]
    rw [Real.exp_sub, Real.exp_log (hp _), Real.exp_log (hw _), hpv]
    have hwj := (hw ⟨j.val, by omega⟩).ne'
    field_simp

end

/-! ## The attracting counterexample -/

/-- The 33×6 input `(K diag(w), r, c, v)` of `thirty_three_by_six_period_six_counterexample`,
with the normalized log states of its run: the run starts on a cycle `s` of `Φ` (so the states
are periodic from the start), the cycle is attracting with rate `7911/10000`, its 6 phases are
pairwise distinct, every cross-ratio is below `2^48`, and some cross-ratio is above `2^47`. -/
theorem thirty_three_by_six_attracting_full :
    ∃ M : Rows → Cols → ℝ, ∃ v : Cols → ℝ, ∃ s : Attracting.LogState Cols,
      IsThirtyThreeSixCounterexample M v ∧
      Attracting.CrossRatioLT M (2 ^ 48) ∧ Attracting.HasCrossRatioAbove M (2 ^ 47) ∧
      (∀ n, Attracting.runState M r c v n = (Attracting.stateMap M r c)^[n] s) ∧
      Attracting.IsAttractingCycle 6 (7911 / 10000) M r c v s ∧
      Attracting.PhasesInjective 6 M r c s := by
  obtain ⟨u, hs, hF⟩ := exists_shooting_root
  have hu (h : Controls) : |u h - 1| ≤ radius := (hs h).trans (by norm_num [radius])
  have ht (h : Controls) : |u h - 1| ≤ 1 / 10 ^ 32 := (hs h).trans (by norm_num)
  have hM : ∀ i j, 0 < inputMatrix u i j := inputMatrix_pos hu
  have hv : ∀ j, 0 < auxiliaryStart u j :=
    fun j => div_pos (phaseVector_pos hu 0 j) (phaseVector_pos hu (0 - 1) j)
  have hreal := thirty_three_by_six_period_six_realization hu hF
  obtain ⟨-, -, hcross, -, -, -, -, -, hinj, -, -⟩ := id hreal
  refine ⟨inputMatrix u, auxiliaryStart u, sStar u, hreal, fun i l j h => hcross.1 i l j h,
    ⟨19, 14, 1, 4, hcross.2⟩, ?_⟩
  set M := inputMatrix u
  set v := auxiliaryStart u
  set x0 := phaseCoords u 0
  set s0 := sStar u
  let ψ : Coordinates → Attracting.LogState Cols := fun x => toLog u (scaledState 0 x)
  have hx0 : scaledState 0 x0 = phaseState u 0 := scaledState_phase u 0
  -- The run starts on the cycle.
  have hrun0 : Attracting.runState M r c v 0 = s0 := by
    show _ = sStar u
    rw [Attracting.runState_zero hM r_pos c_pos hv, sStar_eq hu]
    congr 2
    funext j
    simp only [v, auxiliaryStart, wv]
    rw [Real.log_div (phaseVector_pos hu 0 j).ne' (phaseVector_pos hu (0 - 1) j).ne']
    ring
  -- Conjugacy near the cycle point.
  have hposev : ∀ᶠ x in 𝓝 x0, (∀ j, 0 < (scaledState 0 x).1 j) ∧ (∀ j, 0 < (scaledState 0 x).2 j) := by
    have hopen : IsOpen {y : (Cols → ℝ) × (Cols → ℝ) | (∀ j, 0 < y.1 j) ∧ (∀ j, 0 < y.2 j)} := by
      simp only [setOf_and, setOf_forall]
      exact (isOpen_iInter_of_finite fun j => isOpen_lt continuous_const (by fun_prop)).inter
        (isOpen_iInter_of_finite fun j => isOpen_lt continuous_const (by fun_prop))
    apply (scaledState_differentiable 0).continuous.continuousAt.eventually_mem (hopen.mem_nhds _)
    rw [hx0]
    exact ⟨phaseVector_pos hu 0, phaseVector_pos hu (0 - 1)⟩
  have hconj : ∀ᶠ x in 𝓝 x0, (Attracting.stateMap M r c)^[6] (ψ x) = ψ (relativePrefix 6 x) := by
    filter_upwards [hposev, physicalPrefix hs hF 6] with x hx hphys
    show (Attracting.stateMap M r c)^[6] (toLog u (scaledState 0 x)) = _
    rw [toLog_conj_iterate hu hx.1 hx.2, hphys]
    rfl
  have hfix : relativePrefix 6 x0 = x0 := relativePrefix_phase hu hF 6
  have hper : (Attracting.stateMap M r c)^[6] s0 = s0 := by
    have h := hconj.self_of_nhds
    rw [hfix] at h
    exact h
  -- Derivatives.
  have hθ : ((M, r, c, v) : Attracting.Data Rows Cols) ∈ Attracting.posData := ⟨hM, r_pos, c_pos, hv⟩
  set D := Attracting.pderiv 6 ((M, r, c, v) : Attracting.Data Rows Cols) s0
  have hD : HasFDerivAt ((Attracting.stateMap M r c)^[6]) D s0 := Attracting.iterate_hasFDerivAt 6 hθ s0
  have hψd : DifferentiableAt ℝ ψ x0 := by
    have hpos := hx0 ▸ (⟨phaseVector_pos hu 0, phaseVector_pos hu (0 - 1)⟩ :
      (∀ j, 0 < (phaseState u 0).1 j) ∧ (∀ j, 0 < (phaseState u 0).2 j))
    exact (toLog_differentiableAt u hpos.1 hpos.2).comp x0 (scaledState_differentiable 0 x0)
  set B := fderiv ℝ ψ x0
  have hB : HasFDerivAt ψ B x0 := hψd.hasFDerivAt
  set Cχ := fderiv ℝ (chi u) s0
  have hχ : HasFDerivAt (chi u) Cχ s0 := (chi_differentiable u s0).hasFDerivAt
  set a := matrixPrefix (fun t => stepJac t (phaseCoords u t)) 6
  have hA : HasFDerivAt (relativePrefix 6) (asLinear a) x0 :=
    (relativePrefix_derivative hu hF 6).hasFDerivAt
  have hbound : ‖invChart * a * chart‖ ≤ 7911 / 10000 :=
    return_chart_bound (fun t => stepJac_close t (phaseCoords_bound ht t))
  -- `D ∘ Dψ = Dψ ∘ A`.
  have hR1 : D.comp B = B.comp (asLinear a) := by
    have h1 : HasFDerivAt ((Attracting.stateMap M r c)^[6] ∘ ψ) (D.comp B) x0 := hD.comp x0 hB
    have hB' : HasFDerivAt ψ B (relativePrefix 6 x0) := by rw [hfix]; exact hB
    have h2 : HasFDerivAt (ψ ∘ relativePrefix 6) (B.comp (asLinear a)) x0 := hB'.comp x0 hA
    exact h1.unique (h2.congr_of_eventuallyEq hconj)
  -- `Dψ ∘ Dχ = P₀ × P₀`.
  let Pm : Attracting.LogState Cols →L[ℝ] Attracting.LogState Cols :=
    (Attracting.meanZeroL (J := Cols)).prodMap (Attracting.meanZeroL (J := Cols))
  have hR2 : B.comp Cχ = Pm := by
    have hB' : HasFDerivAt ψ B (chi u s0) := by rw [chi_sStar hu]; exact hB
    have h1 := hB'.comp s0 hχ
    have hfun : ψ ∘ chi u = Pm := funext fun s => psi_chi hu s
    rw [hfun] at h1
    exact h1.unique Pm.hasFDerivAt
  -- `D ∘ (P₀ × P₀) = D`.
  have hΦP : ∀ s, (Attracting.stateMap M r c)^[6] (Pm s) = (Attracting.stateMap M r c)^[6] s := by
    intro s
    show (Attracting.stateMap M r c)^[5] (Attracting.stateMap M r c (Pm s)) =
      (Attracting.stateMap M r c)^[5] (Attracting.stateMap M r c s)
    have h : Attracting.stateMap M r c (Pm s) = Attracting.stateMap M r c s :=
      Attracting.stateMap_meanZero hM r_pos c_pos s
    rw [h]
  have hPs0 : Pm s0 = s0 := by
    show Pm (sStar u) = sStar u
    rw [sStar_eq hu]
    exact Prod.ext (Attracting.meanZero_meanZero _) Attracting.meanZero_zero
  have hR3 : D.comp Pm = D := by
    have hD' : HasFDerivAt ((Attracting.stateMap M r c)^[6]) D (Pm s0) := by rw [hPs0]; exact hD
    have h1 := hD'.comp s0 Pm.hasFDerivAt
    have hfun : (Attracting.stateMap M r c)^[6] ∘ Pm = (Attracting.stateMap M r c)^[6] := funext hΦP
    rw [hfun] at h1
    exact h1.unique hD
  -- Powers of the derivative.
  set Ach := asLinear chart
  set Ainv := asLinear invChart
  set T := asLinear (invChart * a * chart)
  have hTA : ∀ x, T (Ainv x) = Ainv (asLinear a x) := by
    intro x
    simp only [T, Ainv, asLinear_mul, ContinuousLinearMap.comp_apply, apply_chart_inverse]
  have hApow : ∀ k : ℕ, ∀ x, (asLinear a ^ k) x = Ach ((T ^ k) (Ainv x)) := by
    intro k
    induction k with
    | zero => intro x; simp [Ach, Ainv, apply_chart_inverse]
    | succ k ih =>
      intro x
      rw [pow_succ, pow_succ, ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply, ih, hTA]
  have hDB : ∀ k : ℕ, ∀ x, (D ^ k) (B x) = B ((asLinear a ^ k) x) := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih =>
      intro x
      rw [pow_succ, pow_succ, ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply]
      have h1 : D (B x) = B (asLinear a x) := by
        have := congrArg (fun L => L x) hR1; simpa using this
      rw [h1, ih]
  have hDk : ∀ k : ℕ, ∀ y, (D ^ (k + 1)) y = B (Ach ((T ^ (k + 1)) (Ainv (Cχ y)))) := by
    intro k y
    have hDP : D y = D (Pm y) := by
      have := congrArg (fun L => L y) hR3; simpa using this.symm
    have hpow : (D ^ (k + 1)) y = (D ^ (k + 1)) (Pm y) := by
      rw [pow_succ, ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply, hDP]
    have hPB : Pm y = B (Cχ y) := by
      have := congrArg (fun L => L y) hR2; simpa using this.symm
    rw [hpow, hPB, hDB, hApow]
  have hT : ‖T‖ ≤ 7911 / 10000 := by simp only [T]; rw [asLinear_norm]; exact hbound
  have hTk : ∀ k : ℕ, ‖T ^ (k + 1)‖ ≤ (7911 / 10000) ^ (k + 1) := fun k =>
    (norm_pow_le' T (Nat.succ_pos k)).trans (pow_le_pow_left₀ (norm_nonneg _) hT _)
  have hrate : ∃ D' : Attracting.LogState Cols →L[ℝ] Attracting.LogState Cols,
      HasFDerivAt ((Attracting.stateMap M r c)^[6]) D' s0 ∧
      ∃ C : ℝ, ∀ k : ℕ, ‖D' ^ k‖ ≤ C * (7911 / 10000) ^ k := by
    refine ⟨D, hD, max 1 (‖B‖ * ‖Ach‖ * ‖Ainv‖ * ‖Cχ‖), fun k => ?_⟩
    have hC1 : (0 : ℝ) ≤ max 1 (‖B‖ * ‖Ach‖ * ‖Ainv‖ * ‖Cχ‖) :=
      le_trans zero_le_one (le_max_left _ _)
    cases k with
    | zero =>
      simp only [pow_zero, mul_one]
      exact ContinuousLinearMap.norm_id_le.trans (le_max_left _ _)
    | succ k =>
      apply ContinuousLinearMap.opNorm_le_bound _ (mul_nonneg hC1 (by positivity))
      intro y
      rw [hDk k y]
      calc ‖B (Ach ((T ^ (k + 1)) (Ainv (Cχ y))))‖
          ≤ ‖B‖ * ‖Ach ((T ^ (k + 1)) (Ainv (Cχ y)))‖ := B.le_opNorm _
        _ ≤ ‖B‖ * (‖Ach‖ * ‖(T ^ (k + 1)) (Ainv (Cχ y))‖) := by gcongr; exact Ach.le_opNorm _
        _ ≤ ‖B‖ * (‖Ach‖ * (‖T ^ (k + 1)‖ * ‖Ainv (Cχ y)‖)) := by
            gcongr; exact (T ^ (k + 1)).le_opNorm _
        _ ≤ ‖B‖ * (‖Ach‖ * (‖T ^ (k + 1)‖ * (‖Ainv‖ * ‖Cχ y‖))) := by
            gcongr; exact Ainv.le_opNorm _
        _ ≤ ‖B‖ * (‖Ach‖ * (‖T ^ (k + 1)‖ * (‖Ainv‖ * (‖Cχ‖ * ‖y‖)))) := by
            gcongr; exact Cχ.le_opNorm _
        _ ≤ ‖B‖ * (‖Ach‖ * ((7911 / 10000) ^ (k + 1) * (‖Ainv‖ * (‖Cχ‖ * ‖y‖)))) := by
            gcongr; exact hTk k
        _ = (‖B‖ * ‖Ach‖ * ‖Ainv‖ * ‖Cχ‖) * (7911 / 10000) ^ (k + 1) * ‖y‖ := by ring
        _ ≤ max 1 (‖B‖ * ‖Ach‖ * ‖Ainv‖ * ‖Cχ‖) * (7911 / 10000) ^ (k + 1) * ‖y‖ := by
            gcongr; exact le_max_right _ _
  have hrunk : ∀ k, Attracting.runState M r c v k = (Attracting.stateMap M r c)^[k] s0 := by
    intro k
    have h := Attracting.runState_iterate hM r_pos c_pos hv 0 k
    rw [zero_add, hrun0] at h
    exact h
  have hinj' : Attracting.PhasesInjective 6 M r c s0 := by
    intro i j hij
    simp only at hij
    rw [← hrunk, ← hrunk, ← Attracting.matrix_eq_phase hM r_pos c_pos hv,
      ← Attracting.matrix_eq_phase hM r_pos c_pos hv] at hij
    exact hinj hij
  refine ⟨hrunk, ⟨hper, hrate, ⟨0, ?_⟩, hinj'.exists_ne (by norm_num)⟩, hinj'⟩
  have hconst : ∀ j : ℕ, Attracting.runState M r c v (0 + 6 * j) = s0 := by
    intro j
    rw [hrunk, zero_add, Function.iterate_mul]
    exact Function.iterate_fixed hper j
  simp only [hconst]
  exact tendsto_const_nhds

/-- The 33×6 input `(K diag(w), r, c, v)` is an attracting counterexample of period 6 with rate
`7911/10000` and 6 pairwise distinct phases in the shape-independent sense, with every
cross-ratio below `2^48` and some cross-ratio above `2^47`. -/
theorem thirty_three_by_six_attracting :
    ∃ M : Rows → Cols → ℝ, ∃ v : Cols → ℝ,
      Attracting.IsDistinctAttractingCounterexample 6 (7911 / 10000) M r c v ∧
      Attracting.CrossRatioLT M (2 ^ 48) ∧ Attracting.HasCrossRatioAbove M (2 ^ 47) := by
  obtain ⟨M, v, s, hreal, hup, hlow, -, hcyc, hinj⟩ := thirty_three_by_six_attracting_full
  obtain ⟨hM, hv, -, hr, hc, hrs, hcs, -⟩ := hreal
  exact ⟨M, v, ⟨hM, hr, hc, hv, hrs, hcs, by norm_num, by norm_num, by norm_num, s, hcyc, hinj⟩,
    hup, hlow⟩

#print axioms thirty_three_by_six_attracting_full
#print axioms thirty_three_by_six_attracting

end
end BDRS.ThirtyThreeSix
