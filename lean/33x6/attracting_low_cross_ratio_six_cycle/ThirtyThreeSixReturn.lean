import ThirtyThreeSixCounterexample
import ThirtyThreeSixReturnBounds
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.ContDiff.RCLike

namespace BDRS.ThirtyThreeSix
open BDRS.Cycle BDRS.FiniteNewton BDRS.ProjectiveCycle BDRS.ProjectiveReduction
  BDRS.RationalRoot BDRS.Shooting
open scoped BigOperators Matrix.Norms.Operator
noncomputable section
set_option maxRecDepth 100000

abbrev Coordinates := State → ℝ

def first (j : Fin 5) : State := Fin.castAdd 5 j
def second (j : Fin 5) : State := Fin.natAdd 5 j
def localCur (j : Cols) : Option State :=
  if hj : j.val < 5 then some (first ⟨j.val,hj⟩) else none
def localPrev (j : Cols) : Option State :=
  if hj : j.val < 5 then some (second ⟨j.val,hj⟩) else none
def shift (i : State) : State := ⟨i.val-5, by omega⟩

def stepEquation (t : Times) (j : Fin 5) (x : Coordinates) : ℝ :=
  equation (P t) (W t 5) (W t ⟨j.val, by omega⟩) localCur localPrev none (A t j) x
def relativeStep (t : Times) (x : Coordinates) (i : State) : ℝ :=
  if hi : i.val < 5 then stepEquation t ⟨i.val,hi⟩ x+1 else x (shift i)

def stepJac (t : Times) (x : Coordinates) : RealMatrix := fun i h =>
  if hi : i.val < 5 then equationPartial (P t) (W t 5) (W t ⟨i.val, by omega⟩)
    localCur localPrev none (A t ⟨i.val,hi⟩) x h
  else if shift i=h then 1 else 0

def asLinear (a : RealMatrix) : Coordinates →L[ℝ] Coordinates :=
  ContinuousLinearMap.mk (Matrix.mulVecLin a)

lemma asLinear_apply (a : RealMatrix) (v : Coordinates) (i : State) :
    asLinear a v i = ∑ j, a i j*v j := rfl

lemma asLinear_mul (a b : RealMatrix) : asLinear (a*b) = (asLinear a).comp (asLinear b) := by
  apply ContinuousLinearMap.ext
  intro v
  exact (Matrix.mulVec_mulVec v a b).symm

lemma asLinear_norm (a : RealMatrix) : ‖asLinear a‖ = ‖a‖ :=
  (Matrix.linfty_opNorm_eq_opNorm a).symm

private lemma factor_smooth (o : Option State) (x : Coordinates) :
    ContDiffAt ℝ 1 (factor o) x := by
  cases o with
  | none => exact contDiffAt_const
  | some k =>
    let p : Coordinates →L[ℝ] ℝ := ContinuousLinearMap.proj (R := ℝ) k
    exact p.contDiff.contDiffAt

private lemma stepEquation_derivative (t : Times) (j : Fin 5) {x : Coordinates}
    (hx : ∀ h, |x h-1| ≤ radius) :
    HasStrictFDerivAt (fun y => stepEquation t j y+1)
      ((ContinuousLinearMap.proj (R := ℝ) (first j)).comp (asLinear (stepJac t x))) x := by
  let p := P t
  let wa := W t 5
  let wb := W t ⟨j.val, by omega⟩
  have hprev (k : Cols) : factor (localPrev k) x ≠ 0 := by
    have h := (denominator_bounds (by norm_num [radius]) (by norm_num [radius])
      (factor_variation hx (by norm_num [radius]) (localPrev k))).1
    exact ne_of_gt (by linarith)
  have hD (i : Rows) : rowD (p i) localCur localPrev x ≠ 0 := ne_of_gt
    (rowD_pos (fun k => (P_pos t i k).le) (P_sum t i) hx
      (by norm_num [radius]) (by norm_num [radius]) _ _)
  have hmix : mix p wb localCur localPrev x ≠ 0 := ne_of_gt
    (mix_pos (fun i k => (P_pos t i k).le) (P_sum t)
      (fun i => (W_pos t _ i).le) (W_sum t _) hx
      (by norm_num [radius]) (by norm_num [radius]) _ _)
  have hrow (i : Rows) : ContDiffAt ℝ 1 (rowD (p i) localCur localPrev) x := by
    unfold rowD raw
    apply ContDiffAt.sum
    intro k _
    exact contDiffAt_const.mul (((factor_smooth (localCur k) x).pow 2).div
      (factor_smooth (localPrev k) x) (hprev k))
  have hs (w : Rows → ℝ) : ContDiffAt ℝ 1 (mix p w localCur localPrev) x := by
    unfold mix
    exact ContDiffAt.sum (fun i _ => contDiffAt_const.div (hrow i) (hD i))
  have hsmooth : ContDiffAt ℝ 1 (fun y => stepEquation t j y+1) x := by
    change ContDiffAt ℝ 1 (fun y => A t j *
      (mix p wa localCur localPrev y / mix p wb localCur localPrev y) - factor none y + 1) x
    exact ((contDiffAt_const.mul ((hs wa).div (hs wb) hmix)).sub (factor_smooth none x)).add
      contDiffAt_const
  have hd := hsmooth.hasStrictFDerivAt (by norm_num)
  apply hd.congr_fderiv
  apply ContinuousLinearMap.ext
  intro v
  have hpath : HasDerivAt (fun s : ℝ => x+s • v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add x
  have ha := hd.hasFDerivAt.comp_hasDerivAt_of_eq 0 hpath (by simp)
  have hb := (equation_line_derivative p wa wb localCur localPrev none (A t j) x v 0
    (by simpa using hprev) (by simpa using hD) (by simpa using hmix)).add_const 1
  have hpath_eq (s : ℝ) : (fun h => x h+s*v h) = x+s • v := by
    funext k
    rfl
  have hval := ha.unique (by
    simpa only [hpath_eq, Function.comp_def, stepEquation, zero_smul, add_zero] using hb)
  simpa only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.proj_apply, asLinear_apply,
    first, Fin.val_castAdd, stepJac, j.isLt, dite_eq_left] using hval

theorem relativeStep_derivative (t : Times) {x : Coordinates}
    (hx : ∀ h, |x h-1| ≤ radius) :
    HasStrictFDerivAt (relativeStep t) (asLinear (stepJac t x)) x := by
  apply hasStrictFDerivAt_pi'.2
  intro i
  by_cases hi : i.val < 5
  · let j : Fin 5 := ⟨i.val,hi⟩
    have he : first j = i := by apply Fin.ext; rfl
    simpa only [relativeStep, dite_eq_left hi, he] using stepEquation_derivative t j hx
  · simp only [relativeStep, dite_eq_right hi]
    let p : Coordinates →L[ℝ] ℝ := ContinuousLinearMap.proj (R := ℝ) (shift i)
    have hp : HasStrictFDerivAt (fun x : Coordinates => x (shift i)) p x :=
      p.hasStrictFDerivAt
    apply hp.congr_fderiv
    apply ContinuousLinearMap.ext
    intro v
    simp [asLinear_apply, stepJac, hi, p]

def stepEntry (t : Times) (i h : State) : Prop :=
    stepNum t i h = if hi : i.val < 5 then
      centerInt (fun a b => (p96 t a b : ℤ)) (fun a => (w96 t a 5 : ℤ))
        (fun a => (w96 t a ⟨i.val, by omega⟩ : ℤ)) localCur localPrev none (L96 : ℤ) h
    else if shift i=h then scale else 0

-- Check one phase at a time to keep kernel reduction within the build memory limit.
set_option maxHeartbeats 0 in
private theorem step_entries_0 : ∀ i h : State, stepEntry 0 i h := by
  simp only [stepEntry]
  decide +kernel

set_option maxHeartbeats 0 in
private theorem step_entries_1 : ∀ i h : State, stepEntry 1 i h := by
  simp only [stepEntry]
  decide +kernel

set_option maxHeartbeats 0 in
private theorem step_entries_2 : ∀ i h : State, stepEntry 2 i h := by
  simp only [stepEntry]
  decide +kernel

set_option maxHeartbeats 0 in
private theorem step_entries_3 : ∀ i h : State, stepEntry 3 i h := by
  simp only [stepEntry]
  decide +kernel

set_option maxHeartbeats 0 in
private theorem step_entries_4 : ∀ i h : State, stepEntry 4 i h := by
  simp only [stepEntry]
  decide +kernel

set_option maxHeartbeats 0 in
private theorem step_entries_5 : ∀ i h : State, stepEntry 5 i h := by
  simp only [stepEntry]
  decide +kernel

private theorem step_num_identity (t : Times) (i h : State) :
    stepNum t i h = if hi : i.val < 5 then
      centerInt (fun a b => (p96 t a b : ℤ)) (fun a => (w96 t a 5 : ℤ))
        (fun a => (w96 t a ⟨i.val, by omega⟩ : ℤ)) localCur localPrev none (L96 : ℤ) h
    else if shift i=h then scale else 0 := by
  have hall : ∀ t : Times, ∀ i h : State, stepEntry t i h := by
    intro t
    fin_cases t
    · exact step_entries_0
    · exact step_entries_1
    · exact step_entries_2
    · exact step_entries_3
    · exact step_entries_4
    · exact step_entries_5
  exact hall t i h

theorem stepJac_variation (t : Times) {x : Coordinates} {η : ℝ}
    (hx : ∀ h, |x h-1| ≤ η) (hη : 0 ≤ η) (hη' : η ≤ 1/100) :
    ‖stepJac t x-approxStep t‖ ≤ 10*(9/10^25+8000*η) := by
  have hentry (i h : State) : |stepJac t x i h-approxStep t i h| ≤ 9/10^25+8000*η := by
    by_cases hi : i.val < 5
    · let j : Fin 5 := ⟨i.val,hi⟩
      have ha := equationPartial_variation (fun a b => (P_pos t a b).le) (P_sum t)
        (fun a => (W_pos t 5 a).le) (W_sum t 5)
        (fun a => (W_pos t ⟨i.val, by omega⟩ a).le) (W_sum t ⟨i.val, by omega⟩)
        hx hη hη'
        (A_pos t j).le (A_le_two t j) localCur localPrev (none : Option State) h
      have hb := equationCenter_approx (delta := 1/(decimal : ℝ)) eps_nonneg
        (fun a b => (P_pos t a b).le) (P_sum t)
        (fun a => (W_pos t 5 a).le) (W_sum t 5)
        (fun a => (W_pos t ⟨i.val, by omega⟩ a).le) (W_sum t ⟨i.val, by omega⟩)
        (P_rounding t) (W_rounding t 5) (W_rounding t ⟨i.val, by omega⟩)
        (What_bounds t 5) (What_bounds t ⟨i.val, by omega⟩)
        (A_rounding t j) localCur localPrev (none : Option State) h
      have hc := equationCenter_integer (fun a b => (p96 t a b : ℤ)) (fun a => (w96 t a 5 : ℤ))
        (fun a => (w96 t a ⟨i.val, by omega⟩ : ℤ)) localCur localPrev (none : Option State)
        (L96 : ℤ) h (by exact_mod_cast ne_of_gt L96_pos)
      have hc' : equationCenter (Phat t) (What t 5) (What t ⟨i.val, by omega⟩)
          localCur localPrev none 1 h = approxStep t i h := by
        change equationCenter (fun a b => (p96 t a b : ℝ)/(L96 : ℝ))
          (fun a => (w96 t a 5 : ℝ)/(L96 : ℝ))
          (fun a => (w96 t a ⟨i.val, by omega⟩ : ℝ)/(L96 : ℝ))
          localCur localPrev none 1 h = _
        simpa [approxStep, scaled, step_num_identity t i h, hi, scale] using hc
      rw [hc'] at hb
      have hb' := hb.trans (by norm_num [eps, decimal] : _ ≤ (9/10^25 : ℝ))
      simp only [stepJac, dite_eq_left hi]
      exact (abs_sub_le _ (equationCenter (P t) (W t 5) (W t ⟨i.val, by omega⟩)
        localCur localPrev none (A t j) h) _).trans
        (by simpa only [add_comm] using add_le_add ha hb')
    · have hs : (scale : ℝ) ≠ 0 := by norm_num [scale, L96]
      by_cases he : shift i=h <;>
        simp [stepJac, approxStep, scaled, step_num_identity t i h, hi, he, hs] <;> positivity
  rw [← asLinear_norm]
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  intro v
  apply matVec_norm_bound (by positivity)
  intro i
  calc
    (∑ h, |(stepJac t x-approxStep t) i h|)
      ≤ ∑ _ : State, (9/10^25+8000*η) := Finset.sum_le_sum (fun h _ => hentry i h)
    _ = 10*(9/10^25+8000*η) := by
      norm_num [Fintype.card_fin]
      ring

theorem stepJac_close (t : Times) {x : Coordinates} (hx : ∀ h, |x h-1| ≤ 1/10^32) :
    ‖stepJac t x-approxStep t‖ ≤ 1/10^23 :=
  (stepJac_variation t hx (by norm_num) (by norm_num)).trans (by norm_num)

def inBox (x : Coordinates) : Prop := ∀ h, |x h-1| ≤ radius

def phaseCoords (u : Controls → ℝ) (t : Times) (i : State) : ℝ :=
  if hi : i.val < 5 then u (slot t ⟨i.val,hi⟩)
  else u (slot (t-1) ⟨i.val-5, by omega⟩)

lemma first_lt (j : Fin 5) : (first j).val < 5 := j.isLt

lemma second_not_lt (j : Fin 5) : ¬ (second j).val < 5 := by
  dsimp [second]
  omega

lemma second_column (j : Fin 5) : (⟨(second j).val-5, by dsimp [second]; omega⟩ : Fin 5) = j := by
  apply Fin.ext
  dsimp [second]
  omega

lemma phaseCoords_first (u : Controls → ℝ) (t : Times) (j : Fin 5) :
    phaseCoords u t (first j) = u (slot t j) := by
  unfold phaseCoords
  rw [dite_eq_left (first_lt j)]
  rfl

lemma phaseCoords_second (u : Controls → ℝ) (t : Times) (j : Fin 5) :
    phaseCoords u t (second j) = u (slot (t-1) j) := by
  unfold phaseCoords
  rw [dite_eq_right (second_not_lt j), second_column]

def embed (t : Times) (x : Coordinates) (h : Controls) : ℝ :=
  if phase h=t then x (first (column h))
  else if phase h=t-1 then x (second (column h)) else 1

private lemma embed_steps (t : Times) (x : Coordinates) (j : Cols) :
    factor (cur t j) (embed t x) = factor (localCur j) x ∧
    factor (prev t j) (embed t x) = factor (localPrev j) x := by
  by_cases hj : j.val < 5
  · simp [cur, prev, hj, factor, embed, localCur, localPrev]
  · simp [cur, prev, hj, factor, localCur, localPrev]

def scaledState (t : Times) (x : Coordinates) : (Cols → ℝ) × (Cols → ℝ) :=
  (fun j => center t j*factor (localCur j) x,
   fun j => center (t-1) j*factor (localPrev j) x)

private lemma scaledState_injective (t : Times) : Function.Injective (scaledState t) := by
  intro x y h
  funext i
  by_cases hi : i.val < 5
  · let j : Cols := ⟨i.val, by omega⟩
    have hj : j.val < 5 := hi
    have he : first ⟨j.val,hj⟩ = i := by apply Fin.ext; rfl
    have hh := congrFun (congrArg Prod.fst h) j
    exact (mul_left_cancel₀ (ne_of_gt (center_pos t j)))
      (by simpa only [scaledState, localCur, dite_eq_left hj, factor, he] using hh)
  · let j : Cols := ⟨i.val-5, by omega⟩
    have hj : j.val < 5 := by dsimp [j]; omega
    have he : second ⟨j.val,hj⟩ = i := by apply Fin.ext; dsimp [second, j]; omega
    have hh := congrFun (congrArg Prod.snd h) j
    exact (mul_left_cancel₀ (ne_of_gt (center_pos (t-1) j)))
      (by simpa only [scaledState, localPrev, dite_eq_left hj, factor, he] using hh)

lemma scaledState_phase (u : Controls → ℝ) (t : Times) :
    scaledState t (phaseCoords u t) = phaseState u t := by
  apply Prod.ext <;> funext j <;> by_cases hj : j.val < 5
  · simp only [scaledState, phaseState, phaseVector, localCur, cur, dite_eq_left hj, factor,
      phaseCoords_first]
  · simp only [scaledState, phaseState, phaseVector, localCur, cur, dite_eq_right hj, factor]
  · simp only [scaledState, phaseState, phaseVector, localPrev, cur, dite_eq_left hj, factor,
      phaseCoords_second]
  · simp only [scaledState, phaseState, phaseVector, localPrev, cur, dite_eq_right hj, factor]

lemma scaledState_step (t : Times) {x : Coordinates} (hx : inBox x) :
    positiveStateStep K r c 5 (scaledState t x) = scaledState (t+1) (relativeStep t x) := by
  have hx' (h : Controls) : |embed t x h-1| ≤ radius := by
    unfold embed
    split_ifs <;> first | exact hx _ | norm_num [radius]
  have he : phaseState (embed t x) t = scaledState t x := by
    apply Prod.ext <;> funext j
    · exact congrArg (center t j * ·) (embed_steps t x j).1
    · exact congrArg (center (t-1) j * ·) (embed_steps t x j).2
  apply Prod.ext <;> funext j <;> by_cases hj : j.val < 5
  · let jj : Fin 5 := ⟨j.val,hj⟩
    rw [← he]
    have hh := normalized_output_factor hx' t jj
    have hmix (w : Rows → ℝ) :
        mix (P t) w (cur t) (prev t) (embed t x) = mix (P t) w localCur localPrev x := by
      simp [mix, rowD, raw, fun k => (embed_steps t x k).1, fun k => (embed_steps t x k).2]
    rw [hmix, hmix] at hh
    have hf := (div_eq_iff (ne_of_gt (center_pos (t+1) j))).mp hh
    change ProjectiveReduction.normalize 5 (sinkhorn K r c (phaseInput (embed t x) t)) j = _
    have hs : relativeStep t x (first jj) = stepEquation t jj x+1 := by
      unfold relativeStep
      rw [dite_eq_left (first_lt jj)]
      rfl
    simp only [scaledState, localCur, dite_eq_left hj, factor]
    change _ = center (t+1) j * relativeStep t x (first jj)
    rw [hs]
    simpa only [stepEquation, equation, factor, sub_add_cancel, mul_comm] using hf
  · have hlast : j=5 := by apply Fin.ext; omega
    subst j
    rw [← he]
    change ProjectiveReduction.normalize 5 (sinkhorn K r c (phaseInput (embed t x) t)) 5 = _
    rw [show (scaledState (t+1) (relativeStep t x)).1 5 = 1 by
      simp [scaledState, localCur, factor, center_last]]
    exact div_self (ne_of_gt (div_pos (c_pos 5) (colDen_pos K_pos r_pos (phaseInput_pos hx' t) 5)))
  · let jj : Fin 5 := ⟨j.val,hj⟩
    simp only [positiveStateStep, scaledState, localCur, localPrev, dite_eq_left hj, factor]
    change center t j*x (first jj) = center ((t+1)-1) j*relativeStep t x (second jj)
    have hshift : shift (second jj) = first jj := by
      apply Fin.ext
      dsimp [shift, second, first]
      omega
    rw [add_sub_cancel_right, relativeStep, dite_eq_right (second_not_lt jj), hshift]
  · simp only [positiveStateStep, scaledState, localCur, localPrev, dite_eq_right hj, factor,
      add_sub_cancel_right]

theorem relativeStep_phase {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (hF : ∀ o, model.F u o = 0) (t : Times) :
    relativeStep t (phaseCoords u t) = phaseCoords u (t+1) := by
  have hbox : inBox (phaseCoords u t) := by
    intro i
    unfold phaseCoords
    split <;> exact hu _
  apply scaledState_injective (t+1)
  rw [← scaledState_step t hbox, scaledState_phase, scaledState_phase, phase_state_step hu hF]

#print axioms relativeStep_derivative
#print axioms stepJac_close
#print axioms scaledState_step
end
end BDRS.ThirtyThreeSix
